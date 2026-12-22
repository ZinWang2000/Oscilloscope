import CoreAudio
import Foundation

/// Start and stop from the main thread. The sample pointers are valid only during
/// the real-time callback. Device changes arrive on the main queue.
final class AudioCapture {
    typealias Samples = (UnsafePointer<Float>, UnsafePointer<Float>, Int, Double) -> Void

    private var tap: AudioObjectID = 0
    private var aggregate: AudioObjectID = 0
    private var ioProc: AudioDeviceIOProcID?
    private var observations: [(AudioObjectID, AudioObjectPropertyAddress, AudioObjectPropertyListenerBlock)] = []
    private var generation = 0

    func start(onSamples: @escaping Samples, onDeviceChange: @escaping () -> Void) throws {
        stop()
        do {
            let description = CATapDescription(stereoGlobalTapButExcludeProcesses: [])
            description.name = "Oscilloscope"
            description.uuid = UUID()
            description.isPrivate = true
            description.muteBehavior = .unmuted
            try check(AudioHardwareCreateProcessTap(description, &tap), "创建系统音频采集器")

            // A tap-only device never adds a physical input, even with a USB or
            // Bluetooth device that has both headphones and a microphone.
            let settings: [String: Any] = [
                kAudioAggregateDeviceNameKey: "Oscilloscope",
                kAudioAggregateDeviceUIDKey: UUID().uuidString,
                kAudioAggregateDeviceIsPrivateKey: true,
                kAudioAggregateDeviceIsStackedKey: false,
                kAudioAggregateDeviceTapAutoStartKey: false,
                kAudioAggregateDeviceTapListKey: [[
                    kAudioSubTapUIDKey: description.uuid.uuidString,
                    kAudioSubTapDriftCompensationKey: true
                ]]
            ]
            try check(AudioHardwareCreateAggregateDevice(settings as CFDictionary, &aggregate),
                      "创建音频聚合设备")

            var format = AudioStreamBasicDescription()
            var size = UInt32(MemoryLayout.size(ofValue: format))
            var address = Self.address(kAudioTapPropertyFormat)
            try check(AudioObjectGetPropertyData(tap, &address, 0, nil, &size, &format),
                      "读取播放格式")
            let rate = aggregateRate() ?? format.mSampleRate
            guard format.mFormatID == kAudioFormatLinearPCM,
                  format.mFormatFlags & kAudioFormatFlagIsFloat != 0,
                  format.mBitsPerChannel == 32, rate.isFinite, rate > 0 else {
                throw captureError("不支持当前系统音频格式", kAudioDeviceUnsupportedFormatError)
            }

            let reader = TapReader(rate: rate, send: onSamples)
            // HAL retains this block and its scratch buffers until the I/O proc
            // is destroyed. It never consults the mutable capture controller.
            let status = AudioDeviceCreateIOProcIDWithBlock(&ioProc, aggregate, nil) {
                _, input, _, _, _ in reader.consume(input)
            }
            try check(status, "创建音频回调")
            guard let ioProc else {
                throw captureError("未取得音频回调", kAudioHardwareUnspecifiedError)
            }
            let system = AudioObjectID(kAudioObjectSystemObject)
            observe(system, kAudioHardwarePropertyDefaultOutputDevice, onDeviceChange)
            observe(system, kAudioHardwarePropertyServiceRestarted, onDeviceChange)
            observe(aggregate, kAudioDevicePropertyNominalSampleRate) { [weak self] in
                if self?.aggregateRate() != rate { onDeviceChange() }
            }
            try check(AudioDeviceStart(aggregate, ioProc), "启动系统音频采集")
        } catch {
            stop()
            throw error
        }
    }

    func stop() {
        generation &+= 1
        for (device, property, listener) in observations {
            var property = property
            AudioObjectRemovePropertyListenerBlock(device, &property, .main, listener)
        }
        observations.removeAll()
        if let ioProc {
            AudioDeviceStop(aggregate, ioProc)
            AudioDeviceDestroyIOProcID(aggregate, ioProc)
            self.ioProc = nil
        }
        if aggregate != 0 {
            AudioHardwareDestroyAggregateDevice(aggregate)
            aggregate = 0
        }
        if tap != 0 {
            AudioHardwareDestroyProcessTap(tap)
            tap = 0
        }
    }

    deinit { stop() }

    private static func address(_ key: AudioObjectPropertySelector) -> AudioObjectPropertyAddress {
        AudioObjectPropertyAddress(mSelector: key, mScope: kAudioObjectPropertyScopeGlobal,
                                   mElement: kAudioObjectPropertyElementMain)
    }

    private func aggregateRate() -> Double? {
        var address = Self.address(kAudioDevicePropertyNominalSampleRate)
        var rate = 0.0
        var size = UInt32(MemoryLayout.size(ofValue: rate))
        let status = AudioObjectGetPropertyData(aggregate, &address, 0, nil, &size, &rate)
        return status == noErr && rate.isFinite && rate > 0 ? rate : nil
    }

    private func observe(_ device: AudioObjectID, _ key: AudioObjectPropertySelector,
                         _ changed: @escaping () -> Void) {
        var property = Self.address(key)
        let listener: AudioObjectPropertyListenerBlock = { [weak self, generation] _, _ in
            // Notifications sent before teardown can still be queued.
            guard self?.generation == generation else { return }
            changed()
        }
        if AudioObjectAddPropertyListenerBlock(device, &property, .main, listener) == noErr {
            observations.append((device, property, listener))
        }
    }

    private func captureError(_ reason: String, _ code: OSStatus) -> NSError {
        NSError(domain: NSOSStatusErrorDomain, code: Int(code),
                userInfo: [NSLocalizedDescriptionKey: "\(reason)（\(code)）"])
    }

    private func check(_ status: OSStatus, _ operation: String) throws {
        if status != noErr { throw captureError(operation + "失败", status) }
    }
}

/// Only the serial HAL I/O callback accesses the scratch storage.
private final class TapReader {
    private let capacity = 4096
    private let scratch: UnsafeMutablePointer<Float>
    private let rate: Double
    private let send: AudioCapture.Samples

    init(rate: Double, send: @escaping AudioCapture.Samples) {
        self.rate = rate
        self.send = send
        scratch = .allocate(capacity: 2 * capacity)
        scratch.initialize(repeating: 0, count: 2 * capacity)
    }

    deinit {
        scratch.deinitialize(count: 2 * capacity)
        scratch.deallocate()
    }

    func consume(_ input: UnsafePointer<AudioBufferList>) {
        let buffers = UnsafeMutableAudioBufferListPointer(UnsafeMutablePointer(mutating: input))
        guard !buffers.isEmpty, let raw = buffers[0].mData else { return }
        let source = raw.assumingMemoryBound(to: Float.self)
        let channels = Int(buffers[0].mNumberChannels)
        guard channels > 0 else { return }
        let samples = Int(buffers[0].mDataByteSize) / MemoryLayout<Float>.stride
        if channels == 1 {
            if buffers.count > 1, let second = buffers[1].mData {
                let count = min(samples, Int(buffers[1].mDataByteSize) / MemoryLayout<Float>.stride)
                if count > 0 { send(source, second.assumingMemoryBound(to: Float.self), count, rate) }
            } else if samples > 0 {
                send(source, source, samples, rate)
            }
            return
        }

        // Deinterleave in bounded chunks even if a device sends unusually large buffers.
        let right = scratch + capacity
        let frames = samples / channels
        var offset = 0
        while offset < frames {
            let count = min(capacity, frames - offset)
            for i in 0..<count {
                let index = (offset + i) * channels
                scratch[i] = source[index]
                right[i] = source[index + 1]
            }
            send(scratch, right, count, rate)
            offset += count
        }
    }
}

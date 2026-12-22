#ifndef OSCILLOSCOPE_SPECTRUM_ATOMIC_H
#define OSCILLOSCOPE_SPECTRUM_ATOMIC_H

#include <stdatomic.h>

// The producer and consumer each own one buffer. The third buffer is
// exchanged with this mailbox, so a slow UI never blocks audio or races a copy.
typedef struct {
    atomic_uint slot;
} SpectrumMailbox;

static inline void SpectrumMailboxReset(SpectrumMailbox *mailbox) {
    atomic_init(&mailbox->slot, 1);
}

static inline unsigned SpectrumPublish(SpectrumMailbox *mailbox, unsigned slot) {
    return atomic_exchange_explicit(&mailbox->slot, slot | 4, memory_order_acq_rel) & 3;
}

static inline unsigned SpectrumReceive(SpectrumMailbox *mailbox, unsigned slot) {
    if (!(atomic_load_explicit(&mailbox->slot, memory_order_acquire) & 4)) return slot;
    return atomic_exchange_explicit(&mailbox->slot, slot, memory_order_acq_rel) & 3;
}

#endif

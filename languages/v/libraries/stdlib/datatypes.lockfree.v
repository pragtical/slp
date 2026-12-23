// A high-performance, thread-safe collection of lock-free data structures for the V programming language. Designed for concurrent applications requiring low-latency and high-throughput data processing.
module lockfree

  // RingBufferMode Operation modes for the ring buffer.
  pub enum RingBufferMode

  // clear atomically resets the counter to zero.
  pub fn (s Counter) clear()

  // decrement atomically decrements the counter by 1 and returns
  // the previous value before the operation.
  pub fn (s Counter) decrement() T

  // decrement_by atomically subtracts a delta value from the counter and returns
  // the previous value before the operation (fetch-and-sub).
  pub fn (s Counter) decrement_by(delta T) T

  // get atomically retrieves the current value of the counter.
  pub fn (s Counter) get() T

  // increment atomically increments the counter by 1 and returns
  // the previous value before the operation.
  pub fn (s Counter) increment() T

  // increment_by atomically adds a delta value to the counter and returns
  // the previous value before the operation (fetch-and-add).
  pub fn (s Counter) increment_by(delta T) T

  // capacity returns the total capacity of the buffer.
  pub fn (s RingBuffer) capacity() u32

  // clear clears the ring buffer and resets all pointers.
  pub fn (s RingBuffer) clear() bool

  // is_empty checks if the buffer is empty.
  pub fn (s RingBuffer) is_empty() bool

  // is_full checks if the buffer is full.
  pub fn (s RingBuffer) is_full() bool

  // occupied returns the number of occupied slots.
  pub fn (s RingBuffer) occupied() u32

  // pop blocking pop of a single item.
  pub fn (s RingBuffer) pop() T

  // pop_many blocking pop of multiple items.
  pub fn (s RingBuffer) pop_many(mut result []T)

  // push blocking push of a single item.
  pub fn (s RingBuffer) push(item T)

  // push_many blocking push of multiple items.
  pub fn (s RingBuffer) push_many(items []T)

  // remaining returns the number of free slots.
  pub fn (s RingBuffer) remaining() u32

  // stat retrieves current performance statistics of the ring buffer.
  //
  // This method fetches all recorded operation counters:
  // - push_full_count:      Times producers encountered full buffer
  // - push_fail_count:      Times producers failed to reserve space
  // - push_wait_prev_count: Times producers waited for predecessors
  // - push_waiting_count:   Current number of producers in waiting state
  // - pop_empty_count:      Times consumers found empty buffer
  // - pop_fail_count:       Times consumers failed to reserve items
  // - pop_wait_prev_count:  Times consumers waited for predecessors
  // - pop_waiting_count:    Current number of consumers in waiting state
  pub fn (s RingBuffer) stat() RingBufferStat

  // try_pop tries to pop a single item non-blocking.
  pub fn (s RingBuffer) try_pop() ?T

  // try_pop_many tries to pop multiple items non-blocking.
  pub fn (s RingBuffer) try_pop_many(mut items []T) u32

  // try_push tries to push a single item non-blocking.
  pub fn (s RingBuffer) try_push(item T) bool

  // try_push_many tries to push multiple items non-blocking.
  pub fn (s RingBuffer) try_push_many(items []T) u32

  // new_counter creates a new atomic counter with the specified initial value.
  // It only supports integer types (8-bit to 64-bit integers).
  pub fn new_counter(init T) &Counter[T]

  // new_ringbuffer creates a new lock-free ring buffer.
  // Note: The buffer capacity will be expanded to the next power of two
  //       for efficient modulo operations using bitwise AND.
  //       The actual capacity may be larger than the requested `size`.
  pub fn new_ringbuffer(size u32, param RingBufferParam) &RingBuffer[T]

  // RingBuffer Lock-free multiple producer/multiple consumer ring buffer.
  // Requires explicit initialization
  pub struct RingBuffer {
  }

  // RingBufferParam Configuration parameters for ring buffer creation.
  // - max_waiting_prod_cons: Setting this to a larger value may improve performance,
  //   but in scenarios with many producers/consumers, it could lead to severe contention issues.
  pub struct RingBufferParam {
  pub:

    // Max allowed waiting producers/consumers before rejecting operations
    max_waiting_prod_cons int

    // Default to most concurrent mode
    mode RingBufferMode
  }

  // RingBufferStat holds performance counters for ring buffer operations.
  pub struct RingBufferStat {
  pub:

    // Times consumers found empty buffer
    pop_empty_count u32

    // Times consumers failed to reserve items
    pop_fail_count u32

    // Times consumers waited for predecessors
    pop_wait_prev_count u32

    // Current number of consumers in waiting state
    pop_waiting_count u32

    // Times producers failed to reserve space
    push_fail_count u32

    // Times producers encountered full buffer
    push_full_count u32

    // Times producers waited for predecessors
    push_wait_prev_count u32

    // Current number of producers in waiting state
    push_waiting_count u32
  }

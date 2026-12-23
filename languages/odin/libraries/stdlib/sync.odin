import "core:sync"


// Various synchronization primitives useful to mediate threads' access to shared memory.
package sync

  // NOTE(bill, 2022-08-17) WaitOnAddress is implemented on top of RtlWaitOnAddress BUT requires taking the return value of it and if it is non-zero converting that status to a DOS error and then SetLastError If this is not done, then things don't work as expected when an error occurs
  CustomWaitOnAddress :: proc(Address: rawptr, CompareAddress: rawptr, AddressSize: uint, Timeout: ^i64) -> bool
  // Atomic cond broadcast for `sync`. Usage: `sync.atomic_cond_broadcast(c)`. [Source](https://github.com/odin-lang/Odin/blob/master/core/sync/primitives_atomic.odin#L350)
  atomic_cond_broadcast :: proc(c: ^Atomic_Cond)
  // Atomic cond signal for `sync`. Usage: `sync.atomic_cond_signal(c)`. [Source](https://github.com/odin-lang/Odin/blob/master/core/sync/primitives_atomic.odin#L345)
  atomic_cond_signal :: proc(c: ^Atomic_Cond)
  // Atomic cond wait for `sync`. Usage: `sync.atomic_cond_wait(c, m)`. [Source](https://github.com/odin-lang/Odin/blob/master/core/sync/primitives_atomic.odin#L328)
  atomic_cond_wait :: proc(c: ^Atomic_Cond, m: ^Atomic_Mutex)
  // Atomic cond wait with timeout for `sync`. Usage: `sync.atomic_cond_wait_with_timeout(c, m, duration)`. [Source](https://github.com/odin-lang/Odin/blob/master/core/sync/primitives_atomic.odin#L336)
  atomic_cond_wait_with_timeout :: proc(c: ^Atomic_Cond, m: ^Atomic_Mutex, duration: time.Duration) -> (ok: bool)

  // Example: if atomic_mutex_guard(&m) { ... }
  atomic_mutex_guard :: proc(m: ^Atomic_Mutex) -> bool

  // atomic_mutex_lock locks m
  atomic_mutex_lock :: proc(m: ^Atomic_Mutex)

  // atomic_mutex_try_lock tries to lock m, will return true on success, and false on failure
  atomic_mutex_try_lock :: proc(m: ^Atomic_Mutex) -> bool

  // atomic_mutex_unlock unlocks m
  atomic_mutex_unlock :: proc(m: ^Atomic_Mutex)

  // Example: if atomic_recursive_mutex_guard(&m) { ... }
  atomic_recursive_mutex_guard :: proc(m: ^Atomic_Recursive_Mutex) -> bool
  // Atomic recursive mutex lock for `sync`. Updates `m.owner` and `m.recursion`. [Source](https://github.com/odin-lang/Odin/blob/master/core/sync/primitives_atomic.odin#L265)
  atomic_recursive_mutex_lock :: proc(m: ^Atomic_Recursive_Mutex)
  // Atomic recursive mutex try lock for `sync`. When `m.owner == tid`, returns `mutex_try_lock(&m.mutex)`. [Source](https://github.com/odin-lang/Odin/blob/master/core/sync/primitives_atomic.odin#L292)
  atomic_recursive_mutex_try_lock :: proc(m: ^Atomic_Recursive_Mutex) -> bool
  // Atomic recursive mutex unlock for `sync`. Updates `m.owner` and `m.recursion`. [Source](https://github.com/odin-lang/Odin/blob/master/core/sync/primitives_atomic.odin#L276)
  atomic_recursive_mutex_unlock :: proc(m: ^Atomic_Recursive_Mutex)

  // Example: if atomic_rw_mutex_guard(&m) { ... }
  atomic_rw_mutex_guard :: proc(m: ^Atomic_RW_Mutex) -> bool

  // atomic_rw_mutex_lock locks rw for writing (with a single writer) If the mutex is already locked for reading or writing, the mutex blocks until the mutex is available.
  atomic_rw_mutex_lock :: proc(rw: ^Atomic_RW_Mutex)

  // Example: if atomic_rw_mutex_shared_guard(&m) { ... }
  atomic_rw_mutex_shared_guard :: proc(m: ^Atomic_RW_Mutex) -> bool

  // atomic_rw_mutex_shared_lock locks rw for reading (with arbitrary number of readers)
  atomic_rw_mutex_shared_lock :: proc(rw: ^Atomic_RW_Mutex)

  // atomic_rw_mutex_shared_unlock unlocks rw for reading (with arbitrary number of readers)
  atomic_rw_mutex_shared_unlock :: proc(rw: ^Atomic_RW_Mutex)

  // atomic_rw_mutex_try_lock tries to lock rw for writing (with a single writer)
  atomic_rw_mutex_try_lock :: proc(rw: ^Atomic_RW_Mutex) -> bool

  // atomic_rw_mutex_try_shared_lock tries to lock rw for reading (with arbitrary number of readers)
  atomic_rw_mutex_try_shared_lock :: proc(rw: ^Atomic_RW_Mutex) -> bool

  // atomic_rw_mutex_unlock unlocks rw for writing (with a single writer)
  atomic_rw_mutex_unlock :: proc(rw: ^Atomic_RW_Mutex)
  // Atomic sema post for `sync`. Usage: `sync.atomic_sema_post(s, count)`. [Source](https://github.com/odin-lang/Odin/blob/master/core/sync/primitives_atomic.odin#L364)
  atomic_sema_post :: proc(s: ^Atomic_Sema, count := 1)
  // Atomic sema wait for `sync`. Usage: `sync.atomic_sema_wait(s)`. [Source](https://github.com/odin-lang/Odin/blob/master/core/sync/primitives_atomic.odin#L374)
  atomic_sema_wait :: proc(s: ^Atomic_Sema)
  // Atomic sema wait with timeout for `sync`. When `duration <= 0`, returns `false`. [Source](https://github.com/odin-lang/Odin/blob/master/core/sync/primitives_atomic.odin#L388)
  atomic_sema_wait_with_timeout :: proc(s: ^Atomic_Sema, duration: time.Duration) -> bool

  // Signal an auto-reset event.
  auto_reset_event_signal :: proc(e: ^Auto_Reset_Event)

  // Wait on an auto-reset event.
  auto_reset_event_wait :: proc(e: ^Auto_Reset_Event)

  // Initialize a barrier.
  barrier_init :: proc(b: ^Barrier, thread_count: int)

  // Block the current thread until all threads have rendezvoused.
  barrier_wait :: proc(b: ^Barrier) -> (is_leader: bool)

  // Guard the current scope with a lock on a benaphore.
  benaphore_guard :: proc(m: ^Benaphore) -> bool

  // Acquire a lock on a benaphore.
  benaphore_lock :: proc(b: ^Benaphore)

  // Try to acquire a lock on a benaphore.
  benaphore_try_lock :: proc(b: ^Benaphore) -> bool

  // Release a lock on a benaphore.
  benaphore_unlock :: proc(b: ^Benaphore)

  // Wake up all threads that wait on a condition variable.
  cond_broadcast :: proc(c: ^Cond)

  // Wake up one thread that waits on a condition variable.
  cond_signal :: proc(c: ^Cond)

  // Wait until the condition variable is signalled and release the associated mutex.
  cond_wait :: proc(c: ^Cond, m: ^Mutex)

  // Wait until the condition variable is signalled or timeout is reached and release the associated mutex.
  cond_wait_with_timeout :: proc(c: ^Cond, m: ^Mutex, duration: time.Duration) -> bool

  // Obtain the current thread ID.
  current_thread_id :: proc() -> int

  // Wake up multiple threads waiting on a futex.
  futex_broadcast :: proc(f: ^Futex)

  // Wake up a single thread waiting on a futex.
  futex_signal :: proc(f: ^Futex)

  // Sleep if the futex contains the expected value until it's signalled.
  futex_wait :: proc(f: ^Futex, expected: u32)

  // Sleep if the futex contains the expected value until it's signalled or the timeout is reached.
  futex_wait_with_timeout :: proc(f: ^Futex, expected: u32, duration: time.Duration) -> bool
  // Read last error for `sync`.
  get_last_error :: proc() -> int

  // Guard the current scope with a lock on a mutex.
  mutex_guard :: proc(m: ^Mutex) -> bool

  // Acquire a lock on a mutex.
  mutex_lock :: proc(m: ^Mutex)

  // Try to acquire a lock on a mutex.
  mutex_try_lock :: proc(m: ^Mutex) -> bool

  // Release a lock on a mutex.
  mutex_unlock :: proc(m: ^Mutex)

  // Call a function with data once.
  once_do_with_data :: proc(o: ^Once, fn: proc(data: rawptr), data: rawptr)

  // Call a contextless function with data once.
  once_do_with_data_contextless :: proc(o: ^Once, fn: proc "contextless" (data: rawptr), data: rawptr)

  // Call a function with no data once.
  once_do_without_data :: proc(o: ^Once, fn: proc())

  // Call a contextless function with no data once.
  once_do_without_data_contextless :: proc(o: ^Once, fn: proc "contextless" ())

  // Make event available.
  one_shot_event_signal :: proc(e: ^One_Shot_Event)

  // Block until the event is made available.
  one_shot_event_wait :: proc(e: ^One_Shot_Event)

  // Blocks until the token is available.
  park :: proc(p: ^Parker)

  // Blocks until the token is available with timeout.
  park_with_timeout :: proc(p: ^Parker, duration: time.Duration)

  // Guard the current scope with a recursive benaphore.
  recursive_benaphore_guard :: proc(m: ^Recursive_Benaphore) -> bool

  // Acquire a lock on a recursive benaphore.
  recursive_benaphore_lock :: proc(b: ^Recursive_Benaphore)

  // Try to acquire a lock on a recursive benaphore.
  recursive_benaphore_try_lock :: proc(b: ^Recursive_Benaphore) -> bool

  // Release a lock on a recursive benaphore.
  recursive_benaphore_unlock :: proc(b: ^Recursive_Benaphore)

  // Guard the scope with a recursive mutex lock.
  recursive_mutex_guard :: proc(m: ^Recursive_Mutex) -> bool

  // Acquire a lock on a recursive mutex.
  recursive_mutex_lock :: proc(m: ^Recursive_Mutex)

  // Try to acquire a lock on a recursive mutex.
  recursive_mutex_try_lock :: proc(m: ^Recursive_Mutex) -> bool

  // Release a lock on a recursive mutex.
  recursive_mutex_unlock :: proc(m: ^Recursive_Mutex)

  // Guard the current scope with an exclusive lock on a read-write mutex.
  rw_mutex_guard :: proc(m: ^RW_Mutex) -> bool

  // Acquire an exclusive lock.
  rw_mutex_lock :: proc(rw: ^RW_Mutex)

  // Guard the current scope with a shared lock on a read-write mutex.
  rw_mutex_shared_guard :: proc(m: ^RW_Mutex) -> bool

  // Acquire a shared lock on a read-write mutex.
  rw_mutex_shared_lock :: proc(rw: ^RW_Mutex)

  // Release the shared lock on a read-write mutex.
  rw_mutex_shared_unlock :: proc(rw: ^RW_Mutex)

  // Try to acquire an exclusive lock on a read-write mutex.
  rw_mutex_try_lock :: proc(rw: ^RW_Mutex) -> bool

  // Try to acquire a shared lock on a read-write mutex.
  rw_mutex_try_shared_lock :: proc(rw: ^RW_Mutex) -> bool

  // Release an exclusive lock.
  rw_mutex_unlock :: proc(rw: ^RW_Mutex)

  // Increment the internal counter on a semaphore by the specified amount.
  sema_post :: proc(s: ^Sema, count := 1)

  // Wait on a semaphore until the internal counter is non-zero.
  sema_wait :: proc(s: ^Sema)

  // Wait on a semaphore until the internal counter is non-zero or a timeout is reached.
  sema_wait_with_timeout :: proc(s: ^Sema, duration: time.Duration) -> bool

  // Guard the current scope with a lock on a ticket mutex.
  ticket_mutex_guard :: proc(m: ^Ticket_Mutex) -> bool

  // Make the token available.
  unpark :: proc(p: ^Parker)

  // Increment an internal counter of a wait group.
  wait_group_add :: proc(wg: ^Wait_Group, delta: int)

  // Signal work done by a thread in a wait group.
  wait_group_done :: proc(wg: ^Wait_Group)

  // Wait for all worker threads in the wait group.
  wait_group_wait :: proc(wg: ^Wait_Group)

  // Wait for all worker threads in the wait group, or until timeout is reached.
  wait_group_wait_with_timeout :: proc(wg: ^Wait_Group, duration: time.Duration) -> bool

  // Returns whether no thread is waiting on the queue. Without the mutex held, this could only be only a hint.
  wait_queue_is_empty :: proc(q: ^Wait_Queue) -> bool

  // Removes the longest waiting thread from the queue, or returns `nil` if it is empty. The returned waiter must be woken with `waiter_wake`.
  wait_queue_pop :: proc(q: ^Wait_Queue) -> (w: ^Waiter)

  // Same as `wait_queue_wait`, but gives up once `duration` has passed, removing the current thread from the queue unless it was already popped.
  wait_queue_wait_with_timeout :: proc(q: ^Wait_Queue, m: ^Mutex, data: rawptr, duration: time.Duration) -> (woken, ok: bool)

  // Wakes a waiter returned by `wait_queue_pop` making its `wait_queue_wait` return `ok`. The mutex need not be held and `w` must not be used afterwards.
  waiter_wake :: proc(w: ^Waiter, ok: bool)

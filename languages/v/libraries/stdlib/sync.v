// `sync` provides cross platform handling of concurrency primitives.
module sync
  // Select one of the direction alternatives in `sync`. Pass to `sync.channel_select()`.
  pub enum Direction

  // wait blocks until `n` threads have called it, then releases all of them.
  // It returns `true` for exactly one thread per round (the leader) and `false`
  // for the rest. The barrier is reusable: the next round starts immediately.
  pub fn (s Barrier) wait() bool

  // close closes the channel and optionally stores an error that will be
  // returned by receive operations that use `or {}` or `?` after the
  // buffered values have been drained.
  pub fn (s Channel) close(errs ...IError)
  // Closed using the `sync` API. Use `Channel.closed` with the channel state.
  pub fn (s Channel) closed() bool
  // Length using the `sync` API. Use `Channel.len` with the channel state.
  pub fn (s Channel) len() int
  // Remove and return the last element. Check for an empty collection before consuming the result.
  pub fn (s Channel) pop(dest voidptr) bool
  // Append an element at the end of the collection.
  pub fn (s Channel) push(src voidptr)

  // try_pop returns `.success` if an object is popped without blocking.
  // Pass the destination as `mut`: `ch.try_pop(mut value)`, not `ch.try_pop(&value)`.
  pub fn (s Channel) try_pop(dest voidptr) ChanState
  // Try push using the `sync` API. Use `Channel.try_push` with the channel state.
  pub fn (s Channel) try_push(src voidptr) ChanState

  // delete removes key. It reports nothing: deleting an absent key is a no-op.
  pub fn (s ConcurrentMap) delete(key K)

  // len returns the total number of entries.
  pub fn (s ConcurrentMap) len() int

  // load returns the value for key, or none if absent.
  pub fn (s ConcurrentMap) load(key K) ?V

  // load_or_store returns the existing value for key, or stores and returns
  // value when absent. The second result reports whether the value was loaded
  // (true) rather than stored (false).
  pub fn (s ConcurrentMap) load_or_store(key K, value V) (V, bool)

  // range calls f for every entry. Returning false from f stops the iteration.
  // Entries stored during iteration may or may not be visited.
  pub fn (s ConcurrentMap) range(f fn (key K, val V) bool)

  // store sets the value for key.
  pub fn (s ConcurrentMap) store(key K, value V)

  // broadcast wakes all waiting threads.
  pub fn (s Cond) broadcast()

  // signal wakes one waiting thread.
  pub fn (s Cond) signal()

  // wait waits for condition notification.
  // NOTE: Spurious wakeups are possible; always use in a loop:
  // mutex.lock()
  // for !condition {
  //     cond.wait()
  // }
  // mutex.unlock()
  pub fn (s Cond) wait()

  // count returns the current counter value.
  pub fn (s Latch) count() int

  // count_down decrements the counter and releases all waiters when it reaches
  // zero. Calls after zero are no-ops.
  pub fn (s Latch) count_down()

  // wait blocks until the counter reaches zero, then returns immediately.
  pub fn (s Latch) wait()

  // get returns the value, running the initializer once on the first call.
  // Concurrent callers block until the initialisation finishes.
  // The initializer must not call get on the same LazyLock: that would deadlock.
  pub fn (s LazyLock) get() T

  // do execute the function only setting times.
  pub fn (s ManyTimes) do(f fn ())

  // clear removes all entries.
  pub fn (s Map) clear()

  // delete removes key.
  pub fn (s Map) delete(key K)

  // has reports whether key is present.
  pub fn (s Map) has(key K) bool

  // keys returns a snapshot of all keys, in unspecified order.
  // Separate calls to keys and values may observe different concurrent changes.
  pub fn (s Map) keys() []K

  // len returns the number of entries.
  pub fn (s Map) len() int

  // load returns the value for key and whether it was present.
  // Missing pointer values are nil; other missing values use their type's default.
  pub fn (s Map) load(key K) (V, bool)

  // store sets the value for key.
  pub fn (s Map) store(key K, value V)

  // values returns a shallow snapshot of all values, in unspecified order.
  // Reference values still refer to their original objects.
  pub fn (s Map) values() []V

  // destroy frees the resources associated with the mutex instance.
  // Note: the mutex itself is not freed.
  pub fn (s Mutex) destroy()

  // init initialises the mutex. It should be called once before the mutex is used,
  // since it creates the associated resources needed for the mutex to work properly.
  pub fn (s Mutex) init()

  // lock locks the mutex instance (`lock` is a keyword).
  // If the mutex was already locked, it will block, till it is unlocked.
  pub fn (s Mutex) lock()

  // str returns a string representation of the Mutex pointer.
  pub fn (s Mutex) str() string

  // try_lock try to lock the mutex instance and return immediately.
  // If the mutex was already locked, it will return false.
  // NOTE: try_lock require Windows 7 or later. Before Windows 7, it will always return false.
  // NOTE: To enable try_lock , you should compile your project with `-d windows_7`, like `v . -d windows_7`
  // https://learn.microsoft.com/en-us/windows/win32/api/synchapi/nf-synchapi-tryacquiresrwlockexclusive
  pub fn (s Mutex) try_lock() bool

  // unlock unlocks the mutex instance. The mutex is released, and one of
  // the other threads, that were blocked, because they called lock can continue.
  pub fn (s Mutex) unlock()

  // do executes the function `f()` only once, regardless of how many goroutines
  // call it concurrently. When do returns, f() has completed.
  // Note: if f() calls do on the same Once, it will deadlock.
  pub fn (s Once) do(f fn ())

  // do_with_param executes the function `f(param)` only once, regardless of how
  // many goroutines call it concurrently. When do_with_param returns, f() has
  // completed.
  // Note: if f() calls do_with_param on the same Once, it will deadlock.
  pub fn (s Once) do_with_param(f fn (voidptr), param voidptr)

  // get returns the stored value, or `none` if the cell is not initialised yet.
  // If an initializer is running, get waits for it to finish.
  pub fn (s OnceLock) get() ?T

  // get_or_init returns the stored value, running `f` to initialise the cell on
  // the first call. Concurrent callers block until the initialisation finishes
  // and all observe the same value.
  // Note: the initializer runs under the cell's mutex. If `f` calls `get`,
  // `set`, or `get_or_init` on the same cell, it will deadlock.
  pub fn (s OnceLock) get_or_init(f fn () T) T

  // set stores `value` and returns `true`, unless the cell was already
  // initialised — in that case the stored value is kept and `false` is returned.
  pub fn (s OnceLock) set(value T) bool

  // park blocks the calling thread until another thread calls `unpark` with its
  // thread id. If `unpark` was already called for this thread, park returns
  // immediately (stored permit), so wakeups are never lost.
  pub fn (s Parker) park()

  // unpark wakes the thread currently parked with the given thread id. If no
  // thread is parked with that id yet, a permit is stored so its next `park`
  // returns immediately. Repeated unparks without a waiting thread retain one permit.
  pub fn (s Parker) unpark(tid u64)

  // arrive_and_deregister records one arrival and removes one party. If that
  // completes the phase, the phase advances and waiters are released. It
  // returns the phase in which the party arrived, even if it is not yet complete.
  pub fn (s Phaser) arrive_and_deregister() u64

  // arrive_and_wait records one arrival and blocks until every registered party
  // has arrived, advancing the phase. It returns the completed phase number.
  // With zero parties it returns the current phase immediately.
  pub fn (s Phaser) arrive_and_wait() u64

  // phase_number returns the current phase without arriving.
  pub fn (s Phaser) phase_number() u64

  // register adds one party to the current phase.
  pub fn (s Phaser) register()

  // destroy frees the resources associated with the rwmutex instance.
  // Note: the mutex itself is not freed.
  pub fn (s RwMutex) destroy()

  // init initialises the RwMutex instance. It should be called once before the rw mutex is used,
  // since it creates the associated resources needed for the mutex to work properly.
  pub fn (s RwMutex) init()

  // lock locks the given RwMutex instance for writing.
  // If the mutex was already locked, it will block, till it is unlocked,
  // then it will try to get the lock, and if it can, it will return, otherwise
  // it will continue waiting for the mutex to become unlocked.
  // Note: there may be several threads that are waiting for the same lock.
  // Note: RwMutex has separate read and write locks.
  pub fn (s RwMutex) lock()

  // rlock locks the given RwMutex instance for reading.
  // If the mutex was already locked, it will block, and will try to get the lock,
  // once the lock is released by another thread calling unlock.
  // Once it succeds, it returns.
  // Note: there may be several threads that are waiting for the same lock.
  // Note: RwMutex has separate read and write locks.
  pub fn (s RwMutex) rlock()

  // runlock unlocks the RwMutex instance, locked for reading.
  // Note: Windows SRWLocks have different function to unlocking.
  // To have a common portable API, there are two methods for
  // unlocking here as well, even though that they do the same
  // on !windows platforms.
  pub fn (s RwMutex) runlock()

  // str returns a string representation of the RwMutex pointer.
  pub fn (s RwMutex) str() string

  // try_rlock try to lock the given RwMutex instance for reading and return immediately.
  // If the mutex was already locked, it will return false.
  // NOTE: try_rlock require Windows 7 or later. Before Windows 7, it will always return false.
  // NOTE: To enable try_rlock , you should compile your project with `-d windows_7`, like `v . -d windows_7`
  // https://learn.microsoft.com/en-us/windows/win32/api/synchapi/nf-synchapi-tryacquiresrwlockshared
  pub fn (s RwMutex) try_rlock() bool

  // try_wlock try to lock the given RwMutex instance for writing and return immediately.
  // If the mutex was already locked, it will return false.
  // NOTE: try_wlock require Windows 7 or later. Before Windows 7, it will always return false.
  // NOTE: To enable try_wlock , you should compile your project with `-d windows_7`, like `v . -d windows_7`
  // https://learn.microsoft.com/en-us/windows/win32/api/synchapi/nf-synchapi-tryacquiresrwlockexclusive
  pub fn (s RwMutex) try_wlock() bool

  // unlock unlocks the RwMutex instance, locked for writing.
  // Note: Windows SRWLocks have different function to unlocking.
  // To have a common portable API, there are two methods for
  // unlocking here as well, even though that they do the same
  // on !windows platforms.
  pub fn (s RwMutex) unlock()

  // destroy frees the resources associated with the Semaphore instance.
  // Note: the semaphore instance itself is not freed.
  pub fn (s Semaphore) destroy()

  // init initialises the Semaphore instance with `n` as its initial counter value.
  // It should be called once before the semaphore is used, since it creates the associated
  // resources needed for the semaphore to work properly.
  pub fn (s Semaphore) init(n u32)

  // post increases/unlocks the counter of the semaphore by 1.
  // If the resulting counter value is > 0, and if there is another thread waiting
  // on the semaphore, the waiting thread will decrement the counter by 1
  // (locking the semaphore), and then will continue running. See also .wait() .
  pub fn (s Semaphore) post()

  // timed_wait is similar to .wait(), but it also accepts a timeout duration,
  // thus it can return false early, if the timeout passed before the semaphore was posted.
  pub fn (s Semaphore) timed_wait(timeout i64) bool

  // try_wait tries to decrease the semaphore count by 1, if it was positive.
  // If it succeeds in that, it returns true, otherwise it returns false.
  // Note: try_wait should return as fast as possible so error handling is only
  // done when debugging
  pub fn (s Semaphore) try_wait() bool

  // wait will just decrement the semaphore count, if it was positive.
  // It it was not positive, it will waits for the semaphore count to reach a positive number.
  // When that happens, it will decrease the semaphore count (lock the semaphore), and will return.
  // In effect, it allows you to block threads, until the semaphore, is posted by another thread.
  // See also .post() .
  pub fn (s Semaphore) wait()

  // destroy frees the resources associated with the spin lock instance.
  pub fn (s SpinLock) destroy()

  // lock acquires the spin lock. If the lock is currently held by another thread,
  // this function will spin (busy-wait) until the lock becomes available.
  pub fn (s SpinLock) lock()

  // try_lock try to lock the spin lock instance and return immediately.
  // If the spin lock was already locked, it will return false.
  pub fn (s SpinLock) try_lock() bool

  // unlock releases the spin lock, making it available to other threads.
  // IMPORTANT: Must only be called by the thread that currently holds the lock.
  pub fn (s SpinLock) unlock()

  // read_lock acquires shared read access, blocking while a writer is active.
  // Any number of readers may hold the lock at once.
  pub fn (s StampedLock) read_lock()

  // read_unlock releases one shared read hold.
  pub fn (s StampedLock) read_unlock()

  // try_optimistic_read returns a nonzero stamp, or zero while a writer is active.
  // It briefly acquires the internal mutex but does not wait for a writer to finish.
  // Optimistic access must use atomic data or other synchronization to avoid data races.
  pub fn (s StampedLock) try_optimistic_read() u64

  // validate reports whether no write happened since stamp was taken and no
  // write is in progress.
  pub fn (s StampedLock) validate(stamp u64) bool

  // write_lock acquires exclusive access, blocking while readers hold or
  // another writer is active.
  pub fn (s StampedLock) write_lock()

  // write_unlock releases exclusive access, invalidating outstanding optimistic
  // stamps, and wakes waiters.
  pub fn (s StampedLock) write_unlock()

  // destroy releases TLS resources (must be called manually).
  pub fn (s ThreadLocalStorage) destroy() !

  // get retrieves the current value from TLS storage.
  pub fn (s ThreadLocalStorage) get() !T

  // set updates the `value` in TLS storage.
  pub fn (s ThreadLocalStorage) set(value T) !

  // stop prevents the Timer from firing and reports whether it stopped an active timer.
  pub fn (s Timer) stop() bool

  // add increments (+ve delta) or decrements (-ve delta) task count by delta
  // and unblocks any wait() calls if task count becomes zero.
  // add panics if task count drops below zero.
  pub fn (s WaitGroup) add(delta int)

  // done is a convenience fn for add(-1).
  pub fn (s WaitGroup) done()

  // go starts `f` in a new thread, arranging to call wg.add(1) before that,
  // and wg.done() in the same thread. The function `f` should not panic.
  // Calls to wg.go() should happen before the call to wg.wait().
  pub fn (s WaitGroup) go(f fn ())

  // init initializes a WaitGroup.
  pub fn (s WaitGroup) init()

  // wait blocks until all tasks are done (task count becomes zero).
  pub fn (s WaitGroup) wait()

  // channel_select waits `timeout` on any of `channels[i]` until one of them can
  // push (`dir[i] == .push`) or pop (`dir[i] == .pop`) the object referenced by
  // `objrefs[i]`. `timeout = i64 max` means wait unlimited time.
  // `timeout <= 0` means return immediately if no transaction can be performed
  // without waiting. It returns the selected channel index, `-1` on timeout, and
  // `-2` when all channels are closed.
  pub fn channel_select(mut channels []&Channel, dir []Direction, mut objrefs []voidptr, timeout i64) int

  // new_barrier creates a Barrier that releases once `n` threads are waiting.
  // `n` must be positive.
  pub fn new_barrier(n int) &Barrier
  // New channel using the `sync` API. Import `sync` and call `sync.new_channel`.
  pub fn new_channel(n u32) &Channel

  // new_concurrent_map creates an empty ConcurrentMap.
  pub fn new_concurrent_map() &ConcurrentMap[K, V]

  // new_cond creates new condition variable associated with given mutex
  pub fn new_cond(m &Mutex) &Cond

  // new_latch creates a Latch with the given counter. A zero counter starts open.
  pub fn new_latch(n int) &Latch

  // new_lazy_lock creates a lazy value computed by `f` on first `get`.
  pub fn new_lazy_lock(f fn () T) &LazyLock[T]

  // new_many_times return a new ManyTimes struct.
  pub fn new_many_times(times u64) &ManyTimes

  // new_map creates an empty concurrent map.
  pub fn new_map() Map[K, V]

  // new_mutex creates and initialises a new mutex instance on the heap, then returns a pointer to it.
  pub fn new_mutex() &Mutex

  // new_once return a new Once struct.
  pub fn new_once() &Once

  // new_once_lock creates an empty (uninitialised) OnceLock.
  pub fn new_once_lock() &OnceLock[T]

  // new_parker creates an empty Parker.
  pub fn new_parker() &Parker

  // new_phaser creates a Phaser with no registered parties.
  pub fn new_phaser() &Phaser

  // new_rwmutex creates a new read/write mutex instance on the heap, and returns a pointer to it.
  pub fn new_rwmutex() &RwMutex

  // new_semaphore creates a new initialised Semaphore instance on the heap, and returns a pointer to it.
  // The initial counter value of the semaphore is 0.
  pub fn new_semaphore() &Semaphore

  // new_semaphore_init creates a new initialised Semaphore instance on the heap, and returns a pointer to it.
  // The `n` parameter can be used to set the initial counter value of the semaphore.
  pub fn new_semaphore_init(n u32) &Semaphore

  // new_spin_lock creates and returns a new SpinLock instance initialized to unlocked state.
  pub fn new_spin_lock() &SpinLock

  // new_stamped_lock creates an unlocked StampedLock.
  pub fn new_stamped_lock() &StampedLock

  // new_timer creates a Timer that sends the current time on its unbuffered channel after `duration`.
  pub fn new_timer(duration time.Duration) &Timer

  // new_tls creates new TLS storage initialized with the given `value`
  pub fn new_tls(value T) !ThreadLocalStorage[T]

  // new_waitgroup creates a new WaitGroup.
  pub fn new_waitgroup() &WaitGroup

  // thread_id returns a unique identifier for the caller thread.
  pub fn thread_id() u64

  // Barrier is a reusable rendezvous point for a fixed number of threads.
  // All `n` threads must call `wait` before any of them is released, and
  // exactly one of them (the "leader") observes a `true` return value per round.
  // Barrier is the V-idiomatic equivalent of Rust's `std::sync::Barrier`.
  pub struct Barrier {
  }
  // Represents c in `sync`. Inspect `tv_nsec` and `tv_sec` on an instance.
  pub struct C {
  pub:
    // Tv nsec of `C`.
    tv_nsec i64
    // Tv sec of `C`.
    tv_sec i64
  }
  // Represents channel in `sync`. Pass to `sync.channel_select()`.
  pub struct Channel {
  pub:

    // queue length in #objects
    cap u32
  }

  // ConcurrentMap is a thread-safe map with store/load/delete and Go-style
  // range iteration. It shards entries over 32 independently locked partitions,
  // so disjoint keys proceed in parallel; only same-shard keys serialize. It is
  // the V-idiomatic equivalent of Go's `sync.Map` / .NET's
  // `ConcurrentDictionary`. Key types follow the same constraints as builtin
  // `map[K]V`.
  pub struct ConcurrentMap {
  }
  // Represents cond in `sync`. Returned by `sync.new_cond()`.
  pub struct Cond {
  }

  // Latch is a one-shot countdown gate: threads calling `wait` block until the
  // counter reaches zero through `count_down` calls, then all current and future
  // waiters pass immediately. Unlike `Barrier` it never resets.
  // It is the V-idiomatic equivalent of C++'s `std::latch`.
  pub struct Latch {
  }

  // LazyLock is a value that is computed on first access and is safe to share
  // between threads. It is the V-idiomatic equivalent of Rust's
  // `std::sync::LazyLock`.
  pub struct LazyLock {
  }
  // Represents many times in `sync`. Returned by `sync.new_many_times()`.
  pub struct ManyTimes {
  pub:
    // Number of units tracked by `ManyTimes`. Use this count when iterating over the corresponding data. Used by `do()`.
    count u64

    // Defaults to `1` when omitted from the `ManyTimes` initializer.
    times u64
  }

  // Map protects a typed map with a single mutex. Share one Map by reference between
  // threads; do not copy it. The default value is an empty, initialized map.
  // The mutex protects map operations, not later mutations of objects stored as values.
  pub struct Map {
  }

  // [init_with=new_mutex] // TODO: implement support for this struct attribute, and disallow Mutex{} from outside the sync.new_mutex() function.
  pub struct Mutex {
  }
  // Represents once in `sync`. Returned by `sync.new_once()`.
  pub struct Once {
  pub:
    // Number of units tracked by `Once`. Use this count when iterating over the corresponding data. Used by `do()` and `do_with_param()`.
    count u64
  }

  // OnceLock is a cell that can be written to at most once and is safe to share
  // between threads. It is the V-idiomatic equivalent of Rust's
  // `std::sync::OnceLock`: `get_or_init` runs the initializer exactly once no
  // matter how many threads race on it. Returned reference and container values
  // can still alias the stored value; callers must synchronize later mutations.
  // A OnceLock must be created with
  // `new_once_lock`, since the internal mutex needs initialization.
  pub struct OnceLock {
  }

  // Parker is a caller-owned registry for parking and unparking threads by
  // thread id (see `thread_id`). It is the V-idiomatic equivalent of Rust's
  // `std::thread::{park, unpark}`: unlike free functions, it needs no globals,
  // so it cannot disturb other code in the module.
  //
  // A Parker is typically shared between a worker thread, which calls `park`,
  // and the thread that later wakes it with `unpark`.
  pub struct Parker {
  }

  // Phaser is a reusable barrier whose parties can join and leave at runtime.
  // Every arrival (waiting or deregistering) counts toward the current phase;
  // once all registered parties have arrived, the phase advances and every
  // waiter is released. It is the V-idiomatic equivalent of Java's
  // `java.util.concurrent.Phaser`.
  pub struct Phaser {
  }
  // Represents rw mutex in `sync`. Returned by `sync.new_rwmutex()`.
  pub struct RwMutex {
  }
  // Represents semaphore in `sync`. Returned by `sync.new_semaphore()` and `sync.new_semaphore_init()`.
  pub struct Semaphore {
  }

  // SpinLock is a mutual exclusion lock that busy-waits (spins) when locked.
  // When one thread holds the lock, any other thread attempting to acquire it
  // will loop repeatedly until the lock becomes available.
  pub struct SpinLock {
  }

  // StampedLock is a lock with optimistic reads: readers can take a stamp and
  // validate it afterwards without holding a read lock, falling back to a
  // regular read lock when validation fails. It is the V-idiomatic equivalent
  // of Java's `java.util.concurrent.locks.StampedLock`.
  pub struct StampedLock {
  }

  // Timer sends the current time on `c` after its duration elapses.
  pub struct Timer {
  pub:
    // C of `Timer`. Returned by `sync.new_timer()`.
    c chan time.Time
  }

  // WaitGroup
  // Do not copy an instance of WaitGroup, use a ref instead.
  //
  // usage: in main thread:
  // `wg := sync.new_waitgroup()`
  // `wg.add(nr_jobs)` before starting jobs with `go ...`
  // `wg.wait()` to wait for all jobs to have finished
  //
  // in each parallel job:
  // `wg.done()` when finished
  //
  // [init_with=new_waitgroup] // TODO: implement support for init_with struct attribute, and disallow WaitGroup{} from outside the sync.new_waitgroup() function.
  pub struct WaitGroup {
  }

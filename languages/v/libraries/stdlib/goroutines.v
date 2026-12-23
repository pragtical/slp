// Use `import goroutines` for goroutines support. The module provides `GStatus`, `PStatus`, `chan_cap` and `chan_close`.
module goroutines

  // GStatus represents goroutine states (matches Go's runtime2.go)
  pub enum GStatus

  // PStatus represents processor states
  pub enum PStatus
  // Acquire using the `goroutines` API. Use `SpinLock.acquire` with the spin lock state.
  pub fn (s SpinLock) acquire()
  // Release using the `goroutines` API. Use `SpinLock.release` with the spin lock state.
  pub fn (s SpinLock) release()
  // Dequeue using the `goroutines` API. Use `WaitQ.dequeue` with the wait q state.
  pub fn (s WaitQ) dequeue() &Sudog
  // Empty using the `goroutines` API. Use `WaitQ.empty` with the wait q state.
  pub fn (s WaitQ) empty() bool
  // Enqueue using the `goroutines` API. Use `WaitQ.enqueue` with the wait q state.
  pub fn (s WaitQ) enqueue(s &Sudog)

  // chan_cap returns the capacity of the channel buffer.
  pub fn chan_cap(c &Chan) int

  // chan_close closes the channel.
  // Translated from Go's closechan() in chan.go.
  pub fn chan_close(c &Chan)

  // chan_len returns the number of elements in the channel buffer.
  pub fn chan_len(c &Chan) int

  // chan_make creates a new channel.
  // If buf_size > 0, creates a buffered channel.
  // Translated from Go's makechan() in chan.go.
  pub fn chan_make(elem_size int, buf_size int) &Chan

  // chan_recv receives a value from the channel.
  // If block is true, blocks until a value is available.
  // Returns (received, ok). ok is false if channel is closed and empty.
  // Translated from Go's chanrecv() in chan.go.
  pub fn chan_recv(c &Chan, ep voidptr, block bool) (bool, bool)

  // chan_send sends a value on the channel.
  // If block is true, blocks until the send can proceed.
  // Returns true if the value was sent.
  // Translated from Go's chansend() in chan.go.
  pub fn chan_send(c &Chan, ep voidptr, block bool) bool

  // context_destroy deletes an inactive native fiber owned by ctx, if any.
  // The currently running fiber and converted thread fibers must not be destroyed.
  pub fn context_destroy(mut ctx Context)

  // context_init creates a new fiber that runs `entry_fn` with `arg`.
  // A reused dead goroutine has no fiber any more: goexit0 gave it to the scheduler,
  // which deleted it (see context_detach_dead).
  pub fn context_init(mut ctx Context, stack voidptr, stack_size int, entry_fn fn (voidptr), arg voidptr)

  // context_set switches to the given context without saving.
  pub fn context_set(to &Context)

  // context_switch saves the current context into `from` and switches to `to`.
  pub fn context_switch(mut from Context, to &Context)

  // convert_thread_to_fiber must be called once per OS thread before using fibers.
  // If other code already made the thread a fiber, it returns that fiber, with
  // `is_thread_fiber` false, since the thread is not ours to convert back.
  pub fn convert_thread_to_fiber() Context

  // current_closure_lifetime_slot returns the active lifetime slot on the current
  // coroutine, or nil when the caller is running on its OS thread's stack.
  pub fn current_closure_lifetime_slot() &voidptr

  // current_fiber returns the fiber the calling thread is currently executing on.
  pub fn current_fiber() voidptr

  // get_current_g returns the currently running G.
  pub fn get_current_g() &Goroutine

  // gopark puts the current goroutine into a waiting state.
  // The goroutine can be made runnable again by calling goready.
  // Callers must synchronize wakeups so goready runs only after the context is parked.
  // Channel operations provide this synchronization through their internal lock handoff.
  // reason describes why the goroutine is parking (for debugging).
  // Translated from Go's gopark() in proc.go.
  pub fn gopark(reason string)

  // goready puts a waiting goroutine back on a run queue.
  // The caller must synchronize with the goroutine's completed park operation.
  // Translated from Go's goready() in proc.go.
  pub fn goready(gp &Goroutine)

  // goroutine_create creates a new goroutine to run `f` with argument `arg`.
  // This is the equivalent of Go's `newproc` function.
  // Called by the compiler for `go expr()`.
  pub fn goroutine_create(f voidptr, arg voidptr, arg_size int)

  // gosched yields the processor, allowing other goroutines to run.
  // Translated from Go's Gosched() / goschedImpl() in proc.go.
  pub fn gosched()

  // in_local_coroutine reports whether the caller is running on a coroutine stack.
  pub fn in_local_coroutine() bool

  // num_goroutine returns the number of goroutines that currently exist.
  pub fn num_goroutine() int

  // schedule is the main scheduler entry point.
  // Finds a runnable goroutine and executes it. Never returns.
  // Translated from Go's schedule() in proc.go.
  pub fn schedule()

  // set_max_procs changes the number of active processors.
  // Returns the previous value. Translated from Go's GOMAXPROCS().
  pub fn set_max_procs(n int) int

  // shutdown gracefully shuts down the goroutine scheduler.
  pub fn shutdown()

  // sleep_local yields a local coroutine or runs ready coroutines from the main stack.
  // It returns false for other OS threads, where the caller should use time.sleep.
  pub fn sleep_local(duration time.Duration) bool

  // try_spawn_local queues a detached compiler callback on the main thread's scheduler.
  pub fn try_spawn_local(start fn (voidptr) voidptr, arg voidptr) bool

  // Chan is a goroutine-safe channel for communication between goroutines.
  // Translated from Go's hchan struct in chan.go.
  pub struct Chan {
  pub:

    // circular buffer for buffered channels
    buf voidptr

    // true if channel is closed
    closed bool

    // size of the circular buffer
    dataqsiz u32

    // size of each element
    elemsize u16

    // protects all fields (spinlock is ucontext-safe)
    mu SpinLock

    // total data in the queue
    qcount u32

    // list of recv waiters
    recvq WaitQ

    // receive index into circular buffer
    recvx u32

    // list of send waiters
    sendq WaitQ

    // send index into circular buffer
    sendx u32
  }

  // Context wraps ucontext_t for goroutine context switching.
  // C owns the storage: user contexts are heap-allocated and the worker's
  // scheduler context lives in the enclosing native stack frame.
  pub struct Context {
  pub:

    // true if this was created via ConvertThreadToFiber
    is_thread_fiber bool

    // fiber handle on Windows
    uctx voidptr
  }

  // Goroutine represents a goroutine - the fundamental unit of concurrent execution.
  // Translated from Go's `type g struct` in runtime2.go.
  pub struct Goroutine {
  pub:

    // saved CPU context for switching (ucontext_t or similar)
    context Context

    // argument to the function
    fn_arg voidptr

    // function to execute
    fn_ptr voidptr

    // unique goroutine id
    id u64

    // current Machine executing this Goroutine (nil if not running)
    m &Machine

    // goroutine id of creator
    parent_id u64

    // preemption signal
    preempt bool

    // linked list link for run queues
    sched_link &Goroutine

    // stack memory (allocated)
    stack voidptr

    // stack allocation size
    stack_size int

    // current state
    status GStatus

    // if status==waiting, why
    wait_reason string
  }

  // GoroutineList is a list of Goroutine's.
  pub struct GoroutineList {
  pub:
    // Number of units tracked by `GoroutineList`. Use this count when iterating over the corresponding data. GoroutineList is a list of Goroutine's.
    count i32
    // Head referenced by `GoroutineList`. Ensure the referenced value remains valid while this field is in use. Defaults to `unsafe { nil }`.
    head &Goroutine
  }

  // GoroutineQueue is a simple linked-list queue of Goroutine's (matches Go's gQueue).
  pub struct GoroutineQueue {
  pub:
    // Head referenced by `GoroutineQueue`. Ensure the referenced value remains valid while this field is in use. Defaults to `unsafe { nil }`.
    head &Goroutine
    // Size of `GoroutineQueue`. GoroutineQueue is a simple linked-list queue of Goroutine's (matches Go's gQueue).
    size i32
    // Tail referenced by `GoroutineQueue`. Ensure the referenced value remains valid while this field is in use. Defaults to `unsafe { nil }`.
    tail &Goroutine
  }

  // Machine represents a machine (OS thread) that executes goroutines.
  // Translated from Go's `type m struct` in runtime2.go.
  pub struct Machine {
  pub:

    // blocked on a note
    blocked bool

    // current running goroutine
    curg &Goroutine

    // dead_context is the native context of a goroutine that exited on this M (a fiber on
    // Windows). It is still running when goexit0 stores it, so execute() releases it after
    // switching back to g0.
    dead_context voidptr

    // goroutine with scheduling stack
    g0 &Goroutine
    // Identifier used to distinguish this `Machine` from other entries. Machine represents a machine (OS thread) that executes goroutines. Translated from Go's `type m struct` in runtime2.go.
    id i64

    // attached processor (nil if not executing Go code)
    p &Processor

    // for parking/unparking
    park sync.Semaphore

    // linked list for idle Machine list
    sched_link &Machine

    // looking for work
    spinning bool

    // set to 1 by the M thread once it is running (atomic)
    started u32

    // underlying OS thread handle
    thread thread
  }

  // Processor represents a processor - a resource required to execute goroutines.
  // Each Processor has a local run queue. Translated from Go's `type p struct` in runtime2.go.
  pub struct Processor {
  pub:

    // Free Goroutine list for reuse
    g_free GoroutineList

    // ID cache to avoid contention on the global counter
    goid_cache u64
    // Goid cache end of `Processor`. Processor represents a processor - a resource required to execute goroutines. Each Processor has a local run queue. Translated from Go's `type p struct` in runtime2.go.
    goid_cache_end u64
    // Identifier used to distinguish this `Processor` from other entries. Processor represents a processor - a resource required to execute goroutines. Each Processor has a local run queue. Translated from Go's `type p struct` in runtime2.go.
    id i32

    // linked list for idle Processor list
    link &Processor

    // back-link to associated Machine
    m &Machine

    // next Goroutine to run (fast path, like Go's runnext)
    runnext &Goroutine

    // circular buffer
    runq [local_queue_size]&Goroutine

    // Local run queue - lock-free SPMC ring buffer (matches Go's design)
    // consumer index (atomic)
    runq_head u32

    // producer index (atomic)
    runq_tail u32

    // incremented on every scheduler call
    sched_tick u32
    // Status of `Processor`. Defaults to `.idle`.
    status PStatus
  }

  // Sched is the global scheduler state.
  // Translated from Go's `type schedt struct` in runtime2.go.
  pub struct Sched {
  pub:

    // All Processor's (indexed by id)
    allp []&Processor
    // G free of `Sched`. Sched is the global scheduler state. Translated from Go's `type schedt struct` in runtime2.go.
    g_free GoroutineList
    // G free count of `Sched`. Sched is the global scheduler state. Translated from Go's `type schedt struct` in runtime2.go.
    g_free_count i32

    // Global Goroutine free list
    g_free_mu SpinLock

    // global goroutine ID generator (atomic)
    goid_gen u64

    // The main goroutine runs on the main OS thread, which has no scheduler context to
    // switch to. It blocks on main_park instead (see gopark and goready).
    main_g &Goroutine
    // Main park of `Sched`. Sched is the global scheduler state. Translated from Go's `type schedt struct` in runtime2.go.
    main_park sync.Semaphore

    // Defaults to `10000` when omitted from the `Sched` initializer.
    maxmcount i32

    // Idle Machine's waiting for work
    midle &Machine

    // Total Machine count
    mnext i64

    // protects idle lists, global queue (spinlock is ucontext-safe)
    mu SpinLock
    // Nmidle of `Sched`. Sched is the global scheduler state. Translated from Go's `type schedt struct` in runtime2.go.
    nmidle i32

    // number of spinning Machine's (atomic)
    nmspinning i32
    // Npidle of `Sched`. Sched is the global scheduler state. Translated from Go's `type schedt struct` in runtime2.go.
    npidle i32

    // Idle Processor's
    pidle &Processor

    // Global run queue
    runq GoroutineQueue

    // Shutdown
    stopped bool
  }

  // SpinLock - ucontext-safe lock (pthreads mutex breaks with swapcontext).
  pub struct SpinLock {
  }

  // Sudog represents a G in a wait list (e.g., channel wait queue).
  // Translated from Go's sudog struct in runtime2.go.
  pub struct Sudog {
  pub:

    // channel pointer
    c voidptr

    // data element (may point to stack)
    elem voidptr

    // the waiting goroutine
    g &Goroutine

    // next in wait list
    next &Sudog

    // prev in wait list
    prev &Sudog

    // true if woken by successful channel op
    success bool
  }

  // WaitQ is a wait queue of Sudogs (used by channels).
  // Translated from Go's waitq struct in runtime2.go.
  pub struct WaitQ {
  pub:
    // First referenced by `WaitQ`. Ensure the referenced value remains valid while this field is in use. Defaults to `unsafe { nil }`. Used by `enqueue()` and `dequeue()`.
    first &Sudog
    // Last referenced by `WaitQ`. Ensure the referenced value remains valid while this field is in use. Defaults to `unsafe { nil }`. Used by `enqueue()` and `dequeue()`.
    last &Sudog
  }

  // GoFn is the type for a goroutine function: takes a voidptr argument.
  pub type GoFn

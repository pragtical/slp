using Base.Threads

"""
Similar to foreach(f, channel), but iteration over channel and calls to f are split across ntasks tasks spawned by Threads.@spawn. This function will wait for all internally spawned tasks to complete before returning.
"""
foreach(f, channel::Channel; schedule::Threads.AbstractSchedule=Threads.FairSchedule(), ntasks=Threads.threadpoolsize())::Any

"""
Get the ID number of the current thread of execution, or the thread of task t. The master thread has ID 1.
"""
threadid([t::Task])::Int

"""
Get a lower bound on the number of threads (across all thread pools) available to the Julia process, with atomic-acquire semantics. The result will always be greater than or equal to threadid() as well as threadid(task) for any task you were able to observe before calling maxthreadid.
"""
maxthreadid()::Int

"""
Get the current number of threads within the specified thread pool. The threads in :interactive have id numbers 1:nthreads(:interactive), and the threads in :default have id numbers in nthreads(:interactive) .+ (1:nthreads(:default)).
"""
nthreads(:default | :interactive)::Int

"""
Returns the specified thread's threadpool; either :default, :interactive, or :foreign.
"""
threadpool(tid = threadid())::Symbol

"""
Returns the number of threadpools currently configured.
"""
nthreadpools()::Int

"""
Get the number of threads available to the default thread pool (or to the specified thread pool).
"""
threadpoolsize(pool::Symbol = :default)::Int

"""
Returns the number of GC threads currently configured. This includes both mark threads and concurrent sweep threads.
"""
ngcthreads()::Int

"""
Atomically compare-and-set x
"""
atomic_cas!(x::Atomic{T}, cmp::T, newval::T)::Any

"""
Atomically exchange the value in x
"""
atomic_xchg!(x::Atomic{T}, newval::T)::Any

"""
Atomically add val to x
"""
atomic_add!(x::Atomic{T}, val::T)::Any

"""
Atomically subtract val from x
"""
atomic_sub!(x::Atomic{T}, val::T)::Any

"""
Atomically bitwise-and x with val
"""
atomic_and!(x::Atomic{T}, val::T)::Any

"""
Atomically bitwise-nand (not-and) x with val
"""
atomic_nand!(x::Atomic{T}, val::T)::Any

"""
Atomically bitwise-or x with val
"""
atomic_or!(x::Atomic{T}, val::T)::Any

"""
Atomically bitwise-xor (exclusive-or) x with val
"""
atomic_xor!(x::Atomic{T}, val::T)::Any

"""
Atomically store the maximum of x and val in x
"""
atomic_max!(x::Atomic{T}, val::T)::Any

"""
Atomically store the minimum of x and val in x
"""
atomic_min!(x::Atomic{T}, val::T)::Any

"""
Insert a sequential-consistency memory fence
"""
atomic_fence()::Any

"""
Spinlocks are not padded, and so may suffer from false sharing. See also PaddedSpinLock.
"""
SpinLock()::Any

"""
PaddedSpinLocks are padded so that each is guaranteed to be on its own cache line, to avoid false sharing. See also SpinLock.
"""
PaddedSpinLock()::Any

"""
A thread-safe version of Base.Condition.
"""
Condition([lock])::Any

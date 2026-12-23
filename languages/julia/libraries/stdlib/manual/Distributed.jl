using Distributed

"""
Launches worker processes via the specified cluster manager.
"""
addprocs(manager::ClusterManager; kwargs...)::List of process identifiers

"""
Get the number of available processes.
"""
nprocs()::Any

"""
Get the number of available worker processes. This is one less than nprocs(). Equal to nprocs() if nprocs() == 1.
"""
nworkers()::Any

"""
Return a list of all process identifiers, including pid 1 (which is not included by workers()).
"""
procs()::Any

"""
Return a list of all process identifiers on the same physical node. Specifically all workers bound to the same ip-address as pid are returned.
"""
procs(pid::Integer)::Any

"""
Return a list of all worker process identifiers.
"""
workers()::Any

"""
Remove the specified workers. Note that only process 1 can add or remove workers.
"""
rmprocs(pids...; waitfor=typemax(Int))::Any

"""
Interrupt the current executing task on the specified workers. This is equivalent to pressing Ctrl-C on the local machine. If no arguments are given, all workers are interrupted.
"""
interrupt(pids::Integer...)::Any

"""
Get the id of the current process.
"""
myid()::Any

"""
Transform collection c by applying f to each element using available workers and tasks.
"""
pmap(f, [::AbstractWorkerPool], c...; distributed=true, batch_size=1, on_error=nothing, retry_delays=[], retry_check=nothing)::collection

"""
Exceptions on remote computations are captured and rethrown locally. A RemoteException wraps the pid of the worker and a captured exception. A CapturedException captures the remote exception and a serializable form of the call stack when the exception was raised.
"""
RemoteException(captured)::Any

"""
After a client Julia process has exited, further attempts to reference the dead child will throw this exception.
"""
ProcessExitedException(worker_id::Int)::Any

"""
A Future is a placeholder for a single computation of unknown termination status and time. For multiple potential computations, see RemoteChannel. See remoteref_id for identifying an AbstractRemoteRef.
"""
Future(w::Int, rrid::RRID, v::Union{Some, Nothing}=nothing)::Any

"""
Make a reference to a Channel{Any}(1) on process pid. The default pid is the current process.
"""
RemoteChannel(pid::Integer=myid())::Any

"""
Call a function f asynchronously on the given arguments on the specified process. Return a Future. Keyword arguments, if any, are passed through to f.
"""
remotecall(f, id::Integer, args...; kwargs...)::Future

"""
Perform a faster wait(remotecall(...)) in one message on the Worker specified by worker id id. Keyword arguments, if any, are passed through to f.
"""
remotecall_wait(f, id::Integer, args...; kwargs...)::Any

"""
Perform fetch(remotecall(...)) in one message. Keyword arguments, if any, are passed through to f. Any remote exceptions are captured in a RemoteException and thrown.
"""
remotecall_fetch(f, id::Integer, args...; kwargs...)::Any

"""
Execute an expression under module m on the processes specified in procs. Errors on any of the processes are collected into a CompositeException and thrown.
"""
remotecall_eval(m::Module, procs, expression)::Any

"""
Executes f on worker id asynchronously. Unlike remotecall, it does not store the result of computation, nor is there a way to wait for its completion.
"""
remote_do(f, id::Integer, args...; kwargs...)::nothing

"""
Create a WorkerPool from a vector or range of worker ids.
"""
WorkerPool(workers::Union{Vector{Int},AbstractRange{Int}})::Any

"""
An implementation of an AbstractWorkerPool. remote, remotecall_fetch, pmap (and other remote calls which execute functions remotely) benefit from caching the serialized/deserialized functions on the worker nodes, especially closures (which may capture large amounts of data).
"""
CachingPool(workers::Vector{Int})::Any

"""
AbstractWorkerPool containing idle workers - used by remote(f) and pmap (by default). Unless one is explicitly set via default_worker_pool!(pool), the default worker pool is initialized to a WorkerPool.
"""
default_worker_pool()::Any

"""
Clears global bindings in modules by initializing them to nothing. syms should be of type Symbol or a collection of Symbols . pids and mod identify the processes and the module in which global variables are to be reinitialized. Only those names found to be defined under mod are cleared.
"""
clear!(syms, pids=workers(); mod=Main)::Any

"""
Return an anonymous function that executes function f on an available worker (drawn from WorkerPool p if provided) using remotecall_fetch.
"""
remote([p::AbstractWorkerPool], f)::Function

"""
WorkerPool variant of remotecall(f, pid, ....). Wait for and take a free worker from pool and perform a remotecall on it.
"""
remotecall(f, pool::AbstractWorkerPool, args...; kwargs...)::Future

"""
WorkerPool variant of remotecall_wait(f, pid, ....). Wait for and take a free worker from pool and perform a remotecall_wait on it.
"""
remotecall_wait(f, pool::AbstractWorkerPool, args...; kwargs...)::Future

"""
WorkerPool variant of remotecall_fetch(f, pid, ....). Waits for and takes a free worker from pool and performs a remotecall_fetch on it.
"""
remotecall_fetch(f, pool::AbstractWorkerPool, args...; kwargs...)::result

"""
WorkerPool variant of remote_do(f, pid, ....). Wait for and take a free worker from pool and perform a remote_do on it.
"""
remote_do(f, pool::AbstractWorkerPool, args...; kwargs...)::nothing

"""
Futures and RemoteChannels are identified by fields:
"""
remoteref_id(r::AbstractRemoteRef)::RRID

"""
A low-level API which returns the backing AbstractChannel for an id returned by remoteref_id. The call is valid only on the node where the backing channel exists.
"""
channel_from_id(id)::c

"""
A low-level API which, given a IO connection or a Worker, returns the pid of the worker it is connected to. This is useful when writing custom serialize methods for a type, which optimizes the data written out depending on the receiving process id.
"""
worker_id_from_socket(s)::pid

"""
Return the cluster cookie.
"""
cluster_cookie()::cookie

"""
Set the passed cookie as the cluster cookie, then returns it.
"""
cluster_cookie(cookie)::cookie

"""
Implemented by cluster managers. For every Julia worker launched by this function, it should append a WorkerConfig entry to launched and notify launch_ntfy. The function MUST exit once all workers, requested by manager have been launched. params is a dictionary of all keyword arguments addprocs was called with.
"""
launch(manager::ClusterManager, params::Dict, launched::Array, launch_ntfy::Condition)::Any

"""
Implemented by cluster managers. It is called on the master process, during a worker's lifetime, with appropriate op values:
"""
manage(manager::ClusterManager, id::Integer, config::WorkerConfig. op::Symbol)::Any

"""
Called by cluster managers implementing custom transports. It initializes a newly launched process as a worker. Command line argument --worker[=<cookie>] has the effect of initializing a process as a worker using TCP/IP sockets for transport. cookie is a cluster_cookie.
"""
init_worker(cookie::AbstractString, manager::ClusterManager=DefaultClusterManager())::Any

"""
start_worker is an internal function which is the default entry point for worker processes connecting via TCP/IP. It sets up the process as a Julia cluster worker.
"""
start_worker([out::IO=stdout], cookie::AbstractString=readline(stdin); close_stdin::Bool=true, stderr_to_stdout::Bool=true)::Any

"""
Called by cluster managers using custom transports. It should be called when the custom transport implementation receives the first message from a remote worker. The custom transport must manage a logical connection to the remote worker and provide two IO objects, one for incoming messages and the other for messages addressed to the remote worker. If incoming is true, the remote peer initiated the connection. Whichever of the pair initiates the connection sends the cluster cookie and its Julia version number to perform the authentication handshake.
"""
process_messages(r_stream::IO, w_stream::IO, incoming::Bool=true)::Any

"""
Implemented by cluster managers. The default keyword parameters passed when calling addprocs(mgr). The minimal set of options is available by calling default_addprocs_params()
"""
default_addprocs_params(mgr::ClusterManager)::Dict{Symbol, Any}

"""
Get the vector of processes mapping the shared array.
"""
procs(S::SharedArray)::Any

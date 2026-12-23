"""
Resource usage information.
"""

RLIMIT_AS: int
"""
The maximum area (in bytes) of address space which may be taken by the process.
"""

RLIMIT_CORE: int
"""
The maximum size (in bytes) of a core file that the current process can create. This may result in the creation of a partial core file if a larger core would be required to contain the entire process image.
"""

RLIMIT_CPU: int
"""
The maximum amount of processor time (in seconds) that a process can use. If this limit is exceeded, a `signal.SIGXCPU` signal is sent to the process. (See the `signal` module documentation for information about how to catch this signal and do something useful, e.g. flush open files to disk.)
"""

RLIMIT_DATA: int
"""
The maximum size (in bytes) of the process's heap.
"""

RLIMIT_FSIZE: int
"""
The maximum size of a file which the process may create.
"""

RLIMIT_MEMLOCK: int
"""
The maximum address space which may be locked in memory.
"""

RLIMIT_NOFILE: int
"""
The maximum number of open file descriptors for the current process.
"""

RLIMIT_NPROC: int
"""
The maximum number of processes the current process may create.
"""

RLIMIT_RSS: int
"""
The maximum resident set size that should be made available to the process.
"""

RLIMIT_STACK: int
"""
The maximum size (in bytes) of the call stack for the current process.  This only affects the stack of the main thread in a multi-threaded process.
"""

RLIM_INFINITY: int
"""
Constant used to represent the limit for an unlimited resource.
"""

RLIM_SAVED_CUR: int
"""
Reference `resource.RLIM_SAVED_CUR` by name instead of assuming a particular numeric value. Check availability with `hasattr(resource, 'RLIM_SAVED_CUR')` on other platforms.
"""

RLIM_SAVED_MAX: int
"""
Reference `resource.RLIM_SAVED_MAX` by name instead of assuming a particular numeric value. Check availability with `hasattr(resource, 'RLIM_SAVED_MAX')` on other platforms.
"""

RUSAGE_CHILDREN: int
"""
Pass to `getrusage` to request resources consumed by child processes of the calling process which have been terminated and waited for.
"""

RUSAGE_SELF: int
"""
Pass to `getrusage` to request resources consumed by the calling process, which is the sum of resources used by all threads in the process.
"""

RLIMIT_MSGQUEUE: int
"""
The number of bytes that can be allocated for POSIX message queues.
"""

RLIMIT_NICE: int
"""
The ceiling for the process's nice level (calculated as 20 - rlim_cur).
"""

RLIMIT_OFILE: int
"""
The BSD name for `RLIMIT_NOFILE`.
"""

RLIMIT_RTPRIO: int
"""
The ceiling of the real-time priority.
"""

RLIMIT_RTTIME: int
"""
The time limit (in microseconds) on CPU time that a process can spend under real-time scheduling without making a blocking syscall.
"""

RLIMIT_SIGPENDING: int
"""
The number of signals which the process may queue.
"""

RUSAGE_THREAD: int
"""
Pass to `getrusage` to request resources consumed by the current thread.  May not be available on all systems.
"""

RLIMIT_NTHR: int
"""
Reference `resource.RLIMIT_NTHR` by name instead of assuming a particular numeric value. Check availability with `hasattr(resource, 'RLIMIT_NTHR')` on other platforms.
"""

RLIMIT_PIPEBUF: int
"""
Reference `resource.RLIMIT_PIPEBUF` by name instead of assuming a particular numeric value. Check availability with `hasattr(resource, 'RLIMIT_PIPEBUF')` on other platforms.
"""

RLIMIT_THREADS: int
"""
Reference `resource.RLIMIT_THREADS` by name instead of assuming a particular numeric value. Check availability with `hasattr(resource, 'RLIMIT_THREADS')` on other platforms.
"""

RLIMIT_UMTXP: int
"""
Reference `resource.RLIMIT_UMTXP` by name instead of assuming a particular numeric value. Check availability with `hasattr(resource, 'RLIMIT_UMTXP')` on other platforms.
"""

class struct_rusage:
  """
  Represents struct rusage in `resource`. Returned by `resource.getrusage()`.
  """

  ru_utime: float
  """
  CPU time spent executing user code, in seconds. Kernel time is accounted for separately.
  """

  ru_stime: float
  """
  System time used.
  """

  ru_maxrss: int
  """
  Max. resident set size.
  """

  ru_ixrss: int
  """
  Shared memory size.
  """

  ru_idrss: int
  """
  Unshared data size.
  """

  ru_isrss: int
  """
  Unshared stack size.
  """

  ru_minflt: int
  """
  Page faults not requiring I/O.
  """

  ru_majflt: int
  """
  Page faults requiring I/O.
  """

  ru_nswap: int
  """
  Number of swap outs.
  """

  ru_inblock: int
  """
  Block input operations.
  """

  ru_oublock: int
  """
  Block output operations.
  """

  ru_msgsnd: int
  """
  IPC messages sent.
  """

  ru_msgrcv: int
  """
  IPC messages received.
  """

  ru_nsignals: int
  """
  Signals received.
  """

  ru_nvcsw: int
  """
  Voluntary context switches.
  """

  ru_nivcsw: int
  """
  Involuntary context switches.
  """

def getpagesize() -> int:
  """
  Returns the number of bytes in a system page. (This need not be the same as the hardware page size.)
  """
  ...

def getrlimit(resource: int, /) -> tuple[int, int]:
  """
  Returns a tuple `(soft, hard)` with the current soft and hard limits of *resource*. Raises `ValueError` if an invalid resource is specified, or
  """
  ...

def getrusage(who: int, /) -> struct_rusage:
  """
  This function returns an object that describes the resources consumed by either the current process or its children, as specified by the *who* parameter. The *who* parameter should be specified using one of the `!RUSAGE_\\*` constants described below.
  """
  ...

def setrlimit(resource: int, limits: tuple[int, int], /) -> None:
  """
  Sets new limits of consumption of *resource*. The *limits* argument must be a tuple `(soft, hard)` of two integers describing the new limits. A value of
  """
  ...

def prlimit(pid: int, resource: int, limits: tuple[int, int] | None=None, /) -> tuple[int, int]:
  """
  Combines `setrlimit` and `getrlimit` in one function and supports to get and set the resources limits of an arbitrary process. If *pid* is 0, then the call applies to the current process. *resource* and *limits* have the same meaning as in `setrlimit`, except that *limits* is optional.
  """
  ...

def prlimit(pid: int, resource: int, limits: tuple[int, int]=..., /) -> tuple[int, int]:
  """
  Combines `setrlimit` and `getrlimit` in one function and supports to get and set the resources limits of an arbitrary process. If *pid* is 0, then the call applies to the current process. *resource* and *limits* have the same meaning as in `setrlimit`, except that *limits* is optional.
  """
  ...

error: OSError
"""
Declared as `error = OSError`.
"""

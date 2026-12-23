"""
Set handlers for asynchronous events.
"""

NSIG: int
"""
One more than the number of the highest signal number. Use `valid_signals` to get valid signal numbers.
"""

class Signals(IntEnum):
  """
  An enumeration.
  """

  SIGFPE: int
  """
  Declared as `SIGFPE = 8`. Use the symbolic name because values can differ between platforms or releases.
  """

  SIGILL: int
  """
  Declared as `SIGILL = 4`. Use the symbolic name because values can differ between platforms or releases.
  """

  SIGINT: int
  """
  Declared as `SIGINT = 2`. Use the symbolic name because values can differ between platforms or releases.
  """

  SIGSEGV: int
  """
  Declared as `SIGSEGV = 11`. Use the symbolic name because values can differ between platforms or releases.
  """

  SIGTERM: int
  """
  Declared as `SIGTERM = 15`. Use the symbolic name because values can differ between platforms or releases.
  """

  SIGABRT: int
  """
  Declared as `SIGABRT = 22`. Use the symbolic name because values can differ between platforms or releases.
  """

  SIGBREAK: int
  """
  Declared as `SIGBREAK = 21`. Use the symbolic name because values can differ between platforms or releases.
  """

  CTRL_C_EVENT: int
  """
  Declared as `CTRL_C_EVENT = 0`. Use the symbolic name because values can differ between platforms or releases.
  """

  CTRL_BREAK_EVENT: int
  """
  Declared as `CTRL_BREAK_EVENT = 1`. Use the symbolic name because values can differ between platforms or releases.
  """

  SIGABRT: int
  """
  Declared as `SIGABRT = 6`. Use the symbolic name because values can differ between platforms or releases.
  """

  SIGALRM: int
  """
  Declared as `SIGALRM = 14`. Use the symbolic name because values can differ between platforms or releases.
  """

  SIGBUS: int
  """
  Declared as `SIGBUS = 7`. Use the symbolic name because values can differ between platforms or releases.
  """

  SIGCHLD: int
  """
  Declared as `SIGCHLD = 17`. Use the symbolic name because values can differ between platforms or releases.
  """

  SIGCONT: int
  """
  Declared as `SIGCONT = 18`. Use the symbolic name because values can differ between platforms or releases.
  """

  SIGHUP: int
  """
  Declared as `SIGHUP = 1`. Use the symbolic name because values can differ between platforms or releases.
  """

  SIGIO: int
  """
  Declared as `SIGIO = 29`. Use the symbolic name because values can differ between platforms or releases.
  """

  SIGIOT: int
  """
  Declared as `SIGIOT = 6`. Use the symbolic name because values can differ between platforms or releases.
  """

  SIGKILL: int
  """
  Declared as `SIGKILL = 9`. Use the symbolic name because values can differ between platforms or releases.
  """

  SIGPIPE: int
  """
  Declared as `SIGPIPE = 13`. Use the symbolic name because values can differ between platforms or releases.
  """

  SIGPROF: int
  """
  Declared as `SIGPROF = 27`. Use the symbolic name because values can differ between platforms or releases.
  """

  SIGQUIT: int
  """
  Declared as `SIGQUIT = 3`. Use the symbolic name because values can differ between platforms or releases.
  """

  SIGSTOP: int
  """
  Declared as `SIGSTOP = 19`. Use the symbolic name because values can differ between platforms or releases.
  """

  SIGSYS: int
  """
  Declared as `SIGSYS = 31`. Use the symbolic name because values can differ between platforms or releases.
  """

  SIGTRAP: int
  """
  Declared as `SIGTRAP = 5`. Use the symbolic name because values can differ between platforms or releases.
  """

  SIGTSTP: int
  """
  Declared as `SIGTSTP = 20`. Use the symbolic name because values can differ between platforms or releases.
  """

  SIGTTIN: int
  """
  Declared as `SIGTTIN = 21`. Use the symbolic name because values can differ between platforms or releases.
  """

  SIGTTOU: int
  """
  Declared as `SIGTTOU = 22`. Use the symbolic name because values can differ between platforms or releases.
  """

  SIGURG: int
  """
  Declared as `SIGURG = 23`. Use the symbolic name because values can differ between platforms or releases.
  """

  SIGUSR1: int
  """
  Declared as `SIGUSR1 = 10`. Use the symbolic name because values can differ between platforms or releases.
  """

  SIGUSR2: int
  """
  Declared as `SIGUSR2 = 12`. Use the symbolic name because values can differ between platforms or releases.
  """

  SIGVTALRM: int
  """
  Declared as `SIGVTALRM = 26`. Use the symbolic name because values can differ between platforms or releases.
  """

  SIGWINCH: int
  """
  Declared as `SIGWINCH = 28`. Use the symbolic name because values can differ between platforms or releases.
  """

  SIGXCPU: int
  """
  Declared as `SIGXCPU = 24`. Use the symbolic name because values can differ between platforms or releases.
  """

  SIGXFSZ: int
  """
  Declared as `SIGXFSZ = 25`. Use the symbolic name because values can differ between platforms or releases.
  """

  SIGEMT: int
  """
  Declared as `SIGEMT = 7`. Use the symbolic name because values can differ between platforms or releases.
  """

  SIGINFO: int
  """
  Declared as `SIGINFO = 29`. Use the symbolic name because values can differ between platforms or releases.
  """

  SIGCLD: int
  """
  Declared as `SIGCLD = 17`. Use the symbolic name because values can differ between platforms or releases.
  """

  SIGPOLL: int
  """
  Declared as `SIGPOLL = 29`. Use the symbolic name because values can differ between platforms or releases.
  """

  SIGPWR: int
  """
  Declared as `SIGPWR = 30`. Use the symbolic name because values can differ between platforms or releases.
  """

  SIGRTMAX: int
  """
  Declared as `SIGRTMAX = 64`. Use the symbolic name because values can differ between platforms or releases.
  """

  SIGRTMIN: int
  """
  Declared as `SIGRTMIN = 34`. Use the symbolic name because values can differ between platforms or releases.
  """

  SIGSTKFLT: int
  """
  Declared as `SIGSTKFLT = 16`. Use the symbolic name because values can differ between platforms or releases.
  """

class Handlers(IntEnum):
  """
  An enumeration.
  """

  SIG_DFL: int
  """
  Declared as `SIG_DFL = 0`. Use the symbolic name because values can differ between platforms or releases.
  """

  SIG_IGN: int
  """
  Declared as `SIG_IGN = 1`. Use the symbolic name because values can differ between platforms or releases.
  """

SIG_DFL: Handlers.SIG_DFL
"""
Declared as `SIG_DFL = Handlers.SIG_DFL`. Use the symbolic name because values can differ between platforms or releases.
"""

SIG_IGN: Handlers.SIG_IGN
"""
Declared as `SIG_IGN = Handlers.SIG_IGN`. Use the symbolic name because values can differ between platforms or releases.
"""

def default_int_handler(signalnum: int, frame: FrameType | None, /) -> Never:
  """
  The default handler for SIGINT installed by Python.
  """
  ...

def getsignal(signalnum: _SIGNUM) -> _HANDLER:
  """
  Return the current action for the given signal.
  """
  ...

def signal(signalnum: _SIGNUM, handler: _HANDLER) -> _HANDLER:
  """
  Set the action for the given signal.
  """
  ...

SIGABRT: Signals.SIGABRT
"""
Declared as `SIGABRT = Signals.SIGABRT`. Use the symbolic name because values can differ between platforms or releases.
"""

SIGFPE: Signals.SIGFPE
"""
Declared as `SIGFPE = Signals.SIGFPE`. Use the symbolic name because values can differ between platforms or releases.
"""

SIGILL: Signals.SIGILL
"""
Declared as `SIGILL = Signals.SIGILL`. Use the symbolic name because values can differ between platforms or releases.
"""

SIGINT: Signals.SIGINT
"""
Declared as `SIGINT = Signals.SIGINT`. Use the symbolic name because values can differ between platforms or releases.
"""

SIGSEGV: Signals.SIGSEGV
"""
Declared as `SIGSEGV = Signals.SIGSEGV`. Use the symbolic name because values can differ between platforms or releases.
"""

SIGTERM: Signals.SIGTERM
"""
Declared as `SIGTERM = Signals.SIGTERM`. Use the symbolic name because values can differ between platforms or releases.
"""

SIGBREAK: Signals.SIGBREAK
"""
Declared as `SIGBREAK = Signals.SIGBREAK`. Use the symbolic name because values can differ between platforms or releases.
"""

CTRL_C_EVENT: Signals.CTRL_C_EVENT
"""
Declared as `CTRL_C_EVENT = Signals.CTRL_C_EVENT`. Use the symbolic name because values can differ between platforms or releases.
"""

CTRL_BREAK_EVENT: Signals.CTRL_BREAK_EVENT
"""
Declared as `CTRL_BREAK_EVENT = Signals.CTRL_BREAK_EVENT`. Use the symbolic name because values can differ between platforms or releases.
"""

SIGINFO: Signals.SIGINFO
"""
Declared as `SIGINFO = Signals.SIGINFO`. Use the symbolic name because values can differ between platforms or releases.
"""

SIGEMT: Signals.SIGEMT
"""
Declared as `SIGEMT = Signals.SIGEMT`. Use the symbolic name because values can differ between platforms or releases.
"""

SIGALRM: Signals.SIGALRM
"""
Declared as `SIGALRM = Signals.SIGALRM`. Use the symbolic name because values can differ between platforms or releases.
"""

SIGBUS: Signals.SIGBUS
"""
Declared as `SIGBUS = Signals.SIGBUS`. Use the symbolic name because values can differ between platforms or releases.
"""

SIGCHLD: Signals.SIGCHLD
"""
Declared as `SIGCHLD = Signals.SIGCHLD`. Use the symbolic name because values can differ between platforms or releases.
"""

SIGCONT: Signals.SIGCONT
"""
Declared as `SIGCONT = Signals.SIGCONT`. Use the symbolic name because values can differ between platforms or releases.
"""

SIGHUP: Signals.SIGHUP
"""
Declared as `SIGHUP = Signals.SIGHUP`. Use the symbolic name because values can differ between platforms or releases.
"""

SIGIO: Signals.SIGIO
"""
Declared as `SIGIO = Signals.SIGIO`. Use the symbolic name because values can differ between platforms or releases.
"""

SIGIOT: Signals.SIGABRT
"""
Declared as `SIGIOT = Signals.SIGABRT`. Use the symbolic name because values can differ between platforms or releases.
"""

SIGKILL: Signals.SIGKILL
"""
Declared as `SIGKILL = Signals.SIGKILL`. Use the symbolic name because values can differ between platforms or releases.
"""

SIGPIPE: Signals.SIGPIPE
"""
Declared as `SIGPIPE = Signals.SIGPIPE`. Use the symbolic name because values can differ between platforms or releases.
"""

SIGPROF: Signals.SIGPROF
"""
Declared as `SIGPROF = Signals.SIGPROF`. Use the symbolic name because values can differ between platforms or releases.
"""

SIGQUIT: Signals.SIGQUIT
"""
Declared as `SIGQUIT = Signals.SIGQUIT`. Use the symbolic name because values can differ between platforms or releases.
"""

SIGSTOP: Signals.SIGSTOP
"""
Declared as `SIGSTOP = Signals.SIGSTOP`. Use the symbolic name because values can differ between platforms or releases.
"""

SIGSYS: Signals.SIGSYS
"""
Declared as `SIGSYS = Signals.SIGSYS`. Use the symbolic name because values can differ between platforms or releases.
"""

SIGTRAP: Signals.SIGTRAP
"""
Declared as `SIGTRAP = Signals.SIGTRAP`. Use the symbolic name because values can differ between platforms or releases.
"""

SIGTSTP: Signals.SIGTSTP
"""
Declared as `SIGTSTP = Signals.SIGTSTP`. Use the symbolic name because values can differ between platforms or releases.
"""

SIGTTIN: Signals.SIGTTIN
"""
Declared as `SIGTTIN = Signals.SIGTTIN`. Use the symbolic name because values can differ between platforms or releases.
"""

SIGTTOU: Signals.SIGTTOU
"""
Declared as `SIGTTOU = Signals.SIGTTOU`. Use the symbolic name because values can differ between platforms or releases.
"""

SIGURG: Signals.SIGURG
"""
Declared as `SIGURG = Signals.SIGURG`. Use the symbolic name because values can differ between platforms or releases.
"""

SIGUSR1: Signals.SIGUSR1
"""
Declared as `SIGUSR1 = Signals.SIGUSR1`. Use the symbolic name because values can differ between platforms or releases.
"""

SIGUSR2: Signals.SIGUSR2
"""
Declared as `SIGUSR2 = Signals.SIGUSR2`. Use the symbolic name because values can differ between platforms or releases.
"""

SIGVTALRM: Signals.SIGVTALRM
"""
Declared as `SIGVTALRM = Signals.SIGVTALRM`. Use the symbolic name because values can differ between platforms or releases.
"""

SIGWINCH: Signals.SIGWINCH
"""
Declared as `SIGWINCH = Signals.SIGWINCH`. Use the symbolic name because values can differ between platforms or releases.
"""

SIGXCPU: Signals.SIGXCPU
"""
Declared as `SIGXCPU = Signals.SIGXCPU`. Use the symbolic name because values can differ between platforms or releases.
"""

SIGXFSZ: Signals.SIGXFSZ
"""
Declared as `SIGXFSZ = Signals.SIGXFSZ`. Use the symbolic name because values can differ between platforms or releases.
"""

class ItimerError(OSError):
  """
  Base class for I/O related errors.
  """

ITIMER_PROF: int
"""
Decrements interval timer both when the process executes and when the system is executing on behalf of the process. Coupled with ITIMER_VIRTUAL, this timer is usually used to profile the time spent by the application in user and kernel space. SIGPROF is delivered upon expiration.
"""

ITIMER_REAL: int
"""
Decrements interval timer in real time, and delivers `SIGALRM` upon expiration.
"""

ITIMER_VIRTUAL: int
"""
Decrements interval timer only when the process is executing, and delivers SIGVTALRM upon expiration.
"""

class Sigmasks(IntEnum):
  """
  An enumeration.
  """

  SIG_BLOCK: int
  """
  Declared as `SIG_BLOCK = 0`. Use the symbolic name because values can differ between platforms or releases.
  """

  SIG_UNBLOCK: int
  """
  Declared as `SIG_UNBLOCK = 1`. Use the symbolic name because values can differ between platforms or releases.
  """

  SIG_SETMASK: int
  """
  Declared as `SIG_SETMASK = 2`. Use the symbolic name because values can differ between platforms or releases.
  """

SIG_BLOCK: Sigmasks.SIG_BLOCK
"""
Declared as `SIG_BLOCK = Sigmasks.SIG_BLOCK`. Use the symbolic name because values can differ between platforms or releases.
"""

SIG_UNBLOCK: Sigmasks.SIG_UNBLOCK
"""
Declared as `SIG_UNBLOCK = Sigmasks.SIG_UNBLOCK`. Use the symbolic name because values can differ between platforms or releases.
"""

SIG_SETMASK: Sigmasks.SIG_SETMASK
"""
Declared as `SIG_SETMASK = Sigmasks.SIG_SETMASK`. Use the symbolic name because values can differ between platforms or releases.
"""

def alarm(seconds: int, /) -> int:
  """
  Arrange for SIGALRM to arrive after the given number of seconds.
  """
  ...

def getitimer(which: int, /) -> tuple[float, float]:
  """
  Returns current value of given itimer.
  """
  ...

def pause() -> None:
  """
  Wait until a signal arrives.
  """
  ...

def pthread_kill(thread_id: int, signalnum: int, /) -> None:
  """
  Send a signal to a thread.
  """
  ...

def pthread_sigmask(how: int, mask: Iterable[int]) -> set[_SIGNUM]:
  """
  Fetch and/or change the signal mask of the calling thread.
  """
  ...

def setitimer(which: int, seconds: float, interval: float=0.0, /) -> tuple[float, float]:
  """
  Sets given itimer (one of ITIMER_REAL, ITIMER_VIRTUAL or ITIMER_PROF).
  """
  ...

def siginterrupt(signalnum: int, flag: bool, /) -> None:
  """
  Change system call restart behaviour.
  """
  ...

def sigpending() -> Any:
  """
  Examine pending signals.
  """
  ...

def sigwait(sigset: Iterable[int]) -> _SIGNUM:
  """
  Wait for a signal.
  """
  ...

SIGCLD: Signals.SIGCHLD
"""
Declared as `SIGCLD = Signals.SIGCHLD`. Use the symbolic name because values can differ between platforms or releases.
"""

SIGPOLL: Signals.SIGIO
"""
Declared as `SIGPOLL = Signals.SIGIO`. Use the symbolic name because values can differ between platforms or releases.
"""

SIGPWR: Signals.SIGPWR
"""
Declared as `SIGPWR = Signals.SIGPWR`. Use the symbolic name because values can differ between platforms or releases.
"""

SIGRTMAX: Signals.SIGRTMAX
"""
Declared as `SIGRTMAX = Signals.SIGRTMAX`. Use the symbolic name because values can differ between platforms or releases.
"""

SIGRTMIN: Signals.SIGRTMIN
"""
Declared as `SIGRTMIN = Signals.SIGRTMIN`. Use the symbolic name because values can differ between platforms or releases.
"""

SIGSTKFLT: Signals.SIGSTKFLT
"""
Declared as `SIGSTKFLT = Signals.SIGSTKFLT`. Use the symbolic name because values can differ between platforms or releases.
"""

class struct_siginfo:
  """
  struct_siginfo: Result from sigwaitinfo or sigtimedwait.
  """

  si_signo: int
  """
  Si signo exposed by `struct_siginfo`. Read it from the instance as `obj.si_signo`.
  """

  si_code: int
  """
  Si code exposed by `struct_siginfo`. Read it from the instance as `obj.si_code`.
  """

  si_errno: int
  """
  Si errno exposed by `struct_siginfo`. Read it from the instance as `obj.si_errno`.
  """

  si_pid: int
  """
  Si PID exposed by `struct_siginfo`. Read it from the instance as `obj.si_pid`.
  """

  si_uid: int
  """
  Si uid exposed by `struct_siginfo`. Read it from the instance as `obj.si_uid`.
  """

  si_status: int
  """
  Si status exposed by `struct_siginfo`. Read it from the instance as `obj.si_status`.
  """

  si_band: int
  """
  Si band exposed by `struct_siginfo`. Read it from the instance as `obj.si_band`.
  """

def sigtimedwait(sigset: Iterable[int], timeout: float, /) -> struct_siginfo | None:
  """
  Like sigwaitinfo(), but with a timeout.
  """
  ...

def sigwaitinfo(sigset: Iterable[int], /) -> struct_siginfo:
  """
  Wait synchronously until one of the signals in *sigset* is delivered.
  """
  ...

def strsignal(signalnum: _SIGNUM, /) -> str | None:
  """
  Return the system description of the given signal.
  """
  ...

def valid_signals() -> set[Signals]:
  """
  Return a set of valid signal numbers on this platform.
  """
  ...

def raise_signal(signalnum: _SIGNUM, /) -> None:
  """
  Send a signal to the executing process.
  """
  ...

def set_wakeup_fd(fd: int, /, *, warn_on_full_buffer: bool=True) -> int:
  """
  Sets the fd to be written to (with the signal number) when a signal comes in.
  """
  ...

def pidfd_send_signal(pidfd: int, sig: int, siginfo: None=None, flags: int=0, /) -> None:
  """
  Send a signal to a process referred to by a pid file descriptor.
  """
  ...

<?php
// Declaration stubs generated with tools/update_php.php. Do not include.
// Adapted from the PHP Manual, PHP Documentation Group (CC BY 3.0). See LICENSE.

namespace {
/**
 * Signal information code for misaligned address. Compare against the `code` entry
 * of the handler’s signal information.
 * @var int
 */
const BUS_ADRALN = UNKNOWN;

/**
 * Signal information code for nonexistent address. Compare against the `code` entry
 * of the handler’s signal information.
 * @var int
 */
const BUS_ADRERR = UNKNOWN;

/**
 * Signal information code for object-specific hardware error. Compare against the
 * `code` entry of the handler’s signal information.
 * @var int
 */
const BUS_OBJERR = UNKNOWN;

/**
 * Signal information code for child resumed. Compare against the `code` entry of the
 * handler’s signal information.
 * @var int
 */
const CLD_CONTINUED = UNKNOWN;

/**
 * Signal information code for child produced a core dump. Compare against the `code`
 * entry of the handler’s signal information.
 * @var int
 */
const CLD_DUMPED = UNKNOWN;

/**
 * Signal information code for child exited normally. Compare against the `code`
 * entry of the handler’s signal information.
 * @var int
 */
const CLD_EXITED = UNKNOWN;

/**
 * Signal information code for child killed by a signal. Compare against the `code`
 * entry of the handler’s signal information.
 * @var int
 */
const CLD_KILLED = UNKNOWN;

/**
 * Signal information code for child stopped. Compare against the `code` entry of the
 * handler’s signal information.
 * @var int
 */
const CLD_STOPPED = UNKNOWN;

/**
 * Signal information code for traced child trapped. Compare against the `code` entry
 * of the handler’s signal information.
 * @var int
 */
const CLD_TRAPPED = UNKNOWN;

/**
 * Available as of PHP 7.4.0
 * @var int
 */
const CLONE_NEWCGROUP = UNKNOWN;

/**
 * Available as of PHP 7.4.0
 * @var int
 */
const CLONE_NEWIPC = UNKNOWN;

/**
 * Available as of PHP 7.4.0
 * @var int
 */
const CLONE_NEWNET = UNKNOWN;

/**
 * Available as of PHP 7.4.0
 * @var int
 */
const CLONE_NEWNS = UNKNOWN;

/**
 * Available as of PHP 7.4.0
 * @var int
 */
const CLONE_NEWPID = UNKNOWN;

/**
 * Available as of PHP 7.4.0
 * @var int
 */
const CLONE_NEWUSER = UNKNOWN;

/**
 * Available as of PHP 7.4.0
 * @var int
 */
const CLONE_NEWUTS = UNKNOWN;

/**
 * Signal information code for floating-point division by zero. Compare against the
 * `code` entry of the handler’s signal information.
 * @var int
 */
const FPE_FLTDIV = UNKNOWN;

/**
 * Signal information code for invalid floating-point operation. Compare against the
 * `code` entry of the handler’s signal information.
 * @var int
 */
const FPE_FLTINV = UNKNOWN;

/**
 * Signal information code for floating-point overflow. Compare against the `code`
 * entry of the handler’s signal information.
 * @var int
 */
const FPE_FLTOVF = UNKNOWN;

/**
 * Signal information code for inexact floating-point result. Compare against the
 * `code` entry of the handler’s signal information.
 * @var int
 */
const FPE_FLTRES = UNKNOWN;

/**
 * Signal information code for subscript out of range. Compare against the `code`
 * entry of the handler’s signal information.
 * @var int
 */
const FPE_FLTSUB = UNKNOWN;

/**
 * Signal information code for floating-point underflow. Compare against the `code`
 * entry of the handler’s signal information.
 * @var int
 */
const FPE_FLTUND = UNKNOWN;

/**
 * Signal information code for integer division by zero. Compare against the `code`
 * entry of the handler’s signal information.
 * @var int
 */
const FPE_INTDIV = UNKNOWN;

/**
 * Signal information code for integer overflow. Compare against the `code` entry of
 * the handler’s signal information.
 * @var int
 */
const FPE_INTOVF = UNKNOWN;

/**
 * Signal information code for internal stack error. Compare against the `code` entry
 * of the handler’s signal information.
 * @var int
 */
const ILL_BADSTK = UNKNOWN;

/**
 * Signal information code for coprocessor error. Compare against the `code` entry of
 * the handler’s signal information.
 * @var int
 */
const ILL_COPROC = UNKNOWN;

/**
 * Signal information code for invalid addressing mode. Compare against the `code`
 * entry of the handler’s signal information.
 * @var int
 */
const ILL_ILLADR = UNKNOWN;

/**
 * Signal information code for illegal opcode. Compare against the `code` entry of
 * the handler’s signal information.
 * @var int
 */
const ILL_ILLOPC = UNKNOWN;

/**
 * Signal information code for illegal operand. Compare against the `code` entry of
 * the handler’s signal information.
 * @var int
 */
const ILL_ILLOPN = UNKNOWN;

/**
 * Signal information code for illegal trap. Compare against the `code` entry of the
 * handler’s signal information.
 * @var int
 */
const ILL_ILLTRP = UNKNOWN;

/**
 * Signal information code for privileged opcode. Compare against the `code` entry of
 * the handler’s signal information.
 * @var int
 */
const ILL_PRVOPC = UNKNOWN;

/**
 * Signal information code for privileged register. Compare against the `code` entry
 * of the handler’s signal information.
 * @var int
 */
const ILL_PRVREG = UNKNOWN;

/**
 * Argument list too long
 * @var int
 */
const PCNTL_E2BIG = UNKNOWN;

/**
 * Permission denied
 * @var int
 */
const PCNTL_EACCES = UNKNOWN;

/**
 * Resource temporarily unavailable
 * @var int
 */
const PCNTL_EAGAIN = UNKNOWN;

/**
 * No child processes
 * @var int
 */
const PCNTL_ECHILD = UNKNOWN;

/**
 * Bad address
 * @var int
 */
const PCNTL_EFAULT = UNKNOWN;

/**
 * Interrupted function call
 * @var int
 */
const PCNTL_EINTR = UNKNOWN;

/**
 * Invalid argument
 * @var int
 */
const PCNTL_EINVAL = UNKNOWN;

/**
 * Input/output error
 * @var int
 */
const PCNTL_EIO = UNKNOWN;

/**
 * Is a directory
 * @var int
 */
const PCNTL_EISDIR = UNKNOWN;

/**
 * Accessing a corrupted shared library.
 * @var int
 */
const PCNTL_ELIBBAD = UNKNOWN;

/**
 * Too many levels of symbolic links
 * @var int
 */
const PCNTL_ELOOP = UNKNOWN;

/**
 * Too many open files. Commonly caused by exceeding the `RLIMIT_NOFILE` resource
 * limit. Can also be caused by exceeding the limit specified in /proc/sys/fs/nr_open.
 * @var int
 */
const PCNTL_EMFILE = UNKNOWN;

/**
 * Filename too long
 * @var int
 */
const PCNTL_ENAMETOOLONG = UNKNOWN;

/**
 * Too many open files in system. On Linux, this is probably a result of encountering
 * the /proc/sys/fs/file-max limit.
 * @var int
 */
const PCNTL_ENFILE = UNKNOWN;

/**
 * No such file or directory. Typically, this error results when a specified pathname
 * does not exist, or one of the components in the directory prefix of a pathname does
 * not exist, or the specified pathname is a dangling symbolic link.
 * @var int
 */
const PCNTL_ENOENT = UNKNOWN;

/**
 * Exec format error
 * @var int
 */
const PCNTL_ENOEXEC = UNKNOWN;

/**
 * Not enough space/cannot allocate memory
 * @var int
 */
const PCNTL_ENOMEM = UNKNOWN;

/**
 * No space left on device
 * @var int
 */
const PCNTL_ENOSPC = UNKNOWN;

/**
 * Not a directory
 * @var int
 */
const PCNTL_ENOTDIR = UNKNOWN;

/**
 * Operation not permitted
 * @var int
 */
const PCNTL_EPERM = UNKNOWN;

/**
 * No such process
 * @var int
 */
const PCNTL_ESRCH = UNKNOWN;

/**
 * Text file busy
 * @var int
 */
const PCNTL_ETXTBSY = UNKNOWN;

/**
 * Too many users
 * @var int
 */
const PCNTL_EUSERS = UNKNOWN;

/**
 * Signal information code for I/O error. Compare against the `code` entry of the
 * handler’s signal information.
 * @var int
 */
const POLL_ERR = UNKNOWN;

/**
 * Signal information code for peer disconnected. Compare against the `code` entry of
 * the handler’s signal information.
 * @var int
 */
const POLL_HUP = UNKNOWN;

/**
 * Signal information code for input available. Compare against the `code` entry of
 * the handler’s signal information.
 * @var int
 */
const POLL_IN = UNKNOWN;

/**
 * Signal information code for input message available. Compare against the `code`
 * entry of the handler’s signal information.
 * @var int
 */
const POLL_MSG = UNKNOWN;

/**
 * Signal information code for output possible. Compare against the `code` entry of
 * the handler’s signal information.
 * @var int
 */
const POLL_OUT = UNKNOWN;

/**
 * Signal information code for priority input. Compare against the `code` entry of
 * the handler’s signal information.
 * @var int
 */
const POLL_PRI = UNKNOWN;

/**
 * Interpret the identifier passed to `pcntl_getpriority()` or `pcntl_setpriority()`
 * as a process group ID.
 * @var int
 */
const PRIO_PGRP = UNKNOWN;

/**
 * Interpret the identifier passed to `pcntl_getpriority()` or `pcntl_setpriority()`
 * as a process ID.
 * @var int
 */
const PRIO_PROCESS = UNKNOWN;

/**
 * Interpret the identifier passed to `pcntl_getpriority()` or `pcntl_setpriority()`
 * as a user ID.
 * @var int
 */
const PRIO_USER = UNKNOWN;

/**
 * Select any children.
 * @var int
 */
const P_ALL = UNKNOWN;

/**
 * Select by process group ID.
 * @var int
 */
const P_PGID = UNKNOWN;

/**
 * Select by process ID.
 * @var int
 */
const P_PID = UNKNOWN;

/**
 * Select by PID file descriptor. Specific to Linux (since Linux 5.4).
 * @var int
 */
const P_PIDFD = UNKNOWN;

/**
 * Signal information code for access permission violation. Compare against the
 * `code` entry of the handler’s signal information.
 * @var int
 */
const SEGV_ACCERR = UNKNOWN;

/**
 * Signal information code for unmapped address. Compare against the `code` entry of
 * the handler’s signal information.
 * @var int
 */
const SEGV_MAPERR = UNKNOWN;

/**
 * Process signal for aborted. Inspect the signal number returned by `pcntl_wait`
 * status helpers.
 * @var int
 */
const SIGABRT = UNKNOWN;

/**
 * Process signal for alarm clock. Inspect the signal number returned by `pcntl_wait`
 * status helpers.
 * @var int
 */
const SIGALRM = UNKNOWN;

/**
 * Linux alias for the bad system call signal `SIGSYS`.
 * @var int
 */
const SIGBABY = UNKNOWN;

/**
 * Process signal for bus error. Inspect the signal number returned by `pcntl_wait`
 * status helpers.
 * @var int
 */
const SIGBUS = UNKNOWN;

/**
 * Process signal for child exited. Inspect the signal number returned by
 * `pcntl_wait` status helpers.
 * @var int
 */
const SIGCHLD = UNKNOWN;

/**
 * Process signal for child exited. Inspect the signal number returned by
 * `pcntl_wait` status helpers.
 * @var int
 */
const SIGCLD = UNKNOWN;

/**
 * Process signal for continued. Inspect the signal number returned by `pcntl_wait`
 * status helpers.
 * @var int
 */
const SIGCONT = UNKNOWN;

/**
 * Process signal for floating point exception. Inspect the signal number returned by
 * `pcntl_wait` status helpers.
 * @var int
 */
const SIGFPE = UNKNOWN;

/**
 * Process signal for hangup. Inspect the signal number returned by `pcntl_wait`
 * status helpers.
 * @var int
 */
const SIGHUP = UNKNOWN;

/**
 * Process signal for illegal instruction. Inspect the signal number returned by
 * `pcntl_wait` status helpers.
 * @var int
 */
const SIGILL = UNKNOWN;

/**
 * Process signal for interrupt. Inspect the signal number returned by `pcntl_wait`
 * status helpers.
 * @var int
 */
const SIGINT = UNKNOWN;

/**
 * Process signal for i/o possible. Inspect the signal number returned by
 * `pcntl_wait` status helpers.
 * @var int
 */
const SIGIO = UNKNOWN;

/**
 * Process signal for aborted. Inspect the signal number returned by `pcntl_wait`
 * status helpers.
 * @var int
 */
const SIGIOT = UNKNOWN;

/**
 * Process signal for killed. This signal cannot be blocked, caught or ignored.
 * @var int
 */
const SIGKILL = UNKNOWN;

/**
 * Process signal for broken pipe. Inspect the signal number returned by `pcntl_wait`
 * status helpers.
 * @var int
 */
const SIGPIPE = UNKNOWN;

/**
 * Process signal for i/o possible. Inspect the signal number returned by
 * `pcntl_wait` status helpers.
 * @var int
 */
const SIGPOLL = UNKNOWN;

/**
 * Process signal for profiling timer expired. Inspect the signal number returned by
 * `pcntl_wait` status helpers.
 * @var int
 */
const SIGPROF = UNKNOWN;

/**
 * Process signal for power failure. Inspect the signal number returned by
 * `pcntl_wait` status helpers.
 * @var int
 */
const SIGPWR = UNKNOWN;

/**
 * Process signal for quit. Inspect the signal number returned by `pcntl_wait` status
 * helpers.
 * @var int
 */
const SIGQUIT = UNKNOWN;

/**
 * Boundary of the system’s range of real-time signals. Use the named constants
 * because signal numbers differ across platforms.
 * @var int
 */
const SIGRTMAX = UNKNOWN;

/**
 * Boundary of the system’s range of real-time signals. Use the named constants
 * because signal numbers differ across platforms.
 * @var int
 */
const SIGRTMIN = UNKNOWN;

/**
 * Process signal for segmentation fault. Inspect the signal number returned by
 * `pcntl_wait` status helpers.
 * @var int
 */
const SIGSEGV = UNKNOWN;

/**
 * Process signal for stack fault. Inspect the signal number returned by `pcntl_wait`
 * status helpers.
 * @var int
 */
const SIGSTKFLT = UNKNOWN;

/**
 * Process signal for stopped (signal). This signal cannot be blocked, caught or
 * ignored.
 * @var int
 */
const SIGSTOP = UNKNOWN;

/**
 * Process signal for bad system call. Inspect the signal number returned by
 * `pcntl_wait` status helpers.
 * @var int
 */
const SIGSYS = UNKNOWN;

/**
 * Process signal for terminated. Inspect the signal number returned by `pcntl_wait`
 * status helpers.
 * @var int
 */
const SIGTERM = UNKNOWN;

/**
 * Process signal for trace/breakpoint trap. Inspect the signal number returned by
 * `pcntl_wait` status helpers.
 * @var int
 */
const SIGTRAP = UNKNOWN;

/**
 * Process signal for stopped. Inspect the signal number returned by `pcntl_wait`
 * status helpers.
 * @var int
 */
const SIGTSTP = UNKNOWN;

/**
 * Process signal for stopped (tty input). Inspect the signal number returned by
 * `pcntl_wait` status helpers.
 * @var int
 */
const SIGTTIN = UNKNOWN;

/**
 * Process signal for stopped (tty output). Inspect the signal number returned by
 * `pcntl_wait` status helpers.
 * @var int
 */
const SIGTTOU = UNKNOWN;

/**
 * Process signal for urgent i/o condition. Inspect the signal number returned by
 * `pcntl_wait` status helpers.
 * @var int
 */
const SIGURG = UNKNOWN;

/**
 * Process signal for user defined signal 1. Inspect the signal number returned by
 * `pcntl_wait` status helpers.
 * @var int
 */
const SIGUSR1 = UNKNOWN;

/**
 * Process signal for user defined signal 2. Inspect the signal number returned by
 * `pcntl_wait` status helpers.
 * @var int
 */
const SIGUSR2 = UNKNOWN;

/**
 * Process signal for virtual timer expired. Inspect the signal number returned by
 * `pcntl_wait` status helpers.
 * @var int
 */
const SIGVTALRM = UNKNOWN;

/**
 * Process signal for window changed. Inspect the signal number returned by
 * `pcntl_wait` status helpers.
 * @var int
 */
const SIGWINCH = UNKNOWN;

/**
 * Process signal for cpu time limit exceeded. Inspect the signal number returned by
 * `pcntl_wait` status helpers.
 * @var int
 */
const SIGXCPU = UNKNOWN;

/**
 * Process signal for file size limit exceeded. Inspect the signal number returned by
 * `pcntl_wait` status helpers.
 * @var int
 */
const SIGXFSZ = UNKNOWN;

/**
 * Add the supplied signals to the process signal mask.
 * @var int
 */
const SIG_BLOCK = UNKNOWN;

/**
 * Restore the default action for a signal with `pcntl_signal()`.
 * @var int
 */
const SIG_DFL = UNKNOWN;

/**
 * Indicates a signal handler registration error at the operating system level.
 * @var int
 */
const SIG_ERR = UNKNOWN;

/**
 * Ignore the selected signal where the operating system permits it.
 * @var int
 */
const SIG_IGN = UNKNOWN;

/**
 * Replace the process signal mask with the supplied set.
 * @var int
 */
const SIG_SETMASK = UNKNOWN;

/**
 * Remove the supplied signals from the process signal mask.
 * @var int
 */
const SIG_UNBLOCK = UNKNOWN;

/**
 * Indicates that a signal originated from asynchronous I/O. Check the signal
 * information’s `code` field.
 * @var int
 */
const SI_ASYNCIO = UNKNOWN;

/**
 * Indicates that a signal originated from the kernel. Check the signal information’s
 * `code` field.
 * @var int
 */
const SI_KERNEL = UNKNOWN;

/**
 * Indicates that a signal originated from a message queue. Check the signal
 * information’s `code` field.
 * @var int
 */
const SI_MESGQ = UNKNOWN;

/**
 * Indicates that a signal originated from a queued signal. Check the signal
 * information’s `code` field.
 * @var int
 */
const SI_QUEUE = UNKNOWN;

/**
 * Indicates that a signal originated from queued I/O notification. Check the signal
 * information’s `code` field.
 * @var int
 */
const SI_SIGIO = UNKNOWN;

/**
 * Indicates that a signal originated from timer expiration. Check the signal
 * information’s `code` field.
 * @var int
 */
const SI_TIMER = UNKNOWN;

/**
 * Indicates that a signal originated from a thread-directed signal. Check the signal
 * information’s `code` field.
 * @var int
 */
const SI_TKILL = UNKNOWN;

/**
 * Indicates that a signal originated from a user process. Check the signal
 * information’s `code` field.
 * @var int
 */
const SI_USER = UNKNOWN;

/**
 * Signal information code for breakpoint. Compare against the `code` entry of the
 * handler’s signal information.
 * @var int
 */
const TRAP_BRKPT = UNKNOWN;

/**
 * Signal information code for trace trap. Compare against the `code` entry of the
 * handler’s signal information.
 * @var int
 */
const TRAP_TRACE = UNKNOWN;

/**
 * Report when a stopped child resumes after receiving `SIGCONT`.
 * @var int
 */
const WCONTINUED = UNKNOWN;

/**
 * Select child processes that have terminated when calling `pcntl_waitid()`.
 * @var int
 */
const WEXITED = UNKNOWN;

/**
 * Make the wait call return immediately when no child has changed state.
 * @var int
 */
const WNOHANG = UNKNOWN;

/**
 * Leave the child waitable after reading its status.
 * @var int
 */
const WNOWAIT = UNKNOWN;

/**
 * Select stopped children when calling `pcntl_waitid()`.
 * @var int
 */
const WSTOPPED = UNKNOWN;

/**
 * Report children stopped by a signal as well as children that have terminated.
 * @var int
 */
const WUNTRACED = UNKNOWN;

/**
 * Set an alarm clock for delivery of a signal
 * @param int $seconds The number of seconds to wait. If `seconds` is zero, no new alarm is
 *     created.
 * @return int Returns the time in seconds that any previously scheduled alarm had remaining
 *     before it was to be delivered, or `0` if there was no previously scheduled alarm.
 * @link https://www.php.net/manual/en/function.pcntl-alarm.php
 */
function pcntl_alarm(int $seconds): int {}

/**
 * Enable/disable asynchronous signal handling or return the old setting
 * @param ?bool $enable Whether asynchronous signal handling should be enabled.
 * @return bool When used as getter (`enable` parameter is `null`) it returns whether asynchronous
 *     signal handling is enabled. When used as setter (`enable` parameter is not `null`), it returns
 *     whether asynchronous signal handling was enabled before the function call.
 * @link https://www.php.net/manual/en/function.pcntl-async-signals.php
 */
function pcntl_async_signals(?bool $enable = NULL): bool {}

/**
 * `pcntl_get_last_error`
 * @link https://www.php.net/manual/en/function.pcntl-errno.php
 */
function pcntl_errno(): int {}

/**
 * Executes specified program in current process space
 * @param string $path `path` must be the path to a binary executable or a script with a valid
 *     path pointing to an executable in the shebang ( #!/usr/local/bin/perl for example) as the first
 *     line. See your system's man execve(2) page for additional information.
 * @param array $args `args` is an array of argument strings passed to the program.
 * @param array $env_vars `env_vars` is an array of strings which are passed as environment to the
 *     program. The array is in the format of name => value, the key being the name of the
 *     environmental variable and the value being the value of that variable.
 * @return false Returns `false` on failure. On success the function does not return, because the
 *     current process image is replaced by the executed program.
 * @link https://www.php.net/manual/en/function.pcntl-exec.php
 */
function pcntl_exec(string $path, array $args = [], array $env_vars = []): false {}

/**
 * Forks the currently running process
 * @return int On success, the PID of the child process is returned in the parent's thread of
 *     execution, and a 0 is returned in the child's thread of execution. On failure, a -1 will be
 *     returned in the parent's context, no child process will be created, and a PHP error is raised.
 * @link https://www.php.net/manual/en/function.pcntl-fork.php
 */
function pcntl_fork(): int {}

/**
 * Retrieve the error number set by the last pcntl function which failed
 * @return int Returns the error number (`errno`) set by the last pcntl function that failed. If
 *     there was no error, 0 is returned.
 * @link https://www.php.net/manual/en/function.pcntl-get-last-error.php
 */
function pcntl_get_last_error(): int {}

/**
 * Get the CPU number on which the calling process last executed
 * @return int Returns the CPU number as an `integer`.
 * @link https://www.php.net/manual/en/function.pcntl-getcpu.php
 */
function pcntl_getcpu(): int {}

/**
 * Get the cpu affinity of a process
 * @param ?int $process_id If `null`, the current process ID is used.
 * @return array|false Returns the cpu affinity mask of the process, Returns false on failure..
 * @link https://www.php.net/manual/en/function.pcntl-getcpuaffinity.php
 */
function pcntl_getcpuaffinity(?int $process_id = NULL): array|false {}

/**
 * Get the priority of any process
 * @param ?int $process_id If `null`, the process id of the current process is used.
 * @param int $mode One of `PRIO_PGRP`, `PRIO_USER`, `PRIO_PROCESS`, `PRIO_DARWIN_BG` or
 *     `PRIO_DARWIN_THREAD`.
 * @return int|false `pcntl_getpriority` returns the priority of the process or `false` on error.
 *     A lower numerical value causes more favorable scheduling.
 * @link https://www.php.net/manual/en/function.pcntl-getpriority.php
 */
function pcntl_getpriority(?int $process_id = NULL, int $mode = PRIO_PROCESS): int|false {}

/**
 * Set the cpu affinity of a process
 * @param ?int $process_id If `null`, the current process ID is used.
 * @param array $cpu_ids The cpu affinity mask comprised of one or more cpu id for binding the
 *     process to.
 * @return bool Returns true on success or false on failure.
 * @link https://www.php.net/manual/en/function.pcntl-setcpuaffinity.php
 */
function pcntl_setcpuaffinity(?int $process_id = NULL, array $cpu_ids = []): bool {}

/**
 * Change the priority of any process
 * @param int $priority `priority` is generally a value in the range `-20` to `20`. The default
 *     priority is `0` while a lower numerical value causes more favorable scheduling. Because
 *     priority levels can differ between system types and kernel versions, please see your system's
 *     setpriority(2) man page for specific details.
 * @param ?int $process_id If `null`, the process id of the current process is used.
 * @param int $mode One of `PRIO_PGRP`, `PRIO_USER`, `PRIO_PROCESS`, `PRIO_DARWIN_BG` or
 *     `PRIO_DARWIN_THREAD`.
 * @return bool Returns true on success or false on failure.
 * @link https://www.php.net/manual/en/function.pcntl-setpriority.php
 */
function pcntl_setpriority(int $priority, ?int $process_id = NULL, int $mode = PRIO_PROCESS): bool {}

/**
 * Installs a signal handler
 * @param int $signal The signal number.
 * @param mixed $handler The signal handler. This may be either a `callable`, which will be
 *     invoked to handle the signal, or either of the two global constants `SIG_IGN` or `SIG_DFL`,
 *     which will ignore the signal or restore the default signal handler respectively.
 * @param bool $restart_syscalls Specifies whether system call restarting should be used when this
 *     signal arrives.
 * @return bool Returns true on success or false on failure.
 * @link https://www.php.net/manual/en/function.pcntl-signal.php
 */
function pcntl_signal(int $signal, $handler, bool $restart_syscalls = true): bool {}

/**
 * Calls signal handlers for pending signals
 * @return bool Returns true on success or false on failure.
 * @link https://www.php.net/manual/en/function.pcntl-signal-dispatch.php
 */
function pcntl_signal_dispatch(): bool {}

/**
 * Get the current handler for specified signal
 * @param int $signal The signal number.
 * @return mixed This function may return an integer value that refers to `SIG_DFL` or `SIG_IGN`.
 *     If a custom handler has been set, that `callable` is returned.
 * @link https://www.php.net/manual/en/function.pcntl-signal-get-handler.php
 */
function pcntl_signal_get_handler(int $signal) {}

/**
 * Sets and retrieves blocked signals
 * @param int $mode Sets the behavior of `pcntl_sigprocmask`. Possible values: `SIG_BLOCK`: Add
 *     the signals to the currently blocked signals. `SIG_UNBLOCK`: Remove the signals from the
 *     currently blocked signals. `SIG_SETMASK`: Replace the currently blocked signals by the given
 *     list of signals.
 * @param array $signals List of signals.
 * @param mixed $old_signals The `old_signals` parameter is set to an array containing the list of
 *     the previously blocked signals.
 * @return bool Returns true on success or false on failure.
 * @link https://www.php.net/manual/en/function.pcntl-sigprocmask.php
 */
function pcntl_sigprocmask(int $mode, array $signals, &$old_signals = NULL): bool {}

/**
 * Waits for signals, with a timeout
 * @param array $signals Array of signals to wait for.
 * @param mixed $info The `info` is set to an array containing information about the signal. See
 *     `pcntl_sigwaitinfo`.
 * @param int $seconds Timeout in seconds.
 * @param int $nanoseconds Timeout in nanoseconds.
 * @return int|false `pcntl_sigtimedwait` returns a signal number on success, Returns false on
 *     failure..
 * @link https://www.php.net/manual/en/function.pcntl-sigtimedwait.php
 */
function pcntl_sigtimedwait(array $signals, &$info = [], int $seconds = 0, int $nanoseconds = 0): int|false {}

/**
 * Waits for signals
 * @param array $signals Array of signals to wait for.
 * @param mixed $info The `info` parameter is set to an array containing information about the
 *     signal.
 * @return int|false Returns a signal number on success,Returns false on failure..
 * @link https://www.php.net/manual/en/function.pcntl-sigwaitinfo.php
 */
function pcntl_sigwaitinfo(array $signals, &$info = []): int|false {}

/**
 * Retrieve the system error message associated with the given errno
 * @param int $error_code An error number (`errno`), returned by `pcntl_get_last_error`.
 * @return string Returns the error message, as a string.
 * @link https://www.php.net/manual/en/function.pcntl-strerror.php
 */
function pcntl_strerror(int $error_code): string {}

/**
 * Dissociates parts of the process execution context
 * @param int $flags The `flags` parameter is a bitmask that specifies which parts of the
 *     execution context should be unshared. This parameter is specified by ORing together zero or
 *     more of the `CLONE_*` constants: `CLONE_NEWNS` `CLONE_NEWIPC` `CLONE_NEWUTS` `CLONE_NEWNET`
 *     `CLONE_NEWPID` `CLONE_NEWUSER` `CLONE_NEWCGROUP`
 * @return bool Returns `true` on success or `false` on failure. On failure it sets an error code,
 *     that can be retrieved with `pcntl_get_last_error`.
 * @link https://www.php.net/manual/en/function.pcntl-unshare.php
 */
function pcntl_unshare(int $flags): bool {}

/**
 * Waits on or returns the status of a forked child
 * @param mixed $status `pcntl_wait` will store status information in the `status` parameter which
 *     can be evaluated using the following functions: `pcntl_wifexited`, `pcntl_wifstopped`,
 *     `pcntl_wifsignaled`, `pcntl_wexitstatus`, `pcntl_wtermsig` and `pcntl_wstopsig`.
 * @param int $flags If wait3 is available on your system (mostly BSD-style systems), you can
 *     provide the optional `flags` parameter. If this parameter is not provided, wait will be used
 *     for the system call. If wait3 is not available, providing a value for `flags` will have no
 *     effect.
 * @param mixed $resource_usage The `resource_usage` parameter is set to an associative `array`
 *     containing resource usage statistics from the child process. For information on the contents
 *     see `getrusage`.
 * @return int `pcntl_wait` returns the process ID of the child which exited, -1 on error or zero
 *     if WNOHANG was provided as an option (on wait3-available systems) and no child was available.
 * @link https://www.php.net/manual/en/function.pcntl-wait.php
 */
function pcntl_wait(&$status, int $flags = 0, &$resource_usage = []): int {}

/**
 * Waits for a child process to change state
 * @param int $idtype The `idtype` and `id` arguments are used to specify which children to wait
 *     for.
 * @param mixed $info The `info` parameter is set to an array containing information about the
 *     signal.
 * @param mixed $resource_usage The `resource_usage` parameter is set to an associative `array`
 *     containing resource usage statistics from the child process. For information on the contents
 *     see `getrusage`.
 * @return bool `pcntl_waitid` returns `true` if `WNOHANG` was specified and status is not
 *     available for any process specified by `idtype` and `id`.
 * @link https://www.php.net/manual/en/function.pcntl-waitid.php
 */
function pcntl_waitid(int $idtype = P_ALL, ?int $id = NULL, &$info = [], int $flags = WEXITED, &$resource_usage = []): bool {}

/**
 * Waits on or returns the status of a forked child
 * @param int $process_id The value of `process_id` can be one of the following: possible values
 *     for `process_id` `< -1` wait for any child process whose process group ID is equal to the
 *     absolute value of `process_id`. `-1` wait for any child process; this is the same behaviour
 *     that the `pcntl_wait` function exhibits.
 * @param mixed $status `pcntl_waitpid` will store status information in the `status` parameter
 *     which can be evaluated using the following functions: `pcntl_wifexited`, `pcntl_wifstopped`,
 *     `pcntl_wifsignaled`, `pcntl_wexitstatus`, `pcntl_wtermsig` and `pcntl_wstopsig`.
 * @param int $flags The value of `flags` is the value of zero or more of the following two global
 *     constants `OR`'ed together: possible values for `flags` `WNOHANG` return immediately if no
 *     child has exited. `WUNTRACED` return for children which are stopped, and whose status has not
 *     been reported.
 * @param mixed $resource_usage The `resource_usage` parameter is set to an associative `array`
 *     containing resource usage statistics from the child process. For information on the contents
 *     see `getrusage`.
 * @return int `pcntl_waitpid` returns the process ID of the child which exited, -1 on error or
 *     zero if `WNOHANG` was used and no child was available
 * @link https://www.php.net/manual/en/function.pcntl-waitpid.php
 */
function pcntl_waitpid(int $process_id, &$status, int $flags = 0, &$resource_usage = []): int {}

/**
 * Returns the return code of a terminated child
 * @return int|false Returns the return code. If the functionality is not supported by the OS,
 *     `false` is returned.
 * @link https://www.php.net/manual/en/function.pcntl-wexitstatus.php
 */
function pcntl_wexitstatus(int $status): int|false {}

/**
 * Checks whether the child process has continued from a job control stop
 * @return bool Returns `true` if the child process which caused the return of `pcntl_waitpid` has
 *     continued from a job control stop, `false` otherwise.
 * @link https://www.php.net/manual/en/function.pcntl-wifcontinued.php
 */
function pcntl_wifcontinued(int $status): bool {}

/**
 * Checks if status code represents a normal exit
 * @return bool Returns `true` if the child status code represents a normal exit, `false`
 *     otherwise.
 * @link https://www.php.net/manual/en/function.pcntl-wifexited.php
 */
function pcntl_wifexited(int $status): bool {}

/**
 * Checks whether the status code represents a termination due to a signal
 * @return bool Returns `true` if the child process exited because of a signal which was not
 *     caught, `false` otherwise.
 * @link https://www.php.net/manual/en/function.pcntl-wifsignaled.php
 */
function pcntl_wifsignaled(int $status): bool {}

/**
 * Checks whether the child process is currently stopped
 * @return bool Returns `true` if the child process which caused the return is currently stopped,
 *     `false` otherwise.
 * @link https://www.php.net/manual/en/function.pcntl-wifstopped.php
 */
function pcntl_wifstopped(int $status): bool {}

/**
 * Returns the signal which caused the child to stop
 * @return int|false Returns the signal number. If the functionality is not supported by the OS,
 *     `false` is returned.
 * @link https://www.php.net/manual/en/function.pcntl-wstopsig.php
 */
function pcntl_wstopsig(int $status): int|false {}

/**
 * Returns the signal which caused the child to terminate
 * @return int|false Returns the signal number. If the functionality is not supported by the OS,
 *     `false` is returned.
 * @link https://www.php.net/manual/en/function.pcntl-wtermsig.php
 */
function pcntl_wtermsig(int $status): int|false {}
}

/**
 * Process control types. Use `Pcntl\QosClass` to select a scheduling class on platforms
 * that support it.
 */
namespace Pcntl {
/**
 * Scheduling quality-of-service categories for the current process on supported
 * platforms.
 * @link https://www.php.net/manual/en/enum.pcntl-qosclass.php
 */
class QosClass
{
    /**
     * Name of this enum case as written in its declaration. This can differ from the
     * backing value.
     * @var string
     */
    public $name;

    /**
     * Lowest priority, intended for work the user is not aware of, such as
     * prefetching, indexing, or maintenance. Heavily optimized for energy
     * efficiency and may be deferred when the system is under load.
     * @var Pcntl\QosClass
     */
    public const Background = UNKNOWN;

    /**
     * Standard priority, used when no more specific class applies. Runs after
     * higher-priority work but ahead of `Utility` and `Background`.
     * @var Pcntl\QosClass
     */
    public const Default = UNKNOWN;

    /**
     * High priority, just below `UserInteractive`. Intended for work the user has
     * explicitly initiated and is actively waiting on, expected to complete within
     * a few seconds.
     * @var Pcntl\QosClass
     */
    public const UserInitiated = UNKNOWN;

    /**
     * Highest priority. Intended for work that directly drives a user interface
     * and must complete virtually instantly to avoid perceived delay, such as
     * event handling or drawing.
     * @var Pcntl\QosClass
     */
    public const UserInteractive = UNKNOWN;

    /**
     * Lower priority, intended for long-running work the user is aware of but not
     * actively waiting on, such as downloads, imports, or bulk computation.
     * Scheduled in an energy-efficient manner.
     * @var Pcntl\QosClass
     */
    public const Utility = UNKNOWN;

    /**
     * Return the enum cases in declaration order.
     */
    public static function cases(): array {}
}
}

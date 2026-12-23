<?php
// Declaration stubs generated with tools/update_php.php. Do not include.
// Adapted from the PHP Manual, PHP Documentation Group (CC BY 3.0). See LICENSE.

/**
 * Check whether the file exists.
 * @var int
 */
const POSIX_F_OK = UNKNOWN;

/**
 * The minimum number of bytes of storage allocated for any portion of a file.
 * Available as of PHP 8.3.0.
 * @var int
 */
const POSIX_PC_ALLOC_SIZE_MIN = UNKNOWN;

/**
 * If privileges are required to be allow `chown` to work. Available as of PHP 8.3.0.
 * @var int
 */
const POSIX_PC_CHOWN_RESTRICTED = UNKNOWN;

/**
 * The maximum number of links a given file or directory can have. Available as of PHP
 * 8.3.0.
 * @var int
 */
const POSIX_PC_LINK_MAX = UNKNOWN;

/**
 * The maximum number of bytes in a terminal canonical input buffer (pathname being
 * then a character special file). Available as of PHP 8.3.0.
 * @var int
 */
const POSIX_PC_MAX_CANON = UNKNOWN;

/**
 * The maximum number of bytes of a terminal input queue (pathname being then a
 * character special file). Available as of PHP 8.3.0.
 * @var int
 */
const POSIX_PC_MAX_INPUT = UNKNOWN;

/**
 * The maximum number of characters for a file name alone, not its path. Available as
 * of PHP 8.3.0.
 * @var int
 */
const POSIX_PC_NAME_MAX = UNKNOWN;

/**
 * If a file name (or files under a directory) is longer than `POSIX_PC_NAME_MAX`.
 * Available as of PHP 8.3.0.
 * @var int
 */
const POSIX_PC_NO_TRUNC = UNKNOWN;

/**
 * The maximum number of characters for a full path name. Available as of PHP 8.3.0.
 * @var int
 */
const POSIX_PC_PATH_MAX = UNKNOWN;

/**
 * The maximum number of bytes that can be written to a pipe in one operation.
 * Available as of PHP 8.3.0.
 * @var int
 */
const POSIX_PC_PIPE_BUF = UNKNOWN;

/**
 * The maximum number of bytes in a symbolic link. Available as of PHP 8.3.0.
 * @var int
 */
const POSIX_PC_SYMLINK_MAX = UNKNOWN;

/**
 * The maximum size of the process's address space in bytes. See also PHP's
 * memory_limit configuration directive.
 * @var int
 */
const POSIX_RLIMIT_AS = UNKNOWN;

/**
 * The maximum size of a core file. If the limit is set to 0, no core file will be
 * generated.
 * @var int
 */
const POSIX_RLIMIT_CORE = UNKNOWN;

/**
 * The maximum amount of CPU time that the process can use, in seconds. When the soft
 * limit is hit, a `SIGXCPU` signal will be sent, which can be caught with
 * `pcntl_signal`.
 * @var int
 */
const POSIX_RLIMIT_CPU = UNKNOWN;

/**
 * The maximum size of the process's data segment, in bytes. It is extremely unlikely
 * that this will have any effect on the execution of PHP unless an extension is in use
 * that calls `brk` or `sbrk`.
 * @var int
 */
const POSIX_RLIMIT_DATA = UNKNOWN;

/**
 * The maximum size of files that the process can create, in bytes.
 * @var int
 */
const POSIX_RLIMIT_FSIZE = UNKNOWN;

/**
 * Used to indicate an infinite value for a resource limit.
 * @var int
 */
const POSIX_RLIMIT_INFINITY = UNKNOWN;

/**
 * The maximum number of locks that the process can create. This is only supported on
 * extremely old Linux kernels.
 * @var int
 */
const POSIX_RLIMIT_LOCKS = UNKNOWN;

/**
 * The maximum number of bytes that can be locked into memory.
 * @var int
 */
const POSIX_RLIMIT_MEMLOCK = UNKNOWN;

/**
 * The maximum number of bytes that can be allocated for POSIX message queues. PHP does
 * not ship with support for POSIX message queues, so this limit will not have any
 * effect unless you are using an extension that implements that support.
 * @var int
 */
const POSIX_RLIMIT_MSGQUEUE = UNKNOWN;

/**
 * The maximum value to which the process can be reniced to. The value that will be
 * used will be `20 - limit`, as resource limit values cannot be negative.
 * @var int
 */
const POSIX_RLIMIT_NICE = UNKNOWN;

/**
 * A value one greater than the maximum file descriptor number that can be opened by
 * this process.
 * @var int
 */
const POSIX_RLIMIT_NOFILE = UNKNOWN;

/**
 * The maximum number of processes (and/or threads, on some operating systems) that can
 * be created for the real user ID of the process.
 * @var int
 */
const POSIX_RLIMIT_NPROC = UNKNOWN;

/**
 * The maximum size of the process's resident set, in pages.
 * @var int
 */
const POSIX_RLIMIT_RSS = UNKNOWN;

/**
 * The maximum real time priority that can be set via the `sched_setscheduler` and
 * `sched_setparam` system calls.
 * @var int
 */
const POSIX_RLIMIT_RTPRIO = UNKNOWN;

/**
 * The maximum amount of CPU time, in microseconds, that the process can consume
 * without making a blocking system call if it is using real time scheduling.
 * @var int
 */
const POSIX_RLIMIT_RTTIME = UNKNOWN;

/**
 * The maximum number of signals that can be queued for the real user ID of the
 * process.
 * @var int
 */
const POSIX_RLIMIT_SIGPENDING = UNKNOWN;

/**
 * The maximum size of the process stack, in bytes.
 * @var int
 */
const POSIX_RLIMIT_STACK = UNKNOWN;

/**
 * Check whether the file exists and has read permissions.
 * @var int
 */
const POSIX_R_OK = UNKNOWN;

/**
 * The maximum number of bytes the arguments (and environment variables) can have.
 * Available as of PHP 8.3.0.
 * @var int
 */
const POSIX_SC_ARG_MAX = UNKNOWN;

/**
 * The maximum number of simultaneous processes per user. Available as of PHP 8.4.0.
 * @var int
 */
const POSIX_SC_CHILD_MAX = UNKNOWN;

/**
 * The number of clock ticks per second. Available as of PHP 8.4.0.
 * @var int
 */
const POSIX_SC_CLK_TCK = UNKNOWN;

/**
 * The number of cpus configured system wise. Available as of PHP 8.3.0.
 * @var int
 */
const POSIX_SC_NPROCESSORS_CONF = UNKNOWN;

/**
 * The number of cpus currently active system wise. Available as of PHP 8.3.0.
 * @var int
 */
const POSIX_SC_NPROCESSORS_ONLN = UNKNOWN;

/**
 * The maximum number of files that a process can have open at any time. Available as
 * of PHP 8.5.0.
 * @var int
 */
const POSIX_SC_OPEN_MAX = UNKNOWN;

/**
 * The number of bytes of the current page. Available as of PHP 8.3.0.
 * @var int
 */
const POSIX_SC_PAGESIZE = UNKNOWN;

/**
 * Block special file
 * @var int
 */
const POSIX_S_IFBLK = UNKNOWN;

/**
 * Character special file
 * @var int
 */
const POSIX_S_IFCHR = UNKNOWN;

/**
 * FIFO (named pipe) special file
 * @var int
 */
const POSIX_S_IFIFO = UNKNOWN;

/**
 * Normal file
 * @var int
 */
const POSIX_S_IFREG = UNKNOWN;

/**
 * Socket
 * @var int
 */
const POSIX_S_IFSOCK = UNKNOWN;

/**
 * Check whether the file exists and has write permissions.
 * @var int
 */
const POSIX_W_OK = UNKNOWN;

/**
 * Check whether the file exists and has execute permissions.
 * @var int
 */
const POSIX_X_OK = UNKNOWN;

/**
 * Determine accessibility of a file
 * @param string $filename The name of the file to be tested.
 * @param int $flags A mask consisting of one or more of `POSIX_F_OK`, `POSIX_R_OK`, `POSIX_W_OK`
 *     and `POSIX_X_OK`.
 * @return bool Returns true on success or false on failure.
 * @link https://www.php.net/manual/en/function.posix-access.php
 */
function posix_access(string $filename, int $flags = 0): bool {}

/**
 * Get path name of controlling terminal
 * @return string|false Upon successful completion, returns `string` of the pathname to the
 *     current controlling terminal. Otherwise `false` is returned and errno is set, which can be
 *     checked with `posix_get_last_error`.
 * @link https://www.php.net/manual/en/function.posix-ctermid.php
 */
function posix_ctermid(): string|false {}

/**
 * Determine accessibility of a file
 * @param string $filename The name of a file to be tested.
 * @param int $flags A mask consisting of one or more of `POSIX_F_OK`, `POSIX_R_OK`, `POSIX_W_OK`
 *     and `POSIX_X_OK`.
 * @return bool Returns true on success or false on failure.
 * @link https://www.php.net/manual/en/function.posix-eaccess.php
 */
function posix_eaccess(string $filename, int $flags = 0): bool {}

/**
 * `posix_get_last_error`
 * @link https://www.php.net/manual/en/function.posix-errno.php
 */
function posix_errno(): int {}

/**
 * Returns the value of a configurable limit
 * @param int $name The name of the configurable limit, one of the following. `POSIX_PC_LINK_MAX`,
 *     `POSIX_PC_MAX_CANON`, `POSIX_PC_MAX_INPUT`, `POSIX_PC_NAME_MAX`, `POSIX_PC_PATH_MAX`,
 *     `POSIX_PC_PIPE_BUF`, `POSIX_PC_CHOWN_RESTRICTED`, `POSIX_PC_NO_TRUNC`,
 *     `POSIX_PC_ALLOC_SIZE_MIN`, `POSIX_PC_SYMLINK_MAX`.
 * @return int|false Returns the configurable limit or `false`.
 * @link https://www.php.net/manual/en/function.posix-fpathconf.php
 */
function posix_fpathconf($file_descriptor, int $name): int|false {}

/**
 * Retrieve the error number set by the last posix function that failed
 * @return int Returns the errno (error number) set by the last posix function that failed. If no
 *     errors exist, 0 is returned.
 * @link https://www.php.net/manual/en/function.posix-get-last-error.php
 */
function posix_get_last_error(): int {}

/**
 * Pathname of current directory
 * @return string|false Returns a `string` of the absolute pathname on success. On error, returns
 *     `false` and sets errno which can be checked with `posix_get_last_error`.
 * @link https://www.php.net/manual/en/function.posix-getcwd.php
 */
function posix_getcwd(): string|false {}

/**
 * Return the effective group ID of the current process
 * @return int Returns an `int` of the effective group ID.
 * @link https://www.php.net/manual/en/function.posix-getegid.php
 */
function posix_getegid(): int {}

/**
 * Return the effective user ID of the current process
 * @return int Returns the user id, as an `int`
 * @link https://www.php.net/manual/en/function.posix-geteuid.php
 */
function posix_geteuid(): int {}

/**
 * Return the real group ID of the current process
 * @return int Returns the real group id, as an `int`.
 * @link https://www.php.net/manual/en/function.posix-getgid.php
 */
function posix_getgid(): int {}

/**
 * Return info about a group by group id
 * @param int $group_id The group id.
 * @return array|false The array elements returned are: The group information array Element
 *     Description name The name element contains the name of the group. This is a short, usually less
 *     than 16 character "handle" of the group, not the real, full name. passwd The passwd element
 *     contains the group's password in an encrypted format.
 * @link https://www.php.net/manual/en/function.posix-getgrgid.php
 */
function posix_getgrgid(int $group_id): array|false {}

/**
 * Return info about a group by name
 * @param string $name The name of the group
 * @return array|false Returns an `array` on success, Returns false on failure.. The array
 *     elements returned are: The group information array Element Description name The name element
 *     contains the name of the group. This is a short, usually less than 16 character "handle" of the
 *     group, not the real, full name.
 * @link https://www.php.net/manual/en/function.posix-getgrnam.php
 */
function posix_getgrnam(string $name): array|false {}

/**
 * Return the group set of the current process
 * @return array|false Returns an array of integers containing the numeric group ids of the group
 *     set of the current process, Returns false on failure..
 * @link https://www.php.net/manual/en/function.posix-getgroups.php
 */
function posix_getgroups(): array|false {}

/**
 * Return login name
 * @return string|false Returns the login name of the user, as a `string`, Returns false on
 *     failure..
 * @link https://www.php.net/manual/en/function.posix-getlogin.php
 */
function posix_getlogin(): string|false {}

/**
 * Get process group id for job control
 * @param int $process_id The process id.
 * @return int|false Returns the identifier, as an `int`.
 * @link https://www.php.net/manual/en/function.posix-getpgid.php
 */
function posix_getpgid(int $process_id): int|false {}

/**
 * Return the current process group identifier
 * @return int Returns the identifier, as an `int`.
 * @link https://www.php.net/manual/en/function.posix-getpgrp.php
 */
function posix_getpgrp(): int {}

/**
 * Return the current process identifier
 * @return int Returns the identifier, as an `int`.
 * @link https://www.php.net/manual/en/function.posix-getpid.php
 */
function posix_getpid(): int {}

/**
 * Return the parent process identifier
 * @return int Returns the identifier, as an `int`.
 * @link https://www.php.net/manual/en/function.posix-getppid.php
 */
function posix_getppid(): int {}

/**
 * Return info about a user by username
 * @param string $username An alphanumeric username.
 * @return array|false On success an array with the following elements is returned, else `false`
 *     is returned: The user information array Element Description name The name element contains the
 *     username of the user. This is a short, usually less than 16 character "handle" of the user, not
 *     the real, full name.
 * @link https://www.php.net/manual/en/function.posix-getpwnam.php
 */
function posix_getpwnam(string $username): array|false {}

/**
 * Return info about a user by user id
 * @param int $user_id The user identifier.
 * @return array|false Returns an associative array with the following elements: The user
 *     information array Element Description name The name element contains the username of the user.
 *     This is a short, usually less than 16 character "handle" of the user, not the real, full name.
 * @link https://www.php.net/manual/en/function.posix-getpwuid.php
 */
function posix_getpwuid(int $user_id): array|false {}

/**
 * Return info about system resource limits
 * @param ?int $resource If `null`, all current resource limits will be returned. Otherwise,
 *     specify the resource limit constant to retrieve a specific limit.
 * @return array|false Returns an associative `array` of elements for each limit that is defined.
 *     Each limit has a soft and a hard limit. List of possible limits returned Limit name Limit
 *     description core The maximum size of the core file. When 0, not core files are created.
 * @link https://www.php.net/manual/en/function.posix-getrlimit.php
 */
function posix_getrlimit(?int $resource = NULL): array|false {}

/**
 * Get the current sid of the process
 * @param int $process_id The process identifier. If set to 0, the current process is assumed. If
 *     an invalid `process_id` is specified, then `false` is returned and an error is set which can be
 *     checked with `posix_get_last_error`.
 * @return int|false Returns the identifier, as an `int`, Returns false on failure..
 * @link https://www.php.net/manual/en/function.posix-getsid.php
 */
function posix_getsid(int $process_id): int|false {}

/**
 * Return the real user ID of the current process
 * @return int Returns the user id, as an `int`
 * @link https://www.php.net/manual/en/function.posix-getuid.php
 */
function posix_getuid(): int {}

/**
 * Calculate the group access list
 * @param string $username The user to calculate the list for.
 * @param int $group_id Typically the group number from the password file.
 * @return bool Returns true on success or false on failure.
 * @link https://www.php.net/manual/en/function.posix-initgroups.php
 */
function posix_initgroups(string $username, int $group_id): bool {}

/**
 * Determine if a file descriptor is an interactive terminal
 * @return bool Returns `true` if `file_descriptor` is an open descriptor connected to a terminal
 *     and `false` otherwise.
 * @link https://www.php.net/manual/en/function.posix-isatty.php
 */
function posix_isatty($file_descriptor): bool {}

/**
 * Send a signal to a process
 * @param int $process_id The process identifier.
 * @param int $signal One of the PCNTL signals constants.
 * @return bool Returns true on success or false on failure.
 * @link https://www.php.net/manual/en/function.posix-kill.php
 */
function posix_kill(int $process_id, int $signal): bool {}

/**
 * Create a fifo special file (a named pipe)
 * @param string $filename Path to the `FIFO` file.
 * @param int $permissions The second parameter `permissions` has to be given in octal notation
 *     (e.g. 0644). The permission of the newly created `FIFO` also depends on the setting of the
 *     current `umask`. The permissions of the created file are (mode & ~umask).
 * @return bool Returns true on success or false on failure.
 * @link https://www.php.net/manual/en/function.posix-mkfifo.php
 */
function posix_mkfifo(string $filename, int $permissions): bool {}

/**
 * Create a special or ordinary file (POSIX.1)
 * @param string $filename The file to create
 * @param int $flags This parameter is constructed by a bitwise OR between file type (one of the
 *     following constants: `POSIX_S_IFREG`, `POSIX_S_IFCHR`, `POSIX_S_IFBLK`, `POSIX_S_IFIFO` or
 *     `POSIX_S_IFSOCK`) and permissions.
 * @param int $major The major device kernel identifier (required to pass when using `S_IFCHR` or
 *     `S_IFBLK`).
 * @param int $minor The minor device kernel identifier.
 * @return bool Returns true on success or false on failure.
 * @link https://www.php.net/manual/en/function.posix-mknod.php
 */
function posix_mknod(string $filename, int $flags, int $major = 0, int $minor = 0): bool {}

/**
 * Returns a configurable limit or option for a path
 * @param string $path The path to the file or directory to query.
 * @param int $name The constant identifying the configurable limit or option to query.
 * @return int|false Returns the requested value as an integer, or `false` on failure. An
 *     indeterminate limit may be returned as `-1`.
 * @link https://www.php.net/manual/en/function.posix-pathconf.php
 */
function posix_pathconf(string $path, int $name): int|false {}

/**
 * Set the effective GID of the current process
 * @param int $group_id The group id.
 * @return bool Returns true on success or false on failure.
 * @link https://www.php.net/manual/en/function.posix-setegid.php
 */
function posix_setegid(int $group_id): bool {}

/**
 * Set the effective UID of the current process
 * @param int $user_id The user id.
 * @return bool Returns true on success or false on failure.
 * @link https://www.php.net/manual/en/function.posix-seteuid.php
 */
function posix_seteuid(int $user_id): bool {}

/**
 * Set the GID of the current process
 * @param int $group_id The group id.
 * @return bool Returns true on success or false on failure.
 * @link https://www.php.net/manual/en/function.posix-setgid.php
 */
function posix_setgid(int $group_id): bool {}

/**
 * Set process group id for job control
 * @param int $process_id The process id.
 * @param int $process_group_id The process group id.
 * @return bool Returns true on success or false on failure.
 * @link https://www.php.net/manual/en/function.posix-setpgid.php
 */
function posix_setpgid(int $process_id, int $process_group_id): bool {}

/**
 * Set system resource limits
 * @param int $resource The resource limit constant corresponding to the limit that is being set.
 * @param int $soft_limit The soft limit, in whatever unit the resource limit requires, or
 *     `POSIX_RLIMIT_INFINITY`.
 * @param int $hard_limit The hard limit, in whatever unit the resource limit requires, or
 *     `POSIX_RLIMIT_INFINITY`.
 * @return bool Returns true on success or false on failure.
 * @link https://www.php.net/manual/en/function.posix-setrlimit.php
 */
function posix_setrlimit(int $resource, int $soft_limit, int $hard_limit): bool {}

/**
 * Make the current process a session leader
 * @return int Returns the session id, or -1 on errors.
 * @link https://www.php.net/manual/en/function.posix-setsid.php
 */
function posix_setsid(): int {}

/**
 * Set the UID of the current process
 * @param int $user_id The user id.
 * @return bool Returns true on success or false on failure.
 * @link https://www.php.net/manual/en/function.posix-setuid.php
 */
function posix_setuid(int $user_id): bool {}

/**
 * Retrieve the system error message associated with the given errno
 * @param int $error_code A POSIX error number, returned by `posix_get_last_error`. If set to 0,
 *     then the string "Success" is returned.
 * @return string Returns the error message, as a string.
 * @link https://www.php.net/manual/en/function.posix-strerror.php
 */
function posix_strerror(int $error_code): string {}

/**
 * Returns system runtime information
 * @param int $conf_id Identifier of the variable with the following constants `POSIX_SC_ARG_MAX`,
 *     `POSIX_SC_PAGESIZE`, `POSIX_SC_NPROCESSORS_CONF`, `POSIX_SC_NPROCESSORS_ONLN`,
 *     `POSIX_SC_CHILD_MAX`, `POSIX_SC_CLK_TCK`, `POSIX_SC_OPEN_MAX`
 * @return int Returns the numeric value related to `conf_id`
 * @link https://www.php.net/manual/en/function.posix-sysconf.php
 */
function posix_sysconf(int $conf_id): int {}

/**
 * Get process times
 * @return array|false Returns a hash of strings with information about the current process CPU
 *     usage. The indices of the hash are: ticks - the number of clock ticks that have elapsed since
 *     reboot. utime - user time used by the current process. stime - system time used by the current
 *     process.
 * @link https://www.php.net/manual/en/function.posix-times.php
 */
function posix_times(): array|false {}

/**
 * Determine terminal device name
 * @return string|false On success, returns a `string` of the absolute path of the
 *     `file_descriptor`. On failure, returns `false`
 * @link https://www.php.net/manual/en/function.posix-ttyname.php
 */
function posix_ttyname($file_descriptor): string|false {}

/**
 * Get system name
 * @return array|false Returns a hash of strings with information about the system. The indices of
 *     the hash are sysname - operating system name (e.g. Linux) nodename - system name (e.g. valiant)
 *     release - operating system release (e.g. 2.2.10) version - operating system version (e.g.
 * @link https://www.php.net/manual/en/function.posix-uname.php
 */
function posix_uname(): array|false {}

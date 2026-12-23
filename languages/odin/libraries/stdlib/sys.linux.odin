import "core:sys/linux"

// Use `import "core:sys/linux"` for linux support. The module provides `accept`, `access`, `acct` and `adjtimex`.
package linux

  // Accept a pending connection or block until new connection appears. Depends on Sock_FD_Flags of the `sock` parameter. Available since Linux 2.0.
  accept :: proc(sock: Fd, addr: ^$T, sockflags: Socket_FD_Flags = {}) -> (Fd, Errno)

  // Check user permissions for a file. If Mode is F_OK, checks whether the file exists. Similarly, X_OK, W_OK, R_OK check if the file is executable, writeable, readable respectively. Available since Linux 1.0. For ARM64 available since Linux 2.6.16.
  access :: proc(name: cstring, mode: Mode = F_OK) -> (Errno)

  // Switch process accounting on or off Available since Linux 2.3.23
  acct :: proc(filename: cstring) -> (Errno)

  // Display or set the kernel time variables Available since Linux 1.0.
  adjtimex :: proc(buf: ^Timex) -> (Clock_State, Errno)

  // Set an alarm clock for delivery of a signal. Available since Linux 1.0.
  alarm :: proc(seconds: u32) -> u32

  // Bind a socket to the given local address. Available since Linux 2.0.
  bind :: proc(sock: Fd, addr: ^$T) -> (Errno)

  // Extend the data segment size until the address `addr`. Note: you may be familiar with sbrk(), which is not actually a syscall, so is not implemented here. Available since Linux 1.0.
  brk :: proc(addr: uintptr) -> (Errno)

  // Change working directory to the directory specified by path. Available since Linux 1.0.
  chdir :: proc(path: cstring) -> (Errno)

  // Change file permissions. Available since Linux 1.0. On ARM64 available since Linux 2.6.16.
  chmod :: proc(name: cstring, mode: Mode) -> (Errno)

  // Change ownership of a file. Available since Linux 2.2. On 32-bit architectures available since Linux 2.4. On ARM64 available since Linux 2.6.16.
  chown :: proc(name: cstring, uid: Uid, gid: Gid) -> (Errno)

  // Change root directory Available since Linux 1.0.
  chroot :: proc(pathname: cstring) -> (Errno)

  // Finds the resolution of the specified clock. Available since Linux 2.6.
  clock_getres :: proc(clock: Clock_Id) -> (res: Time_Spec, err: Errno)

  // Retrieve the time of the specified clock. Available since Linux 2.6.
  clock_gettime :: proc(clock: Clock_Id) -> (ts: Time_Spec, err: Errno)

  // Sleep for an interval specified with nanosecond precision. Available since Linux 2.6.
  clock_nanosleep :: proc(clock: Clock_Id, flags: ITimer_Flags, request: ^Time_Spec, remain: ^Time_Spec) -> (Errno)

  // Set the time of the specified clock. Available since Linux 2.6.
  clock_settime :: proc(clock: Clock_Id, ts: ^Time_Spec) -> (Errno)

  // Close the file. Available since Linux 1.0.
  close :: proc(fd: Fd) -> (Errno)

  // Close the range of files as an atomic operation. The range of file descriptors is inclusive, and may contain invalid file descriptors. Available since Linux 5.9.
  close_range :: proc(lo: Fd, hi: Fd, flags: Close_Range_Flags) -> (Errno)

  // Connect the socket to the address. Available since Linux 2.0.
  connect :: proc(sock: Fd, addr: ^$T) -> (Errno)

  // Create a file. Available since Linux 1.0. On ARM64 available since Linux 2.6.16.
  creat :: proc(name: cstring, mode: Mode) -> (Fd, Errno)

  // Unload a kernel module Available since Linux 2.2
  delete_module :: proc(name: cstring, flags: u32) -> (Errno)

  // Iterate the results of `getdents()`.
  dirent_iterate_buf :: proc(buf: []u8, offs: ^int) -> (d: ^Dirent, cont: bool)

  // Obtain the name of dirent as a string.
  dirent_name :: proc(dirent: ^Dirent) -> string

  // Allocate a new file descriptor that refers to the same file as the one provided. Available since Linux 1.0.
  dup :: proc(fd: Fd) -> (Fd, Errno)

  // Adjust an existing file descriptor to point to the same file as `old`. Available since Linux 1.0. On ARM64 available since Linux 2.6.27.
  dup2 :: proc(old: Fd, new: Fd) -> (Fd, Errno)

  // Adjust an existing file descriptor to point to the same file as `old`. In addition to dup2 allows to pass O_CLOEXEC flag. Available since Linux 2.6.27.
  dup3 :: proc(old: Fd, new: Fd, flags: Open_Flags) -> (Fd, Errno)

  // Open an epoll file descriptor.
  epoll_create :: proc(size: i32 = 1) -> (Fd, Errno)
  // Epoll create1 for `sys.linux`. Usage: `linux.epoll_create1(flags)`. [Source](https://github.com/odin-lang/Odin/blob/master/core/sys/linux/sys.odin#L3144)
  epoll_create1 :: proc(flags: EPoll_Flags) -> (Fd, Errno)

  // Control interface for an epoll file descriptor. Available since Linux 2.6.
  epoll_ctl :: proc(epfd: Fd, op: EPoll_Ctl_Opcode, fd: Fd, event: ^EPoll_Event) -> (Errno)

  // Wait for an I/O event on an epoll file descriptor. Available since Linux 2.6.
  epoll_pwait :: proc(epfd: Fd, events: [^]EPoll_Event, count: i32, timeout: i32, sigmask: ^Sig_Set) -> (i32, Errno)

  // Wait for an I/O event on an epoll file descriptor. Available since Linux 5.11.
  epoll_pwait2 :: proc(epfd: Fd, events: [^]EPoll_Event, count: i32, timeout: ^Time_Spec, sigmask: ^Sig_Set) -> (i32, Errno)

  // Wait for an I/O event on an epoll file descriptor.
  epoll_wait :: proc(epfd: Fd, events: [^]EPoll_Event, count: i32, timeout: i32) -> (i32, Errno)
  // Eventfd for `sys.linux`. Usage: `linux.eventfd(initval, flags)`. [Source](https://github.com/odin-lang/Odin/blob/master/core/sys/linux/sys.odin#L3113)
  eventfd :: proc(initval: u32, flags: Eventfd_Flags) -> (Fd, Errno)

  // Replace the current process with another program. Available since Linux 1.0. On ARM64 available since Linux 3.19.
  execve :: proc(name: cstring, argv: [^]cstring, envp: [^]cstring) -> (Errno)

  // Execute program relative to a directory file descriptor. Available since Linux 3.19.
  execveat :: proc(dirfd: Fd, name: cstring, argv: [^]cstring, envp: [^]cstring, flags: Execveat_Flags = {}) -> (Errno)

  // Exit the thread with a given exit code. Available since Linux 1.0.
  exit :: proc(code: i32) -> !

  // Exit the thread group. Available since Linux 2.6.
  exit_group :: proc(code: i32) -> !

  // Checks the user permissions for a file at specified dirfd. Available since Linux 2.6.16.
  faccessat :: proc(dirfd: Fd, name: cstring, mode: Mode = F_OK) -> (Errno)

  // Checks the user permissions for a file at specified dirfd (with flags). Available since Linux 5.8.
  faccessat2 :: proc(dirfd: Fd, name: cstring, mode: Mode = F_OK, flags: FD_Flags = FD_Flags{}) -> (Errno)

  // Change working directory to the directory specified by dirfd. Available since Linux 1.0.
  fchdir :: proc(fd: Fd) -> (Errno)

  // Change file permissions through a file descriptor. Available since Linux 1.0.
  fchmod :: proc(fd: Fd, mode: Mode) -> (Errno)

  // Change the file mode at a specified file descriptor. Available since Linux 2.6.16.
  fchmodat :: proc(dirfd: Fd, name: cstring, mode: Mode, flags: FD_Flags) -> (Errno)

  // Change ownership of a file by file descriptor. Available since Linux 1.0. On 32-bit architecvtures available since Linux 2.4.
  fchown :: proc(fd: Fd, uid: Uid, gid: Gid) -> (Errno)

  // Change the ownership of the file specified relative to directory. Available since Linux 2.6.16.
  fchownat :: proc(dirfd: Fd, name: cstring, uid: Uid, gid: Gid) -> (Errno)
  // Low-level add seals operation in `sys.linux`. Check the target platform’s fcntl conventions before interpreting the result.
  fcntl_add_seals :: proc(fd: Fd, cmd: FCntl_Command_ADD_SEALS, seal: Seal) -> (Errno)
  // Low-level dupfd operation in `sys.linux`. Check the target platform’s fcntl conventions before interpreting the result.
  fcntl_dupfd :: proc(fd: Fd, cmd: FCntl_Command_DUPFD, newfd: Fd) -> (Fd, Errno)
  // Low-level dupfd cloexec operation in `sys.linux`. Check the target platform’s fcntl conventions before interpreting the result.
  fcntl_dupfd_cloexec :: proc(fd: Fd, cmd: FCntl_Command_DUPFD_CLOEXEC, newfd: Fd) -> (Fd, Errno)
  // Low-level get file rw hint operation in `sys.linux`. Check the target platform’s fcntl conventions before interpreting the result.
  fcntl_get_file_rw_hint :: proc(fd: Fd, cmd: FCntl_Command_GET_FILE_RW_HINT, hint: ^RW_Hint) -> (Errno)
  // Low-level get rw hint operation in `sys.linux`. Check the target platform’s fcntl conventions before interpreting the result.
  fcntl_get_rw_hint :: proc(fd: Fd, cmd: FCntl_Command_GET_RW_HINT, hint: ^RW_Hint) -> (Errno)
  // Low-level get seals operation in `sys.linux`. Check the target platform’s fcntl conventions before interpreting the result.
  fcntl_get_seals :: proc(fd: Fd, cmd: FCntl_Command_GET_SEALS) -> (Seal, Errno)
  // Low-level getfd operation in `sys.linux`. Check the target platform’s fcntl conventions before interpreting the result.
  fcntl_getfd :: proc(fd: Fd, cmd: FCntl_Command_GETFD) -> (Fd, Errno)
  // Low-level getfl operation in `sys.linux`. Check the target platform’s fcntl conventions before interpreting the result.
  fcntl_getfl :: proc(fd: Fd, cmd: FCntl_Command_GETFL) -> (Open_Flags, Errno)
  // Low-level getlease operation in `sys.linux`. Check the target platform’s fcntl conventions before interpreting the result.
  fcntl_getlease :: proc(fd: Fd, cmd: FCntl_Command_GETLEASE) -> (FD_Lease, Errno)
  // Low-level getlk operation in `sys.linux`. Check the target platform’s fcntl conventions before interpreting the result.
  fcntl_getlk :: proc(fd: Fd, cmd: FCntl_Command_GETLK, lock: ^FLock) -> (Errno)
  // Low-level getown ex operation in `sys.linux`. Check the target platform’s fcntl conventions before interpreting the result.
  fcntl_getown_ex :: proc(fd: Fd, cmd: FCntl_Command_GETOWN_EX, owner: ^F_Owner) -> (Errno)
  // Low-level getpipe sz operation in `sys.linux`. Check the target platform’s fcntl conventions before interpreting the result.
  fcntl_getpipe_sz :: proc(fd: Fd, cmd: FCntl_Command_GETPIPE_SZ) -> (i32, Errno)
  // Low-level getsig operation in `sys.linux`. Check the target platform’s fcntl conventions before interpreting the result.
  fcntl_getsig :: proc(fd: Fd, cmd: FCntl_Command_GETSIG) -> (Signal, Errno)
  // Low-level notify operation in `sys.linux`. Check the target platform’s fcntl conventions before interpreting the result.
  fcntl_notify :: proc(fd: Fd, cmd: FCntl_Command_NOTIFY, notifications: FD_Notifications) -> (Errno)
  // Low-level set file rw hint operation in `sys.linux`. Check the target platform’s fcntl conventions before interpreting the result.
  fcntl_set_file_rw_hint :: proc(fd: Fd, cmd: FCntl_Command_SET_FILE_RW_HINT, hint: ^RW_Hint) -> (Errno)
  // Low-level set rw hint operation in `sys.linux`. Check the target platform’s fcntl conventions before interpreting the result.
  fcntl_set_rw_hint :: proc(fd: Fd, cmd: FCntl_Command_SET_RW_HINT, hint: ^RW_Hint) -> (Errno)
  // Low-level setfd operation in `sys.linux`. Check the target platform’s fcntl conventions before interpreting the result.
  fcntl_setfd :: proc(fd: Fd, cmd: FCntl_Command_SETFD, newfd: Fd) -> (Errno)
  // Low-level setfl operation in `sys.linux`. Check the target platform’s fcntl conventions before interpreting the result.
  fcntl_setfl :: proc(fd: Fd, cmd:  FCntl_Command_SETFL, flags: Open_Flags) -> (Errno)
  // Low-level setlease operation in `sys.linux`. Check the target platform’s fcntl conventions before interpreting the result.
  fcntl_setlease :: proc(fd: Fd, cmd: FCntl_Command_SETLEASE, lease: FD_Lease) -> (Errno)
  // Low-level setlk operation in `sys.linux`. Check the target platform’s fcntl conventions before interpreting the result.
  fcntl_setlk :: proc(fd: Fd, cmd: FCntl_Command_SETLK, lock: ^FLock) -> (Errno)
  // Low-level setlkw operation in `sys.linux`. Check the target platform’s fcntl conventions before interpreting the result.
  fcntl_setlkw :: proc(fd: Fd, cmd: FCntl_Command_SETLKW, lock: ^FLock) -> (Errno)
  // Low-level setown ex operation in `sys.linux`. Check the target platform’s fcntl conventions before interpreting the result.
  fcntl_setown_ex :: proc(fd: Fd, cmd: FCntl_Command_SETOWN_EX, owner: ^F_Owner) -> (Errno)
  // Low-level setpipe sz operation in `sys.linux`. Check the target platform’s fcntl conventions before interpreting the result.
  fcntl_setpipe_sz :: proc(fd: Fd, cmd: FCntl_Command_SETPIPE_SZ, sz: i32) -> (i32, Errno)
  // Low-level setsig operation in `sys.linux`. Check the target platform’s fcntl conventions before interpreting the result.
  fcntl_setsig :: proc(fd: Fd, cmd: FCntl_Command_SETSIG, sig: Signal) -> (Errno)

  // Synchronize the state of the file with the storage device. Similar to `fsync`, except does not flush the metadata. Available since Linux 2.0.
  fdatasync :: proc(fd: Fd) -> (Errno)

  // Retrieve an extended attribute Available since Linux 2.6.25
  fgetxattr :: proc(fd: Fd, name: cstring, value: rawptr, size: uint) -> (Errno)

  // List extended attribute names Available since Linux 2.6.25
  flistxattr :: proc(fd: Fd, list: cstring, size: uint) -> (Errno)

  // Apply or remove advisory lock on an open file. Available since Linux 2.0.
  flock :: proc(fd: Fd, operation: FLock_Op) -> (Errno)

  // Creates a copy of the running process. Available since Linux 1.0.
  fork :: proc() -> (Pid, Errno)

  // Remove an extended attribute Available since Linux 2.6.25
  fremovexattr :: proc(fd: Fd, name: cstring) -> (Errno)

  // Set an extended attribute value Available since Linux 2.6.25
  fsetxattr :: proc(fd: Fd, name: cstring, value: rawptr, size: uint, flags: i32) -> (Errno)

  // Get file status from file descriptor.
  fstat :: proc(fd: Fd, stat: ^Stat) -> (Errno)

  // Get information about a file at a specific directory. Available since Linux 2.6.16.
  fstatat :: proc(dirfd: Fd, name: cstring, stat: ^Stat, flags: FD_Flags) -> (Errno)

  // Query information about filesystem by file descriptor.
  fstatfs :: proc(fd: Fd, statfs: ^Stat_FS) -> (Errno)

  // Sync state of the file with the storage device. Available since Linux 1.0.
  fsync :: proc(fd: Fd) -> (Errno)

  // Truncate a file specified by file descriptor to specified length. On 32-bit architectures available since 2.4.
  ftruncate :: proc(fd: Fd, length: i64) -> (Errno)

  // / Constructor for the `futex_op` argument of a FUTEX_WAKE_OP call
  futex_op :: proc(arg_op: Futex_Arg_Op, cmp_op: Futex_Cmp_Op, op_arg: u32, cmp_arg: u32) -> u32

  // Wait on a futex until it's signaled.
  futex_wait :: proc(futex: ^Futex, op: Futex_Wait_Type, flags: Futex_Flags, val: u32, timeout: ^Time_Spec = nil) -> (Errno)

  // Wake up other threads on a futex n_wakeup specifies the number of processes to wakeup. Specify max(i32) to wake up all processes waiting
  futex_wake :: proc(futex: ^Futex, op: Futex_Wake_Type, flags: Futex_Flags, n_wakeup: i32) -> (int, Errno)

  // Wake up on bitset.
  futex_wake_bitset :: proc(futex: ^Futex, op: Futex_Wake_Bitset_Type, flags: Futex_Flags, n_wakeup: u32, mask: u32) -> (int, Errno)

  // Determine CPU and NUMA node on which the calling thread is running. Available since Linux 2.6.19.
  getcpu :: proc(cpu, node: ^u32) -> (Errno)

  // Get current working directory. Available since Linux 1.0.
  getcwd :: proc(buf: []u8) -> (int, Errno)

  // Retrieve the contents of the directory specified by dirfd. Returns the number of bytes written. Available since Linux 2.4.
  getdents :: proc(dirfd: Fd, buf: []u8) -> (int, Errno)

  // Get effective group ID. Available since Linux 1.0. On 32-bit platforms available since Linux 2.4.
  getegid :: proc() -> Gid

  // Get effective user ID. Available since Linux 1.0. On 32-bit platforms available since Linux 2.4.
  geteuid :: proc() -> Uid

  // Get real group ID. Available since Linux 1.0. On 32-bit platforms available since Linux 2.4.
  getgid :: proc() -> Gid

  // Get supplementary group IDs. Available since Linux 1.0. On 32-bit platforms available since Linux 2.4.
  getgroups :: proc(gids: []Gid) -> (int, Errno)

  // Get the value of an internal timer. Available since Linux 1.0.
  getitimer :: proc(which: ITimer_Which, cur: ^ITimer_Val) -> (Errno)

  // Get the name of the connected peer socket. Available since Linux 2.0.
  getpeername :: proc(sock: Fd, addr: ^Sock_Addr_Any) -> (Errno)

  // Get process group. Available since Linux 1.0.
  getpgid :: proc(pid: Pid) -> (Pid, Errno)

  // Get process group. Available since Linux 1.0.
  getpgrp :: proc() -> (Pid, Errno)

  // Returns the thread group ID of the current process. Note that it doesn't return the pid, despite it's name. Available since Linux 1.0.
  getpid :: proc() -> Pid

  // Get the parent process ID. Available since Linux 1.0.
  getppid :: proc() -> Pid

  // Get priority on user, process group or process. Available since Linux 1.0.
  getpriority :: proc(which: Priority_Which, who: i32) -> (i32, Errno)
  // Getrandom for `sys.linux`. Usage: `linux.getrandom(buf, flags)`. [Source](https://github.com/odin-lang/Odin/blob/master/core/sys/linux/sys.odin#L3261)
  getrandom :: proc(buf: []u8, flags: Get_Random_Flags) -> (int, Errno)

  // Get real, effective and saved group id. Available since Linux 2.2. On 32-bit platforms available since Linux 2.4.
  getresgid :: proc(real: ^Gid, effective: ^Gid, saved: ^Gid) -> (Errno)

  // Get real, effective and saved user id. Available since Linux 2.2. On 32-bit platforms available since Linux 2.4.
  getresuid :: proc(real: ^Uid, effective: ^Uid, saved: ^Uid) -> (Errno)

  // Get limits on resources. Available since Linux 1.0.
  getrlimit :: proc(kind: RLimit_Kind, resource: ^RLimit) -> (Errno)

  // Get resource usage. Available since Linux 1.0.
  getrusage :: proc(who: RUsage_Who, rusage: ^RUsage) -> (Errno)

  // Get session ID of the calling process. Available since Linux 2.0.
  getsid :: proc(pid: Pid) -> (Pid, Errno)

  // Get socket name (aka it's bound address). Available since Linux 2.0.
  getsockname :: proc(sock: Fd, addr: ^Sock_Addr_Any) -> (Errno)
  // Getsockopt base for `sys.linux`. Usage: `linux.getsockopt_base(sock, level, opt, val)`. [Source](https://github.com/odin-lang/Odin/blob/master/core/sys/linux/sys.odin#L748)
  getsockopt_base :: proc(sock: Fd, level: int, opt: Socket_Option, val: $T) -> (int, Errno)
  // Getsockopt sock for `sys.linux`. Usage: `linux.getsockopt_sock(sock, level, opt, val)`. [Source](https://github.com/odin-lang/Odin/blob/master/core/sys/linux/sys.odin#L759)
  getsockopt_sock :: proc(sock: Fd, level: Socket_API_Level_Sock, opt: Socket_Option, val: $T) -> (int, Errno)
  // Getsockopt TCP for `sys.linux`. Usage: `linux.getsockopt_tcp(sock, level, opt, val)`. [Source](https://github.com/odin-lang/Odin/blob/master/core/sys/linux/sys.odin#L767)
  getsockopt_tcp :: proc(sock: Fd, level: Socket_API_Level_TCP, opt: Socket_TCP_Option, val: $T) -> (int, Errno)
  // Getsockopt UDP for `sys.linux`. Usage: `linux.getsockopt_udp(sock, level, opt, val)`. [Source](https://github.com/odin-lang/Odin/blob/master/core/sys/linux/sys.odin#L775)
  getsockopt_udp :: proc(sock: Fd, level: Socket_API_Level_UDP, opt: Socket_UDP_Option, val: $T) -> (int, Errno)

  // Returns the thread ID of the current process This is what the kernel calls "pid". Let me insert a tiny rant here, this terminology is confusing: sometimes pid refers to a thread, and other times it refers to a thread group (process group?) Anyway, this syscall is available since Linux 1.0
  gettid :: proc() -> Pid

  // Get current time. Available since Linux 1.0.
  gettimeofday :: proc(tv: ^Time_Val) -> (Errno)

  // Get real user ID. Available since Linux 1.0. On 32-bit platforms available since Linux 2.4.
  getuid :: proc() -> Uid

  // Retrieve an extended attribute Available since Linux 2.6.25
  getxattr :: proc(path: cstring, name: cstring, value: rawptr, size: uint) -> (Errno)

  // Load a kernel module Available since Linux 2.2
  init_module :: proc(module_image: rawptr, size: u32, param_values: cstring) -> (Errno)
  // Inotify add watch for `sys.linux`. Usage: `linux.inotify_add_watch(fd, pathname, mask)`. [Source](https://github.com/odin-lang/Odin/blob/master/core/sys/linux/sys.odin#L2909)
  inotify_add_watch :: proc(fd: Fd, pathname: cstring, mask: Inotify_Event_Mask) -> (Wd, Errno)
  // Inotify init for `sys.linux`. [Source](https://github.com/odin-lang/Odin/blob/master/core/sys/linux/sys.odin#L2894)
  inotify_init :: proc() -> (Fd, Errno)
  // Inotify init1 for `sys.linux`. Usage: `linux.inotify_init1(flags)`. [Source](https://github.com/odin-lang/Odin/blob/master/core/sys/linux/sys.odin#L2904)
  inotify_init1 :: proc(flags: Inotify_Init_Flags) -> (Fd, Errno)
  // Inotify rm watch for `sys.linux`. Usage: `linux.inotify_rm_watch(fd, wd)`. [Source](https://github.com/odin-lang/Odin/blob/master/core/sys/linux/sys.odin#L2914)
  inotify_rm_watch :: proc(fd: Fd, wd: Wd) -> (Errno)

  // Initiate and/or complete I/O using the shared submission and completion queues.
  io_uring_enter :: proc(fd: Fd, to_submit: u32, min_complete: u32, flags: IO_Uring_Enter_Flags, sig: ^Sig_Set) -> (int, Errno)

  // Initiate and.or complete I/O using the shared submission and completion queues.
  io_uring_enter2 :: proc(fd: Fd, to_submit: u32, min_complete: u32, flags: IO_Uring_Enter_Flags, arg: ^IO_Uring_Getevents_Arg) -> (int, Errno)

  // Register files or user buffers for asynchronous I/O.
  io_uring_register :: proc(fd: Fd, opcode: IO_Uring_Register_Opcode, arg: rawptr, nr_args: u32) -> Errno

  // Setup a context for performing asynchronous I/O.
  io_uring_setup :: proc(entries: u32, params: ^IO_Uring_Params) -> (Fd, Errno)

  // Control devices. The ioctl syscall is a bit special because its argument is usually a pointer to some driver-specific structure. The request value is device-specific. Consult your LibC implementation's ioctls.h file to learn more. The returned value of ioctl *may* be an error code value instead of a memory address depending on the request type. Available since Linux 1.0.
  ioctl :: proc(fd: Fd, request: u32, arg: uintptr) -> (uintptr)

  // Send signal to a process. Available since Linux 1.0.
  kill :: proc(pid: Pid, signal: Signal) -> (Errno)

  // Change ownership of a file. Unlike chown, if a file is a symlink dooesn't dereference it. Available since Linux 1.0. On 32-bit architectures available since Linux 2.4. On ARM64 available since Linux 2.6.16.
  lchown :: proc(name: cstring, uid: Uid, gid: Gid) -> (Errno)

  // Retrieve an extended attribute Available since Linux 2.6.25
  lgetxattr :: proc(path: cstring, name: cstring, value: rawptr, size: uint) -> (Errno)

  // Create a hard link on a file. Available since Linux 1.0. On ARM64 available since Linux 2.6.16.
  link :: proc(target: cstring, linkpath: cstring) -> (Errno)

  // Creates a hard link on a file relative to specified dirfd. Available since Linux 2.6.16.
  linkat :: proc(target_dirfd: Fd, oldpath: cstring, link_dirfd: Fd, link: cstring, flags: FD_Flags) -> (Errno)

  // Marks the socket as a socket that listen to connections using accept(2). Available since Linux 2.0.
  listen :: proc(sock: Fd, queue_len: i32) -> (Errno)

  // List extended attribute names Available since Linux 2.6.25
  listxattr :: proc(path: cstring, list: cstring, size: uint) -> (Errno)

  // List extended attribute names Available since Linux 2.6.25
  llistxattr :: proc(path: cstring, list: cstring, size: uint) -> (Errno)

  // Remove an extended attribute Available since Linux 2.6
  lremovexattr :: proc(path: cstring, name: cstring) -> (Errno)

  // Seek the file stream to specified offset. Available since Linux 1.0. On 32-bit platforms available since Linux 1.2.
  lseek :: proc(fd: Fd, off: i64, whence: Seek_Whence) -> (i64, Errno)

  // Set an extended attribute value Available since Linux 2.6.25
  lsetxattr :: proc(path: cstring, name: cstring, value: rawptr, size: uint, flags: i32) -> (Errno)

  // Get information about the file that's potentially a symbolic link The information is returned in a struct pointed to by `stat` parameter. The difference with stat, fstat is that if the file is a symbolic link, stat and fstat will dereference the link. lstat doesn't dereference symlinks.
  lstat :: proc(filename: cstring, stat: ^Stat) -> (Errno)

  // Give advice about use of memory. Available since Linux 2.4.
  madvise :: proc(addr: rawptr, size: uint, advice: MAdvice) -> (Errno)

  // Create an anonymous file. Available since Linux 3.17.
  memfd_create :: proc(name: cstring, flags: Memfd_Create_Flags) -> (Fd, Errno)

  // Determine if pages are resident in memory. Available since Linux 2.4.
  mincore :: proc(addr: rawptr, size: uint, vec: []b8) -> (Errno)

  // Creates a directory. Available since Linux 1.0. On ARM64 available since Linux 2.6.16.
  mkdir :: proc(name: cstring, mode: Mode) -> (Errno)

  // Create a directory relative to specified dirfd. Available since Linux 2.6.16.
  mkdirat :: proc(dirfd: Fd, name: cstring, mode: Mode) -> (Errno)

  // Create a special or ordinary file.
  mknod :: proc(name: cstring, mode: Mode, dev: Dev) -> (Errno)

  // Create a special or ordinary file wrt given directory specified by dirfd. Available since Linux 2.6.16.
  mknodat :: proc(dirfd: Fd, name: cstring, mode: Mode, dev: Dev) -> (Errno)

  // Lock memory. Available since Linux 2.0. If flags specified, available since Linux 4.4.
  mlock :: proc(addr: rawptr, size: uint, flags: MLock_Flags = {}) -> (Errno)

  // Lock all memory. Available since Linux 2.0.
  mlockall :: proc(flags: MLock_Flags = {}) -> (Errno)

  // Map files into memory. Available since Linux 1.0. On 32-bit platforms since Linux 1.0.
  mmap :: proc(addr: uintptr, size: uint, prot: Mem_Protection, flags: Map_Flags, fd: Fd = Fd(-1), offset: i64 = 0) -> (rawptr, Errno)

  // Mount filesystem Available since Linux 1.0
  mount :: proc(source: cstring, target: cstring, filesystemtype: cstring, mountflags: Mount_Flags, data: rawptr) -> (Errno)

  // Protect memory region. Available since Linux 1.0.
  mprotect :: proc(addr: rawptr, size: uint, prot: Mem_Protection) -> (Errno)

  // Remap a virtual memory address. Available since Linux 2.0.
  mremap :: proc(old_addr: rawptr, old_size: uint, new_size: uint, flags: MRemap_Flags, new_addr: uintptr = 0) -> (rawptr, Errno)

  // SystemV message control operations. Available since Linux 2.0.
  msgctl :: proc(key: Key, cmd: IPC_Cmd, buf: ^Msqid_DS) -> (int, Errno)

  // Get SystemV message queue identifier. Available since Linux 2.0.
  msgget :: proc(key: Key, flags: IPC_Flags) -> (Key, Errno)

  // Receive a message from a SystemV message queue. Available since Linux 2.0.
  msgrcv :: proc(key: Key, buf: rawptr, size: int, type: uint, flags: IPC_Flags) -> (int, Errno)

  // Send message to a SystemV message queue. Available since Linux 2.0.
  msgsnd :: proc(key: Key, buf: rawptr, size: int, flags: IPC_Flags) -> (Errno)

  // Sync file with memory map. Available since Linux 2.0.
  msync :: proc(addr: rawptr, size: uint, flags: MSync_Flags) -> (Errno)

  // Unlock memory. Available since Linux 2.0.
  munlock :: proc(addr: rawptr, size: uint) -> (Errno)

  // Unlock all memory. Available since Linux 2.0.
  munlockall :: proc() -> (Errno)

  // Unmap memory. Available since Linux 1.0.
  munmap :: proc(addr: rawptr, size: uint) -> (Errno)

  // High-resolution sleep. Available since Linux 2.0.
  nanosleep :: proc(req: ^Time_Spec, rem: ^Time_Spec) -> (Errno)

  // Open file, get the file descriptor Available since Linux 1.0. On ARM64 available since Linux 2.6.16.
  open :: proc(name: cstring, flags: Open_Flags, mode: Mode = {}) -> (Fd, Errno)

  // Open file at the specified file descriptor. Available since Linux 2.6.16.
  openat :: proc(fd: Fd, name: cstring, flags: Open_Flags, mode: Mode = {}) -> (Fd, Errno)

  // Open file at the specified file descriptor, with `how` controlling the flags, the mode and how the path is resolved (e.g. `RESOLVE_BENEATH`). Available since Linux 5.6.
  openat2 :: proc(dirfd: Fd, name: cstring, how: ^Open_How) -> (Fd, Errno)

  // Wait until the next signal is delivered. Available since Linux 1.0. On ARM64 available since Linux 2.6.16.
  pause :: proc()

  // Set up performance monitoring. Available since Linux 2.6.31.
  perf_event_open :: proc(attr: ^Perf_Event_Attr, pid: Pid, cpu: int, group_fd: Fd, flags: Perf_Flags = {}) -> (Fd, Errno)

  // Set the process execution domain. Available since Linux 1.2.
  personality :: proc(personality: uint) -> (uint, Errno)

  // Get a file descriptor from another process. - `fd` refers to a file descriptor number to get. - `flags` must be zero. Available since Linux 5.3.
  pidfd_getfd :: proc(pidfd: Pid_FD, fd: Fd, flags: i32 = 0) -> (Fd, Errno)

  // Creates a new PID file descriptor. The process identified by `pid` must be a pid group leader. The returned `pidfd` has `CLOEXEC` semantics. Available since Linux 5.3.
  pidfd_open :: proc(pid: Pid, flags: Pid_FD_Flags) -> (Pid_FD, Errno)

  // Create a pipe Available since Linux 2.6.27
  pipe2 :: proc(pipes: ^[2]Fd, flags: Open_Flags) -> (Errno)

  // Change the root mount Available since Linux 2.3.41
  pivot_root :: proc(new_root: cstring, old_root: cstring) -> (Errno)

  // Wait on event on a file descriptor. Available since Linux 2.2.
  poll :: proc(fds: []Poll_Fd, timeout: i32) -> (i32, Errno)

  // Wait for events on a file descriptor. Available since Linux 2.6.16.
  ppoll :: proc(fds: []Poll_Fd, timeout: ^Time_Spec, sigmask: ^Sig_Set) -> (i32, Errno)

  // Operations on a process or thread Available since Linux 2.1.57
  prctl :: proc(op: i32, args: ..uint) -> (Errno)

  // Read the file at a specified offset. Note, it is not an error to return less bytes than requested. Available since Linux 2.2.
  pread :: proc(fd: Fd, buf: []u8, offset: i64) -> (int, Errno)
  // Low-level attach operation in `sys.linux`. Check the target platform’s ptrace conventions before interpreting the result.
  ptrace_attach :: proc(rq: PTrace_Attach_Type, pid: Pid) -> (Errno)
  // Low-level cont operation in `sys.linux`. Check the target platform’s ptrace conventions before interpreting the result.
  ptrace_cont :: proc(rq: PTrace_Cont_Type, pid: Pid, sig: Signal) -> (Errno)
  // Low-level detach operation in `sys.linux`. Check the target platform’s ptrace conventions before interpreting the result.
  ptrace_detach :: proc(rq: PTrace_Detach_Type, pid: Pid, sig: Signal) -> (Errno)
  // Low-level geteventmsg operation in `sys.linux`. Check the target platform’s ptrace conventions before interpreting the result.
  ptrace_geteventmsg :: proc(rq: PTrace_Geteventmsg_Type, pid: Pid, msg: ^uint) -> (Errno)
  // Low-level getfpregs operation in `sys.linux`. Check the target platform’s ptrace conventions before interpreting the result.
  ptrace_getfpregs :: proc(rq: PTrace_Getfpregs_Type, pid: Pid, buf: ^User_FP_Regs) -> (Errno)
  // Low-level getfpxregs operation in `sys.linux`. Check the target platform’s ptrace conventions before interpreting the result.
  ptrace_getfpxregs :: proc(rq: PTrace_Getfpxregs_Type, pid: Pid, buf: ^User_FPX_Regs) -> (Errno)
  // Low-level getregs operation in `sys.linux`. Check the target platform’s ptrace conventions before interpreting the result.
  ptrace_getregs :: proc(rq: PTrace_Getregs_Type, pid: Pid, buf: ^User_Regs) -> (Errno)
  // Low-level getregset operation in `sys.linux`. Check the target platform’s ptrace conventions before interpreting the result.
  ptrace_getregset :: proc(rq: PTrace_Getregset_Type, pid: Pid, note: PTrace_Note_Type, buf: ^IO_Vec) -> (Errno)
  // Low-level getsiginfo operation in `sys.linux`. Check the target platform’s ptrace conventions before interpreting the result.
  ptrace_getsiginfo :: proc(rq: PTrace_Getsiginfo_Type, pid: Pid, si: ^Sig_Info) -> (Errno)
  // Low-level getsigmask operation in `sys.linux`. Check the target platform’s ptrace conventions before interpreting the result.
  ptrace_getsigmask :: proc(rq: PTrace_Getsigmask_Type, pid: Pid, sigmask: ^Sig_Set) -> (Errno)
  // Low-level interrupt operation in `sys.linux`. Check the target platform’s ptrace conventions before interpreting the result.
  ptrace_interrupt :: proc(rq: PTrace_Interrupt_Type, pid: Pid) -> (Errno)
  // Low-level listen operation in `sys.linux`. Check the target platform’s ptrace conventions before interpreting the result.
  ptrace_listen :: proc(rq: PTrace_Listen_Type, pid: Pid) -> (Errno)
  // Low-level peek operation in `sys.linux`. Check the target platform’s ptrace conventions before interpreting the result.
  ptrace_peek :: proc(rq: PTrace_Peek_Type, pid: Pid, addr: uintptr) -> (uint, Errno)
  // Low-level peeksiginfo operation in `sys.linux`. Check the target platform’s ptrace conventions before interpreting the result.
  ptrace_peeksiginfo :: proc(rq: PTrace_Peeksiginfo_Type, pid: Pid, si: ^Sig_Info) -> (Errno)
  // Low-level poke operation in `sys.linux`. Check the target platform’s ptrace conventions before interpreting the result.
  ptrace_poke :: proc(rq: PTrace_Poke_Type, pid: Pid, addr: uintptr, data: uint) -> (Errno)
  // Low-level seize operation in `sys.linux`. Check the target platform’s ptrace conventions before interpreting the result.
  ptrace_seize :: proc(rq: PTrace_Seize_Type, pid: Pid, opt: PTrace_Options) -> (Errno)
  // Low-level setfpregs operation in `sys.linux`. Check the target platform’s ptrace conventions before interpreting the result.
  ptrace_setfpregs :: proc(rq: PTrace_Setfpregs_Type, pid: Pid, buf: ^User_FP_Regs) -> (Errno)
  // Low-level setfpxregs operation in `sys.linux`. Check the target platform’s ptrace conventions before interpreting the result.
  ptrace_setfpxregs :: proc(rq: PTrace_Setfpxregs_Type, pid: Pid, buf: ^User_FPX_Regs) -> (Errno)
  // Low-level setoptions operation in `sys.linux`. Check the target platform’s ptrace conventions before interpreting the result.
  ptrace_setoptions :: proc(rq: PTrace_Setoptions_Type, pid: Pid, options: PTrace_Options) -> (Errno)
  // Low-level setregs operation in `sys.linux`. Check the target platform’s ptrace conventions before interpreting the result.
  ptrace_setregs :: proc(rq: PTrace_Setregs_Type, pid: Pid, buf: ^User_Regs) -> (Errno)
  // Low-level setregset operation in `sys.linux`. Check the target platform’s ptrace conventions before interpreting the result.
  ptrace_setregset :: proc(rq: PTrace_Setregset_Type, pid: Pid, note: PTrace_Note_Type, buf: ^IO_Vec) -> (Errno)
  // Low-level setsigmask operation in `sys.linux`. Check the target platform’s ptrace conventions before interpreting the result.
  ptrace_setsigmask :: proc(rq: PTrace_Setsigmask_Type, pid: Pid, sigmask: ^Sig_Set) -> (Errno)
  // Low-level singlestep operation in `sys.linux`. Check the target platform’s ptrace conventions before interpreting the result.
  ptrace_singlestep :: proc(rq: PTrace_Singlestep_Type, pid: Pid, sig: Signal) -> (Errno)
  // Low-level syscall operation in `sys.linux`. Check the target platform’s ptrace conventions before interpreting the result.
  ptrace_syscall :: proc(rq: PTrace_Syscall_Type, pid: Pid, sig: Signal) -> (Errno)
  // Low-level sysemu operation in `sys.linux`. Check the target platform’s ptrace conventions before interpreting the result.
  ptrace_sysemu :: proc(rq: PTrace_Sysemu_Type, pid: Pid, sig: Signal) -> (Errno)
  // Low-level sysemu singlestep operation in `sys.linux`. Check the target platform’s ptrace conventions before interpreting the result.
  ptrace_sysemu_singlestep :: proc(rq: PTrace_Sysemu_Singlestep_Type, pid: Pid, sig: Signal) -> (Errno)
  // Low-level traceme operation in `sys.linux`. Check the target platform’s ptrace conventions before interpreting the result.
  ptrace_traceme :: proc(rq: PTrace_Traceme_Type) -> (Errno)

  // Read the file at a specified offset. Note, it is not an error to return less bytes than requested. Available since Linux 2.2.
  pwrite :: proc(fd: Fd, buf: []u8, offset: i64) -> (int, Errno)

  // Manipulate disk quotas Available since Linux 2.0
  quotactl :: proc(op: i32, special: cstring, id: i32, addr: rawptr) -> (Errno)

  // Read data from file into the buffer Returns the number of bytes successfully read, which may be less than the size of the buffer even if the termination is successfull. Available since Linux 1.0. Before Linux 3.14, this operation is not atomic (i.e. not thread safe).
  read :: proc(fd: Fd, buf: []u8) -> (bytes_read: int, err: Errno)

  // Initiate a file readahead into page cache Available since Linux 2.1
  readahead :: proc(fd: Fd, offset: int, count: uint) -> (Errno)

  // Read the value of a symbolic link. Available since Linux 1.0. On arm64 available since Linux 2.6.16.
  readlink :: proc(name: cstring, buf: []u8) -> (int, Errno)

  // Read the value of a symbolic link at given dirfd. Available since Linux 2.6.16.
  readlinkat :: proc(dirfd: Fd, name: cstring, buf: []u8) -> (int, Errno)

  // Read the data from file into multiple buffers. Available since Linux 2.0.
  readv :: proc(fd: Fd, iov: []IO_Vec) -> (int, Errno)

  // Reboot or enable/disable Ctrl-Alt-Del Available since Linux 1.0
  reboot :: proc(magic: Reboot_Magic, magic2: Reboot_Magic, op: Reboot_Operation, arg: rawptr) -> (Errno)
  // Read a datagram into `buf`, optionally recording its sender. Check the byte count and error before using the received portion of the buffer.
  recvfrom :: proc(sock: Fd, buf: []u8, flags: Socket_Msg, addr: ^$T) -> (int, Errno)

  // Receive multiple messages from a socket. Available since Linux 2.6.33.
  recvmmsg :: proc(sock: Fd, msg_vec: []MMsg_Hdr, flags: Socket_Msg) -> (int, Errno)

  // Receive a message on a socket. Available since Linux 2.0.
  recvmsg :: proc(sock: Fd, msghdr: ^Msg_Hdr, flags: Socket_Msg) -> (int, Errno)

  // Remove an extended attribute Available since Linux 2.6.25
  removexattr :: proc(path: cstring, name: cstring) -> (Errno)

  // Rename (move) the file. Available since Linux 1.0. On ARM64 available since Linux 2.6.16. On riscv64 uses renameat2 because that arch never got renameat.
  rename :: proc(old: cstring, new: cstring) -> (Errno)

  // Rename the file with names relative to the specified dirfd's. Available since Linux 2.6.16.
  renameat :: proc(oldfd: Fd, old: cstring, newfd: Fd, new: cstring) -> (Errno)

  // Rename the file with names relative to the specified dirfd's with other options. Available since Linux 3.15.
  renameat2 :: proc(oldfd: Fd, old: cstring, newfd: Fd, new: cstring, flags: Rename_Flags) -> (Errno)

  // Remove a directory specified by name. Available since Linux 1.0. On ARM64 available since Linux 2.6.16.
  rmdir :: proc(name: cstring) -> (Errno)

  // Alter an action taken by a process.
  rt_sigaction :: proc(sig: Signal, sigaction: ^Sig_Action, old_sigaction: ^Sig_Action) -> Errno

  // Examine pending signals. Available since Linux 2.2.
  rt_sigpending :: proc(sigs: ^Sig_Set) -> Errno

  // Examime and alter blocked signals. Available since Linux 2.2.
  rt_sigprocmask :: proc(mask_kind: Sig_Mask_Kind, new_set: ^Sig_Set, old_set: ^Sig_Set) -> Errno

  // Send signal information to a process. Available since Linux 2.2.
  rt_sigqueueinfo :: proc(pid: Pid, sig: Signal, si: ^Sig_Info) -> (Errno)

  // Returns from signal handlers on some archs.
  rt_sigreturn :: proc() -> !

  // Replace the signal mask for a value with the new mask until a signal is received. Available since Linux 2.2.
  rt_sigsuspend :: proc(sigset: ^Sig_Set) -> Errno

  // Synchronously wait for queued signals. Available since Linux 2.2.
  rt_sigtimedwait :: proc(sigs: ^Sig_Set, info: ^Sig_Info, time_sus: ^Time_Spec) -> (Signal, Errno)

  // / Send signal information to a thread / Available since Linux 2.2
  rt_tgsigqueueinfo :: proc(tgid: Pid, pid: Pid, sig: Signal, si: ^Sig_Info) -> (Errno)

  // Get static priority range. Available since Linux 2.0.
  sched_get_priority_max :: proc(policy: i32) -> (i32, Errno)

  // Get static priority range. Available since Linux 2.0.
  sched_get_priority_min :: proc(policy: i32) -> (i32, Errno)

  // Get a thread's CPU affinity mask. Available since Linux 2.6.
  sched_getaffinity :: proc(pid: Pid, cpusetsize: uint, mask: rawptr) -> (int, Errno)

  // Get scheduling policy and attributes. Available since Linux 3.14.
  sched_getattr :: proc(pid: Pid, attr: ^Sched_Attr, size: u32, flags: Sched_Attr_Flags) -> (Errno)

  // Get scheduling parameters. Available since Linux 2.0.
  sched_getparam :: proc(pid: Pid, param: ^Sched_Param) -> (Errno)

  // Get scheduling policy/parameters. Available since Linux 2.0.
  sched_getscheduler :: proc(pid: Pid, policy: i32, param: ^Sched_Param) -> (i32, Errno)

  // get the SCHED_RR interval for the named process. Available since Linux 2.0.
  sched_rr_get_interval :: proc(pid: Pid, tp: ^Time_Spec) -> (Errno)

  // Set a thread's CPU affinity mask. Available since Linux 2.6.
  sched_setaffinity :: proc(pid: Pid, cpusetsize: uint, mask: rawptr) -> (int, Errno)

  // Set scheduling policy and attributes. Available since Linux 3.14.
  sched_setattr :: proc(pid: Pid, attr: ^Sched_Attr, flags: Sched_Attr_Flags) -> (Errno)

  // Set scheduling parameters. Available since Linux 2.0.
  sched_setparam :: proc(pid: Pid, param: ^Sched_Param) -> (Errno)

  // Set scheduling policy/parameters. Available since Linux 2.0.
  sched_setscheduler :: proc(pid: Pid, policy: i32, param: ^Sched_Param) -> (Errno)

  // Yield the processor. Available since Linux 2.0.
  sched_yield :: proc()
  // Semctl3 for `sys.linux`. Usage: `linux.semctl3(key, semnum, cmd)`. [Source](https://github.com/odin-lang/Odin/blob/master/core/sys/linux/sys.odin#L904)
  semctl3 :: proc(key: Key, semnum: i32, cmd: IPC_Cmd) -> (int, Errno)
  // Semctl4 for `sys.linux`. Usage: `linux.semctl4(key, semnum, cmd, semun)`. [Source](https://github.com/odin-lang/Odin/blob/master/core/sys/linux/sys.odin#L909)
  semctl4 :: proc(key: Key, semnum: i32, cmd: IPC_Cmd, semun: ^Sem_Un) -> (int, Errno)

  // Get a SystemV semaphore set identifier. Available since Linux 2.0.
  semget :: proc(key: Key, n: i32, flags: IPC_Flags) -> (Key, Errno)

  // SystemV semaphore operations. Available since Linux 2.0.
  semop :: proc(key: Key, ops: []Sem_Buf) -> (Errno)

  // Transfer the data between file descriptors. Available since Linux 2.2. On 32-bit platforms available since Linux 2.6.
  sendfile :: proc(out_fd: Fd, in_fd: Fd, offset: ^i64, count: uint) -> (int, Errno)

  // Send multiple messages on a socket. Available since Linux 3.0.
  sendmmsg :: proc(sock: Fd, msg_vec: []MMsg_Hdr, flags: Socket_Msg) -> (int, Errno)

  // Send a message on a socket. Available since Linux 2.0.
  sendmsg :: proc(sock: Fd, msghdr: ^Msg_Hdr, flags: Socket_Msg) -> (int, Errno)
  // Sendto for `sys.linux`. Usage: `linux.sendto(sock, buf, flags, addr)`. [Source](https://github.com/odin-lang/Odin/blob/master/core/sys/linux/sys.odin#L590)
  sendto :: proc(sock: Fd, buf: []u8, flags: Socket_Msg, addr: ^$T) -> (int, Errno)

  // Set the address of the futex that's gonna be waken when. current thread terminates. Available since Linux 2.6.
  set_tid_address :: proc(tidptr: ^u32)

  // Set domain name. Note: to get the domain name, use `uname` syscall. Available since Linux 2.2.
  setdomainname :: proc(name: string) -> (Errno)

  // Set effective group id. If the process is privileged also sets real group id. Available since Linux 1.0. On 32-bit platforms available since Linux 2.4.
  setgid :: proc(gid: Gid) -> (Errno)

  // Set supplementary group IDs. Available since Linux 1.0. On 32-bit platforms available since Linux 2.4.
  setgroups :: proc(gids: []Gid) -> (Errno)

  // Set hostname. Note: to get the host name, use `uname` syscall. Available since Linux 1.0.
  sethostname :: proc(hostname: string) -> (Errno)

  // Set the value of an internal timer. Available since Linux 1.0.
  setitimer :: proc(which: ITimer_Which, new: ^ITimer_Val, old: ^ITimer_Val) -> (Errno)

  // Set process group. Available since Linux 1.0.
  setpgid :: proc(pid: Pid, pgid: Pid) -> (Errno)

  // Set priority on user, process group or process. Available since Linux 1.0.
  setpriority :: proc(which: Priority_Which, who: i32, prio: i32) -> (Errno)

  // Set real and/or effective group id. If any of the arguments is -1, the corresponding id is not changed. Available since Linux 1.0. On 32-bit platforms available since Linux 2.4.
  setregid :: proc(real: Gid, effective: Gid) -> (Errno)

  // Set real, effective and/or saved group id. If any of the arguments is -1, the corresponding id is not changed. Available since Linux 2.2. On 32-bit platforms available since Linux 2.4.
  setresgid :: proc(real: Gid, effective: Gid, saved: Uid) -> (Errno)

  // Set real, effective and/or saved user id. If any of the arguments is -1, the corresponding id is not changed. Available since Linux 2.2. On 32-bit platforms available since Linux 2.4.
  setresuid :: proc(real: Uid, effective: Uid, saved: Uid) -> (Errno)

  // Set real and/or effective user id. If any of the arguments is -1, the corresponding id is not changed. Available since Linux 1.0. On 32-bit platforms available since Linux 2.4.
  setreuid :: proc(real: Uid, effective: Uid) -> (Errno)

  // Set limits on resources. Available since Linux 1.0.
  setrlimit :: proc(kind: RLimit_Kind, resource: ^RLimit) -> (Errno)

  // Create a session and set the process group ID. Available since Linux 2.0.
  setsid :: proc() -> (Pid, Errno)
  // Set a socket option at the specified protocol level. The value pointer and length must describe the type expected by that option.
  setsockopt_base :: proc(sock: Fd, level: int, opt: int, val: $T) -> (Errno)
  // Setsockopt sock for `sys.linux`. Usage: `linux.setsockopt_sock(sock, level, opt, val)`. [Source](https://github.com/odin-lang/Odin/blob/master/core/sys/linux/sys.odin#L713)
  setsockopt_sock :: proc(sock: Fd, level: Socket_API_Level_Sock, opt: Socket_Option, val: $T) -> (Errno)
  // Setsockopt TCP for `sys.linux`. Usage: `linux.setsockopt_tcp(sock, level, opt, val)`. [Source](https://github.com/odin-lang/Odin/blob/master/core/sys/linux/sys.odin#L721)
  setsockopt_tcp :: proc(sock: Fd, level: Socket_API_Level_TCP, opt: Socket_TCP_Option, val: $T) -> (Errno)
  // Setsockopt UDP for `sys.linux`. Usage: `linux.setsockopt_udp(sock, level, opt, val)`. [Source](https://github.com/odin-lang/Odin/blob/master/core/sys/linux/sys.odin#L729)
  setsockopt_udp :: proc(sock: Fd, level: Socket_API_Level_UDP, opt: Socket_UDP_Option, val: $T) -> (Errno)

  // Set Time Available since Linux 1.0
  settimeofday :: proc(tv: ^Time_Val) -> (Errno)

  // Set effective User ID. Available since Linux 1.0. On 32-bit platforms available since Linux 2.4.
  setuid :: proc(uid: Uid) -> (Errno)

  // Set an extended attribute value Available since Linux 2.6.25
  setxattr :: proc(path: cstring, name: cstring, value: rawptr, size: uint, flags: i32) -> (Errno)

  // SystemV shared memory segment operations. Available since Linux 2.0.
  shmat :: proc(key: Key, addr: rawptr, flags: IPC_Flags) -> (rawptr, Errno)
  // Shmctl ds for `sys.linux`. Usage: `linux.shmctl_ds(key, cmd, buf)`. [Source](https://github.com/odin-lang/Odin/blob/master/core/sys/linux/sys.odin#L397)
  shmctl_ds :: proc(key: Key, cmd: IPC_Cmd, buf: ^Shmid_DS) -> (Errno)
  // Shmctl info for `sys.linux`. Usage: `linux.shmctl_info(key, cmd, buf)`. [Source](https://github.com/odin-lang/Odin/blob/master/core/sys/linux/sys.odin#L402)
  shmctl_info :: proc(key: Key, cmd: IPC_Cmd, buf: ^Shm_Info) -> (int, Errno)

  // SystemV shared memory operations. Available since Linux 2.0.
  shmdt :: proc(shmaddr: rawptr) -> (Errno)

  // Allocate a SystemV shared memory segment. Available since Linux 2.0.
  shmget :: proc(key: Key, size: uint, flags: IPC_Flags) -> (Key, Errno)

  // Shutdown a socket. Available since Linux 2.0.
  shutdown :: proc(sock: Fd, how: Shutdown_How) -> (Errno)

  // Set or get signal stack context. Available since Linux 2.2.
  sigaltstack :: proc(stack: ^Sig_Stack, old_stack: ^Sig_Stack) -> (Errno)

  // Create a socket file descriptor. Available since Linux 2.0.
  socket :: proc(domain: Address_Family, socktype: Socket_Type, sockflags: Socket_FD_Flags, protocol: Protocol) -> (Fd, Errno)

  // Create a pair of connected sockets. Available since Linux 2.0.
  socketpair :: proc(domain: Protocol_Family, type: Socket_Type, proto: Protocol, pair: ^[2]Fd) -> (Errno)

  // Transfer the data between file descriptors. Available since Linux 2.6.17.
  splice :: proc(fd_in: Fd, off_in: ^i64, fd_out: Fd, off_out: ^i64, len: uint, flags: Splice_Flags) -> (int, Errno)

  // Get file status.
  stat :: proc(filename: cstring, stat: ^Stat) -> (Errno)

  // Query information about filesystem.
  statfs :: proc(path: cstring, statfs: ^Stat_FS) -> (Errno)

  // Query extended information about the file
  statx :: proc(dir: Fd, pathname: cstring, flags: FD_Flags, mask: Statx_Mask, statx: ^Statx) -> (Errno)

  // Stop swapping to file/device Available since Linux 2.0
  swapoff :: proc(path: cstring) -> (Errno)

  // Start swapping to file/device Available since Linux 2.0
  swapon :: proc(path: cstring, swapflags: Swap_Flags) -> (Errno)

  // Create a symbolic link. Available since Linux 1.0. On arm64 available since Linux 2.6.16.
  symlink :: proc(target: cstring, linkpath: cstring) -> (Errno)

  // Create a symbolic link at specified dirfd. Available since Linux 2.6.16.
  symlinkat :: proc(target: cstring, dirfd: Fd, linkpath: cstring) -> (Errno)

  // Commit filesystem caches to disk Available since Linux 1.0.
  sync :: proc() -> (Errno)

  // Get information about the system. Available since Linux 1.0.
  sysinfo :: proc(sysinfo: ^Sys_Info) -> (Errno)

  // Read or clear kernel message ring buffer. Available since Linux 1.0.
  syslog :: proc(act: Syslog_Action, buf: []u8) -> (int, Errno)

  // Transfer the data between file descriptors. Available since Linux 2.6.16.
  tee :: proc(fd_in: Fd, fd_out: Fd, len: uint, flags: Splice_Flags) -> (int, Errno)

  // Send a signal to a specific thread in a thread group. Available since Linux 2.6.
  tgkill :: proc(tgid, tid: Pid, sig: Signal) -> (Errno)

  // Get current time in seconds. Available since Linux 1.0.
  time :: proc(tloc: ^uint) -> (Errno)

  // Create POSIX per-process timer. Available since Linux 2.6.
  timer_create :: proc(clock_id: Clock_Id, sigevent: ^Sig_Event, timer: ^Timer) -> (Errno)

  // Delete a POSIX per-process timer. Available since Linux 2.6.
  timer_delete :: proc(timer: Timer) -> (Errno)

  // Get overrun count of the POSIX per-process timer. Available since Linux 2.6.
  timer_getoverrun :: proc(timer: Timer) -> (int, Errno)

  // Get the state of the POSIX per-process timer. Available since Linux 2.6.
  timer_gettime :: proc(timer: Timer, curr_value: ^ITimer_Spec) -> (Errno)

  // Arm/disarm the state of the POSIX per-process timer. Available since Linux 2.6.
  timer_settime :: proc(timer: Timer, flags: ITimer_Flags, #no_alias new_value, old_value: ^ITimer_Spec) -> (Errno)

  // Create Linux file descriptor based timer. Available since Linux 2.6.25
  timerfd_create :: proc(clock_id: Clock_Id, flags: Open_Flags) -> (Fd, Errno)

  // Get the state of the Linux file descriptor based timer. Available since Linux 2.6.25
  timerfd_gettime :: proc(fd: Fd, curr_value: ^ITimer_Spec) -> Errno

  // Arm/disarm the state of the Linux file descriptor based timer. Available since Linux 2.6.25
  timerfd_settime :: proc(fd: Fd, flags: ITimer_Flags, new_value: ^ITimer_Spec, old_value: ^ITimer_Spec) -> Errno

  // Get current process times. Available since Linux 1.0.
  times :: proc(tms: ^Tms) -> (Errno)

  // Truncate a file to specified length. Available since Linux 1.0. On 32-bit architectures available since Linux 2.4.
  truncate :: proc(name: cstring, length: i64) -> (Errno)

  // Set file mode creation mask. Available since Linux 1.0.
  umask :: proc(mask: Mode) -> Mode

  // Unmount filesystem Available since Linux 2.1
  umount2 :: proc(target: cstring, flags: Umount2_Flags) -> (Errno)

  // Get system information. Available since Linux 1.0.
  uname :: proc(uts_name: ^UTS_Name) -> (Errno)

  // Delete a name, and possible a file it refers to. Available since Linux 1.0. On ARM64 available since Linux 2.6.16.
  unlink :: proc(name: cstring) -> (Errno)

  // Remove a directory entry relative to a directory file descriptor. Available since Linux 2.6.16.
  unlinkat :: proc(dirfd: Fd, name: cstring, flags: FD_Flags) -> (Errno)

  // Change file timestamps with nanosecond precision. *utimes** must point to an array of two `Time_Spec`'s. The "utime" is the last access time, the second is last modification time. Available since Linux 2.6.22.
  utimensat :: proc(dirfd: Fd, name: cstring, utimes: [^]Time_Spec, flags: FD_Flags) -> (Errno)

  // Create a child process and block parent. Available since Linux 2.2.
  vfork :: proc() -> Pid

  // Virtually hangup the current terminal Available since Linux 1.0.
  vhangup :: proc() -> (Errno)

  // Wait for the process to change state. Available since Linux 1.0.
  wait4 :: proc(pid: Pid, status: ^u32, options: Wait_Options, rusage: ^RUsage) -> (Pid, Errno)

  // Wait on process, process group or pid file descriptor. Available since Linux 2.6.10.
  waitid :: proc(id_type: Id_Type, id: Id, sig_info: ^Sig_Info, options: Wait_Options, rusage: ^RUsage) -> (Errno)

  // Write the data from a buffer into the file Returns the number of bytes successfully written, which may be less than the size of the buffer, even if the termination is successfull When using direct I/O, error doesn't mean the write has failed. Partial data may have been written. If .Eintr is returned, the write operation has failed due to interrupt. You'll probably need to restart this syscall
  write :: proc(fd: Fd, buf: []u8) -> (bytes_written: int, err: Errno)

  // Write the data from multiple buffers into a file. Available since Linux 2.0.
  writev :: proc(fd: Fd, iov: []IO_Vec) -> (int, Errno)

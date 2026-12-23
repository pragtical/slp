import "core:sys/unix"

// Use `import "core:sys/unix"` for unix support. The module provides `get_errno`, `sys_accept`, `sys_access` and `sys_bind`.
package unix
  // Read errno for `unix`.
  get_errno :: proc(res: int) -> i32
  // Low-level accept operation in `sys.unix`. Check the target platform’s sys conventions before interpreting the result.
  sys_accept :: proc(sd: int, addr: rawptr, len: rawptr) -> int
  // Low-level access operation in `sys.unix`. Check the target platform’s sys conventions before interpreting the result.
  sys_access :: proc(path: cstring, mask: int) -> int
  // Low-level bind operation in `sys.unix`. Check the target platform’s sys conventions before interpreting the result.
  sys_bind :: proc(sd: int, addr: rawptr, len: i32) -> int
  // Low-level chdir operation in `sys.unix`. Check the target platform’s sys conventions before interpreting the result.
  sys_chdir :: proc(path: cstring) -> int
  // Low-level chmod operation in `sys.unix`. Check the target platform’s sys conventions before interpreting the result.
  sys_chmod :: proc(path: cstring, mode: uint) -> int
  // Low-level chown operation in `sys.unix`. Check the target platform’s sys conventions before interpreting the result.
  sys_chown :: proc(path: cstring, user: int, group: int) -> int
  // Low-level close operation in `sys.unix`. Check the target platform’s sys conventions before interpreting the result.
  sys_close :: proc(fd: int) -> int
  // Low-level connect operation in `sys.unix`. Check the target platform’s sys conventions before interpreting the result.
  sys_connect :: proc(sd: int, addr: rawptr, len: i32) -> int
  // Low-level dup2 operation in `sys.unix`. Check the target platform’s sys conventions before interpreting the result.
  sys_dup2 :: proc(oldfd: int, newfd: int) -> int
  // Low-level fchdir operation in `sys.unix`. Check the target platform’s sys conventions before interpreting the result.
  sys_fchdir :: proc(fd: int) -> int
  // Low-level fchmod operation in `sys.unix`. Check the target platform’s sys conventions before interpreting the result.
  sys_fchmod :: proc(fd: int, mode: uint) -> int
  // Low-level fchown operation in `sys.unix`. Check the target platform’s sys conventions before interpreting the result.
  sys_fchown :: proc(fd: int, user: int, group: int) -> int
  // Low-level fcntl operation in `sys.unix`. Check the target platform’s sys conventions before interpreting the result.
  sys_fcntl :: proc(fd: int, cmd: int, arg: int) -> int
  // Low-level fork operation in `sys.unix`. Check the target platform’s sys conventions before interpreting the result.
  sys_fork :: proc() -> int
  // Low-level fstat operation in `sys.unix`. Check the target platform’s sys conventions before interpreting the result.
  sys_fstat :: proc(fd: int, stat: rawptr) -> int
  // Low-level fsync operation in `sys.unix`. Check the target platform’s sys conventions before interpreting the result.
  sys_fsync :: proc(fd: int) -> int
  // Low-level ftruncate operation in `sys.unix`. Check the target platform’s sys conventions before interpreting the result.
  sys_ftruncate :: proc(fd: int, length: i64) -> int
  // Low-level getcwd operation in `sys.unix`. Check the target platform’s sys conventions before interpreting the result.
  sys_getcwd :: proc(buf: rawptr, size: uint) -> int
  // Low-level getdents64 operation in `sys.unix`. Check the target platform’s sys conventions before interpreting the result.
  sys_getdents64 :: proc(fd: int, dirent: rawptr, count: int) -> int
  // Low-level getrandom operation in `sys.unix`. Check the target platform’s sys conventions before interpreting the result.
  sys_getrandom :: proc(buf: [^]byte, buflen: uint, flags: int) -> int
  // Low-level gettid operation in `sys.unix`. Check the target platform’s sys conventions before interpreting the result.
  sys_gettid :: proc() -> int
  // Low-level lchown operation in `sys.unix`. Check the target platform’s sys conventions before interpreting the result.
  sys_lchown :: proc(path: cstring, user: int, group: int) -> int
  // Low-level link operation in `sys.unix`. Check the target platform’s sys conventions before interpreting the result.
  sys_link :: proc(old_name: cstring, new_name: cstring) -> int
  // Low-level listen operation in `sys.unix`. Check the target platform’s sys conventions before interpreting the result.
  sys_listen :: proc(sd: int, backlog: int) -> int
  // Low-level lseek operation in `sys.unix`. Check the target platform’s sys conventions before interpreting the result.
  sys_lseek :: proc(fd: int, offset: i64, whence: int) -> i64
  // Low-level lstat operation in `sys.unix`. Check the target platform’s sys conventions before interpreting the result.
  sys_lstat :: proc(path: cstring, stat: rawptr) -> int
  // Low-level madvise operation in `sys.unix`. Check the target platform’s sys conventions before interpreting the result.
  sys_madvise :: proc(addr: rawptr, length: uint, advice: int) -> int
  // Low-level mkdir operation in `sys.unix`. Check the target platform’s sys conventions before interpreting the result.
  sys_mkdir :: proc(path: cstring, mode: uint) -> int
  // Low-level mkdirat operation in `sys.unix`. Check the target platform’s sys conventions before interpreting the result.
  sys_mkdirat :: proc(dfd: int, path: cstring, mode: uint) -> int
  // Low-level mknod operation in `sys.unix`. Check the target platform’s sys conventions before interpreting the result.
  sys_mknod :: proc(path: cstring, mode: uint, dev: int) -> int
  // Low-level mknodat operation in `sys.unix`. Check the target platform’s sys conventions before interpreting the result.
  sys_mknodat :: proc(dfd: int, path: cstring, mode: uint, dev: int) -> int
  // Low-level mmap operation in `sys.unix`. Check the target platform’s sys conventions before interpreting the result.
  sys_mmap :: proc(addr: rawptr, length: uint, prot, flags, fd: int, offset: uintptr) -> int
  // Low-level mprotect operation in `sys.unix`. Check the target platform’s sys conventions before interpreting the result.
  sys_mprotect :: proc(addr: rawptr, length: uint, prot: int) -> int
  // Low-level mremap operation in `sys.unix`. Check the target platform’s sys conventions before interpreting the result.
  sys_mremap :: proc(addr: rawptr, old_length, new_length: uint, flags: int, new_addr: rawptr = nil) -> int
  // Low-level munmap operation in `sys.unix`. Check the target platform’s sys conventions before interpreting the result.
  sys_munmap :: proc(addr: rawptr, length: uint) -> int
  // Low-level open operation in `sys.unix`. Check the target platform’s sys conventions before interpreting the result.
  sys_open :: proc(path: cstring, flags: int, mode: uint = 0o000) -> int
  // Low-level openat operation in `sys.unix`. Check the target platform’s sys conventions before interpreting the result.
  sys_openat :: proc(dfd: int, path: cstring, flags: int, mode: uint = 0o000) -> int
  // Low-level perf event open operation in `sys.unix`. Check the target platform’s sys conventions before interpreting the result.
  sys_perf_event_open :: proc(event_attr: rawptr, pid: i32, cpu: i32, group_fd: i32, flags: u32) -> int
  // Low-level personality operation in `sys.unix`. Check the target platform’s sys conventions before interpreting the result.
  sys_personality :: proc(persona: u64) -> int
  // Low-level pipe2 operation in `sys.unix`. Check the target platform’s sys conventions before interpreting the result.
  sys_pipe2 :: proc(fds: rawptr, flags: int) -> int
  // Low-level poll operation in `sys.unix`. Check the target platform’s sys conventions before interpreting the result.
  sys_poll :: proc(fds: rawptr, nfds: uint, timeout: int) -> int
  // Low-level ppoll operation in `sys.unix`. Check the target platform’s sys conventions before interpreting the result.
  sys_ppoll :: proc(fds: rawptr, nfds: uint, timeout: rawptr, sigmask: rawptr, sigsetsize: uint) -> int
  // Low-level pread operation in `sys.unix`. Check the target platform’s sys conventions before interpreting the result.
  sys_pread :: proc(fd: int, buf: rawptr, size: uint, offset: i64) -> int
  // Low-level pwrite operation in `sys.unix`. Check the target platform’s sys conventions before interpreting the result.
  sys_pwrite :: proc(fd: int, buf: rawptr, size: uint, offset: i64) -> int
  // Low-level read operation in `sys.unix`. Check the target platform’s sys conventions before interpreting the result.
  sys_read :: proc(fd: int, buf: rawptr, size: uint) -> int
  // Low-level readlink operation in `sys.unix`. Check the target platform’s sys conventions before interpreting the result.
  sys_readlink :: proc(path: cstring, buf: rawptr, bufsiz: uint) -> int
  // Low-level recvfrom operation in `sys.unix`. Check the target platform’s sys conventions before interpreting the result.
  sys_recvfrom :: proc(sd: int, buf: rawptr, len: uint, flags: int, addr: rawptr, alen: uintptr) -> i64
  // Low-level rename operation in `sys.unix`. Check the target platform’s sys conventions before interpreting the result.
  sys_rename :: proc(old, new: cstring) -> int
  // Low-level rmdir operation in `sys.unix`. Check the target platform’s sys conventions before interpreting the result.
  sys_rmdir :: proc(path: cstring) -> int
  // Low-level sendto operation in `sys.unix`. Check the target platform’s sys conventions before interpreting the result.
  sys_sendto :: proc(sd: int, buf: rawptr, len: uint, flags: int, addr: rawptr, alen: i32) -> i64
  // Low-level setsockopt operation in `sys.unix`. Check the target platform’s sys conventions before interpreting the result.
  sys_setsockopt :: proc(sd: int, level: int, optname: int, optval: rawptr, optlen: i32) -> int
  // Low-level shutdown operation in `sys.unix`. Check the target platform’s sys conventions before interpreting the result.
  sys_shutdown :: proc(sd: int, how: int) -> int
  // Low-level socket operation in `sys.unix`. Check the target platform’s sys conventions before interpreting the result.
  sys_socket :: proc(domain: int, type: int, protocol: int) -> int
  // Low-level stat operation in `sys.unix`. Check the target platform’s sys conventions before interpreting the result.
  sys_stat :: proc(path: cstring, stat: rawptr) -> int
  // Low-level symlink operation in `sys.unix`. Check the target platform’s sys conventions before interpreting the result.
  sys_symlink :: proc(old_name: cstring, new_name: cstring) -> int
  // Low-level truncate operation in `sys.unix`. Check the target platform’s sys conventions before interpreting the result.
  sys_truncate :: proc(path: cstring, length: i64) -> int
  // Low-level unlink operation in `sys.unix`. Check the target platform’s sys conventions before interpreting the result.
  sys_unlink :: proc(path: cstring) -> int
  // Low-level unlinkat operation in `sys.unix`. Check the target platform’s sys conventions before interpreting the result.
  sys_unlinkat :: proc(dfd: int, path: cstring, flag: int = 0) -> int

  // NOTE: Unsure about if this works directly on 32 bit archs. It may need 32 bit version of the time struct. As of Linux 5.1, there is a utimensat_time64 function. Maybe use this in the future?
  sys_utimensat :: proc(dfd: int, path: cstring, times: rawptr, flags: int) -> int
  // Low-level write operation in `sys.unix`. Check the target platform’s sys conventions before interpreting the result.
  sys_write :: proc(fd: int, buf: rawptr, size: uint) -> int
  // Sysctl for `sys.unix`. Check `ok` before reading the other returned values. [Source](https://github.com/odin-lang/Odin/blob/master/core/sys/unix/sysctl_darwin.odin#L10)
  sysctl :: proc(mib: []i32, val: ^$T) -> (ok: bool)
  // Sysctlbyname for `sys.unix`. Check `ok` before reading the other returned values. [Source](https://github.com/odin-lang/Odin/blob/master/core/sys/unix/sysctl_darwin.odin#L36)
  sysctlbyname :: proc(name: cstring, val: ^$T) -> (ok: bool)

use sys;

// Import `sys` to use these exported functions.
export namespace sys {

  // Obtains a human-friendly reading of an `errno` (e.g. "Operation not
  // permitted"). The return value may be statically allocated.
  // Build selector `+dragonfly`.
  export fn strerror(err: errno) str;

  // Gets the programmer-friendly name for an `errno` (e.g. EPERM). The return
  // value may be statically allocated.
  // Build selector `+dragonfly`.
  export fn errname(err: errno) str;

  // Use `sys::alarm(sec: uint)` after importing `sys`. The result has type `uint`.
  // Build selector `+dragonfly`.
  export fn alarm(sec: uint) uint;

  // Use `sys::sigwait(set: *sigset, sig: *int)` after importing `sys`. The result has type `(void | errno)`.
  // Build selector `+dragonfly`.
  export fn sigwait(set: *sigset, sig: *int) (void | errno);

  // Use `sys::sigemptyset(set: *sigset)` after importing `sys`. The result has type `void`.
  // Build selector `+dragonfly`.
  export fn sigemptyset(set: *sigset) void;

  // Use `sys::sigaddset(set: *sigset, signum: int)` after importing `sys`. The result has type `(void | errno)`.
  // Build selector `+dragonfly`.
  export fn sigaddset(set: *sigset, signum: int) (void | errno);

  // Use `sys::sigdelset(set: *sigset, signum: int)` after importing `sys`. The result has type `(void | errno)`.
  // Build selector `+dragonfly`.
  export fn sigdelset(set: *sigset, signum: int) (void | errno);

  // Use `sys::sigismember(set: *sigset, signum: int)` after importing `sys`. The result has type `(bool | errno)`.
  // Build selector `+dragonfly`.
  export fn sigismember(set: *sigset, signum: int) (bool | errno);

  // Use `sys::sigfillset(set: *sigset)` after importing `sys`. The result has type `(void | errno)`.
  // Build selector `+dragonfly`.
  export fn sigfillset(set: *sigset) (void | errno);

  // Use `sys::syscall(num: u64, args: u64...)` after importing `sys`. The result has type `u64`.
  // Build selector `+dragonfly`.
  export fn syscall(num: u64, args: u64...) u64;

  // Use `sys::read(fd: int, buf: *opaque, count: size)` after importing `sys`. The result has type `(size | errno)`.
  // Build selector `+dragonfly`.
  export fn read(fd: int, buf: *opaque, count: size) (size | errno);

  // Use `sys::write(fd: int, buf: *const opaque, count: size)` after importing `sys`. The result has type `(size | errno)`.
  // Build selector `+dragonfly`.
  export fn write(fd: int, buf: *const opaque, count: size) (size | errno);

  // Use `sys::readv(fd: int, iov: const *[*]iovec, iovcnt: int)` after importing `sys`. The result has type `(size | errno)`.
  // Build selector `+dragonfly`.
  export fn readv(fd: int, iov: const *[*]iovec, iovcnt: int) (size | errno);

  // Use `sys::writev(fd: int, iov: const *[*]iovec, iovcnt: int)` after importing `sys`. The result has type `(size | errno)`.
  // Build selector `+dragonfly`.
  export fn writev(fd: int, iov: const *[*]iovec, iovcnt: int) (size | errno);

  // Use `sys::close(fd: int)` after importing `sys`. The result has type `(void | errno)`.
  // Build selector `+dragonfly`.
  export fn close(fd: int) (void | errno);

  // Use `sys::lseek(fd: int, off: i64, whence: int)` after importing `sys`. The result has type `(i64 | errno)`.
  // Build selector `+dragonfly`.
  export fn lseek(fd: int, off: i64, whence: int) (i64 | errno);

  // Use `sys::ftruncate(fd: int, ln: off_t)` after importing `sys`. The result has type `(void | errno)`.
  // Build selector `+dragonfly`.
  export fn ftruncate(fd: int, ln: off_t) (void | errno);

  // Use `sys::truncate(path: path, ln: off_t)` after importing `sys`. The result has type `(void | errno)`.
  // Build selector `+dragonfly`.
  export fn truncate(path: path, ln: off_t) (void | errno);

  // Use `sys::pipe2(pipefd: *[2]int, flags: int)` after importing `sys`. The result has type `(void | errno)`.
  // Build selector `+dragonfly`.
  export fn pipe2(pipefd: *[2]int, flags: int) (void | errno);

  // Use `sys::ioctl(fd: int, req: u64, arg: ioctl_arg)` after importing `sys`. The result has type `(int | errno)`.
  // Build selector `+dragonfly`.
  export fn ioctl(fd: int, req: u64, arg: ioctl_arg) (int | errno);

  // Use `sys::openat(dirfd: int, path: path, flags: int, mode: uint)` after importing `sys`. The result has type `(int | errno)`.
  // Build selector `+dragonfly`.
  export fn openat(dirfd: int, path: path, flags: int, mode: uint) (int | errno);

  // Use `sys::open(path: str, flags: int, mode: uint)` after importing `sys`. The result has type `(int | errno)`.
  // Build selector `+dragonfly`.
  export fn open(path: str, flags: int, mode: uint) (int | errno);

  // Use `sys::unlink(path: path)` after importing `sys`. The result has type `(void | errno)`.
  // Build selector `+dragonfly`.
  export fn unlink(path: path) (void | errno);

  // Use `sys::renameat(olddirfd: int, oldpath: str, newdirfd: int, newpath: str)` after importing `sys`. The result has type `(void | errno)`.
  // Build selector `+dragonfly`.
  export fn renameat(olddirfd: int, oldpath: str, newdirfd: int, newpath: str) (void | errno);

  // Use `sys::unlinkat(dirfd: int, path: path, flags: int)` after importing `sys`. The result has type `(void | errno)`.
  // Build selector `+dragonfly`.
  export fn unlinkat(dirfd: int, path: path, flags: int) (void | errno);

  // Use `sys::fstatat(fd: int, path: path, stat: *st, flag: int)` after importing `sys`. The result has type `(void | errno)`.
  // Build selector `+dragonfly`.
  export fn fstatat(fd: int, path: path, stat: *st, flag: int) (void | errno);

  // Use `sys::fstat(fd: int, stat: *st)` after importing `sys`. The result has type `(errno | void)`.
  // Build selector `+dragonfly`.
  export fn fstat(fd: int, stat: *st) (errno | void);

  // Use `sys::readlinkat(dirfd: int, path: path, buf: []u8)` after importing `sys`. The result has type `(size | errno)`.
  // Build selector `+dragonfly`.
  export fn readlinkat(dirfd: int, path: path, buf: []u8) (size | errno);

  // Use `sys::mkdirat(dirfd: int, path: path, mode: uint)` after importing `sys`. The result has type `(void | errno)`.
  // Build selector `+dragonfly`.
  export fn mkdirat(dirfd: int, path: path, mode: uint) (void | errno);

  // Use `sys::fchmod(fd: int, mode: uint)` after importing `sys`. The result has type `(void | errno)`.
  // Build selector `+dragonfly`.
  export fn fchmod(fd: int, mode: uint) (void | errno);

  // Use `sys::fchmodat(dirfd: int, path: path, mode: uint, flags: int)` after importing `sys`. The result has type `(void | errno)`.
  // Build selector `+dragonfly`.
  export fn fchmodat(dirfd: int, path: path, mode: uint, flags: int) (void | errno);

  // Use `sys::fchown(fd: int, uid: uint, gid: uint)` after importing `sys`. The result has type `(void | errno)`.
  // Build selector `+dragonfly`.
  export fn fchown(fd: int, uid: uint, gid: uint) (void | errno);

  // Use `sys::fchownat(dirfd: int, path: path, uid: uint, gid: uint, flags: int)` after importing `sys`. The result has type `(void | errno)`.
  // Build selector `+dragonfly`.
  export fn fchownat(dirfd: int, path: path, uid: uint, gid: uint, flags: int) (void | errno);

  // Use `sys::utimensat(dirfd: int, path: str, ts: *[2]timespec, flags: int)` after importing `sys`. The result has type `(void | errno)`.
  // Build selector `+dragonfly`.
  export fn utimensat(dirfd: int, path: str, ts: *[2]timespec, flags: int) (void | errno);

  // Use `sys::futimens(fd: int, ts: *[2]timespec)` after importing `sys`. The result has type `(void | errno)`.
  // Build selector `+dragonfly`.
  export fn futimens(fd: int, ts: *[2]timespec) (void | errno);

  // Use `sys::faccessat(dirfd: int, path: path, mode: int, flags: int)` after importing `sys`. The result has type `(bool | errno)`.
  // Build selector `+dragonfly`.
  export fn faccessat(dirfd: int, path: path, mode: int, flags: int) (bool | errno);

  // The use of this function is discouraged, as it can create race conditions.
  // TOCTOU is preferred: attempt to simply use the resource you need and handle
  // any access errors which occur.
  // Build selector `+dragonfly`.
  export fn access(path: path, mode: int) (bool | errno);

  // Use `sys::getdents(dirfd: int, buf: *opaque, nbytes: size)` after importing `sys`. The result has type `(size | errno)`.
  // Build selector `+dragonfly`.
  export fn getdents(dirfd: int, buf: *opaque, nbytes: size) (size | errno);

  // The return value is statically allocated and must be duplicated before
  // calling getcwd again.
  // Build selector `+dragonfly`.
  export fn getcwd() (*const u8 | errno);

  // Use `sys::fchdir(fd: int)` after importing `sys`. The result has type `(void | errno)`.
  // Build selector `+dragonfly`.
  export fn fchdir(fd: int) (void | errno);

  // Use `sys::chdir(path: path)` after importing `sys`. The result has type `(void | errno)`.
  // Build selector `+dragonfly`.
  export fn chdir(path: path) (void | errno);

  // Use `sys::chroot(path: path)` after importing `sys`. The result has type `(void | errno)`.
  // Build selector `+dragonfly`.
  export fn chroot(path: path) (void | errno);

  // Use `sys::mmap(addr: nullable *opaque, length: size, prot: uint, flags: uint, fd: int, offs: size)` after importing `sys`. The result has type `(errno | *opaque)`.
  // Build selector `+dragonfly`.
  export fn mmap(addr: nullable *opaque, length: size, prot: uint, flags: uint, fd: int, offs: size) (errno | *opaque);

  // Use `sys::munmap(addr: *opaque, length: size)` after importing `sys`. The result has type `(void | errno)`.
  // Build selector `+dragonfly`.
  export fn munmap(addr: *opaque, length: size) (void | errno);

  // Use `sys::exit(status: int)` after importing `sys`. The result has type `never`.
  // Build selector `+dragonfly`.
  export fn exit(status: int) never;

  // Use `sys::kill(pid: pid_t, signal: int)` after importing `sys`. The result has type `(void | errno)`.
  // Build selector `+dragonfly`.
  export fn kill(pid: pid_t, signal: int) (void | errno);

  // Use `sys::fork()` after importing `sys`. The result has type `(pid_t | void | errno)`.
  // Build selector `+dragonfly`.
  export fn fork() (pid_t | void | errno);

  // Use `sys::fexecve(fd: int, argv: *[*]nullable *const u8, envp: *[*]nullable *const u8)` after importing `sys`. The result has type `errno`.
  // Build selector `+dragonfly`.
  export fn fexecve(fd: int, argv: *[*]nullable *const u8, envp: *[*]nullable *const u8) errno;

  // Use `sys::wait4(pid: pid_t, wstatus: nullable *int, options: int, rusage: nullable *rusage)` after importing `sys`. The result has type `(int | errno)`.
  // Build selector `+dragonfly`.
  export fn wait4(pid: pid_t, wstatus: nullable *int, options: int, rusage: nullable *rusage) (int | errno);

  // Use `sys::wifexited(status: int)` after importing `sys`. The result has type `bool`.
  // Build selector `+dragonfly`.
  export fn wifexited(status: int) bool;

  // Use `sys::wexitstatus(status: int)` after importing `sys`. The result has type `int`.
  // Build selector `+dragonfly`.
  export fn wexitstatus(status: int) int;

  // Use `sys::wtermsig(status: int)` after importing `sys`. The result has type `int`.
  // Build selector `+dragonfly`.
  export fn wtermsig(status: int) int;

  // Use `sys::wifsignaled(status: int)` after importing `sys`. The result has type `bool`.
  // Build selector `+dragonfly`.
  export fn wifsignaled(status: int) bool;

  // Use `sys::getpid()` after importing `sys`. The result has type `pid_t`.
  // Build selector `+dragonfly`.
  export fn getpid() pid_t;

  // Use `sys::getppid()` after importing `sys`. The result has type `pid_t`.
  // Build selector `+dragonfly`.
  export fn getppid() pid_t;

  // Use `sys::getpgrp()` after importing `sys`. The result has type `pid_t`.
  // Build selector `+dragonfly`.
  export fn getpgrp() pid_t;

  // Use `sys::getpgid(pid: pid_t)` after importing `sys`. The result has type `(pid_t | errno)`.
  // Build selector `+dragonfly`.
  export fn getpgid(pid: pid_t) (pid_t | errno);

  // Use `sys::getsid(pid: pid_t)` after importing `sys`. The result has type `(pid_t | errno)`.
  // Build selector `+dragonfly`.
  export fn getsid(pid: pid_t) (pid_t | errno);

  // Use `sys::getpriority(which: int, who: id_t)` after importing `sys`. The result has type `(int | errno)`.
  // Build selector `+dragonfly`.
  export fn getpriority(which: int, who: id_t) (int | errno);

  // Use `sys::setpriority(which: int, who: id_t, prio: int)` after importing `sys`. The result has type `(void | errno)`.
  // Build selector `+dragonfly`.
  export fn setpriority(which: int, who: id_t, prio: int) (void | errno);

  // Use `sys::umask(mode: mode_t)` after importing `sys`. The result has type `(mode_t | errno)`.
  // Build selector `+dragonfly`.
  export fn umask(mode: mode_t) (mode_t | errno);

  // Use `sys::setresuid(uid: uid_t, euid: uid_t, suid: uid_t)` after importing `sys`. The result has type `(void | errno)`.
  // Build selector `+dragonfly`.
  export fn setresuid(uid: uid_t, euid: uid_t, suid: uid_t) (void | errno);

  // Use `sys::setresgid(gid: gid_t, egid: gid_t, sgid: gid_t)` after importing `sys`. The result has type `(void | errno)`.
  // Build selector `+dragonfly`.
  export fn setresgid(gid: gid_t, egid: gid_t, sgid: gid_t) (void | errno);

  // Use `sys::getgroups(gids: []gid_t)` after importing `sys`. The result has type `(uint | errno)`.
  // Build selector `+dragonfly`.
  export fn getgroups(gids: []gid_t) (uint | errno);

  // Use `sys::setgroups(gids: []gid_t)` after importing `sys`. The result has type `(void | errno)`.
  // Build selector `+dragonfly`.
  export fn setgroups(gids: []gid_t) (void | errno);

  // Use `sys::getresuid(uid: *uid_t, euid: *uid_t, suid: *uid_t)` after importing `sys`. The result has type `(void | errno)`.
  // Build selector `+dragonfly`.
  export fn getresuid(uid: *uid_t, euid: *uid_t, suid: *uid_t) (void | errno);

  // Use `sys::getresgid(gid: *gid_t, egid: *gid_t, sgid: *gid_t)` after importing `sys`. The result has type `(void | errno)`.
  // Build selector `+dragonfly`.
  export fn getresgid(gid: *gid_t, egid: *gid_t, sgid: *gid_t) (void | errno);

  // Use `sys::clock_gettime(clock_id: int, tp: *timespec)` after importing `sys`. The result has type `(void | errno)`.
  // Build selector `+dragonfly`.
  export fn clock_gettime(clock_id: int, tp: *timespec) (void | errno);

  // Use `sys::clock_settime(clock_id: int, tp: *const timespec)` after importing `sys`. The result has type `(void | errno)`.
  // Build selector `+dragonfly`.
  export fn clock_settime(clock_id: int, tp: *const timespec) (void | errno);

  // Use `sys::nanosleep(req: *const timespec, rem: *timespec)` after importing `sys`. The result has type `(void | errno)`.
  // Build selector `+dragonfly`.
  export fn nanosleep(req: *const timespec, rem: *timespec) (void | errno);

  // Use `sys::clock_nanosleep(clock_id: int, flags: int, requested: *timespec, remaining: *timespec)` after importing `sys`. The result has type `(void | errno)`.
  // Build selector `+dragonfly`.
  export fn clock_nanosleep(clock_id: int, flags: int, requested: *timespec, remaining: *timespec) (void | errno);

  // Use `sys::getrandom(buf: *opaque, bufln: size, flags: uint)` after importing `sys`. The result has type `(size | errno)`.
  // Build selector `+dragonfly`.
  export fn getrandom(buf: *opaque, bufln: size, flags: uint) (size | errno);

  // Use `sys::fcntl(fd: int, cmd: int, arg: fcntl_arg)` after importing `sys`. The result has type `(int | errno)`.
  // Build selector `+dragonfly`.
  export fn fcntl(fd: int, cmd: int, arg: fcntl_arg) (int | errno);

  // Use `sys::ppoll(fds: *[*]pollfd, nfds: nfds_t, timeout: const nullable *timespec, sigmask: const nullable *sigset)` after importing `sys`. The result has type `(int | errno)`.
  // Build selector `+dragonfly`.
  export fn ppoll(fds: *[*]pollfd, nfds: nfds_t, timeout: const nullable *timespec, sigmask: const nullable *sigset) (int | errno);

  // Use `sys::poll(fds: *[*]pollfd, nfds: nfds_t, timeout: int)` after importing `sys`. The result has type `(int | errno)`.
  // Build selector `+dragonfly`.
  export fn poll(fds: *[*]pollfd, nfds: nfds_t, timeout: int) (int | errno);

  // Use `sys::socket(domain: int, type_: int, protocol: int)` after importing `sys`. The result has type `(int | errno)`.
  // Build selector `+dragonfly`.
  export fn socket(domain: int, type_: int, protocol: int) (int | errno);

  // Use `sys::socketpair(domain: int, type_: int, protocol: int, sv: *[*]int)` after importing `sys`. The result has type `(int | errno)`.
  // Build selector `+dragonfly`.
  export fn socketpair(domain: int, type_: int, protocol: int, sv: *[*]int) (int | errno);

  // Use `sys::connect(sockfd: int, addr: *const sockaddr, addrlen: u32)` after importing `sys`. The result has type `(void | errno)`.
  // Build selector `+dragonfly`.
  export fn connect(sockfd: int, addr: *const sockaddr, addrlen: u32) (void | errno);

  // Use `sys::bind(sockfd: int, addr: *const sockaddr, addrlen: u32)` after importing `sys`. The result has type `(void | errno)`.
  // Build selector `+dragonfly`.
  export fn bind(sockfd: int, addr: *const sockaddr, addrlen: u32) (void | errno);

  // Use `sys::listen(sockfd: int, backlog: u32)` after importing `sys`. The result has type `(int | errno)`.
  // Build selector `+dragonfly`.
  export fn listen(sockfd: int, backlog: u32) (int | errno);

  // Use `sys::accept(sockfd: int, addr: nullable *sockaddr, addrlen: nullable *u32)` after importing `sys`. The result has type `(int | errno)`.
  // Build selector `+dragonfly`.
  export fn accept(sockfd: int, addr: nullable *sockaddr, addrlen: nullable *u32) (int | errno);

  // Use `sys::accept4(sockfd: int, addr: nullable *sockaddr, addrlen: nullable *u32, flags: int)` after importing `sys`. The result has type `(int | errno)`.
  // Build selector `+dragonfly`.
  export fn accept4(sockfd: int, addr: nullable *sockaddr, addrlen: nullable *u32, flags: int) (int | errno);

  // Use `sys::recvfrom(sockfd: int, buf: *opaque, len_: size, flags: int, src_addr: nullable *sockaddr, addrlen: nullable *u32)` after importing `sys`. The result has type `(size | errno)`.
  // Build selector `+dragonfly`.
  export fn recvfrom(sockfd: int, buf: *opaque, len_: size, flags: int, src_addr: nullable *sockaddr, addrlen: nullable *u32) (size | errno);

  // Use `sys::sendto(sockfd: int, buf: *opaque, len_: size, flags: int, dest_addr: nullable *sockaddr, addrlen: u32)` after importing `sys`. The result has type `(size | errno)`.
  // Build selector `+dragonfly`.
  export fn sendto(sockfd: int, buf: *opaque, len_: size, flags: int, dest_addr: nullable *sockaddr, addrlen: u32) (size | errno);

  // Use `sys::recv(sockfd: int, buf: *opaque, len_: size, flags: int)` after importing `sys`. The result has type `(size | errno)`.
  // Build selector `+dragonfly`.
  export fn recv(sockfd: int, buf: *opaque, len_: size, flags: int) (size | errno);

  // Use `sys::send(sockfd: int, buf: *opaque, len_: size, flags: int)` after importing `sys`. The result has type `(size | errno)`.
  // Build selector `+dragonfly`.
  export fn send(sockfd: int, buf: *opaque, len_: size, flags: int) (size | errno);

  // Use `sys::sendmsg(fd: int, msg: *const msghdr, flags: int)` after importing `sys`. The result has type `(int | errno)`.
  // Build selector `+dragonfly`.
  export fn sendmsg(fd: int, msg: *const msghdr, flags: int) (int | errno);

  // Use `sys::recvmsg(fd: int, msg: *const msghdr, flags: int)` after importing `sys`. The result has type `(int | errno)`.
  // Build selector `+dragonfly`.
  export fn recvmsg(fd: int, msg: *const msghdr, flags: int) (int | errno);

  // Use `sys::getsockopt(sockfd: int, level: int, optname: int, optval: nullable *opaque, optlen: nullable *u32)` after importing `sys`. The result has type `(int | errno)`.
  // Build selector `+dragonfly`.
  export fn getsockopt(sockfd: int, level: int, optname: int, optval: nullable *opaque, optlen: nullable *u32) (int | errno);

  // Use `sys::setsockopt(sockfd: int, level: int, optname: int, optval: *opaque, optlen: u32)` after importing `sys`. The result has type `(int | errno)`.
  // Build selector `+dragonfly`.
  export fn setsockopt(sockfd: int, level: int, optname: int, optval: *opaque, optlen: u32) (int | errno);

  // Use `sys::getsockname(sockfd: int, addr: nullable *sockaddr, addrlen: nullable *u32)` after importing `sys`. The result has type `(int | errno)`.
  // Build selector `+dragonfly`.
  export fn getsockname(sockfd: int, addr: nullable *sockaddr, addrlen: nullable *u32) (int | errno);

  // Use `sys::getpeername(sockfd: int, addr: nullable *sockaddr, addrlen: nullable *u32)` after importing `sys`. The result has type `(int | errno)`.
  // Build selector `+dragonfly`.
  export fn getpeername(sockfd: int, addr: nullable *sockaddr, addrlen: nullable *u32) (int | errno);

  // Use `sys::sysctl(name: []const int, oldp: nullable *opaque, oldlenp: nullable *size, newp: nullable *const opaque, newlen: size)` after importing `sys`. The result has type `(void | errno)`.
  // Build selector `+dragonfly`.
  export fn sysctl(name: []const int, oldp: nullable *opaque, oldlenp: nullable *size, newp: nullable *const opaque, newlen: size) (void | errno);

  // Use `sys::sysctlbyname(name: str, oldp: nullable *opaque, oldlenp: nullable *size, newp: nullable *const opaque, newlen: size)` after importing `sys`. The result has type `(void | errno)`.
  // Build selector `+dragonfly`.
  export fn sysctlbyname(name: str, oldp: nullable *opaque, oldlenp: nullable *size, newp: nullable *const opaque, newlen: size) (void | errno);

  // Use `sys::dup2(oldfd: int, newfd: int)` after importing `sys`. The result has type `(int | errno)`.
  // Build selector `+dragonfly`.
  export fn dup2(oldfd: int, newfd: int) (int | errno);

  // Use `sys::posix_fallocate(fd: int, off: i64, ln: i64)` after importing `sys`. The result has type `(void | errno)`.
  // Build selector `+dragonfly`.
  export fn posix_fallocate(fd: int, off: i64, ln: i64) (void | errno);

  // Use `sys::flock(fd: int, op: int)` after importing `sys`. The result has type `(void | errno)`.
  // Build selector `+dragonfly`.
  export fn flock(fd: int, op: int) (void | errno);

  // Use `sys::shmat(id: int, addr: *const opaque, flag: int)` after importing `sys`. The result has type `*opaque`.
  // Build selector `+dragonfly`.
  export fn shmat(id: int, addr: *const opaque, flag: int) *opaque;

  // Use `sys::getrlimit(resource: int, rlim: *rlimit)` after importing `sys`. The result has type `(void | errno)`.
  // Build selector `+dragonfly`.
  export fn getrlimit(resource: int, rlim: *rlimit) (void | errno);

  // Use `sys::setrlimit(resource: int, rlim: *const rlimit)` after importing `sys`. The result has type `(void | errno)`.
  // Build selector `+dragonfly`.
  export fn setrlimit(resource: int, rlim: *const rlimit) (void | errno);

  // Use `sys::sigprocmask(how: int, set: nullable *const sigset, old: nullable *sigset)` after importing `sys`. The result has type `(int | errno)`.
  // Build selector `+dragonfly`.
  export fn sigprocmask(how: int, set: nullable *const sigset, old: nullable *sigset) (int | errno);

  // Use `sys::sigaction(signum: int, act: *const sigact, old: nullable *sigact)` after importing `sys`. The result has type `(int | errno)`.
  // Build selector `+dragonfly`.
  export fn sigaction(signum: int, act: *const sigact, old: nullable *sigact) (int | errno);

  // Use `sys::sigaltstack(ss: nullable *stack_t, old_ss: nullable *stack_t)` after importing `sys`. The result has type `(void | errno)`.
  // Build selector `+dragonfly`.
  export fn sigaltstack(ss: nullable *stack_t, old_ss: nullable *stack_t) (void | errno);

  // Use `sys::shutdown(sockfd: int, how: int)` after importing `sys`. The result has type `(void | errno)`.
  // Build selector `+dragonfly`.
  export fn shutdown(sockfd: int, how: int) (void | errno);

  // Use `sys::fsync(fd: int)` after importing `sys`. The result has type `(void | errno)`.
  // Build selector `+dragonfly`.
  export fn fsync(fd: int) (void | errno);

  // Use `sys::fdatasync(fd: int)` after importing `sys`. The result has type `(void | errno)`.
  // Build selector `+dragonfly`.
  export fn fdatasync(fd: int) (void | errno);

  // Scheduling
  // Build selector `+dragonfly`.
  export fn sched_getscheduler(pid: pid_t) (int | errno);

  // Use `sys::sched_setscheduler(pid: pid_t, policy: int, params: *sched_param)` after importing `sys`. The result has type `(int | errno)`.
  // Build selector `+dragonfly`.
  export fn sched_setscheduler(pid: pid_t, policy: int, params: *sched_param) (int | errno);

  // Use `sys::sched_yield()` after importing `sys`. The result has type `void`.
  // Build selector `+dragonfly`.
  export fn sched_yield() void;

  // Use `sys::kqueue()` after importing `sys`. The result has type `(int | errno)`.
  // Build selector `+dragonfly`.
  export fn kqueue() (int | errno);

  // Use `sys::kevent(kq: int, changelist: const *kevent_t, nchanges: int, eventlist: *kevent_t, nevents: int, timeout: const nullable *timespec)` after importing `sys`. The result has type `(int | errno)`.
  // Build selector `+dragonfly`.
  export fn kevent(kq: int, changelist: const *kevent_t, nchanges: int, eventlist: *kevent_t, nevents: int, timeout: const nullable *timespec) (int | errno);

  // Use `sys::statvfs(path: path, buf: *vfsstat)` after importing `sys`. The result has type `(void | errno)`.
  // Build selector `+dragonfly`.
  export fn statvfs(path: path, buf: *vfsstat) (void | errno);

  // Use `sys::fstatvfs(fd: int, buf: *vfsstat)` after importing `sys`. The result has type `(void | errno)`.
  // Build selector `+dragonfly`.
  export fn fstatvfs(fd: int, buf: *vfsstat) (void | errno);

  // Use `sys::getitimer(which: int, cur: *itimerval)` after importing `sys`. The result has type `(void | errno)`.
  // Build selector `+dragonfly`.
  export fn getitimer(which: int, cur: *itimerval) (void | errno);

  // Use `sys::setitimer(which: int, newval: *itimerval, oldval: nullable *itimerval)` after importing `sys`. The result has type `(void | errno)`.
  // Build selector `+dragonfly`.
  export fn setitimer(which: int, newval: *itimerval, oldval: nullable *itimerval) (void | errno);

  // Use `sys::sigwaitinfo(set: *sigset, info: nullable *siginfo)` after importing `sys`. The result has type `(int | errno)`.
  // Build selector `+dragonfly`.
  export fn sigwaitinfo(set: *sigset, info: nullable *siginfo) (int | errno);

  // Use `sys::sigtimedwait(set: *sigset, info: nullable *siginfo, timeout: nullable *timespec)` after importing `sys`. The result has type `(int | errno)`.
  // Build selector `+dragonfly`.
  export fn sigtimedwait(set: *sigset, info: nullable *siginfo, timeout: nullable *timespec) (int | errno);

  // offset of "d_name" field + namelen + padding to 8 bytes boundary
  // Build selector `+dragonfly`.
  export fn DIRENT_RECLEN(namelen: u64) u64;

}

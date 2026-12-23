use sys;

// Import `sys` to use these exported functions.
export namespace sys {

  // Obtains a human-friendly reading of an `errno` (e.g. "Operation not
  // permitted").
  // Build selector `+openbsd`.
  export fn strerror(err: errno) str;

  // Gets the programmer-friendly name for an `errno` (e.g. EPERM).
  // Build selector `+openbsd`.
  export fn errname(err: errno) str;

  // Use `sys::sigwait(set: *sigset, sig: *int)` after importing `sys`. The result has type `(void | errno)`.
  // Build selector `+openbsd`.
  export fn sigwait(set: *sigset, sig: *int) (void | errno);

  // Use `sys::ptsname(flides: int)` after importing `sys`. The result has type `(*u8 | errno)`.
  // Build selector `+openbsd`.
  export fn ptsname(flides: int) (*u8 | errno);

  // Use `sys::alarm(sec: uint)` after importing `sys`. The result has type `uint`.
  // Build selector `+openbsd`.
  export fn alarm(sec: uint) uint;

  // Use `sys::sigemptyset(set: *sigset)` after importing `sys`. The result has type `void`.
  // Build selector `+openbsd`.
  export fn sigemptyset(set: *sigset) void;

  // Use `sys::sigaddset(set: *sigset, signum: int)` after importing `sys`. The result has type `(void | errno)`.
  // Build selector `+openbsd`.
  export fn sigaddset(set: *sigset, signum: int) (void | errno);

  // Use `sys::sigdelset(set: *sigset, signum: int)` after importing `sys`. The result has type `(void | errno)`.
  // Build selector `+openbsd`.
  export fn sigdelset(set: *sigset, signum: int) (void | errno);

  // Use `sys::sigismember(set: *sigset, signum: int)` after importing `sys`. The result has type `(bool | errno)`.
  // Build selector `+openbsd`.
  export fn sigismember(set: *sigset, signum: int) (bool | errno);

  // Use `sys::sigfillset(set: *sigset)` after importing `sys`. The result has type `(void | errno)`.
  // Build selector `+openbsd`.
  export fn sigfillset(set: *sigset) (void | errno);

  // Use `sys::fork()` after importing `sys`. The result has type `(int | void | errno)`.
  // Build selector `+openbsd`.
  export fn fork() (int | void | errno);

  // Use `sys::read(fd: int, buf: *opaque, count: size)` after importing `sys`. The result has type `(size | errno)`.
  // Build selector `+openbsd`.
  export fn read(fd: int, buf: *opaque, count: size) (size | errno);

  // Use `sys::write(fd: int, buf: *const opaque, count: size)` after importing `sys`. The result has type `(size | errno)`.
  // Build selector `+openbsd`.
  export fn write(fd: int, buf: *const opaque, count: size) (size | errno);

  // Use `sys::open(path: path, flags: int, mode: int)` after importing `sys`. The result has type `(int | errno)`.
  // Build selector `+openbsd`.
  export fn open(path: path, flags: int, mode: int) (int | errno);

  // Use `sys::posix_openpt(flags: int)` after importing `sys`. The result has type `(int | errno)`.
  // Build selector `+openbsd`.
  export fn posix_openpt(flags: int) (int | errno);

  // Use `sys::close(fd: int)` after importing `sys`. The result has type `(void | errno)`.
  // Build selector `+openbsd`.
  export fn close(fd: int) (void | errno);

  // Use `sys::wait4(pid: pid_t, wstatus: nullable *int, options: int, rusage: nullable *rusage)` after importing `sys`. The result has type `(pid_t | errno)`.
  // Build selector `+openbsd`.
  export fn wait4(pid: pid_t, wstatus: nullable *int, options: int, rusage: nullable *rusage) (pid_t | errno);

  // Use `sys::chdir(path: path)` after importing `sys`. The result has type `(void | errno)`.
  // Build selector `+openbsd`.
  export fn chdir(path: path) (void | errno);

  // Use `sys::fchdir(fd: int)` after importing `sys`. The result has type `(void | errno)`.
  // Build selector `+openbsd`.
  export fn fchdir(fd: int) (void | errno);

  // Use `sys::setuid(uid: uid_t)` after importing `sys`. The result has type `(void | errno)`.
  // Build selector `+openbsd`.
  export fn setuid(uid: uid_t) (void | errno);

  // Use `sys::recvmsg(fd: int, msg: *const msghdr, flags: int)` after importing `sys`. The result has type `(int | errno)`.
  // Build selector `+openbsd`.
  export fn recvmsg(fd: int, msg: *const msghdr, flags: int) (int | errno);

  // Use `sys::sendmsg(fd: int, msg: *const msghdr, flags: int)` after importing `sys`. The result has type `(int | errno)`.
  // Build selector `+openbsd`.
  export fn sendmsg(fd: int, msg: *const msghdr, flags: int) (int | errno);

  // Use `sys::recvfrom(sockfd: int, buf: *opaque, length: size, flags: int, from: nullable *sockaddr, fromlen: nullable *u32)` after importing `sys`. The result has type `(size | errno)`.
  // Build selector `+openbsd`.
  export fn recvfrom(sockfd: int, buf: *opaque, length: size, flags: int, from: nullable *sockaddr, fromlen: nullable *u32) (size | errno);

  // Use `sys::getpeername(sockfd: int, addr: *sockaddr, addrlen: *u32)` after importing `sys`. The result has type `(void | errno)`.
  // Build selector `+openbsd`.
  export fn getpeername(sockfd: int, addr: *sockaddr, addrlen: *u32) (void | errno);

  // Use `sys::getsockname(sockfd: int, addr: nullable *sockaddr, addrlen: nullable *u32)` after importing `sys`. The result has type `(void | errno)`.
  // Build selector `+openbsd`.
  export fn getsockname(sockfd: int, addr: nullable *sockaddr, addrlen: nullable *u32) (void | errno);

  // Use `sys::access(path: path, amode: int)` after importing `sys`. The result has type `(bool | errno)`.
  // Build selector `+openbsd`.
  export fn access(path: path, amode: int) (bool | errno);

  // Use `sys::dup(oldfd: int)` after importing `sys`. The result has type `(int | errno)`.
  // Build selector `+openbsd`.
  export fn dup(oldfd: int) (int | errno);

  // Use `sys::fstatat(dirfd: int, path: path, stat: *stat, flag: int)` after importing `sys`. The result has type `(void | errno)`.
  // Build selector `+openbsd`.
  export fn fstatat(dirfd: int, path: path, stat: *stat, flag: int) (void | errno);

  // Use `sys::sigaction(signum: int, act: *const sigact, old: nullable *sigact)` after importing `sys`. The result has type `(void | errno)`.
  // Build selector `+openbsd`.
  export fn sigaction(signum: int, act: *const sigact, old: nullable *sigact) (void | errno);

  // Use `sys::sigaltstack(ss: const nullable *stack_t, oss: nullable *stack_t)` after importing `sys`. The result has type `(void | errno)`.
  // Build selector `+openbsd`.
  export fn sigaltstack(ss: const nullable *stack_t, oss: nullable *stack_t) (void | errno);

  // Use `sys::sigprocmask(how: int, set: nullable *const sigset, old: nullable *sigset)` after importing `sys`. The result has type `(void | errno)`.
  // Build selector `+openbsd`.
  export fn sigprocmask(how: int, set: nullable *const sigset, old: nullable *sigset) (void | errno);

  // Use `sys::mmap(addr: nullable *opaque, len_: size, prot: int, flags: int, fd: int, pos: i64)` after importing `sys`. The result has type `(*opaque | errno)`.
  // Build selector `+openbsd`.
  export fn mmap(addr: nullable *opaque, len_: size, prot: int, flags: int, fd: int, pos: i64) (*opaque | errno);

  // Use `sys::fstat(dirfd: int, stat: *stat)` after importing `sys`. The result has type `(void | errno)`.
  // Build selector `+openbsd`.
  export fn fstat(dirfd: int, stat: *stat) (void | errno);

  // Use `sys::ioctl(fd: int, req: u64, arg: ioctl_arg)` after importing `sys`. The result has type `(int | errno)`.
  // Build selector `+openbsd`.
  export fn ioctl(fd: int, req: u64, arg: ioctl_arg) (int | errno);

  // Use `sys::execve(path: path, argv: *[*]nullable *const u8, envp: *[*]nullable *const u8)` after importing `sys`. The result has type `errno`.
  // Build selector `+openbsd`.
  export fn execve(path: path, argv: *[*]nullable *const u8, envp: *[*]nullable *const u8) errno;

  // Use `sys::umask(mode: mode_t)` after importing `sys`. The result has type `(mode_t | errno)`.
  // Build selector `+openbsd`.
  export fn umask(mode: mode_t) (mode_t | errno);

  // Use `sys::chroot(path: path)` after importing `sys`. The result has type `(void | errno)`.
  // Build selector `+openbsd`.
  export fn chroot(path: path) (void | errno);

  // Use `sys::statfs(path: path, buf: *fsstat)` after importing `sys`. The result has type `(void | errno)`.
  // Build selector `+openbsd`.
  export fn statfs(path: path, buf: *fsstat) (void | errno);

  // Use `sys::fstatfs(fd: int, buf: *fsstat)` after importing `sys`. The result has type `(void | errno)`.
  // Build selector `+openbsd`.
  export fn fstatfs(fd: int, buf: *fsstat) (void | errno);

  // Use `sys::setitimer(which: int, newval: *itimerval, oldval: nullable *itimerval)` after importing `sys`. The result has type `(void | errno)`.
  // Build selector `+openbsd`.
  export fn setitimer(which: int, newval: *itimerval, oldval: nullable *itimerval) (void | errno);

  // Use `sys::getitimer(which: int, cur: *itimerval)` after importing `sys`. The result has type `(void | errno)`.
  // Build selector `+openbsd`.
  export fn getitimer(which: int, cur: *itimerval) (void | errno);

  // kevent() wrapper. Renamed to not conflict with the struct "kevent"
  // Build selector `+openbsd`.
  export fn kevent_poll(kq: int, changelist: nullable *const [*]kevent, nchanges: int, eventlist: nullable *[*]kevent, nevents: int, timeout: nullable *const timespec) (int | errno);

  // Use `sys::munmap(addr: *opaque, len_: size)` after importing `sys`. The result has type `(void | errno)`.
  // Build selector `+openbsd`.
  export fn munmap(addr: *opaque, len_: size) (void | errno);

  // Use `sys::getgroups(gids: []gid_t)` after importing `sys`. The result has type `(uint | errno)`.
  // Build selector `+openbsd`.
  export fn getgroups(gids: []gid_t) (uint | errno);

  // Use `sys::setgroups(gids: []gid_t)` after importing `sys`. The result has type `(void | errno)`.
  // Build selector `+openbsd`.
  export fn setgroups(gids: []gid_t) (void | errno);

  // Use `sys::setpgid(pid: pid_t, pgrp: pid_t)` after importing `sys`. The result has type `(void | errno)`.
  // Build selector `+openbsd`.
  export fn setpgid(pid: pid_t, pgrp: pid_t) (void | errno);

  // Use `sys::utimensat(dirfd: int, path: str, ts: *[2]timespec, flags: int)` after importing `sys`. The result has type `(void | errno)`.
  // Build selector `+openbsd`.
  export fn utimensat(dirfd: int, path: str, ts: *[2]timespec, flags: int) (void | errno);

  // Use `sys::futimens(fd: int, ts: *[2]timespec)` after importing `sys`. The result has type `(void | errno)`.
  // Build selector `+openbsd`.
  export fn futimens(fd: int, ts: *[2]timespec) (void | errno);

  // Use `sys::clock_gettime(clock: int, now: *timespec)` after importing `sys`. The result has type `(void | errno)`.
  // Build selector `+openbsd`.
  export fn clock_gettime(clock: int, now: *timespec) (void | errno);

  // Use `sys::clock_settime(clock: int, now: *const timespec)` after importing `sys`. The result has type `(void | errno)`.
  // Build selector `+openbsd`.
  export fn clock_settime(clock: int, now: *const timespec) (void | errno);

  // Use `sys::dup2(oldfd: int, newfd: int)` after importing `sys`. The result has type `(int | errno)`.
  // Build selector `+openbsd`.
  export fn dup2(oldfd: int, newfd: int) (int | errno);

  // Use `sys::nanosleep(timeout: *const timespec, remainder: nullable *timespec)` after importing `sys`. The result has type `(void | errno)`.
  // Build selector `+openbsd`.
  export fn nanosleep(timeout: *const timespec, remainder: nullable *timespec) (void | errno);

  // Use `sys::fcntl(fd: int, cmd: int, arg: fcntl_arg)` after importing `sys`. The result has type `(int | errno)`.
  // Build selector `+openbsd`.
  export fn fcntl(fd: int, cmd: int, arg: fcntl_arg) (int | errno);

  // Use `sys::accept4(sockfd: int, addr: nullable *sockaddr, addrlen: nullable *u32, flags: int)` after importing `sys`. The result has type `(int | errno)`.
  // Build selector `+openbsd`.
  export fn accept4(sockfd: int, addr: nullable *sockaddr, addrlen: nullable *u32, flags: int) (int | errno);

  // Use `sys::fsync(fd: int)` after importing `sys`. The result has type `(void | errno)`.
  // Build selector `+openbsd`.
  export fn fsync(fd: int) (void | errno);

  // Use `sys::fdatasync(fd: int)` after importing `sys`. The result has type `(void | errno)`.
  // Build selector `+openbsd`.
  export fn fdatasync(fd: int) (void | errno);

  // Use `sys::setpriority(which: int, who: id_t, prio: int)` after importing `sys`. The result has type `(void | errno)`.
  // Build selector `+openbsd`.
  export fn setpriority(which: int, who: id_t, prio: int) (void | errno);

  // Use `sys::socket(domain: int, t: int, protocol: int)` after importing `sys`. The result has type `(int | errno)`.
  // Build selector `+openbsd`.
  export fn socket(domain: int, t: int, protocol: int) (int | errno);

  // Use `sys::connect(sockfd: int, addr: *const sockaddr, addrlen: u32)` after importing `sys`. The result has type `(void | errno)`.
  // Build selector `+openbsd`.
  export fn connect(sockfd: int, addr: *const sockaddr, addrlen: u32) (void | errno);

  // Use `sys::getdents(dirfd: int, buf: *opaque, nbytes: size)` after importing `sys`. The result has type `(int | errno)`.
  // Build selector `+openbsd`.
  export fn getdents(dirfd: int, buf: *opaque, nbytes: size) (int | errno);

  // Use `sys::getpriority(which: int, who: id_t)` after importing `sys`. The result has type `(int | errno)`.
  // Build selector `+openbsd`.
  export fn getpriority(which: int, who: id_t) (int | errno);

  // Use `sys::pipe2(pipefd: *[2]int, flags: int)` after importing `sys`. The result has type `(void | errno)`.
  // Build selector `+openbsd`.
  export fn pipe2(pipefd: *[2]int, flags: int) (void | errno);

  // Use `sys::bind(sockfd: int, addr: *const sockaddr, addrlen: u32)` after importing `sys`. The result has type `(void | errno)`.
  // Build selector `+openbsd`.
  export fn bind(sockfd: int, addr: *const sockaddr, addrlen: u32) (void | errno);

  // Use `sys::setsockopt(sockfd: int, level: int, optname: int, optval: *opaque, optlen: u32)` after importing `sys`. The result has type `(void | errno)`.
  // Build selector `+openbsd`.
  export fn setsockopt(sockfd: int, level: int, optname: int, optval: *opaque, optlen: u32) (void | errno);

  // Use `sys::listen(sockfd: int, backlog: u32)` after importing `sys`. The result has type `(void | errno)`.
  // Build selector `+openbsd`.
  export fn listen(sockfd: int, backlog: u32) (void | errno);

  // The "stdio" pledge is always needed. Passing `nullpromise` to promises or
  // execpromises specifies to not change the current value. Check the pledge(2)
  // manual page for more information about the differrent promises.
  // Build selector `+openbsd`.
  export fn pledge(promises: (const str | nullpromise), execpromises: (const str | nullpromise)) (void | errno);

  // Use `sys::ppoll(fds: *[*]pollfd, nfds: nfds_t, timeout: const nullable *timespec, sigmask: const nullable *sigset)` after importing `sys`. The result has type `(int | errno)`.
  // Build selector `+openbsd`.
  export fn ppoll(fds: *[*]pollfd, nfds: nfds_t, timeout: const nullable *timespec, sigmask: const nullable *sigset) (int | errno);

  // After establishing a collection of path and permissions rules, future
  // calls to `unveil` can be disabled by calling `unveil_lock`.
  // Alternatively, `pledge` may be used to remove the "unveil" promise.
  // Build selector `+openbsd`.
  export fn unveil(path: path, permissions: const str) (void | errno);

  // Disable future calls to `unveil`.
  // Build selector `+openbsd`.
  export fn unveil_lock() (void | errno);

  // Use `sys::getsockopt(sockfd: int, level: int, optname: int, optval: nullable *opaque, optlen: nullable *u32)` after importing `sys`. The result has type `(void | errno)`.
  // Build selector `+openbsd`.
  export fn getsockopt(sockfd: int, level: int, optname: int, optval: nullable *opaque, optlen: nullable *u32) (void | errno);

  // Use `sys::readv(fd: int, iov: const *[*]iovec, iovcnt: int)` after importing `sys`. The result has type `(size | errno)`.
  // Build selector `+openbsd`.
  export fn readv(fd: int, iov: const *[*]iovec, iovcnt: int) (size | errno);

  // Use `sys::writev(fd: int, iov: const *[*]iovec, iovcnt: int)` after importing `sys`. The result has type `(size | errno)`.
  // Build selector `+openbsd`.
  export fn writev(fd: int, iov: const *[*]iovec, iovcnt: int) (size | errno);

  // Use `sys::kill(pid: pid_t, signal: int)` after importing `sys`. The result has type `(void | errno)`.
  // Build selector `+openbsd`.
  export fn kill(pid: pid_t, signal: int) (void | errno);

  // Use `sys::fchown(fd: int, uid: uid_t, gid: gid_t)` after importing `sys`. The result has type `(void | errno)`.
  // Build selector `+openbsd`.
  export fn fchown(fd: int, uid: uid_t, gid: gid_t) (void | errno);

  // Use `sys::fchmod(fd: int, mode: uint)` after importing `sys`. The result has type `(void | errno)`.
  // Build selector `+openbsd`.
  export fn fchmod(fd: int, mode: uint) (void | errno);

  // Use `sys::flock(fd: int, op: int)` after importing `sys`. The result has type `(void | errno)`.
  // Build selector `+openbsd`.
  export fn flock(fd: int, op: int) (void | errno);

  // Use `sys::sendto(sockfd: int, buf: *opaque, length: size, flags: int, dest_addr: nullable *sockaddr, addrlen: u32)` after importing `sys`. The result has type `(size | errno)`.
  // Build selector `+openbsd`.
  export fn sendto(sockfd: int, buf: *opaque, length: size, flags: int, dest_addr: nullable *sockaddr, addrlen: u32) (size | errno);

  // Use `sys::shutdown(s: int, how: int)` after importing `sys`. The result has type `(void | errno)`.
  // Build selector `+openbsd`.
  export fn shutdown(s: int, how: int) (void | errno);

  // Use `sys::socketpair(domain: int, type_: int, protocol: int, sv: *[*]int)` after importing `sys`. The result has type `(void | errno)`.
  // Build selector `+openbsd`.
  export fn socketpair(domain: int, type_: int, protocol: int, sv: *[*]int) (void | errno);

  // Use `sys::setsid()` after importing `sys`. The result has type `(void | errno)`.
  // Build selector `+openbsd`.
  export fn setsid() (void | errno);

  // Use `sys::lseek(fd: int, off: i64, whence: int)` after importing `sys`. The result has type `(i64 | errno)`.
  // Build selector `+openbsd`.
  export fn lseek(fd: int, off: i64, whence: int) (i64 | errno);

  // Use `sys::ftruncate(fd: int, length: i64)` after importing `sys`. The result has type `(void | errno)`.
  // Build selector `+openbsd`.
  export fn ftruncate(fd: int, length: i64) (void | errno);

  // Use `sys::setgid(gid: gid_t)` after importing `sys`. The result has type `(void | errno)`.
  // Build selector `+openbsd`.
  export fn setgid(gid: gid_t) (void | errno);

  // Use `sys::setegid(gid: gid_t)` after importing `sys`. The result has type `(void | errno)`.
  // Build selector `+openbsd`.
  export fn setegid(gid: gid_t) (void | errno);

  // Use `sys::seteuid(uid: uid_t)` after importing `sys`. The result has type `(void | errno)`.
  // Build selector `+openbsd`.
  export fn seteuid(uid: uid_t) (void | errno);

  // Use `sys::getrlimit(resource: int, rlp: *rlimit)` after importing `sys`. The result has type `(void | errno)`.
  // Build selector `+openbsd`.
  export fn getrlimit(resource: int, rlp: *rlimit) (void | errno);

  // Use `sys::setrlimit(resource: int, rlp: const *rlimit)` after importing `sys`. The result has type `(void | errno)`.
  // Build selector `+openbsd`.
  export fn setrlimit(resource: int, rlp: const *rlimit) (void | errno);

  // Use `sys::sysctl(name: []int, namelen: uint, oldp: nullable *opaque, oldlenp: nullable *size, newp: nullable *opaque, newlen: size)` after importing `sys`. The result has type `(void | errno)`.
  // Build selector `+openbsd`.
  export fn sysctl(name: []int, namelen: uint, oldp: nullable *opaque, oldlenp: nullable *size, newp: nullable *opaque, newlen: size) (void | errno);

  // Use `sys::mlock(addr: *const opaque, length: size)` after importing `sys`. The result has type `(void | errno)`.
  // Build selector `+openbsd`.
  export fn mlock(addr: *const opaque, length: size) (void | errno);

  // Use `sys::munlock(addr: *const opaque, length: size)` after importing `sys`. The result has type `(void | errno)`.
  // Build selector `+openbsd`.
  export fn munlock(addr: *const opaque, length: size) (void | errno);

  // Use `sys::getpgid(pid: pid_t)` after importing `sys`. The result has type `(pid_t | errno)`.
  // Build selector `+openbsd`.
  export fn getpgid(pid: pid_t) (pid_t | errno);

  // Use `sys::shm_open(path: path, flags: int, mode: mode_t)` after importing `sys`. The result has type `(int | errno)`.
  // Build selector `+openbsd`.
  export fn shm_open(path: path, flags: int, mode: mode_t) (int | errno);

  // Use `sys::shm_unlink(path: path)` after importing `sys`. The result has type `(void | errno)`.
  // Build selector `+openbsd`.
  export fn shm_unlink(path: path) (void | errno);

  // Use `sys::getsid(pid: pid_t)` after importing `sys`. The result has type `(pid_t | errno)`.
  // Build selector `+openbsd`.
  export fn getsid(pid: pid_t) (pid_t | errno);

  // Use `sys::kqueue()` after importing `sys`. The result has type `(int | errno)`.
  // Build selector `+openbsd`.
  export fn kqueue() (int | errno);

  // Use `sys::kqueue1(flags: int)` after importing `sys`. The result has type `(int | errno)`.
  // Build selector `+openbsd`.
  export fn kqueue1(flags: int) (int | errno);

  // Use `sys::mlockall(flags: int)` after importing `sys`. The result has type `(void | errno)`.
  // Build selector `+openbsd`.
  export fn mlockall(flags: int) (void | errno);

  // Use `sys::munlockall()` after importing `sys`. The result has type `(void | errno)`.
  // Build selector `+openbsd`.
  export fn munlockall() (void | errno);

  // The return value is statically allocated and must be duplicated before
  // calling getcwd again.
  // Build selector `+openbsd`.
  export fn getcwd() (*const u8 | errno);

  // Use `sys::fchmodat(dirfd: int, path: path, mode: mode_t, flag: int)` after importing `sys`. The result has type `(void | errno)`.
  // Build selector `+openbsd`.
  export fn fchmodat(dirfd: int, path: path, mode: mode_t, flag: int) (void | errno);

  // Use `sys::fchownat(dirfd: int, path: path, uid: uid_t, gid: gid_t, flag: int)` after importing `sys`. The result has type `(void | errno)`.
  // Build selector `+openbsd`.
  export fn fchownat(dirfd: int, path: path, uid: uid_t, gid: gid_t, flag: int) (void | errno);

  // Use `sys::linkat(olddirfd: int, oldpath: path, newdirfd: int, newpath: path, flags: int)` after importing `sys`. The result has type `(void | errno)`.
  // Build selector `+openbsd`.
  export fn linkat(olddirfd: int, oldpath: path, newdirfd: int, newpath: path, flags: int) (void | errno);

  // Use `sys::mkdirat(dirfd: int, path: path, mode: mode_t)` after importing `sys`. The result has type `(void | errno)`.
  // Build selector `+openbsd`.
  export fn mkdirat(dirfd: int, path: path, mode: mode_t) (void | errno);

  // The OpenBSD implementation of mknodat *only* supports FIFO and
  // device special files.
  // Build selector `+openbsd`.
  export fn mknodat(dirfd: int, path: path, mode: mode_t, dev: dev_t) (void | errno);

  // Use `sys::openat(dirfd: int, path: path, flags: int, mode: uint)` after importing `sys`. The result has type `(int | errno)`.
  // Build selector `+openbsd`.
  export fn openat(dirfd: int, path: path, flags: int, mode: uint) (int | errno);

  // Use `sys::readlinkat(dirfd: int, path: path, buf: []u8)` after importing `sys`. The result has type `(size | errno)`.
  // Build selector `+openbsd`.
  export fn readlinkat(dirfd: int, path: path, buf: []u8) (size | errno);

  // Use `sys::renameat(olddirfd: int, oldpath: str, newdirfd: int, newpath: str)` after importing `sys`. The result has type `(void | errno)`.
  // Build selector `+openbsd`.
  export fn renameat(olddirfd: int, oldpath: str, newdirfd: int, newpath: str) (void | errno);

  // Use `sys::symlinkat(target: path, newdirfd: int, linkpath: path)` after importing `sys`. The result has type `(void | errno)`.
  // Build selector `+openbsd`.
  export fn symlinkat(target: path, newdirfd: int, linkpath: path) (void | errno);

  // Use `sys::unlinkat(dirfd: int, path: path, flags: int)` after importing `sys`. The result has type `(void | errno)`.
  // Build selector `+openbsd`.
  export fn unlinkat(dirfd: int, path: path, flags: int) (void | errno);

  // Use `sys::wtermsig(status: int)` after importing `sys`. The result has type `int`.
  // Build selector `+openbsd`.
  export fn wtermsig(status: int) int;

  // Use `sys::wifexited(status: int)` after importing `sys`. The result has type `bool`.
  // Build selector `+openbsd`.
  export fn wifexited(status: int) bool;

  // Use `sys::wexitstatus(status: int)` after importing `sys`. The result has type `int`.
  // Build selector `+openbsd`.
  export fn wexitstatus(status: int) int;

  // Use `sys::wifsignaled(status: int)` after importing `sys`. The result has type `bool`.
  // Build selector `+openbsd`.
  export fn wifsignaled(status: int) bool;

}

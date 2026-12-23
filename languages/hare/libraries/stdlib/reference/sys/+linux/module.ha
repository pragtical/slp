use sys;

// Import `sys` to use these exported functions.
export namespace sys {

  // Returns the new PID to the parent, void to the child, or errno if something
  // goes wrong.
  // Build selector `+linux`.
  export fn clone(stack: nullable *opaque, flags: int, parent_tid: nullable *int, child_tid: nullable *int, tls: u64) (int | void | errno);

  // Obtains a human-friendly reading of an `errno` (e.g. "Operation not
  // permitted"). The return value may be statically allocated.
  // Build selector `+linux`.
  export fn strerror(err: errno) str;

  // Gets the programmer-friendly name for an `errno` (e.g. EPERM). The return
  // value may be statically allocated.
  // Build selector `+linux`.
  export fn errname(err: errno) str;

  // Use `sys::alarm(sec: uint)` after importing `sys`. The result has type `uint`.
  // Build selector `+linux`.
  export fn alarm(sec: uint) uint;

  // Use `sys::sigwait(set: *sigset, sig: *int)` after importing `sys`. The result has type `(void | errno)`.
  // Build selector `+linux`.
  export fn sigwait(set: *sigset, sig: *int) (void | errno);

  // Use `sys::sigemptyset(set: *sigset)` after importing `sys`. The result has type `void`.
  // Build selector `+linux`.
  export fn sigemptyset(set: *sigset) void;

  // Use `sys::sigaddset(set: *sigset, signum: int)` after importing `sys`. The result has type `(void | errno)`.
  // Build selector `+linux`.
  export fn sigaddset(set: *sigset, signum: int) (void | errno);

  // Use `sys::sigdelset(set: *sigset, signum: int)` after importing `sys`. The result has type `(void | errno)`.
  // Build selector `+linux`.
  export fn sigdelset(set: *sigset, signum: int) (void | errno);

  // Use `sys::sigismember(set: *sigset, signum: int)` after importing `sys`. The result has type `(bool | errno)`.
  // Build selector `+linux`.
  export fn sigismember(set: *sigset, signum: int) (bool | errno);

  // Use `sys::sigfillset(set: *sigset)` after importing `sys`. The result has type `void`.
  // Build selector `+linux`.
  export fn sigfillset(set: *sigset) void;

  // Use `sys::mkdev(major: u32, minor: u32)` after importing `sys`. The result has type `dev_t`.
  // Build selector `+linux`.
  export fn mkdev(major: u32, minor: u32) dev_t;

  // Use `sys::fstatat(dirfd: int, path: path, statbuf: *st, flags: int)` after importing `sys`. The result has type `(errno | void)`.
  // Build selector `+linux`.
  export fn fstatat(dirfd: int, path: path, statbuf: *st, flags: int) (errno | void);

  // Use `sys::stat(path: path, statbuf: *st)` after importing `sys`. The result has type `(errno | void)`.
  // Build selector `+linux`.
  export fn stat(path: path, statbuf: *st) (errno | void);

  // Use `sys::fstat(fd: int, statbuf: *st)` after importing `sys`. The result has type `(errno | void)`.
  // Build selector `+linux`.
  export fn fstat(fd: int, statbuf: *st) (errno | void);

  // Use `sys::lstat(path: path, statbuf: *st)` after importing `sys`. The result has type `(errno | void)`.
  // Build selector `+linux`.
  export fn lstat(path: path, statbuf: *st) (errno | void);

  // Use `sys::syscall(num: u64, args: u64...)` after importing `sys`. The result has type `u64`.
  // Build selector `+linux`.
  export fn syscall(num: u64, args: u64...) u64;

  // Use `sys::read(fd: int, buf: *opaque, count: size)` after importing `sys`. The result has type `(size | errno)`.
  // Build selector `+linux`.
  export fn read(fd: int, buf: *opaque, count: size) (size | errno);

  // Use `sys::write(fd: int, buf: *const opaque, count: size)` after importing `sys`. The result has type `(size | errno)`.
  // Build selector `+linux`.
  export fn write(fd: int, buf: *const opaque, count: size) (size | errno);

  // Use `sys::open(path: path, flags: int, mode: uint)` after importing `sys`. The result has type `(int | errno)`.
  // Build selector `+linux`.
  export fn open(path: path, flags: int, mode: uint) (int | errno);

  // Use `sys::openat2(dirfd: int, path: path, how: *open_how, how_sz: size)` after importing `sys`. The result has type `(int | errno)`.
  // Build selector `+linux`.
  export fn openat2(dirfd: int, path: path, how: *open_how, how_sz: size) (int | errno);

  // Use `sys::readlinkat(dirfd: int, path: path, buf: []u8)` after importing `sys`. The result has type `(size | errno)`.
  // Build selector `+linux`.
  export fn readlinkat(dirfd: int, path: path, buf: []u8) (size | errno);

  // Use `sys::unlink(path: path)` after importing `sys`. The result has type `(void | errno)`.
  // Build selector `+linux`.
  export fn unlink(path: path) (void | errno);

  // Use `sys::unlinkat(dirfd: int, path: path, flags: int)` after importing `sys`. The result has type `(void | errno)`.
  // Build selector `+linux`.
  export fn unlinkat(dirfd: int, path: path, flags: int) (void | errno);

  // Use `sys::linkat(olddirfd: int, oldpath: path, newdirfd: int, newpath: path, flags: int)` after importing `sys`. The result has type `(void | errno)`.
  // Build selector `+linux`.
  export fn linkat(olddirfd: int, oldpath: path, newdirfd: int, newpath: path, flags: int) (void | errno);

  // Use `sys::symlinkat(target: path, newdirfd: int, linkpath: path)` after importing `sys`. The result has type `(void | errno)`.
  // Build selector `+linux`.
  export fn symlinkat(target: path, newdirfd: int, linkpath: path) (void | errno);

  // Use `sys::mknodat(dirfd: int, path: path, mode: mode_t, dev: dev_t)` after importing `sys`. The result has type `(void | errno)`.
  // Build selector `+linux`.
  export fn mknodat(dirfd: int, path: path, mode: mode_t, dev: dev_t) (void | errno);

  // Use `sys::chmod(path: path, mode: uint)` after importing `sys`. The result has type `(void | errno)`.
  // Build selector `+linux`.
  export fn chmod(path: path, mode: uint) (void | errno);

  // Use `sys::fchmod(fd: int, mode: uint)` after importing `sys`. The result has type `(void | errno)`.
  // Build selector `+linux`.
  export fn fchmod(fd: int, mode: uint) (void | errno);

  // Use `sys::fchmodat(dirfd: int, path: path, mode: uint, flags: int)` after importing `sys`. The result has type `(void | errno)`.
  // Build selector `+linux`.
  export fn fchmodat(dirfd: int, path: path, mode: uint, flags: int) (void | errno);

  // Use `sys::chown(path: path, uid: uint, gid: uint)` after importing `sys`. The result has type `(void | errno)`.
  // Build selector `+linux`.
  export fn chown(path: path, uid: uint, gid: uint) (void | errno);

  // Use `sys::fchown(fd: int, uid: uint, gid: uint)` after importing `sys`. The result has type `(void | errno)`.
  // Build selector `+linux`.
  export fn fchown(fd: int, uid: uint, gid: uint) (void | errno);

  // Use `sys::fchownat(dirfd: int, path: path, uid: uint, gid: uint, flags: int)` after importing `sys`. The result has type `(void | errno)`.
  // Build selector `+linux`.
  export fn fchownat(dirfd: int, path: path, uid: uint, gid: uint, flags: int) (void | errno);

  // Use `sys::utimensat(dirfd: int, path: str, ts: *[2]timespec, flags: int)` after importing `sys`. The result has type `(void | errno)`.
  // Build selector `+linux`.
  export fn utimensat(dirfd: int, path: str, ts: *[2]timespec, flags: int) (void | errno);

  // Use `sys::futimens(fd: int, ts: *[2]timespec)` after importing `sys`. The result has type `(void | errno)`.
  // Build selector `+linux`.
  export fn futimens(fd: int, ts: *[2]timespec) (void | errno);

  // Use `sys::renameat(olddirfd: int, oldpath: path, newdirfd: int, newpath: path, flags: uint)` after importing `sys`. The result has type `(void | errno)`.
  // Build selector `+linux`.
  export fn renameat(olddirfd: int, oldpath: path, newdirfd: int, newpath: path, flags: uint) (void | errno);

  // Use `sys::dup(fd: int)` after importing `sys`. The result has type `(int | errno)`.
  // Build selector `+linux`.
  export fn dup(fd: int) (int | errno);

  // Use `sys::dup2(oldfd: int, newfd: int)` after importing `sys`. The result has type `(int | errno)`.
  // Build selector `+linux`.
  export fn dup2(oldfd: int, newfd: int) (int | errno);

  // Use `sys::dup3(oldfd: int, newfd: int, flags: int)` after importing `sys`. The result has type `(int | errno)`.
  // Build selector `+linux`.
  export fn dup3(oldfd: int, newfd: int, flags: int) (int | errno);

  // Use `sys::close(fd: int)` after importing `sys`. The result has type `(void | errno)`.
  // Build selector `+linux`.
  export fn close(fd: int) (void | errno);

  // Use `sys::chdir(path: path)` after importing `sys`. The result has type `(void | errno)`.
  // Build selector `+linux`.
  export fn chdir(path: path) (void | errno);

  // Use `sys::fchdir(fd: int)` after importing `sys`. The result has type `(void | errno)`.
  // Build selector `+linux`.
  export fn fchdir(fd: int) (void | errno);

  // Use `sys::chroot(path: path)` after importing `sys`. The result has type `(void | errno)`.
  // Build selector `+linux`.
  export fn chroot(path: path) (void | errno);

  // Use `sys::mkdir(path: path, mode: uint)` after importing `sys`. The result has type `(void | errno)`.
  // Build selector `+linux`.
  export fn mkdir(path: path, mode: uint) (void | errno);

  // Use `sys::mkdirat(dirfd: int, path: path, mode: uint)` after importing `sys`. The result has type `(void | errno)`.
  // Build selector `+linux`.
  export fn mkdirat(dirfd: int, path: path, mode: uint) (void | errno);

  // Use `sys::execveat(dirfd: int, path: path, argv: *[*]nullable *const u8, envp: *[*]nullable *const u8, flags: int)` after importing `sys`. The result has type `errno`.
  // Build selector `+linux`.
  export fn execveat(dirfd: int, path: path, argv: *[*]nullable *const u8, envp: *[*]nullable *const u8, flags: int) errno;

  // Use `sys::execve(path: path, argv: *[*]nullable *const u8, envp: *[*]nullable *const u8)` after importing `sys`. The result has type `errno`.
  // Build selector `+linux`.
  export fn execve(path: path, argv: *[*]nullable *const u8, envp: *[*]nullable *const u8) errno;

  // Returns the new PID to the parent, void to the child, or errno if something
  // goes wrong.
  // Build selector `+linux`.
  export fn fork() (pid_t | void | errno);

  // Use `sys::getpid()` after importing `sys`. The result has type `pid_t`.
  // Build selector `+linux`.
  export fn getpid() pid_t;

  // Use `sys::getppid()` after importing `sys`. The result has type `pid_t`.
  // Build selector `+linux`.
  export fn getppid() pid_t;

  // Use `sys::getpgrp()` after importing `sys`. The result has type `pid_t`.
  // Build selector `+linux`.
  export fn getpgrp() pid_t;

  // Use `sys::getpgid(pid: pid_t)` after importing `sys`. The result has type `(pid_t | errno)`.
  // Build selector `+linux`.
  export fn getpgid(pid: pid_t) (pid_t | errno);

  // Use `sys::setpgid(pid: pid_t, pgid: pid_t)` after importing `sys`. The result has type `(void | errno)`.
  // Build selector `+linux`.
  export fn setpgid(pid: pid_t, pgid: pid_t) (void | errno);

  // Use `sys::wait4(pid: pid_t, wstatus: nullable *int, options: int, rusage: nullable *rusage)` after importing `sys`. The result has type `(pid_t | errno)`.
  // Build selector `+linux`.
  export fn wait4(pid: pid_t, wstatus: nullable *int, options: int, rusage: nullable *rusage) (pid_t | errno);

  // Use `sys::waitid(idtype: int, id: id_t, info: *siginfo, options: int, rusage: nullable *rusage)` after importing `sys`. The result has type `(void | errno)`.
  // Build selector `+linux`.
  export fn waitid(idtype: int, id: id_t, info: *siginfo, options: int, rusage: nullable *rusage) (void | errno);

  // Use `sys::sendfile(out: int, in: int, offs: nullable *size, count: size)` after importing `sys`. The result has type `(size | errno)`.
  // Build selector `+linux`.
  export fn sendfile(out: int, in: int, offs: nullable *size, count: size) (size | errno);

  // Use `sys::exit(status: int)` after importing `sys`. The result has type `never`.
  // Build selector `+linux`.
  export fn exit(status: int) never;

  // Use `sys::kill(pid: pid_t, signal: int)` after importing `sys`. The result has type `(void | errno)`.
  // Build selector `+linux`.
  export fn kill(pid: pid_t, signal: int) (void | errno);

  // Use `sys::pipe2(pipefd: *[2]int, flags: int)` after importing `sys`. The result has type `(void | errno)`.
  // Build selector `+linux`.
  export fn pipe2(pipefd: *[2]int, flags: int) (void | errno);

  // Use `sys::mmap(addr: nullable *opaque, length: size, prot: uint, flags: uint, fd: int, offs: size)` after importing `sys`. The result has type `(*opaque | errno)`.
  // Build selector `+linux`.
  export fn mmap(addr: nullable *opaque, length: size, prot: uint, flags: uint, fd: int, offs: size) (*opaque | errno);

  // Use `sys::mremap(old_addr: *opaque, old_len: size, new_len: size, flags: uint, new_addr: nullable *opaque)` after importing `sys`. The result has type `(*opaque | errno)`.
  // Build selector `+linux`.
  export fn mremap(old_addr: *opaque, old_len: size, new_len: size, flags: uint, new_addr: nullable *opaque) (*opaque | errno);

  // Use `sys::munmap(addr: *opaque, length: size)` after importing `sys`. The result has type `(void | errno)`.
  // Build selector `+linux`.
  export fn munmap(addr: *opaque, length: size) (void | errno);

  // Use `sys::mprotect(addr: *opaque, length: size, prot: uint)` after importing `sys`. The result has type `(void | errno)`.
  // Build selector `+linux`.
  export fn mprotect(addr: *opaque, length: size, prot: uint) (void | errno);

  // Use `sys::lseek(fd: int, off: i64, whence: int)` after importing `sys`. The result has type `(i64 | errno)`.
  // Build selector `+linux`.
  export fn lseek(fd: int, off: i64, whence: int) (i64 | errno);

  // Use `sys::ftruncate(fd: int, ln: off_t)` after importing `sys`. The result has type `(void | errno)`.
  // Build selector `+linux`.
  export fn ftruncate(fd: int, ln: off_t) (void | errno);

  // The use of this function is discouraged, as it can create race conditions.
  // TOCTOU is preferred: attempt to simply use the resource you need and handle
  // any access errors which occur.
  // Build selector `+linux`.
  export fn faccessat(dirfd: int, path: path, mode: int, flags: int) (bool | errno);

  // Use `sys::getdents64(dirfd: int, dirp: *opaque, count: size)` after importing `sys`. The result has type `(size | errno)`.
  // Build selector `+linux`.
  export fn getdents64(dirfd: int, dirp: *opaque, count: size) (size | errno);

  // The use of this function is discouraged, as it can create race conditions.
  // TOCTOU is preferred: attempt to simply use the resource you need and handle
  // any access errors which occur.
  // Build selector `+linux`.
  export fn access(path: path, mode: int) (bool | errno);

  // Use `sys::fcntl(fd: int, cmd: int, arg: fcntl_arg)` after importing `sys`. The result has type `(int | errno)`.
  // Build selector `+linux`.
  export fn fcntl(fd: int, cmd: int, arg: fcntl_arg) (int | errno);

  // Use `sys::getrandom(buf: *opaque, bufln: size, flags: uint)` after importing `sys`. The result has type `(size | errno)`.
  // Build selector `+linux`.
  export fn getrandom(buf: *opaque, bufln: size, flags: uint) (size | errno);

  // Use `sys::clock_gettime(clock_id: int, tp: *timespec)` after importing `sys`. The result has type `(void | errno)`.
  // Build selector `+linux`.
  export fn clock_gettime(clock_id: int, tp: *timespec) (void | errno);

  // Use `sys::clock_settime(clock_id: int, tp: *const timespec)` after importing `sys`. The result has type `(void | errno)`.
  // Build selector `+linux`.
  export fn clock_settime(clock_id: int, tp: *const timespec) (void | errno);

  // Use `sys::nanosleep(req: *const timespec, rem: nullable *timespec)` after importing `sys`. The result has type `(void | errno)`.
  // Build selector `+linux`.
  export fn nanosleep(req: *const timespec, rem: nullable *timespec) (void | errno);

  // Use `sys::clock_nanosleep(clock_id: int, flags: int, requested: *timespec, remaining: nullable *timespec)` after importing `sys`. The result has type `(void | errno)`.
  // Build selector `+linux`.
  export fn clock_nanosleep(clock_id: int, flags: int, requested: *timespec, remaining: nullable *timespec) (void | errno);

  // Use `sys::uname(uts: *utsname)` after importing `sys`. The result has type `(void | errno)`.
  // Build selector `+linux`.
  export fn uname(uts: *utsname) (void | errno);

  // The return value is statically allocated and must be duplicated before
  // calling getcwd again.
  // Build selector `+linux`.
  export fn getcwd() (*const u8 | errno);

  // Use `sys::ppoll(fds: *[*]pollfd, nfds: nfds_t, timeout: const nullable *timespec, sigmask: const nullable *sigset)` after importing `sys`. The result has type `(int | errno)`.
  // Build selector `+linux`.
  export fn ppoll(fds: *[*]pollfd, nfds: nfds_t, timeout: const nullable *timespec, sigmask: const nullable *sigset) (int | errno);

  // Use `sys::poll(fds: *[*]pollfd, nfds: nfds_t, timeout: int)` after importing `sys`. The result has type `(int | errno)`.
  // Build selector `+linux`.
  export fn poll(fds: *[*]pollfd, nfds: nfds_t, timeout: int) (int | errno);

  // Use `sys::epoll_create1(flags: int)` after importing `sys`. The result has type `(int | errno)`.
  // Build selector `+linux`.
  export fn epoll_create1(flags: int) (int | errno);

  // Use `sys::epoll_create(size_: int)` after importing `sys`. The result has type `(int | errno)`.
  // Build selector `+linux`.
  export fn epoll_create(size_: int) (int | errno);

  // Use `sys::epoll_ctl(epfd: int, op: int, fd: int, event: nullable *epoll_event)` after importing `sys`. The result has type `(void | errno)`.
  // Build selector `+linux`.
  export fn epoll_ctl(epfd: int, op: int, fd: int, event: nullable *epoll_event) (void | errno);

  // Use `sys::epoll_pwait(epfd: int, events: *epoll_event, maxevents: int, timeout: int, sigmask: nullable *sigset)` after importing `sys`. The result has type `(int | errno)`.
  // Build selector `+linux`.
  export fn epoll_pwait(epfd: int, events: *epoll_event, maxevents: int, timeout: int, sigmask: nullable *sigset) (int | errno);

  // Use `sys::epoll_wait(epfd: int, events: *epoll_event, maxevents: int, timeout: int)` after importing `sys`. The result has type `(int | errno)`.
  // Build selector `+linux`.
  export fn epoll_wait(epfd: int, events: *epoll_event, maxevents: int, timeout: int) (int | errno);

  // Use `sys::timerfd_create(clock_id: int, flags: int)` after importing `sys`. The result has type `(int | errno)`.
  // Build selector `+linux`.
  export fn timerfd_create(clock_id: int, flags: int) (int | errno);

  // Use `sys::eventfd(initval: uint, flags: int)` after importing `sys`. The result has type `(int | errno)`.
  // Build selector `+linux`.
  export fn eventfd(initval: uint, flags: int) (int | errno);

  // Use `sys::timerfd_settime(fd: int, flags: int, new_value: *const itimerspec, old_value: nullable *itimerspec)` after importing `sys`. The result has type `(int | errno)`.
  // Build selector `+linux`.
  export fn timerfd_settime(fd: int, flags: int, new_value: *const itimerspec, old_value: nullable *itimerspec) (int | errno);

  // Use `sys::timerfd_gettime(fd: int, curr_value: *itimerspec)` after importing `sys`. The result has type `(int | errno)`.
  // Build selector `+linux`.
  export fn timerfd_gettime(fd: int, curr_value: *itimerspec) (int | errno);

  // Use `sys::signalfd(fd: int, mask: *const sigset, flags: int)` after importing `sys`. The result has type `(int | errno)`.
  // Build selector `+linux`.
  export fn signalfd(fd: int, mask: *const sigset, flags: int) (int | errno);

  // Use `sys::sigprocmask(how: int, set: nullable *const sigset, old: nullable *sigset)` after importing `sys`. The result has type `(int | errno)`.
  // Build selector `+linux`.
  export fn sigprocmask(how: int, set: nullable *const sigset, old: nullable *sigset) (int | errno);

  // Use `sys::sigaction(signum: int, act: *const sigact, old: nullable *sigact)` after importing `sys`. The result has type `(int | errno)`.
  // Build selector `+linux`.
  export fn sigaction(signum: int, act: *const sigact, old: nullable *sigact) (int | errno);

  // Use `sys::sigaltstack(ss: nullable *stack_t, old_ss: nullable *stack_t)` after importing `sys`. The result has type `(void | errno)`.
  // Build selector `+linux`.
  export fn sigaltstack(ss: nullable *stack_t, old_ss: nullable *stack_t) (void | errno);

  // Use `sys::socket(domain: int, type_: int, protocol: int)` after importing `sys`. The result has type `(int | errno)`.
  // Build selector `+linux`.
  export fn socket(domain: int, type_: int, protocol: int) (int | errno);

  // Use `sys::socketpair(domain: int, type_: int, protocol: int, sv: *[2]int)` after importing `sys`. The result has type `(int | errno)`.
  // Build selector `+linux`.
  export fn socketpair(domain: int, type_: int, protocol: int, sv: *[2]int) (int | errno);

  // Use `sys::connect(sockfd: int, addr: *const sockaddr, addrlen: u32)` after importing `sys`. The result has type `(void | errno)`.
  // Build selector `+linux`.
  export fn connect(sockfd: int, addr: *const sockaddr, addrlen: u32) (void | errno);

  // Use `sys::bind(sockfd: int, addr: *const sockaddr, addrlen: u32)` after importing `sys`. The result has type `(void | errno)`.
  // Build selector `+linux`.
  export fn bind(sockfd: int, addr: *const sockaddr, addrlen: u32) (void | errno);

  // Use `sys::listen(sockfd: int, backlog: u32)` after importing `sys`. The result has type `(int | errno)`.
  // Build selector `+linux`.
  export fn listen(sockfd: int, backlog: u32) (int | errno);

  // Use `sys::accept(sockfd: int, addr: nullable *sockaddr, addrlen: nullable *u32)` after importing `sys`. The result has type `(int | errno)`.
  // Build selector `+linux`.
  export fn accept(sockfd: int, addr: nullable *sockaddr, addrlen: nullable *u32) (int | errno);

  // Use `sys::accept4(sockfd: int, addr: nullable *sockaddr, addrlen: nullable *u32, flags: int)` after importing `sys`. The result has type `(int | errno)`.
  // Build selector `+linux`.
  export fn accept4(sockfd: int, addr: nullable *sockaddr, addrlen: nullable *u32, flags: int) (int | errno);

  // Use `sys::recvfrom(sockfd: int, buf: *opaque, len_: size, flags: int, src_addr: nullable *sockaddr, addrlen: nullable *u32)` after importing `sys`. The result has type `(size | errno)`.
  // Build selector `+linux`.
  export fn recvfrom(sockfd: int, buf: *opaque, len_: size, flags: int, src_addr: nullable *sockaddr, addrlen: nullable *u32) (size | errno);

  // Use `sys::sendto(sockfd: int, buf: *opaque, len_: size, flags: int, dest_addr: nullable *sockaddr, addrlen: u32)` after importing `sys`. The result has type `(size | errno)`.
  // Build selector `+linux`.
  export fn sendto(sockfd: int, buf: *opaque, len_: size, flags: int, dest_addr: nullable *sockaddr, addrlen: u32) (size | errno);

  // Use `sys::recv(sockfd: int, buf: *opaque, len_: size, flags: int)` after importing `sys`. The result has type `(size | errno)`.
  // Build selector `+linux`.
  export fn recv(sockfd: int, buf: *opaque, len_: size, flags: int) (size | errno);

  // Use `sys::send(sockfd: int, buf: *opaque, len_: size, flags: int)` after importing `sys`. The result has type `(size | errno)`.
  // Build selector `+linux`.
  export fn send(sockfd: int, buf: *opaque, len_: size, flags: int) (size | errno);

  // Use `sys::getsockopt(sockfd: int, level: int, optname: int, optval: nullable *opaque, optlen: nullable *u32)` after importing `sys`. The result has type `(int | errno)`.
  // Build selector `+linux`.
  export fn getsockopt(sockfd: int, level: int, optname: int, optval: nullable *opaque, optlen: nullable *u32) (int | errno);

  // Use `sys::setsockopt(sockfd: int, level: int, optname: int, optval: *opaque, optlen: u32)` after importing `sys`. The result has type `(int | errno)`.
  // Build selector `+linux`.
  export fn setsockopt(sockfd: int, level: int, optname: int, optval: *opaque, optlen: u32) (int | errno);

  // Use `sys::ioctl(fd: int, req: u64, arg: ioctl_arg)` after importing `sys`. The result has type `(int | errno)`.
  // Build selector `+linux`.
  export fn ioctl(fd: int, req: u64, arg: ioctl_arg) (int | errno);

  // Use `sys::getsockname(sockfd: int, addr: nullable *sockaddr, addrlen: nullable *u32)` after importing `sys`. The result has type `(int | errno)`.
  // Build selector `+linux`.
  export fn getsockname(sockfd: int, addr: nullable *sockaddr, addrlen: nullable *u32) (int | errno);

  // Use `sys::getpeername(sockfd: int, addr: nullable *sockaddr, addrlen: nullable *u32)` after importing `sys`. The result has type `(int | errno)`.
  // Build selector `+linux`.
  export fn getpeername(sockfd: int, addr: nullable *sockaddr, addrlen: nullable *u32) (int | errno);

  // Use `sys::readv(fd: int, iov: const *[*]iovec, iovcnt: int)` after importing `sys`. The result has type `(size | errno)`.
  // Build selector `+linux`.
  export fn readv(fd: int, iov: const *[*]iovec, iovcnt: int) (size | errno);

  // Use `sys::writev(fd: int, iov: const *[*]iovec, iovcnt: int)` after importing `sys`. The result has type `(size | errno)`.
  // Build selector `+linux`.
  export fn writev(fd: int, iov: const *[*]iovec, iovcnt: int) (size | errno);

  // Use `sys::sendmsg(fd: int, msg: *const msghdr, flags: int)` after importing `sys`. The result has type `(int | errno)`.
  // Build selector `+linux`.
  export fn sendmsg(fd: int, msg: *const msghdr, flags: int) (int | errno);

  // Use `sys::recvmsg(fd: int, msg: *const msghdr, flags: int)` after importing `sys`. The result has type `(int | errno)`.
  // Build selector `+linux`.
  export fn recvmsg(fd: int, msg: *const msghdr, flags: int) (int | errno);

  // Use `sys::umask(mode: mode_t)` after importing `sys`. The result has type `(mode_t | errno)`.
  // Build selector `+linux`.
  export fn umask(mode: mode_t) (mode_t | errno);

  // Use `sys::setresuid(uid: uid_t, euid: uid_t, suid: uid_t)` after importing `sys`. The result has type `(void | errno)`.
  // Build selector `+linux`.
  export fn setresuid(uid: uid_t, euid: uid_t, suid: uid_t) (void | errno);

  // Use `sys::setresgid(gid: gid_t, egid: gid_t, sgid: gid_t)` after importing `sys`. The result has type `(void | errno)`.
  // Build selector `+linux`.
  export fn setresgid(gid: gid_t, egid: gid_t, sgid: gid_t) (void | errno);

  // Use `sys::getresuid(uid: *uid_t, euid: *uid_t, suid: *uid_t)` after importing `sys`. The result has type `(void | errno)`.
  // Build selector `+linux`.
  export fn getresuid(uid: *uid_t, euid: *uid_t, suid: *uid_t) (void | errno);

  // Use `sys::getresgid(gid: *gid_t, egid: *gid_t, sgid: *gid_t)` after importing `sys`. The result has type `(void | errno)`.
  // Build selector `+linux`.
  export fn getresgid(gid: *gid_t, egid: *gid_t, sgid: *gid_t) (void | errno);

  // Use `sys::getgroups(gids: []gid_t)` after importing `sys`. The result has type `(uint | errno)`.
  // Build selector `+linux`.
  export fn getgroups(gids: []gid_t) (uint | errno);

  // Use `sys::setgroups(gids: []gid_t)` after importing `sys`. The result has type `(void | errno)`.
  // Build selector `+linux`.
  export fn setgroups(gids: []gid_t) (void | errno);

  // Use `sys::getpriority(which: int, who: id_t)` after importing `sys`. The result has type `(int | errno)`.
  // Build selector `+linux`.
  export fn getpriority(which: int, who: id_t) (int | errno);

  // Use `sys::setpriority(which: int, who: id_t, prio: int)` after importing `sys`. The result has type `(void | errno)`.
  // Build selector `+linux`.
  export fn setpriority(which: int, who: id_t, prio: int) (void | errno);

  // Use `sys::io_uring_setup(entries: u32, params: *io_uring_params)` after importing `sys`. The result has type `(int | errno)`.
  // Build selector `+linux`.
  export fn io_uring_setup(entries: u32, params: *io_uring_params) (int | errno);

  // Use `sys::io_uring_register(fd: int, opcode: uint, arg: nullable *opaque, nr_args: uint)` after importing `sys`. The result has type `(int | errno)`.
  // Build selector `+linux`.
  export fn io_uring_register(fd: int, opcode: uint, arg: nullable *opaque, nr_args: uint) (int | errno);

  // Use `sys::io_uring_enter(fd: int, to_submit: uint, min_complete: uint, flags: uint, sig: const nullable *sigset)` after importing `sys`. The result has type `(uint | errno)`.
  // Build selector `+linux`.
  export fn io_uring_enter(fd: int, to_submit: uint, min_complete: uint, flags: uint, sig: const nullable *sigset) (uint | errno);

  // Use `sys::io_uring_enter2(fd: int, to_submit: uint, min_complete: uint, flags: uint, arg: const nullable *opaque, argsz: size)` after importing `sys`. The result has type `(uint | errno)`.
  // Build selector `+linux`.
  export fn io_uring_enter2(fd: int, to_submit: uint, min_complete: uint, flags: uint, arg: const nullable *opaque, argsz: size) (uint | errno);

  // Use `sys::mlock2(addr: *opaque, length: size, flags: uint)` after importing `sys`. The result has type `(void | errno)`.
  // Build selector `+linux`.
  export fn mlock2(addr: *opaque, length: size, flags: uint) (void | errno);

  // Use `sys::munlock(addr: *opaque, length: size)` after importing `sys`. The result has type `(void | errno)`.
  // Build selector `+linux`.
  export fn munlock(addr: *opaque, length: size) (void | errno);

  // Use `sys::mlockall(flags: uint)` after importing `sys`. The result has type `(void | errno)`.
  // Build selector `+linux`.
  export fn mlockall(flags: uint) (void | errno);

  // Use `sys::munlockall()` after importing `sys`. The result has type `(void | errno)`.
  // Build selector `+linux`.
  export fn munlockall() (void | errno);

  // Use `sys::prctl(option: int, arg2: u64, arg3: u64, arg4: u64, arg5: u64)` after importing `sys`. The result has type `(int | errno)`.
  // Build selector `+linux`.
  export fn prctl(option: int, arg2: u64, arg3: u64, arg4: u64, arg5: u64) (int | errno);

  // Use `sys::add_key(keytype: *const u8, name: *const u8, payload: *opaque, plen: size, keyring: int)` after importing `sys`. The result has type `(int | errno)`.
  // Build selector `+linux`.
  export fn add_key(keytype: *const u8, name: *const u8, payload: *opaque, plen: size, keyring: int) (int | errno);

  // Use `sys::keyctl(operation: int, arg2: u64, arg3: u64, arg4: u64, arg5: u64)` after importing `sys`. The result has type `(int | errno)`.
  // Build selector `+linux`.
  export fn keyctl(operation: int, arg2: u64, arg3: u64, arg4: u64, arg5: u64) (int | errno);

  // Use `sys::getsid(pid: pid_t)` after importing `sys`. The result has type `(pid_t | errno)`.
  // Build selector `+linux`.
  export fn getsid(pid: pid_t) (pid_t | errno);

  // Use `sys::setsid()` after importing `sys`. The result has type `(void | errno)`.
  // Build selector `+linux`.
  export fn setsid() (void | errno);

  // Use `sys::mount(source: path, target: path, filesystemtype: *const u8, mountflags: u64, data: nullable *opaque)` after importing `sys`. The result has type `(void | errno)`.
  // Build selector `+linux`.
  export fn mount(source: path, target: path, filesystemtype: *const u8, mountflags: u64, data: nullable *opaque) (void | errno);

  // Use `sys::umount2(target: path, flags: int)` after importing `sys`. The result has type `(void | errno)`.
  // Build selector `+linux`.
  export fn umount2(target: path, flags: int) (void | errno);

  // Use `sys::ptrace(request: int, pid: pid_t, addr: uintptr, data: uintptr)` after importing `sys`. The result has type `(u64 | errno)`.
  // Build selector `+linux`.
  export fn ptrace(request: int, pid: pid_t, addr: uintptr, data: uintptr) (u64 | errno);

  // Use `sys::sync()` after importing `sys`. The result has type `void`.
  // Build selector `+linux`.
  export fn sync() void;

  // Use `sys::memfd_create(name: path, flags: uint)` after importing `sys`. The result has type `(int | errno)`.
  // Build selector `+linux`.
  export fn memfd_create(name: path, flags: uint) (int | errno);

  // Use `sys::splice(fd_in: int, off_in: nullable *u64, fd_out: int, off_out: nullable *u64, ln: size, flags: uint)` after importing `sys`. The result has type `(size | errno)`.
  // Build selector `+linux`.
  export fn splice(fd_in: int, off_in: nullable *u64, fd_out: int, off_out: nullable *u64, ln: size, flags: uint) (size | errno);

  // Use `sys::tee(fd_in: int, fd_out: int, ln: size, flags: uint)` after importing `sys`. The result has type `(size | errno)`.
  // Build selector `+linux`.
  export fn tee(fd_in: int, fd_out: int, ln: size, flags: uint) (size | errno);

  // Use `sys::fallocate(fd: int, mode: int, off: i64, ln: i64)` after importing `sys`. The result has type `(void | errno)`.
  // Build selector `+linux`.
  export fn fallocate(fd: int, mode: int, off: i64, ln: i64) (void | errno);

  // Use `sys::posix_fallocate(fd: int, off: i64, ln: i64)` after importing `sys`. The result has type `(void | errno)`.
  // Build selector `+linux`.
  export fn posix_fallocate(fd: int, off: i64, ln: i64) (void | errno);

  // Use `sys::flock(fd: int, op: int)` after importing `sys`. The result has type `(void | errno)`.
  // Build selector `+linux`.
  export fn flock(fd: int, op: int) (void | errno);

  // Use `sys::inotify_init()` after importing `sys`. The result has type `(int | errno)`.
  // Build selector `+linux`.
  export fn inotify_init() (int | errno);

  // Use `sys::inotify_init1(flags: int)` after importing `sys`. The result has type `(int | errno)`.
  // Build selector `+linux`.
  export fn inotify_init1(flags: int) (int | errno);

  // Use `sys::inotify_add_watch(fd: int, path: path, mask: u32)` after importing `sys`. The result has type `(int | errno)`.
  // Build selector `+linux`.
  export fn inotify_add_watch(fd: int, path: path, mask: u32) (int | errno);

  // Use `sys::inotify_rm_watch(fd: int, wd: int)` after importing `sys`. The result has type `(int | errno)`.
  // Build selector `+linux`.
  export fn inotify_rm_watch(fd: int, wd: int) (int | errno);

  // Use `sys::shmat(id: int, addr: *const opaque, flag: int)` after importing `sys`. The result has type `*opaque`.
  // Build selector `+linux`.
  export fn shmat(id: int, addr: *const opaque, flag: int) *opaque;

  // Use `sys::sched_getaffinity(pid: pid_t, cpusetsize: size, mask: *cpu_set)` after importing `sys`. The result has type `(void | errno)`.
  // Build selector `+linux`.
  export fn sched_getaffinity(pid: pid_t, cpusetsize: size, mask: *cpu_set) (void | errno);

  // Use `sys::sched_setaffinity(pid: pid_t, cpusetsize: size, mask: *const cpu_set)` after importing `sys`. The result has type `(void | errno)`.
  // Build selector `+linux`.
  export fn sched_setaffinity(pid: pid_t, cpusetsize: size, mask: *const cpu_set) (void | errno);

  // Use `sys::getrlimit(resource: int, rlim: *rlimit)` after importing `sys`. The result has type `(void | errno)`.
  // Build selector `+linux`.
  export fn getrlimit(resource: int, rlim: *rlimit) (void | errno);

  // Use `sys::setrlimit(resource: int, rlim: *const rlimit)` after importing `sys`. The result has type `(void | errno)`.
  // Build selector `+linux`.
  export fn setrlimit(resource: int, rlim: *const rlimit) (void | errno);

  // Use `sys::shutdown(sockfd: int, how: int)` after importing `sys`. The result has type `(void | errno)`.
  // Build selector `+linux`.
  export fn shutdown(sockfd: int, how: int) (void | errno);

  // Sets an extended file attribute.
  // Build selector `+linux`.
  export fn setxattr(path: path, name: str, value: []u8, flags: int = 0) (void | errno);

  // Gets an extended file attribute.
  // Build selector `+linux`.
  export fn getxattr(path: path, name: str, value: []u8) (u64 | errno);

  // Removes an extended file attribute.
  // Build selector `+linux`.
  export fn removexattr(path: path, name: str) (void | errno);

  // Use `sys::fsync(fd: int)` after importing `sys`. The result has type `(void | errno)`.
  // Build selector `+linux`.
  export fn fsync(fd: int) (void | errno);

  // Use `sys::fdatasync(fd: int)` after importing `sys`. The result has type `(void | errno)`.
  // Build selector `+linux`.
  export fn fdatasync(fd: int) (void | errno);

  // Use `sys::sigqueueinfo(tgid: pid_t, sig: int, info: *siginfo)` after importing `sys`. The result has type `(void | errno)`.
  // Build selector `+linux`.
  export fn sigqueueinfo(tgid: pid_t, sig: int, info: *siginfo) (void | errno);

  // Use `sys::pidfd_open(pid: pid_t, flags: uint)` after importing `sys`. The result has type `(int | errno)`.
  // Build selector `+linux`.
  export fn pidfd_open(pid: pid_t, flags: uint) (int | errno);

  // Use `sys::pidfd_getfd(pidfd: int, targetfd: int, flags: uint)` after importing `sys`. The result has type `(int | errno)`.
  // Build selector `+linux`.
  export fn pidfd_getfd(pidfd: int, targetfd: int, flags: uint) (int | errno);

  // Use `sys::pidfd_send_signal(pidfd: int, sig: int, info: nullable *siginfo, flags: uint)` after importing `sys`. The result has type `(void | errno)`.
  // Build selector `+linux`.
  export fn pidfd_send_signal(pidfd: int, sig: int, info: nullable *siginfo, flags: uint) (void | errno);

  // Use `sys::clone3(cl_args: *clone_args)` after importing `sys`. The result has type `(pid_t | errno)`.
  // Build selector `+linux`.
  export fn clone3(cl_args: *clone_args) (pid_t | errno);

  // Scheduling
  // Build selector `+linux`.
  export fn sched_getscheduler(pid: pid_t) (int | errno);

  // Use `sys::sched_setscheduler(pid: pid_t, policy: int, params: *sched_param)` after importing `sys`. The result has type `(int | errno)`.
  // Build selector `+linux`.
  export fn sched_setscheduler(pid: pid_t, policy: int, params: *sched_param) (int | errno);

  // Use `sys::sched_getattr(pid: pid_t, attr: *sched_attr, size_: uint, flags: uint)` after importing `sys`. The result has type `(void | errno)`.
  // Build selector `+linux`.
  export fn sched_getattr(pid: pid_t, attr: *sched_attr, size_: uint, flags: uint) (void | errno);

  // Use `sys::sched_setattr(pid: pid_t, attr: *sched_attr, flags: uint)` after importing `sys`. The result has type `(void | errno)`.
  // Build selector `+linux`.
  export fn sched_setattr(pid: pid_t, attr: *sched_attr, flags: uint) (void | errno);

  // Use `sys::sched_yield()` after importing `sys`. The result has type `void`.
  // Build selector `+linux`.
  export fn sched_yield() void;

  // Use `sys::statfs(path: path, buf: *fsstat)` after importing `sys`. The result has type `(void | errno)`.
  // Build selector `+linux`.
  export fn statfs(path: path, buf: *fsstat) (void | errno);

  // Use `sys::fstatfs(fd: int, buf: *fsstat)` after importing `sys`. The result has type `(void | errno)`.
  // Build selector `+linux`.
  export fn fstatfs(fd: int, buf: *fsstat) (void | errno);

  // Use `sys::getitimer(which: int, cur: *itimerval)` after importing `sys`. The result has type `(void | errno)`.
  // Build selector `+linux`.
  export fn getitimer(which: int, cur: *itimerval) (void | errno);

  // Use `sys::setitimer(which: int, newval: *itimerval, oldval: nullable *itimerval)` after importing `sys`. The result has type `(void | errno)`.
  // Build selector `+linux`.
  export fn setitimer(which: int, newval: *itimerval, oldval: nullable *itimerval) (void | errno);

  // Use `sys::sigwaitinfo(set: *sigset, info: nullable *siginfo)` after importing `sys`. The result has type `(int | errno)`.
  // Build selector `+linux`.
  export fn sigwaitinfo(set: *sigset, info: nullable *siginfo) (int | errno);

  // Use `sys::sigtimedwait(set: *sigset, info: nullable *siginfo, timeout: nullable *timespec)` after importing `sys`. The result has type `(int | errno)`.
  // Build selector `+linux`.
  export fn sigtimedwait(set: *sigset, info: nullable *siginfo, timeout: nullable *timespec) (int | errno);

  // Use `sys::wexitstatus(s: int)` after importing `sys`. The result has type `int`.
  // Build selector `+linux`.
  export fn wexitstatus(s: int) int;

  // Use `sys::wtermsig(s: int)` after importing `sys`. The result has type `int`.
  // Build selector `+linux`.
  export fn wtermsig(s: int) int;

  // Use `sys::wstopsig(s: int)` after importing `sys`. The result has type `int`.
  // Build selector `+linux`.
  export fn wstopsig(s: int) int;

  // Use `sys::wcoredump(s: int)` after importing `sys`. The result has type `int`.
  // Build selector `+linux`.
  export fn wcoredump(s: int) int;

  // Use `sys::wifexited(s: int)` after importing `sys`. The result has type `bool`.
  // Build selector `+linux`.
  export fn wifexited(s: int) bool;

  // Use `sys::wifstopped(s: int)` after importing `sys`. The result has type `bool`.
  // Build selector `+linux`.
  export fn wifstopped(s: int) bool;

  // Use `sys::wifsignaled(s: int)` after importing `sys`. The result has type `bool`.
  // Build selector `+linux`.
  export fn wifsignaled(s: int) bool;

  // Use `sys::wifcontinued(s: int)` after importing `sys`. The result has type `bool`.
  // Build selector `+linux`.
  export fn wifcontinued(s: int) bool;

}

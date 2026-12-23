const std = @import("std");

/// This file provides the system interface functions for Linux matching those
/// that are provided by libc, whether or not libc is linked. The following
/// abstractions are made:
/// * Implement all the syscalls in the same way that libc functions will
///   provide `rename` when only the `renameat` syscall exists.
pub const linux = struct {

  /// Use `std.os.linux.syscall_arg_t` from `std.os.linux`. Defined as `syscall_bits.syscall_arg_t`.
  pub const syscall_arg_t = syscall_bits.syscall_arg_t;

  /// Use `std.os.linux.syscall0` from `std.os.linux`. Defined as `syscall_bits.syscall0`.
  pub const syscall0 = syscall_bits.syscall0;

  /// Use `std.os.linux.syscall1` from `std.os.linux`. Defined as `syscall_bits.syscall1`.
  pub const syscall1 = syscall_bits.syscall1;

  /// Use `std.os.linux.syscall2` from `std.os.linux`. Defined as `syscall_bits.syscall2`.
  pub const syscall2 = syscall_bits.syscall2;

  /// Use `std.os.linux.syscall3` from `std.os.linux`. Defined as `syscall_bits.syscall3`.
  pub const syscall3 = syscall_bits.syscall3;

  /// Use `std.os.linux.syscall4` from `std.os.linux`. Defined as `syscall_bits.syscall4`.
  pub const syscall4 = syscall_bits.syscall4;

  /// Use `std.os.linux.syscall5` from `std.os.linux`. Defined as `syscall_bits.syscall5`.
  pub const syscall5 = syscall_bits.syscall5;

  /// Use `std.os.linux.syscall6` from `std.os.linux`. Defined as `syscall_bits.syscall6`.
  pub const syscall6 = syscall_bits.syscall6;

  /// Use `std.os.linux.syscall7` from `std.os.linux`. Defined as `syscall_bits.syscall7`.
  pub const syscall7 = syscall_bits.syscall7;

  /// Use `std.os.linux.restore` from `std.os.linux`. Defined as `syscall_bits.restore`.
  pub const restore = syscall_bits.restore;

  /// Use `std.os.linux.restore_rt` from `std.os.linux`. Defined as `syscall_bits.restore_rt`.
  pub const restore_rt = syscall_bits.restore_rt;

  /// Use `std.os.linux.socketcall` from `std.os.linux`. Defined as `syscall_bits.socketcall`.
  pub const socketcall = syscall_bits.socketcall;

  /// Use `std.os.linux.syscall_pipe` from `std.os.linux`. Defined as `syscall_bits.syscall_pipe`.
  pub const syscall_pipe = syscall_bits.syscall_pipe;

  /// Use `std.os.linux.syscall_fork` from `std.os.linux`. Defined as `syscall_bits.syscall_fork`.
  pub const syscall_fork = syscall_bits.syscall_fork;

  /// Use `std.os.linux.syscall_lseek` from `std.os.linux`. Defined as `syscall_bits.syscall_lseek`.
  pub const syscall_lseek = syscall_bits.syscall_lseek;

  /// Call `std.os.linux.clone(func: *const fn (arg: usize) callconv(.c) u8, stack: usize, flags: u32, arg: usize, ptid: ?*pid_t, tp: usize, ctid: ?*pid_t)`. The result type is `usize`.
  pub fn clone(func: *const fn (arg: usize) callconv(.c) u8, stack: usize, flags: u32, arg: usize, ptid: ?*pid_t, tp: usize, ctid: ?*pid_t) usize { unreachable; }

  /// Use `std.os.linux.ARCH` from `std.os.linux`. Defined as `arch_bits.ARCH`.
  pub const ARCH = arch_bits.ARCH;

  /// Use `std.os.linux.SC` from `std.os.linux`. Defined as `arch_bits.SC`.
  pub const SC = arch_bits.SC;

  /// Use `std.os.linux.VDSO` from `std.os.linux`. Defined as `arch_bits.VDSO`.
  pub const VDSO = arch_bits.VDSO;

  /// Use `std.os.linux.user_desc` from `std.os.linux`. Defined as `arch_bits.user_desc`.
  pub const user_desc = arch_bits.user_desc;

  /// Use `std.os.linux.blkcnt_t` from `std.os.linux`. Defined as `u64`.
  pub const blkcnt_t = u64;

  /// Use `std.os.linux.blksize_t` from `std.os.linux`. Defined as `u32`.
  pub const blksize_t = u32;

  /// Use `std.os.linux.dev_t` from `std.os.linux`. Defined as `u32`.
  pub const dev_t = u32;

  /// Use `std.os.linux.ino_t` from `std.os.linux`. Defined as `u64`.
  pub const ino_t = u64;

  /// Use `std.os.linux.mode_t` from `std.os.linux`. Defined as `u32`.
  pub const mode_t = u32;

  /// Use `std.os.linux.nlink_t` from `std.os.linux`. Defined as `u32`.
  pub const nlink_t = u32;

  /// Use `std.os.linux.off_t` from `std.os.linux`. Defined as `i64`.
  pub const off_t = i64;

  /// Use `std.os.linux.pid_t` from `std.os.linux`. Defined as `i32`.
  pub const pid_t = i32;

  /// Use `std.os.linux.fd_t` from `std.os.linux`. Defined as `i32`.
  pub const fd_t = i32;

  /// Use `std.os.linux.socket_t` from `std.os.linux`. Defined as `fd_t`.
  pub const socket_t = fd_t;

  /// Use `std.os.linux.uid_t` from `std.os.linux`. Defined as `u32`.
  pub const uid_t = u32;

  /// Use `std.os.linux.gid_t` from `std.os.linux`. Defined as `u32`.
  pub const gid_t = u32;

  /// Use `std.os.linux.clock_t` from `std.os.linux`. Defined as `isize`.
  pub const clock_t = isize;

  /// Use `std.os.linux.time_t` from `std.os.linux`. Defined as `arch_bits.time_t`.
  pub const time_t = arch_bits.time_t;

  /// Use `std.os.linux.SYS` from `std.os.linux`. See `linux.zig` for the target-specific definition.
  pub const SYS = undefined;

  /// The `std.os.linux.MAP_TYPE` enum in `std.os.linux`.
  pub const MAP_TYPE = enum {

    /// Use `.SHARED` when a `std.os.linux.MAP_TYPE` value is expected.
    SHARED,

    /// Use `.PRIVATE` when a `std.os.linux.MAP_TYPE` value is expected.
    PRIVATE,

    /// Use `.SHARED_VALIDATE` when a `std.os.linux.MAP_TYPE` value is expected.
    SHARED_VALIDATE,

    /// Use `.DROPPABLE` when a `std.os.linux.MAP_TYPE` value is expected.
    DROPPABLE,
  };

  /// Use `std.os.linux.MAP` from `std.os.linux`. See `linux.zig` for the target-specific definition.
  pub const MAP = undefined;

  /// The `std.os.linux.MREMAP` struct in `std.os.linux`.
  pub const MREMAP = struct {

    /// Field of `std.os.linux.MREMAP` with type `bool`. Defaults to `false`.
    MAYMOVE: bool,

    /// Field of `std.os.linux.MREMAP` with type `bool`. Defaults to `false`.
    FIXED: bool,

    /// Field of `std.os.linux.MREMAP` with type `bool`. Defaults to `false`.
    DONTUNMAP: bool,

    /// Field of `std.os.linux.MREMAP` with type `u29`. Defaults to `0`.
    _: u29,
  };

  /// Use `std.os.linux.O` from `std.os.linux`. See `linux.zig` for the target-specific definition.
  pub const O = undefined;

  /// Use `std.os.linux.HWCAP` from `std.os.linux`. See `linux.zig` for the target-specific definition.
  pub const HWCAP = undefined;

  /// The `std.os.linux.RENAME` struct in `std.os.linux`.
  pub const RENAME = struct {

    /// Cannot be set together with `EXCHANGE`.
    NOREPLACE: bool,

    /// Cannot be set together with `NOREPLACE`.
    EXCHANGE: bool,

    /// Field of `std.os.linux.RENAME` with type `bool`. Defaults to `false`.
    WHITEOUT: bool,

    /// Field of `std.os.linux.RENAME` with type `u29`. Defaults to `0`.
    _: u29,
  };

  /// Set by startup code, used by `getauxval`.
  pub var elf_aux_maybe: ?[*]std.elf.Auxv = null;

  /// The `std.os.linux.getauxval` struct in `std.os.linux`.
  pub const getauxval = struct {
  };

  /// Get the errno from a syscall return value. SUCCESS means no error.
  pub fn errno(r: anytype) E { unreachable; }

  /// Call `std.os.linux.brk(addr: usize)`. The result type is `usize`.
  pub fn brk(addr: usize) usize { unreachable; }

  /// Call `std.os.linux.dup(old: fd_t)`. The result type is `usize`.
  pub fn dup(old: fd_t) usize { unreachable; }

  /// Call `std.os.linux.dup2(old: fd_t, new: fd_t)`. The result type is `usize`.
  pub fn dup2(old: fd_t, new: fd_t) usize { unreachable; }

  /// Call `std.os.linux.dup3(old: fd_t, new: fd_t, flags: u32)`. The result type is `usize`.
  pub fn dup3(old: fd_t, new: fd_t, flags: u32) usize { unreachable; }

  /// Call `std.os.linux.chdir(path: [*:0]const u8)`. The result type is `usize`.
  pub fn chdir(path: [*:0]const u8) usize { unreachable; }

  /// Call `std.os.linux.fchdir(fd: fd_t)`. The result type is `usize`.
  pub fn fchdir(fd: fd_t) usize { unreachable; }

  /// Call `std.os.linux.chroot(path: [*:0]const u8)`. The result type is `usize`.
  pub fn chroot(path: [*:0]const u8) usize { unreachable; }

  /// Call `std.os.linux.execve(path: [*:0]const u8, argv: [*:null]const ?[*:0]const u8, envp: [*:null]const ?[*:0]const u8)`. The result type is `usize`.
  pub fn execve(path: [*:0]const u8, argv: [*:null]const ?[*:0]const u8, envp: [*:null]const ?[*:0]const u8) usize { unreachable; }

  /// The `std.os.linux.EXECVEAT` struct in `std.os.linux`.
  pub const EXECVEAT = struct {

    /// Field of `std.os.linux.EXECVEAT` with type `u19`. Defaults to `0`.
    _: u19,
  };

  /// Call `std.os.linux.execveat(dirfd: fd_t, path: [*:0]const u8, argv: [*:null]const ?[*:0]const u8, envp: [*:null]const ?[*:0]const u8, flags: EXECVEAT)`. The result type is `usize`.
  pub fn execveat(dirfd: fd_t, path: [*:0]const u8, argv: [*:null]const ?[*:0]const u8, envp: [*:null]const ?[*:0]const u8, flags: EXECVEAT) usize { unreachable; }

  /// Call `std.os.linux.fork()`. The result type is `usize`.
  pub fn fork() usize { unreachable; }

  /// Call `std.os.linux.futimens(fd: fd_t, times: ?*const [2]timespec)`. The result type is `usize`.
  pub fn futimens(fd: fd_t, times: ?*const [2]timespec) usize { unreachable; }

  /// Call `std.os.linux.utimensat(dirfd: fd_t, path: ?[*:0]const u8, times: ?*const [2]timespec, flags: u32)`. The result type is `usize`.
  pub fn utimensat(dirfd: fd_t, path: ?[*:0]const u8, times: ?*const [2]timespec, flags: u32) usize { unreachable; }

  /// Call `std.os.linux.fallocate(fd: fd_t, mode: mode_t, offset: off_t, length: off_t)`. The result type is `usize`.
  pub fn fallocate(fd: fd_t, mode: mode_t, offset: off_t, length: off_t) usize { unreachable; }

  /// The `std.os.linux.futex_param4` union in `std.os.linux`.
  pub const futex_param4 = union {

    /// Use `.timeout` when a `std.os.linux.futex_param4` value is expected.
    timeout,

    /// On all platforms only the bottom 32-bits of `val2` are relevant.
    /// This is 64-bit to match the pointer in the union.
    val2,
  };

  /// The futex v1 syscall, see also the newer the futex2_{wait,wakeup,requeue,waitv} syscalls.
  ///
  /// The futex_op parameter is a sub-command and flags.  The sub-command
  /// defines which of the subsequent paramters are relevant.
  pub fn futex(uaddr: *const anyopaque, futex_op: FUTEX_OP, val: u32, val2timeout: futex_param4, uaddr2: ?*const anyopaque, val3: u32) usize { unreachable; }

  /// Three-argument variation of the v1 futex call.  Only suitable for a
  /// futex_op that ignores the remaining arguments (e.g., FUTUX_OP.WAKE).
  pub fn futex_3arg(uaddr: *const anyopaque, futex_op: FUTEX_OP, val: u32) usize { unreachable; }

  /// Four-argument variation on the v1 futex call.  Only suitable for
  /// futex_op that ignores the remaining arguments (e.g., FUTEX_OP.WAIT).
  pub fn futex_4arg(uaddr: *const anyopaque, futex_op: FUTEX_OP, val: u32, timeout: ?*const timespec) usize { unreachable; }

  /// Given an array of `futex2_waitone`, wait on each uaddr.
  /// The thread wakes if a futex_wake() is performed at any uaddr.
  /// The syscall returns immediately if any futex has *uaddr != val.
  /// timeout is an optional, absolute timeout value for the operation.
  /// The `flags` argument is for future use and currently should be `.{}`.
  /// Flags for private futexes, sizes, etc. should be set on the
  /// individual flags of each `futex2_waitone`.
  ///
  /// Returns the array index of one of the woken futexes.
  /// No further information is provided: any number of other futexes may also
  /// have been woken by the same event, and if more than one futex was woken,
  /// the returned index may refer to any one of them.
  /// (It is not necessaryily the futex with the smallest index, nor the one
  /// most recently woken, nor...)
  ///
  /// Requires at least kernel v5.16.
  pub fn futex2_waitv(futexes: [*]const futex2_waitone, nr_futexes: u32, flags: FUTEX2_FLAGS_WAITV, timeout: ?*const kernel_timespec, clockid: clockid_t) usize { unreachable; }

  /// Wait on a single futex.
  /// Identical to the futex v1 `FUTEX.FUTEX_WAIT_BITSET` op, except it is part of the
  /// futex2 family of calls.
  ///
  /// Requires at least kernel v6.7.
  pub fn futex2_wait(uaddr: *const anyopaque, val: usize, mask: usize, flags: FUTEX2_FLAGS, timeout: ?*const kernel_timespec, clockid: clockid_t) usize { unreachable; }

  /// Wake (subset of) waiters on given futex.
  /// Identical to the traditional `FUTEX.FUTEX_WAKE_BITSET` op, except it is part of the
  /// futex2 family of calls.
  ///
  /// Requires at least kernel v6.7.
  pub fn futex2_wake(uaddr: *const anyopaque, mask: usize, nr_wake: i32, flags: FUTEX2_FLAGS) usize { unreachable; }

  /// Wake and/or requeue waiter(s) from one futex to another.
  /// Identical to `FUTEX.CMP_REQUEUE`, except it is part of the futex2 family of calls.
  ///
  /// Requires at least kernel v6.7.
  pub fn futex2_requeue(waiters: [*]const futex2_waitone, flags: FUTEX2_FLAGS_REQUEUE, nr_wake: i32, nr_requeue: i32) usize { unreachable; }

  /// Call `std.os.linux.getcwd(buf: [*]u8, size: usize)`. The result type is `usize`.
  pub fn getcwd(buf: [*]u8, size: usize) usize { unreachable; }

  /// Call `std.os.linux.getdents(fd: fd_t, dirp: [*]u8, len: c_uint)`. The result type is `usize`.
  pub fn getdents(fd: fd_t, dirp: [*]u8, len: c_uint) usize { unreachable; }

  /// Call `std.os.linux.getdents64(fd: fd_t, dirp: [*]u8, len: c_uint)`. The result type is `usize`.
  pub fn getdents64(fd: fd_t, dirp: [*]u8, len: c_uint) usize { unreachable; }

  /// Call `std.os.linux.inotify_init1(flags: u32)`. The result type is `usize`.
  pub fn inotify_init1(flags: u32) usize { unreachable; }

  /// Call `std.os.linux.inotify_add_watch(fd: fd_t, pathname: [*:0]const u8, mask: u32)`. The result type is `usize`.
  pub fn inotify_add_watch(fd: fd_t, pathname: [*:0]const u8, mask: u32) usize { unreachable; }

  /// Call `std.os.linux.inotify_rm_watch(fd: fd_t, wd: fd_t)`. The result type is `usize`.
  pub fn inotify_rm_watch(fd: fd_t, wd: fd_t) usize { unreachable; }

  /// Call `std.os.linux.fanotify_init(flags: fanotify.InitFlags, event_f_flags: u32)`. The result type is `usize`.
  pub fn fanotify_init(flags: fanotify.InitFlags, event_f_flags: u32) usize { unreachable; }

  /// Call `std.os.linux.fanotify_mark(fd: fd_t, flags: fanotify.MarkFlags, mask: fanotify.MarkMask, dirfd: fd_t, pathname: ?[*:0]const u8)`. The result type is `usize`.
  pub fn fanotify_mark(fd: fd_t, flags: fanotify.MarkFlags, mask: fanotify.MarkMask, dirfd: fd_t, pathname: ?[*:0]const u8) usize { unreachable; }

  /// Call `std.os.linux.name_to_handle_at(dirfd: fd_t, pathname: [*:0]const u8, handle: *file_handle, mount_id: *i32, flags: u32)`. The result type is `usize`.
  pub fn name_to_handle_at(dirfd: fd_t, pathname: [*:0]const u8, handle: *file_handle, mount_id: *i32, flags: u32) usize { unreachable; }

  /// Call `std.os.linux.readlink(noalias path: [*:0]const u8, noalias buf_ptr: [*]u8, buf_len: usize)`. The result type is `usize`.
  pub fn readlink(noalias path: [*:0]const u8, noalias buf_ptr: [*]u8, buf_len: usize) usize { unreachable; }

  /// Call `std.os.linux.readlinkat(dirfd: fd_t, noalias path: [*:0]const u8, noalias buf_ptr: [*]u8, buf_len: usize)`. The result type is `usize`.
  pub fn readlinkat(dirfd: fd_t, noalias path: [*:0]const u8, noalias buf_ptr: [*]u8, buf_len: usize) usize { unreachable; }

  /// Call `std.os.linux.mkdir(path: [*:0]const u8, mode: mode_t)`. The result type is `usize`.
  pub fn mkdir(path: [*:0]const u8, mode: mode_t) usize { unreachable; }

  /// Call `std.os.linux.mkdirat(dirfd: fd_t, path: [*:0]const u8, mode: mode_t)`. The result type is `usize`.
  pub fn mkdirat(dirfd: fd_t, path: [*:0]const u8, mode: mode_t) usize { unreachable; }

  /// Call `std.os.linux.mknod(path: [*:0]const u8, mode: mode_t, dev: dev_t)`. The result type is `usize`.
  pub fn mknod(path: [*:0]const u8, mode: mode_t, dev: dev_t) usize { unreachable; }

  /// Call `std.os.linux.mknodat(dirfd: fd_t, path: [*:0]const u8, mode: mode_t, dev: dev_t)`. The result type is `usize`.
  pub fn mknodat(dirfd: fd_t, path: [*:0]const u8, mode: mode_t, dev: dev_t) usize { unreachable; }

  /// Call `std.os.linux.mount(special: ?[*:0]const u8, dir: [*:0]const u8, fstype: ?[*:0]const u8, flags: u32, data: usize)`. The result type is `usize`.
  pub fn mount(special: ?[*:0]const u8, dir: [*:0]const u8, fstype: ?[*:0]const u8, flags: u32, data: usize) usize { unreachable; }

  /// Call `std.os.linux.umount(special: [*:0]const u8)`. The result type is `usize`.
  pub fn umount(special: [*:0]const u8) usize { unreachable; }

  /// Call `std.os.linux.umount2(special: [*:0]const u8, flags: u32)`. The result type is `usize`.
  pub fn umount2(special: [*:0]const u8, flags: u32) usize { unreachable; }

  /// The `std.os.linux.MOVE_MOUNT` struct in `std.os.linux`.
  pub const MOVE_MOUNT = struct {

    /// Field of `std.os.linux.MOVE_MOUNT` with type `u23`. Defaults to `0`.
    _: u23,
  };

  /// Call `std.os.linux.move_mount(from_dirfd: fd_t, from_path: [*:0]const u8, to_dirfd: fd_t, to_path: [*:0]const u8, flags: MOVE_MOUNT)`. The result type is `usize`.
  pub fn move_mount(from_dirfd: fd_t, from_path: [*:0]const u8, to_dirfd: fd_t, to_path: [*:0]const u8, flags: MOVE_MOUNT) usize { unreachable; }

  /// The `std.os.linux.MOUNT_ATTR` struct in `std.os.linux`.
  pub const MOUNT_ATTR = struct {

    /// Field of `std.os.linux.MOUNT_ATTR` with type `u10`. Defaults to `0`.
    _: u10,
  };

  /// Call `std.os.linux.mount_setattr(dirfd: fd_t, path: [*:0]const u8, flags: MOUNT_ATTR)`. The result type is `usize`.
  pub fn mount_setattr(dirfd: fd_t, path: [*:0]const u8, flags: MOUNT_ATTR) usize { unreachable; }

  /// The `std.os.linux.FSOPEN` struct in `std.os.linux`.
  pub const FSOPEN = struct {

    /// Field of `std.os.linux.FSOPEN` with type `u31`. Defaults to `0`.
    _: u31,
  };

  /// Call `std.os.linux.fsopen(fsname: [*:0]const u8, flags: FSOPEN)`. The result type is `usize`.
  pub fn fsopen(fsname: [*:0]const u8, flags: FSOPEN) usize { unreachable; }

  /// The `std.os.linux.FSCONFIG_CMD` enum in `std.os.linux`.
  pub const FSCONFIG_CMD = enum {

    /// Set parameter, supplying no value.
    SET_FLAG,

    /// Set parameter, supplying a string value.
    SET_STRING,

    /// Set parameter, supplying a binary blob value.
    SET_BINARY,

    /// Set parameter, supplying an object by path.
    SET_PATH,

    /// Set parameter, supplying an object by (empty) path.
    SET_PATH_EMPTY,

    /// Set parameter, supplying an object by fd.
    SET_FD,

    /// Invoke superblock creation.
    CREATE,

    /// Invoke superblock reconfiguration.
    RECONFIGURE,
  };

  /// Call `std.os.linux.fsconfig(fd: fd_t, cmd: FSCONFIG_CMD, key: ?[*:0]const u8, value: ?[*:0]const u8, aux: u32)`. The result type is `usize`.
  pub fn fsconfig(fd: fd_t, cmd: FSCONFIG_CMD, key: ?[*:0]const u8, value: ?[*:0]const u8, aux: u32) usize { unreachable; }

  /// The `std.os.linux.FSMOUNT` struct in `std.os.linux`.
  pub const FSMOUNT = struct {

    /// Field of `std.os.linux.FSMOUNT` with type `u31`. Defaults to `0`.
    _31: u31,
  };

  /// Call `std.os.linux.fsmount(fsfd: fd_t, flags: FSMOUNT, attr_flags: MOUNT_ATTR)`. The result type is `usize`.
  pub fn fsmount(fsfd: fd_t, flags: FSMOUNT, attr_flags: MOUNT_ATTR) usize { unreachable; }

  /// The `std.os.linux.FSPICK` struct in `std.os.linux`.
  pub const FSPICK = struct {

    /// Field of `std.os.linux.FSPICK` with type `u28`. Defaults to `0`.
    _28: u28,
  };

  /// Call `std.os.linux.fspick(dirfd: fd_t, path: [*:0]const u8, flags: FSPICK)`. The result type is `usize`.
  pub fn fspick(dirfd: fd_t, path: [*:0]const u8, flags: FSPICK) usize { unreachable; }

  /// Call `std.os.linux.pivot_root(new_root: [*:0]const u8, put_old: [*:0]const u8)`. The result type is `usize`.
  pub fn pivot_root(new_root: [*:0]const u8, put_old: [*:0]const u8) usize { unreachable; }

  /// Call `std.os.linux.mmap(address: ?[*]u8, length: usize, prot: PROT, flags: MAP, fd: fd_t, offset: off_t)`. The result type is `usize`.
  pub fn mmap(address: ?[*]u8, length: usize, prot: PROT, flags: MAP, fd: fd_t, offset: off_t) usize { unreachable; }

  /// Call `std.os.linux.mprotect(address: [*]const u8, length: usize, protection: PROT)`. The result type is `usize`.
  pub fn mprotect(address: [*]const u8, length: usize, protection: PROT) usize { unreachable; }

  /// Call `std.os.linux.mremap(old_addr: ?[*]const u8, old_len: usize, new_len: usize, flags: MREMAP, new_addr: ?[*]const u8)`. The result type is `usize`.
  pub fn mremap(old_addr: ?[*]const u8, old_len: usize, new_len: usize, flags: MREMAP, new_addr: ?[*]const u8) usize { unreachable; }

  /// The `std.os.linux.MSF` struct in `std.os.linux`.
  pub const MSF = struct {

    /// Use `std.os.linux.MSF.ASYNC` from `std.os.linux.MSF`. Defined as `1`.
    pub const ASYNC = 1;

    /// Use `std.os.linux.MSF.INVALIDATE` from `std.os.linux.MSF`. Defined as `2`.
    pub const INVALIDATE = 2;

    /// Use `std.os.linux.MSF.SYNC` from `std.os.linux.MSF`. Defined as `4`.
    pub const SYNC = 4;
  };

  /// Can only be called on 64 bit systems.
  pub fn mseal(address: [*]const u8, length: usize, flags: usize) usize { unreachable; }

  /// Call `std.os.linux.msync(address: [*]const u8, length: usize, flags: i32)`. The result type is `usize`.
  pub fn msync(address: [*]const u8, length: usize, flags: i32) usize { unreachable; }

  /// Call `std.os.linux.munmap(address: [*]const u8, length: usize)`. The result type is `usize`.
  pub fn munmap(address: [*]const u8, length: usize) usize { unreachable; }

  /// Call `std.os.linux.mlock(address: [*]const u8, length: usize)`. The result type is `usize`.
  pub fn mlock(address: [*]const u8, length: usize) usize { unreachable; }

  /// Call `std.os.linux.munlock(address: [*]const u8, length: usize)`. The result type is `usize`.
  pub fn munlock(address: [*]const u8, length: usize) usize { unreachable; }

  /// The `std.os.linux.MLOCK` struct in `std.os.linux`.
  pub const MLOCK = struct {

    /// Field of `std.os.linux.MLOCK` with type `bool`. Defaults to `false`.
    ONFAULT: bool,

    /// Field of `std.os.linux.MLOCK` with type `u31`. Defaults to `0`.
    _1: u31,
  };

  /// Call `std.os.linux.mlock2(address: [*]const u8, length: usize, flags: MLOCK)`. The result type is `usize`.
  pub fn mlock2(address: [*]const u8, length: usize, flags: MLOCK) usize { unreachable; }

  /// The `std.os.linux.MCL` struct in `std.os.linux`.
  pub const MCL = struct {

    /// Field of `std.os.linux.MCL` with type `u13`. Defaults to `0`.
    _0: u13,

    /// Field of `std.os.linux.MCL` with type `bool`. Defaults to `false`.
    CURRENT: bool,

    /// Field of `std.os.linux.MCL` with type `bool`. Defaults to `false`.
    FUTURE: bool,

    /// Field of `std.os.linux.MCL` with type `bool`. Defaults to `false`.
    ONFAULT: bool,

    /// Field of `std.os.linux.MCL` with type `u16`. Defaults to `0`.
    _4: u16,
  };

  /// Call `std.os.linux.mlockall(flags: MCL)`. The result type is `usize`.
  pub fn mlockall(flags: MCL) usize { unreachable; }

  /// Call `std.os.linux.munlockall()`. The result type is `usize`.
  pub fn munlockall() usize { unreachable; }

  /// Call `std.os.linux.poll(fds: [*]pollfd, n: nfds_t, timeout: i32)`. The result type is `usize`.
  pub fn poll(fds: [*]pollfd, n: nfds_t, timeout: i32) usize { unreachable; }

  /// Call `std.os.linux.ppoll(fds: [*]pollfd, n: nfds_t, timeout: ?*timespec, sigmask: ?*const sigset_t)`. The result type is `usize`.
  pub fn ppoll(fds: [*]pollfd, n: nfds_t, timeout: ?*timespec, sigmask: ?*const sigset_t) usize { unreachable; }

  /// Call `std.os.linux.read(fd: fd_t, buf: [*]u8, count: usize)`. The result type is `usize`.
  pub fn read(fd: fd_t, buf: [*]u8, count: usize) usize { unreachable; }

  /// Call `std.os.linux.pread(fd: fd_t, buf: [*]u8, count: usize, offset: off_t)`. The result type is `usize`.
  pub fn pread(fd: fd_t, buf: [*]u8, count: usize, offset: off_t) usize { unreachable; }

  /// Call `std.os.linux.readv(fd: fd_t, iov: [*]const iovec, count: usize)`. The result type is `usize`.
  pub fn readv(fd: fd_t, iov: [*]const iovec, count: usize) usize { unreachable; }

  /// Call `std.os.linux.preadv(fd: fd_t, iov: [*]const iovec, count: usize, offset: off_t)`. The result type is `usize`.
  pub fn preadv(fd: fd_t, iov: [*]const iovec, count: usize, offset: off_t) usize { unreachable; }

  /// Call `std.os.linux.preadv2(fd: fd_t, iov: [*]const iovec, count: usize, offset: off_t, flags: kernel_rwf)`. The result type is `usize`.
  pub fn preadv2(fd: fd_t, iov: [*]const iovec, count: usize, offset: off_t, flags: kernel_rwf) usize { unreachable; }

  /// Call `std.os.linux.write(fd: fd_t, buf: [*]const u8, count: usize)`. The result type is `usize`.
  pub fn write(fd: fd_t, buf: [*]const u8, count: usize) usize { unreachable; }

  /// Call `std.os.linux.pwrite(fd: fd_t, buf: [*]const u8, count: usize, offset: off_t)`. The result type is `usize`.
  pub fn pwrite(fd: fd_t, buf: [*]const u8, count: usize, offset: off_t) usize { unreachable; }

  /// Call `std.os.linux.writev(fd: fd_t, iov: [*]const iovec_const, count: usize)`. The result type is `usize`.
  pub fn writev(fd: fd_t, iov: [*]const iovec_const, count: usize) usize { unreachable; }

  /// Call `std.os.linux.pwritev(fd: fd_t, iov: [*]const iovec_const, count: usize, offset: off_t)`. The result type is `usize`.
  pub fn pwritev(fd: fd_t, iov: [*]const iovec_const, count: usize, offset: off_t) usize { unreachable; }

  /// Call `std.os.linux.pwritev2(fd: fd_t, iov: [*]const iovec_const, count: usize, offset: off_t, flags: kernel_rwf)`. The result type is `usize`.
  pub fn pwritev2(fd: fd_t, iov: [*]const iovec_const, count: usize, offset: off_t, flags: kernel_rwf) usize { unreachable; }

  /// Call `std.os.linux.rmdir(path: [*:0]const u8)`. The result type is `usize`.
  pub fn rmdir(path: [*:0]const u8) usize { unreachable; }

  /// Call `std.os.linux.symlink(existing: [*:0]const u8, new: [*:0]const u8)`. The result type is `usize`.
  pub fn symlink(existing: [*:0]const u8, new: [*:0]const u8) usize { unreachable; }

  /// Call `std.os.linux.symlinkat(existing: [*:0]const u8, newfd: fd_t, newpath: [*:0]const u8)`. The result type is `usize`.
  pub fn symlinkat(existing: [*:0]const u8, newfd: fd_t, newpath: [*:0]const u8) usize { unreachable; }

  /// Call `std.os.linux.access(path: [*:0]const u8, mode: mode_t)`. The result type is `usize`.
  pub fn access(path: [*:0]const u8, mode: mode_t) usize { unreachable; }

  /// Call `std.os.linux.faccessat(dirfd: fd_t, path: [*:0]const u8, mode: mode_t, flags: u32)`. The result type is `usize`.
  pub fn faccessat(dirfd: fd_t, path: [*:0]const u8, mode: mode_t, flags: u32) usize { unreachable; }

  /// Call `std.os.linux.acct(path: [*:0]const u8)`. The result type is `usize`.
  pub fn acct(path: [*:0]const u8) usize { unreachable; }

  /// Call `std.os.linux.pipe(fd: *[2]fd_t)`. The result type is `usize`.
  pub fn pipe(fd: *[2]fd_t) usize { unreachable; }

  /// Call `std.os.linux.pipe2(fd: *[2]fd_t, flags: O)`. The result type is `usize`.
  pub fn pipe2(fd: *[2]fd_t, flags: O) usize { unreachable; }

  /// Call `std.os.linux.ftruncate(fd: fd_t, length: off_t)`. The result type is `usize`.
  pub fn ftruncate(fd: fd_t, length: off_t) usize { unreachable; }

  /// Call `std.os.linux.rename(old: [*:0]const u8, new: [*:0]const u8)`. The result type is `usize`.
  pub fn rename(old: [*:0]const u8, new: [*:0]const u8) usize { unreachable; }

  /// Call `std.os.linux.renameat(oldfd: fd_t, oldpath: [*:0]const u8, newfd: fd_t, newpath: [*:0]const u8)`. The result type is `usize`.
  pub fn renameat(oldfd: fd_t, oldpath: [*:0]const u8, newfd: fd_t, newpath: [*:0]const u8) usize { unreachable; }

  /// Call `std.os.linux.renameat2(oldfd: fd_t, oldpath: [*:0]const u8, newfd: fd_t, newpath: [*:0]const u8, flags: RENAME)`. The result type is `usize`.
  pub fn renameat2(oldfd: fd_t, oldpath: [*:0]const u8, newfd: fd_t, newpath: [*:0]const u8, flags: RENAME) usize { unreachable; }

  /// Call `std.os.linux.open(path: [*:0]const u8, flags: O, perm: mode_t)`. The result type is `usize`.
  pub fn open(path: [*:0]const u8, flags: O, perm: mode_t) usize { unreachable; }

  /// Call `std.os.linux.create(path: [*:0]const u8, perm: mode_t)`. The result type is `usize`.
  pub fn create(path: [*:0]const u8, perm: mode_t) usize { unreachable; }

  /// Call `std.os.linux.openat(dirfd: fd_t, path: [*:0]const u8, flags: O, mode: mode_t)`. The result type is `usize`.
  pub fn openat(dirfd: fd_t, path: [*:0]const u8, flags: O, mode: mode_t) usize { unreachable; }

  /// See also `clone` (from the arch-specific include)
  pub fn clone5(flags: usize, child_stack_ptr: usize, parent_tid: *pid_t, child_tid: *pid_t, newtls: usize) usize { unreachable; }

  /// See also `clone` (from the arch-specific include)
  pub fn clone2(flags: u32, child_stack_ptr: usize) usize { unreachable; }

  /// This call cannot fail, and the return value is the caller's thread id
  pub fn set_tid_address(tidptr: ?*pid_t) pid_t { unreachable; }

  /// Call `std.os.linux.close(fd: fd_t)`. The result type is `usize`.
  pub fn close(fd: fd_t) usize { unreachable; }

  /// The `std.os.linux.CLOSE_RANGE` struct in `std.os.linux`.
  pub const CLOSE_RANGE = struct {

    /// Field of `std.os.linux.CLOSE_RANGE` with type `u1`. Defaults to `0`.
    _0: u1,

    /// Field of `std.os.linux.CLOSE_RANGE` with type `u29`. Defaults to `0`.
    _: u29,
  };

  /// Call `std.os.linux.close_range(first: fd_t, last: fd_t, flags: CLOSE_RANGE)`. The result type is `usize`.
  pub fn close_range(first: fd_t, last: fd_t, flags: CLOSE_RANGE) usize { unreachable; }

  /// Call `std.os.linux.fchmod(fd: fd_t, mode: mode_t)`. The result type is `usize`.
  pub fn fchmod(fd: fd_t, mode: mode_t) usize { unreachable; }

  /// Call `std.os.linux.chmod(path: [*:0]const u8, mode: mode_t)`. The result type is `usize`.
  pub fn chmod(path: [*:0]const u8, mode: mode_t) usize { unreachable; }

  /// Call `std.os.linux.fchown(fd: fd_t, owner: uid_t, group: gid_t)`. The result type is `usize`.
  pub fn fchown(fd: fd_t, owner: uid_t, group: gid_t) usize { unreachable; }

  /// Call `std.os.linux.fchownat(fd: fd_t, path: [*:0]const u8, owner: uid_t, group: gid_t, flags: u32)`. The result type is `usize`.
  pub fn fchownat(fd: fd_t, path: [*:0]const u8, owner: uid_t, group: gid_t, flags: u32) usize { unreachable; }

  /// Call `std.os.linux.chown(path: [*:0]const u8, owner: uid_t, group: gid_t)`. The result type is `usize`.
  pub fn chown(path: [*:0]const u8, owner: uid_t, group: gid_t) usize { unreachable; }

  /// Call `std.os.linux.lchown(path: [*:0]const u8, owner: uid_t, group: gid_t)`. The result type is `usize`.
  pub fn lchown(path: [*:0]const u8, owner: uid_t, group: gid_t) usize { unreachable; }

  /// Call `std.os.linux.fchmodat(fd: fd_t, path: [*:0]const u8, mode: mode_t)`. The result type is `usize`.
  pub fn fchmodat(fd: fd_t, path: [*:0]const u8, mode: mode_t) usize { unreachable; }

  /// Call `std.os.linux.fchmodat2(fd: fd_t, path: [*:0]const u8, mode: mode_t, flags: u32)`. The result type is `usize`.
  pub fn fchmodat2(fd: fd_t, path: [*:0]const u8, mode: mode_t, flags: u32) usize { unreachable; }

  /// Can only be called on 32 bit systems. For 64 bit see `lseek`.
  pub fn llseek(fd: fd_t, offset: off_t, result: ?*off_t, whence: u32) u32 { unreachable; }

  /// Can only be called on 64 bit systems. For 32 bit see `llseek`.
  pub fn lseek(fd: fd_t, offset: off_t, whence: u32) u64 { unreachable; }

  /// Call `std.os.linux.exit(status: i32)`. The result type is `noreturn`.
  pub fn exit(status: i32) noreturn { unreachable; }

  /// Call `std.os.linux.exit_group(status: i32)`. The result type is `noreturn`.
  pub fn exit_group(status: i32) noreturn { unreachable; }

  /// flags for the `reboot' system call.
  pub const LINUX_REBOOT = struct {

    /// First magic value required to use _reboot() system call.
    pub const MAGIC1 = enum {

      /// Use `.MAGIC1` when a `std.os.linux.LINUX_REBOOT.MAGIC1` value is expected.
      MAGIC1,
    };

    /// Second magic value required to use _reboot() system call.
    pub const MAGIC2 = enum {

      /// Use `.MAGIC2` when a `std.os.linux.LINUX_REBOOT.MAGIC2` value is expected.
      MAGIC2,

      /// Use `.MAGIC2A` when a `std.os.linux.LINUX_REBOOT.MAGIC2` value is expected.
      MAGIC2A,

      /// Use `.MAGIC2B` when a `std.os.linux.LINUX_REBOOT.MAGIC2` value is expected.
      MAGIC2B,

      /// Use `.MAGIC2C` when a `std.os.linux.LINUX_REBOOT.MAGIC2` value is expected.
      MAGIC2C,
    };

    /// Commands accepted by the _reboot() system call.
    pub const CMD = enum {

      /// Restart system using default command and mode.
      RESTART,

      /// Stop OS and give system control to ROM monitor, if any.
      HALT,

      /// Ctrl-Alt-Del sequence causes RESTART command.
      CAD_ON,

      /// Ctrl-Alt-Del sequence sends SIGINT to init task.
      CAD_OFF,

      /// Stop OS and remove all power from system, if possible.
      POWER_OFF,

      /// Restart system using given command string.
      RESTART2,

      /// Suspend system using software suspend if compiled in.
      SW_SUSPEND,

      /// Restart system using a previously loaded Linux kernel
      KEXEC,
    };
  };

  /// Call `std.os.linux.reboot(magic: LINUX_REBOOT.MAGIC1, magic2: LINUX_REBOOT.MAGIC2, cmd: LINUX_REBOOT.CMD, arg: ?*const anyopaque)`. The result type is `usize`.
  pub fn reboot(magic: LINUX_REBOOT.MAGIC1, magic2: LINUX_REBOOT.MAGIC2, cmd: LINUX_REBOOT.CMD, arg: ?*const anyopaque) usize { unreachable; }

  /// Call `std.os.linux.getrandom(buf: [*]u8, count: usize, flags: u32)`. The result type is `usize`.
  pub fn getrandom(buf: [*]u8, count: usize, flags: u32) usize { unreachable; }

  /// Call `std.os.linux.kill(pid: pid_t, sig: SIG)`. The result type is `usize`.
  pub fn kill(pid: pid_t, sig: SIG) usize { unreachable; }

  /// Call `std.os.linux.tkill(tid: pid_t, sig: SIG)`. The result type is `usize`.
  pub fn tkill(tid: pid_t, sig: SIG) usize { unreachable; }

  /// Call `std.os.linux.tgkill(tgid: pid_t, tid: pid_t, sig: SIG)`. The result type is `usize`.
  pub fn tgkill(tgid: pid_t, tid: pid_t, sig: SIG) usize { unreachable; }

  /// Call `std.os.linux.link(oldpath: [*:0]const u8, newpath: [*:0]const u8)`. The result type is `usize`.
  pub fn link(oldpath: [*:0]const u8, newpath: [*:0]const u8) usize { unreachable; }

  /// Call `std.os.linux.linkat(oldfd: fd_t, oldpath: [*:0]const u8, newfd: fd_t, newpath: [*:0]const u8, flags: u32)`. The result type is `usize`.
  pub fn linkat(oldfd: fd_t, oldpath: [*:0]const u8, newfd: fd_t, newpath: [*:0]const u8, flags: u32) usize { unreachable; }

  /// Call `std.os.linux.unlink(path: [*:0]const u8)`. The result type is `usize`.
  pub fn unlink(path: [*:0]const u8) usize { unreachable; }

  /// Call `std.os.linux.unlinkat(dirfd: fd_t, path: [*:0]const u8, flags: u32)`. The result type is `usize`.
  pub fn unlinkat(dirfd: fd_t, path: [*:0]const u8, flags: u32) usize { unreachable; }

  /// Call `std.os.linux.waitpid(pid: pid_t, status: *i32, flags: u32)`. The result type is `usize`.
  pub fn waitpid(pid: pid_t, status: *i32, flags: u32) usize { unreachable; }

  /// Call `std.os.linux.wait4(pid: pid_t, status: *i32, flags: u32, usage: ?*rusage)`. The result type is `usize`.
  pub fn wait4(pid: pid_t, status: *i32, flags: u32, usage: ?*rusage) usize { unreachable; }

  /// Call `std.os.linux.waitid(id_type: P, id: pid_t, infop: *siginfo_t, flags: u32, usage: ?*rusage)`. The result type is `usize`.
  pub fn waitid(id_type: P, id: pid_t, infop: *siginfo_t, flags: u32, usage: ?*rusage) usize { unreachable; }

  /// The `std.os.linux.F` struct in `std.os.linux`.
  pub const F = struct {

    /// Use `std.os.linux.F.DUPFD` from `std.os.linux.F`. Defined as `0`.
    pub const DUPFD = 0;

    /// Use `std.os.linux.F.GETFD` from `std.os.linux.F`. Defined as `1`.
    pub const GETFD = 1;

    /// Use `std.os.linux.F.SETFD` from `std.os.linux.F`. Defined as `2`.
    pub const SETFD = 2;

    /// Use `std.os.linux.F.GETFL` from `std.os.linux.F`. Defined as `3`.
    pub const GETFL = 3;

    /// Use `std.os.linux.F.SETFL` from `std.os.linux.F`. Defined as `4`.
    pub const SETFL = 4;

    /// Use `std.os.linux.F.GETLK` from `std.os.linux.F`. Defined as `GET_SET_LK.GETLK`.
    pub const GETLK = GET_SET_LK.GETLK;

    /// Use `std.os.linux.F.SETLK` from `std.os.linux.F`. Defined as `GET_SET_LK.SETLK`.
    pub const SETLK = GET_SET_LK.SETLK;

    /// Use `std.os.linux.F.SETLKW` from `std.os.linux.F`. Defined as `GET_SET_LK.SETLKW`.
    pub const SETLKW = GET_SET_LK.SETLKW;

    /// Use `std.os.linux.F.SETOWN` from `std.os.linux.F`. Defined as `GET_SET_OWN.SETOWN`.
    pub const SETOWN = GET_SET_OWN.SETOWN;

    /// Use `std.os.linux.F.GETOWN` from `std.os.linux.F`. Defined as `GET_SET_OWN.GETOWN`.
    pub const GETOWN = GET_SET_OWN.GETOWN;

    /// Use `std.os.linux.F.SETSIG` from `std.os.linux.F`. Defined as `if (is_hppa) 13 else 10`.
    pub const SETSIG = if (is_hppa) 13 else 10;

    /// Use `std.os.linux.F.GETSIG` from `std.os.linux.F`. Defined as `if (is_hppa) 14 else 11`.
    pub const GETSIG = if (is_hppa) 14 else 11;

    /// Use `std.os.linux.F.SETOWN_EX` from `std.os.linux.F`. Defined as `15`.
    pub const SETOWN_EX = 15;

    /// Use `std.os.linux.F.GETOWN_EX` from `std.os.linux.F`. Defined as `16`.
    pub const GETOWN_EX = 16;

    /// Use `std.os.linux.F.GETOWNER_UIDS` from `std.os.linux.F`. Defined as `17`.
    pub const GETOWNER_UIDS = 17;

    /// Use `std.os.linux.F.OFD_GETLK` from `std.os.linux.F`. Defined as `36`.
    pub const OFD_GETLK = 36;

    /// Use `std.os.linux.F.OFD_SETLK` from `std.os.linux.F`. Defined as `37`.
    pub const OFD_SETLK = 37;

    /// Use `std.os.linux.F.OFD_SETLKW` from `std.os.linux.F`. Defined as `38`.
    pub const OFD_SETLKW = 38;

    /// Use `std.os.linux.F.RDLCK` from `std.os.linux.F`. Defined as `if (is_sparc) 1 else 0`.
    pub const RDLCK = if (is_sparc) 1 else 0;

    /// Use `std.os.linux.F.WRLCK` from `std.os.linux.F`. Defined as `if (is_sparc) 2 else 1`.
    pub const WRLCK = if (is_sparc) 2 else 1;

    /// Use `std.os.linux.F.UNLCK` from `std.os.linux.F`. Defined as `if (is_sparc) 3 else if (native_arch == .alpha) 8 else 2`.
    pub const UNLCK = if (is_sparc) 3 else if (native_arch == .alpha) 8 else 2;

    /// Use `std.os.linux.F.LINUX_SPECIFIC_BASE` from `std.os.linux.F`. Defined as `1024`.
    pub const LINUX_SPECIFIC_BASE = 1024;

    /// Use `std.os.linux.F.SETLEASE` from `std.os.linux.F`. Defined as `LINUX_SPECIFIC_BASE + 0`.
    pub const SETLEASE = LINUX_SPECIFIC_BASE + 0;

    /// Use `std.os.linux.F.GETLEASE` from `std.os.linux.F`. Defined as `LINUX_SPECIFIC_BASE + 1`.
    pub const GETLEASE = LINUX_SPECIFIC_BASE + 1;

    /// Use `std.os.linux.F.NOTIFY` from `std.os.linux.F`. Defined as `LINUX_SPECIFIC_BASE + 2`.
    pub const NOTIFY = LINUX_SPECIFIC_BASE + 2;

    /// Use `std.os.linux.F.DUPFD_QUERY` from `std.os.linux.F`. Defined as `LINUX_SPECIFIC_BASE + 3`.
    pub const DUPFD_QUERY = LINUX_SPECIFIC_BASE + 3;

    /// Use `std.os.linux.F.CREATED_QUERY` from `std.os.linux.F`. Defined as `LINUX_SPECIFIC_BASE + 4`.
    pub const CREATED_QUERY = LINUX_SPECIFIC_BASE + 4;

    /// Use `std.os.linux.F.CANCELLK` from `std.os.linux.F`. Defined as `LINUX_SPECIFIC_BASE + 5`.
    pub const CANCELLK = LINUX_SPECIFIC_BASE + 5;

    /// Use `std.os.linux.F.DUPFD_CLOEXEC` from `std.os.linux.F`. Defined as `LINUX_SPECIFIC_BASE + 6`.
    pub const DUPFD_CLOEXEC = LINUX_SPECIFIC_BASE + 6;

    /// Use `std.os.linux.F.SETPIPE_SZ` from `std.os.linux.F`. Defined as `LINUX_SPECIFIC_BASE + 7`.
    pub const SETPIPE_SZ = LINUX_SPECIFIC_BASE + 7;

    /// Use `std.os.linux.F.GETPIPE_SZ` from `std.os.linux.F`. Defined as `LINUX_SPECIFIC_BASE + 8`.
    pub const GETPIPE_SZ = LINUX_SPECIFIC_BASE + 8;

    /// Use `std.os.linux.F.ADD_SEALS` from `std.os.linux.F`. Defined as `LINUX_SPECIFIC_BASE + 9`.
    pub const ADD_SEALS = LINUX_SPECIFIC_BASE + 9;

    /// Use `std.os.linux.F.GET_SEALS` from `std.os.linux.F`. Defined as `LINUX_SPECIFIC_BASE + 10`.
    pub const GET_SEALS = LINUX_SPECIFIC_BASE + 10;

    /// Use `std.os.linux.F.SEAL_SEAL` from `std.os.linux.F`. Defined as `0x0001`.
    pub const SEAL_SEAL = 0x0001;

    /// Use `std.os.linux.F.SEAL_SHRINK` from `std.os.linux.F`. Defined as `0x0002`.
    pub const SEAL_SHRINK = 0x0002;

    /// Use `std.os.linux.F.SEAL_GROW` from `std.os.linux.F`. Defined as `0x0004`.
    pub const SEAL_GROW = 0x0004;

    /// Use `std.os.linux.F.SEAL_WRITE` from `std.os.linux.F`. Defined as `0x0008`.
    pub const SEAL_WRITE = 0x0008;

    /// Use `std.os.linux.F.SEAL_FUTURE_WRITE` from `std.os.linux.F`. Defined as `0x0010`.
    pub const SEAL_FUTURE_WRITE = 0x0010;

    /// Use `std.os.linux.F.SEAL_EXEC` from `std.os.linux.F`. Defined as `0x0020`.
    pub const SEAL_EXEC = 0x0020;

    /// Use `std.os.linux.F.GET_RW_HINT` from `std.os.linux.F`. Defined as `LINUX_SPECIFIC_BASE + 11`.
    pub const GET_RW_HINT = LINUX_SPECIFIC_BASE + 11;

    /// Use `std.os.linux.F.SET_RW_HINT` from `std.os.linux.F`. Defined as `LINUX_SPECIFIC_BASE + 12`.
    pub const SET_RW_HINT = LINUX_SPECIFIC_BASE + 12;

    /// Use `std.os.linux.F.GET_FILE_RW_HINT` from `std.os.linux.F`. Defined as `LINUX_SPECIFIC_BASE + 13`.
    pub const GET_FILE_RW_HINT = LINUX_SPECIFIC_BASE + 13;

    /// Use `std.os.linux.F.SET_FILE_RW_HINT` from `std.os.linux.F`. Defined as `LINUX_SPECIFIC_BASE + 14`.
    pub const SET_FILE_RW_HINT = LINUX_SPECIFIC_BASE + 14;
  };

  /// The `std.os.linux.F_OWNER` enum in `std.os.linux`.
  pub const F_OWNER = enum {

    /// Use `.TID` when a `std.os.linux.F_OWNER` value is expected.
    TID,

    /// Use `.PID` when a `std.os.linux.F_OWNER` value is expected.
    PID,

    /// Use `.PGRP` when a `std.os.linux.F_OWNER` value is expected.
    PGRP,
  };

  /// The `std.os.linux.f_owner_ex` struct in `std.os.linux`.
  pub const f_owner_ex = struct {

    /// Field of `std.os.linux.f_owner_ex` with type `F_OWNER`.
    type: F_OWNER,

    /// Field of `std.os.linux.f_owner_ex` with type `pid_t`.
    pid: pid_t,
  };

  /// The `std.os.linux.Flock` struct in `std.os.linux`.
  pub const Flock = struct {

    /// Field of `std.os.linux.Flock` with type `i16`.
    type: i16,

    /// Field of `std.os.linux.Flock` with type `i16`.
    whence: i16,

    /// Field of `std.os.linux.Flock` with type `off_t`.
    start: off_t,

    /// Field of `std.os.linux.Flock` with type `off_t`.
    len: off_t,

    /// Field of `std.os.linux.Flock` with type `pid_t`.
    pid: pid_t,

    /// Field of `std.os.linux.Flock` with type `if (is_sparc) i16 else void`.
    _unused: if (is_sparc) i16 else void,
  };

  /// Call `std.os.linux.fcntl(fd: fd_t, cmd: i32, arg: usize)`. The result type is `usize`.
  pub fn fcntl(fd: fd_t, cmd: i32, arg: usize) usize { unreachable; }

  /// Call `std.os.linux.flock(fd: fd_t, operation: i32)`. The result type is `usize`.
  pub fn flock(fd: fd_t, operation: i32) usize { unreachable; }

  /// Use `std.os.linux.Elf_Symndx` from `std.os.linux`. See `linux.zig` for the target-specific definition.
  pub const Elf_Symndx = undefined;

  /// Call `std.os.linux.clock_gettime(clk_id: clockid_t, tp: *timespec)`. The result type is `usize`.
  pub fn clock_gettime(clk_id: clockid_t, tp: *timespec) usize { unreachable; }

  /// Call `std.os.linux.clock_getres(clk_id: clockid_t, tp: *timespec)`. The result type is `usize`.
  pub fn clock_getres(clk_id: clockid_t, tp: *timespec) usize { unreachable; }

  /// Call `std.os.linux.clock_settime(clk_id: clockid_t, tp: *const timespec)`. The result type is `usize`.
  pub fn clock_settime(clk_id: clockid_t, tp: *const timespec) usize { unreachable; }

  /// Call `std.os.linux.clock_nanosleep(clockid: clockid_t, flags: TIMER, request: *const timespec, remain: ?*timespec)`. The result type is `usize`.
  pub fn clock_nanosleep(clockid: clockid_t, flags: TIMER, request: *const timespec, remain: ?*timespec) usize { unreachable; }

  /// Call `std.os.linux.gettimeofday(tv: ?*timeval, tz: ?*timezone)`. The result type is `usize`.
  pub fn gettimeofday(tv: ?*timeval, tz: ?*timezone) usize { unreachable; }

  /// Call `std.os.linux.settimeofday(tv: *const timeval, tz: *const timezone)`. The result type is `usize`.
  pub fn settimeofday(tv: *const timeval, tz: *const timezone) usize { unreachable; }

  /// Call `std.os.linux.nanosleep(req: *const timespec, rem: ?*timespec)`. The result type is `usize`.
  pub fn nanosleep(req: *const timespec, rem: ?*timespec) usize { unreachable; }

  /// Call `std.os.linux.pause()`. The result type is `usize`.
  pub fn pause() usize { unreachable; }

  /// Call `std.os.linux.setuid(uid: uid_t)`. The result type is `usize`.
  pub fn setuid(uid: uid_t) usize { unreachable; }

  /// Call `std.os.linux.setgid(gid: gid_t)`. The result type is `usize`.
  pub fn setgid(gid: gid_t) usize { unreachable; }

  /// Call `std.os.linux.setreuid(ruid: uid_t, euid: uid_t)`. The result type is `usize`.
  pub fn setreuid(ruid: uid_t, euid: uid_t) usize { unreachable; }

  /// Call `std.os.linux.setregid(rgid: gid_t, egid: gid_t)`. The result type is `usize`.
  pub fn setregid(rgid: gid_t, egid: gid_t) usize { unreachable; }

  /// Call `std.os.linux.getuid()`. The result type is `uid_t`.
  pub fn getuid() uid_t { unreachable; }

  /// Call `std.os.linux.getgid()`. The result type is `gid_t`.
  pub fn getgid() gid_t { unreachable; }

  /// Call `std.os.linux.geteuid()`. The result type is `uid_t`.
  pub fn geteuid() uid_t { unreachable; }

  /// Call `std.os.linux.getegid()`. The result type is `gid_t`.
  pub fn getegid() gid_t { unreachable; }

  /// Call `std.os.linux.seteuid(euid: uid_t)`. The result type is `usize`.
  pub fn seteuid(euid: uid_t) usize { unreachable; }

  /// Call `std.os.linux.setegid(egid: gid_t)`. The result type is `usize`.
  pub fn setegid(egid: gid_t) usize { unreachable; }

  /// Call `std.os.linux.getresuid(ruid: *uid_t, euid: *uid_t, suid: *uid_t)`. The result type is `usize`.
  pub fn getresuid(ruid: *uid_t, euid: *uid_t, suid: *uid_t) usize { unreachable; }

  /// Call `std.os.linux.getresgid(rgid: *gid_t, egid: *gid_t, sgid: *gid_t)`. The result type is `usize`.
  pub fn getresgid(rgid: *gid_t, egid: *gid_t, sgid: *gid_t) usize { unreachable; }

  /// Call `std.os.linux.setresuid(ruid: uid_t, euid: uid_t, suid: uid_t)`. The result type is `usize`.
  pub fn setresuid(ruid: uid_t, euid: uid_t, suid: uid_t) usize { unreachable; }

  /// Call `std.os.linux.setresgid(rgid: gid_t, egid: gid_t, sgid: gid_t)`. The result type is `usize`.
  pub fn setresgid(rgid: gid_t, egid: gid_t, sgid: gid_t) usize { unreachable; }

  /// Call `std.os.linux.setpgid(pid: pid_t, pgid: pid_t)`. The result type is `usize`.
  pub fn setpgid(pid: pid_t, pgid: pid_t) usize { unreachable; }

  /// Call `std.os.linux.getpgid(pid: pid_t)`. The result type is `usize`.
  pub fn getpgid(pid: pid_t) usize { unreachable; }

  /// Call `std.os.linux.getgroups(size: usize, list: ?[*]gid_t)`. The result type is `usize`.
  pub fn getgroups(size: usize, list: ?[*]gid_t) usize { unreachable; }

  /// Call `std.os.linux.setgroups(size: usize, list: [*]const gid_t)`. The result type is `usize`.
  pub fn setgroups(size: usize, list: [*]const gid_t) usize { unreachable; }

  /// Call `std.os.linux.setsid()`. The result type is `usize`.
  pub fn setsid() usize { unreachable; }

  /// Call `std.os.linux.getsid(pid: pid_t)`. The result type is `usize`.
  pub fn getsid(pid: pid_t) usize { unreachable; }

  /// Call `std.os.linux.getpid()`. The result type is `pid_t`.
  pub fn getpid() pid_t { unreachable; }

  /// Call `std.os.linux.getppid()`. The result type is `pid_t`.
  pub fn getppid() pid_t { unreachable; }

  /// Call `std.os.linux.gettid()`. The result type is `pid_t`.
  pub fn gettid() pid_t { unreachable; }

  /// Call `std.os.linux.sigprocmask(flags: u32, noalias set: ?*const sigset_t, noalias oldset: ?*sigset_t)`. The result type is `usize`.
  pub fn sigprocmask(flags: u32, noalias set: ?*const sigset_t, noalias oldset: ?*sigset_t) usize { unreachable; }

  /// Call `std.os.linux.sigaction(sig: SIG, noalias act: ?*const Sigaction, noalias oact: ?*Sigaction)`. The result type is `usize`.
  pub fn sigaction(sig: SIG, noalias act: ?*const Sigaction, noalias oact: ?*Sigaction) usize { unreachable; }

  /// Defined as one greater than the largest defined signal number.
  pub const NSIG = if (is_mips) 128 else 65;

  /// Linux kernel's sigset_t.  This is logically 64-bit on most
  /// architectures, but 128-bit on MIPS.  Contrast with the 1024-bit
  /// sigset_t exported by the glibc and musl library ABIs.
  pub const sigset_t = [(NSIG - 1 + 7) / @bitSizeOf(SigsetElement)]SigsetElement;

  /// Zig's SIGRTMIN, but is a function for compatibility with glibc
  pub fn sigrtmin() u8 { unreachable; }

  /// Zig's SIGRTMAX, but is a function for compatibility with glibc
  pub fn sigrtmax() u8 { unreachable; }

  /// Zig's version of sigemptyset.  Returns initialized sigset_t.
  pub fn sigemptyset() sigset_t { unreachable; }

  /// Zig's version of sigfillset.  Returns initalized sigset_t.
  pub fn sigfillset() sigset_t { unreachable; }

  /// Call `std.os.linux.sigaddset(set: *sigset_t, sig: SIG)`. The result type is `void`.
  pub fn sigaddset(set: *sigset_t, sig: SIG) void { unreachable; }

  /// Call `std.os.linux.sigdelset(set: *sigset_t, sig: SIG)`. The result type is `void`.
  pub fn sigdelset(set: *sigset_t, sig: SIG) void { unreachable; }

  /// Call `std.os.linux.sigismember(set: *const sigset_t, sig: SIG)`. The result type is `bool`.
  pub fn sigismember(set: *const sigset_t, sig: SIG) bool { unreachable; }

  /// Call `std.os.linux.getsockname(fd: fd_t, noalias addr: *sockaddr, noalias len: *socklen_t)`. The result type is `usize`.
  pub fn getsockname(fd: fd_t, noalias addr: *sockaddr, noalias len: *socklen_t) usize { unreachable; }

  /// Call `std.os.linux.getpeername(fd: fd_t, noalias addr: *sockaddr, noalias len: *socklen_t)`. The result type is `usize`.
  pub fn getpeername(fd: fd_t, noalias addr: *sockaddr, noalias len: *socklen_t) usize { unreachable; }

  /// Call `std.os.linux.socket(domain: u32, socket_type: u32, protocol: u32)`. The result type is `usize`.
  pub fn socket(domain: u32, socket_type: u32, protocol: u32) usize { unreachable; }

  /// Call `std.os.linux.setsockopt(fd: fd_t, level: i32, optname: u32, optval: [*]const u8, optlen: socklen_t)`. The result type is `usize`.
  pub fn setsockopt(fd: fd_t, level: i32, optname: u32, optval: [*]const u8, optlen: socklen_t) usize { unreachable; }

  /// Call `std.os.linux.getsockopt(fd: fd_t, level: i32, optname: u32, noalias optval: [*]u8, noalias optlen: *socklen_t)`. The result type is `usize`.
  pub fn getsockopt(fd: fd_t, level: i32, optname: u32, noalias optval: [*]u8, noalias optlen: *socklen_t) usize { unreachable; }

  /// Call `std.os.linux.sendmsg(fd: fd_t, msg: *const msghdr_const, flags: u32)`. The result type is `usize`.
  pub fn sendmsg(fd: fd_t, msg: *const msghdr_const, flags: u32) usize { unreachable; }

  /// Call `std.os.linux.sendmmsg(fd: fd_t, msgvec: [*]mmsghdr, vlen: u32, flags: u32)`. The result type is `usize`.
  pub fn sendmmsg(fd: fd_t, msgvec: [*]mmsghdr, vlen: u32, flags: u32) usize { unreachable; }

  /// Call `std.os.linux.connect(fd: fd_t, addr: *const anyopaque, len: socklen_t)`. The result type is `usize`.
  pub fn connect(fd: fd_t, addr: *const anyopaque, len: socklen_t) usize { unreachable; }

  /// Call `std.os.linux.recvmsg(fd: fd_t, msg: *msghdr, flags: u32)`. The result type is `usize`.
  pub fn recvmsg(fd: fd_t, msg: *msghdr, flags: u32) usize { unreachable; }

  /// Call `std.os.linux.recvmmsg(fd: fd_t, msgvec: ?[*]mmsghdr, vlen: u32, flags: u32, timeout: ?*timespec)`. The result type is `usize`.
  pub fn recvmmsg(fd: fd_t, msgvec: ?[*]mmsghdr, vlen: u32, flags: u32, timeout: ?*timespec) usize { unreachable; }

  /// Call `std.os.linux.recvfrom(fd: fd_t, noalias buf: [*]u8, len: usize, flags: u32, noalias addr: ?*sockaddr, noalias alen: ?*socklen_t)`. The result type is `usize`.
  pub fn recvfrom(fd: fd_t, noalias buf: [*]u8, len: usize, flags: u32, noalias addr: ?*sockaddr, noalias alen: ?*socklen_t) usize { unreachable; }

  /// Call `std.os.linux.shutdown(fd: fd_t, how: i32)`. The result type is `usize`.
  pub fn shutdown(fd: fd_t, how: i32) usize { unreachable; }

  /// Call `std.os.linux.bind(fd: fd_t, addr: *const sockaddr, len: socklen_t)`. The result type is `usize`.
  pub fn bind(fd: fd_t, addr: *const sockaddr, len: socklen_t) usize { unreachable; }

  /// Call `std.os.linux.listen(fd: fd_t, backlog: u32)`. The result type is `usize`.
  pub fn listen(fd: fd_t, backlog: u32) usize { unreachable; }

  /// Call `std.os.linux.sendto(fd: i32, buf: [*]const u8, len: usize, flags: u32, addr: ?*const sockaddr, alen: socklen_t)`. The result type is `usize`.
  pub fn sendto(fd: i32, buf: [*]const u8, len: usize, flags: u32, addr: ?*const sockaddr, alen: socklen_t) usize { unreachable; }

  /// Call `std.os.linux.sendfile(outfd: fd_t, infd: fd_t, offset: ?*off_t, count: usize)`. The result type is `usize`.
  pub fn sendfile(outfd: fd_t, infd: fd_t, offset: ?*off_t, count: usize) usize { unreachable; }

  /// Call `std.os.linux.socketpair(domain: u32, socket_type: u32, protocol: u32, fd: *[2]fd_t)`. The result type is `usize`.
  pub fn socketpair(domain: u32, socket_type: u32, protocol: u32, fd: *[2]fd_t) usize { unreachable; }

  /// Call `std.os.linux.accept(fd: fd_t, noalias addr: ?*sockaddr, noalias len: ?*socklen_t)`. The result type is `usize`.
  pub fn accept(fd: fd_t, noalias addr: ?*sockaddr, noalias len: ?*socklen_t) usize { unreachable; }

  /// Call `std.os.linux.accept4(fd: fd_t, noalias addr: ?*sockaddr, noalias len: ?*socklen_t, flags: u32)`. The result type is `usize`.
  pub fn accept4(fd: fd_t, noalias addr: ?*sockaddr, noalias len: ?*socklen_t, flags: u32) usize { unreachable; }

  /// Call `std.os.linux.statx(dirfd: fd_t, path: [*:0]const u8, flags: u32, mask: STATX, statx_buf: *Statx)`. The result type is `usize`.
  pub fn statx(dirfd: fd_t, path: [*:0]const u8, flags: u32, mask: STATX, statx_buf: *Statx) usize { unreachable; }

  /// Call `std.os.linux.listxattr(path: [*:0]const u8, list: [*]u8, size: usize)`. The result type is `usize`.
  pub fn listxattr(path: [*:0]const u8, list: [*]u8, size: usize) usize { unreachable; }

  /// Call `std.os.linux.llistxattr(path: [*:0]const u8, list: [*]u8, size: usize)`. The result type is `usize`.
  pub fn llistxattr(path: [*:0]const u8, list: [*]u8, size: usize) usize { unreachable; }

  /// Call `std.os.linux.flistxattr(fd: fd_t, list: [*]u8, size: usize)`. The result type is `usize`.
  pub fn flistxattr(fd: fd_t, list: [*]u8, size: usize) usize { unreachable; }

  /// Call `std.os.linux.getxattr(path: [*:0]const u8, name: [*:0]const u8, value: [*]u8, size: usize)`. The result type is `usize`.
  pub fn getxattr(path: [*:0]const u8, name: [*:0]const u8, value: [*]u8, size: usize) usize { unreachable; }

  /// Call `std.os.linux.lgetxattr(path: [*:0]const u8, name: [*:0]const u8, value: [*]u8, size: usize)`. The result type is `usize`.
  pub fn lgetxattr(path: [*:0]const u8, name: [*:0]const u8, value: [*]u8, size: usize) usize { unreachable; }

  /// Call `std.os.linux.fgetxattr(fd: fd_t, name: [*:0]const u8, value: [*]u8, size: usize)`. The result type is `usize`.
  pub fn fgetxattr(fd: fd_t, name: [*:0]const u8, value: [*]u8, size: usize) usize { unreachable; }

  /// Call `std.os.linux.setxattr(path: [*:0]const u8, name: [*:0]const u8, value: [*]const u8, size: usize, flags: usize)`. The result type is `usize`.
  pub fn setxattr(path: [*:0]const u8, name: [*:0]const u8, value: [*]const u8, size: usize, flags: usize) usize { unreachable; }

  /// Call `std.os.linux.lsetxattr(path: [*:0]const u8, name: [*:0]const u8, value: [*]const u8, size: usize, flags: usize)`. The result type is `usize`.
  pub fn lsetxattr(path: [*:0]const u8, name: [*:0]const u8, value: [*]const u8, size: usize, flags: usize) usize { unreachable; }

  /// Call `std.os.linux.fsetxattr(fd: fd_t, name: [*:0]const u8, value: [*]const u8, size: usize, flags: usize)`. The result type is `usize`.
  pub fn fsetxattr(fd: fd_t, name: [*:0]const u8, value: [*]const u8, size: usize, flags: usize) usize { unreachable; }

  /// Call `std.os.linux.removexattr(path: [*:0]const u8, name: [*:0]const u8)`. The result type is `usize`.
  pub fn removexattr(path: [*:0]const u8, name: [*:0]const u8) usize { unreachable; }

  /// Call `std.os.linux.lremovexattr(path: [*:0]const u8, name: [*:0]const u8)`. The result type is `usize`.
  pub fn lremovexattr(path: [*:0]const u8, name: [*:0]const u8) usize { unreachable; }

  /// Call `std.os.linux.fremovexattr(fd: fd_t, name: [*:0]const u8)`. The result type is `usize`.
  pub fn fremovexattr(fd: fd_t, name: [*:0]const u8) usize { unreachable; }

  /// The `std.os.linux.sched_param` struct in `std.os.linux`.
  pub const sched_param = struct {

    /// Field of `std.os.linux.sched_param` with type `i32`.
    priority: i32,
  };

  /// The `std.os.linux.SCHED` struct in `std.os.linux`.
  pub const SCHED = struct {

    /// The `std.os.linux.SCHED.Mode` enum in `std.os.linux.SCHED`.
    pub const Mode = enum {

      /// normal multi-user scheduling
      NORMAL,

      /// FIFO realtime scheduling
      FIFO,

      /// Round-robin realtime scheduling
      RR,

      /// For "batch" style execution of processes
      BATCH,

      /// Low latency scheduling
      IDLE,

      /// Sporadic task model deadline scheduling
      DEADLINE,
    };
  };

  /// Call `std.os.linux.sched_setparam(pid: pid_t, param: *const sched_param)`. The result type is `usize`.
  pub fn sched_setparam(pid: pid_t, param: *const sched_param) usize { unreachable; }

  /// Call `std.os.linux.sched_getparam(pid: pid_t, param: *sched_param)`. The result type is `usize`.
  pub fn sched_getparam(pid: pid_t, param: *sched_param) usize { unreachable; }

  /// Call `std.os.linux.sched_setscheduler(pid: pid_t, policy: SCHED, param: *const sched_param)`. The result type is `usize`.
  pub fn sched_setscheduler(pid: pid_t, policy: SCHED, param: *const sched_param) usize { unreachable; }

  /// Call `std.os.linux.sched_getscheduler(pid: pid_t)`. The result type is `usize`.
  pub fn sched_getscheduler(pid: pid_t) usize { unreachable; }

  /// Call `std.os.linux.sched_get_priority_max(policy: SCHED)`. The result type is `usize`.
  pub fn sched_get_priority_max(policy: SCHED) usize { unreachable; }

  /// Call `std.os.linux.sched_get_priority_min(policy: SCHED)`. The result type is `usize`.
  pub fn sched_get_priority_min(policy: SCHED) usize { unreachable; }

  /// Call `std.os.linux.getcpu(cpu: ?*usize, node: ?*usize)`. The result type is `usize`.
  pub fn getcpu(cpu: ?*usize, node: ?*usize) usize { unreachable; }

  /// The `std.os.linux.sched_attr` struct in `std.os.linux`.
  pub const sched_attr = struct {

    /// Field of `std.os.linux.sched_attr` with type `u64`. Defaults to `0`.
    runtime: u64,

    /// Field of `std.os.linux.sched_attr` with type `u64`. Defaults to `0`.
    deadline: u64,

    /// Field of `std.os.linux.sched_attr` with type `u64`. Defaults to `0`.
    period: u64,
  };

  /// Call `std.os.linux.sched_setattr(pid: pid_t, attr: *const sched_attr, flags: u32)`. The result type is `usize`.
  pub fn sched_setattr(pid: pid_t, attr: *const sched_attr, flags: u32) usize { unreachable; }

  /// Call `std.os.linux.sched_getattr(pid: pid_t, attr: *sched_attr, size: u32, flags: u32)`. The result type is `usize`.
  pub fn sched_getattr(pid: pid_t, attr: *sched_attr, size: u32, flags: u32) usize { unreachable; }

  /// Call `std.os.linux.sched_rr_get_interval(pid: pid_t, tp: *timespec)`. The result type is `usize`.
  pub fn sched_rr_get_interval(pid: pid_t, tp: *timespec) usize { unreachable; }

  /// Call `std.os.linux.sched_yield()`. The result type is `usize`.
  pub fn sched_yield() usize { unreachable; }

  /// Call `std.os.linux.sched_getaffinity(pid: pid_t, size: u32, set: *cpu_set_t)`. The result type is `usize`.
  pub fn sched_getaffinity(pid: pid_t, size: u32, set: *cpu_set_t) usize { unreachable; }

  /// Call `std.os.linux.sched_setaffinity(pid: pid_t, set: *const cpu_set_t)`. The result type is `!void`.
  pub fn sched_setaffinity(pid: pid_t, set: *const cpu_set_t) !void { unreachable; }

  /// Call `std.os.linux.epoll_create()`. The result type is `usize`.
  pub fn epoll_create() usize { unreachable; }

  /// Call `std.os.linux.epoll_create1(flags: u32)`. The result type is `usize`.
  pub fn epoll_create1(flags: u32) usize { unreachable; }

  /// Call `std.os.linux.epoll_ctl(epoll_fd: fd_t, op: u32, fd: fd_t, ev: ?*epoll_event)`. The result type is `usize`.
  pub fn epoll_ctl(epoll_fd: fd_t, op: u32, fd: fd_t, ev: ?*epoll_event) usize { unreachable; }

  /// Call `std.os.linux.epoll_wait(epoll_fd: fd_t, events: [*]epoll_event, maxevents: u32, timeout: i32)`. The result type is `usize`.
  pub fn epoll_wait(epoll_fd: fd_t, events: [*]epoll_event, maxevents: u32, timeout: i32) usize { unreachable; }

  /// Call `std.os.linux.epoll_pwait(epoll_fd: fd_t, events: [*]epoll_event, maxevents: u32, timeout: i32, sigmask: ?*const sigset_t)`. The result type is `usize`.
  pub fn epoll_pwait(epoll_fd: fd_t, events: [*]epoll_event, maxevents: u32, timeout: i32, sigmask: ?*const sigset_t) usize { unreachable; }

  /// Call `std.os.linux.eventfd(count: u32, flags: u32)`. The result type is `usize`.
  pub fn eventfd(count: u32, flags: u32) usize { unreachable; }

  /// Call `std.os.linux.timerfd_create(clockid: timerfd_clockid_t, flags: TFD)`. The result type is `usize`.
  pub fn timerfd_create(clockid: timerfd_clockid_t, flags: TFD) usize { unreachable; }

  /// The `std.os.linux.itimerspec` struct in `std.os.linux`.
  pub const itimerspec = struct {

    /// Field of `std.os.linux.itimerspec` with type `timespec`.
    it_interval: timespec,

    /// Field of `std.os.linux.itimerspec` with type `timespec`.
    it_value: timespec,
  };

  /// Call `std.os.linux.timerfd_gettime(fd: fd_t, curr_value: *itimerspec)`. The result type is `usize`.
  pub fn timerfd_gettime(fd: fd_t, curr_value: *itimerspec) usize { unreachable; }

  /// Call `std.os.linux.timerfd_settime(fd: fd_t, flags: TFD.TIMER, new_value: *const itimerspec, old_value: ?*itimerspec)`. The result type is `usize`.
  pub fn timerfd_settime(fd: fd_t, flags: TFD.TIMER, new_value: *const itimerspec, old_value: ?*itimerspec) usize { unreachable; }

  /// The `std.os.linux.ITIMER` enum in `std.os.linux`.
  pub const ITIMER = enum {

    /// Use `.REAL` when a `std.os.linux.ITIMER` value is expected.
    REAL,

    /// Use `.VIRTUAL` when a `std.os.linux.ITIMER` value is expected.
    VIRTUAL,

    /// Use `.PROF` when a `std.os.linux.ITIMER` value is expected.
    PROF,
  };

  /// Call `std.os.linux.getitimer(which: i32, curr_value: *itimerspec)`. The result type is `usize`.
  pub fn getitimer(which: i32, curr_value: *itimerspec) usize { unreachable; }

  /// Call `std.os.linux.setitimer(which: i32, new_value: *const itimerspec, old_value: ?*itimerspec)`. The result type is `usize`.
  pub fn setitimer(which: i32, new_value: *const itimerspec, old_value: ?*itimerspec) usize { unreachable; }

  /// Call `std.os.linux.unshare(flags: usize)`. The result type is `usize`.
  pub fn unshare(flags: usize) usize { unreachable; }

  /// Call `std.os.linux.setns(fd: fd_t, flags: u32)`. The result type is `usize`.
  pub fn setns(fd: fd_t, flags: u32) usize { unreachable; }

  /// Call `std.os.linux.capget(hdrp: *cap_user_header_t, datap: *cap_user_data_t)`. The result type is `usize`.
  pub fn capget(hdrp: *cap_user_header_t, datap: *cap_user_data_t) usize { unreachable; }

  /// Call `std.os.linux.capset(hdrp: *cap_user_header_t, datap: *const cap_user_data_t)`. The result type is `usize`.
  pub fn capset(hdrp: *cap_user_header_t, datap: *const cap_user_data_t) usize { unreachable; }

  /// Call `std.os.linux.sigaltstack(ss: ?*const stack_t, old_ss: ?*stack_t)`. The result type is `usize`.
  pub fn sigaltstack(ss: ?*const stack_t, old_ss: ?*stack_t) usize { unreachable; }

  /// Call `std.os.linux.uname(uts: *utsname)`. The result type is `usize`.
  pub fn uname(uts: *utsname) usize { unreachable; }

  /// Call `std.os.linux.io_uring_setup(entries: u32, p: *io_uring_params)`. The result type is `usize`.
  pub fn io_uring_setup(entries: u32, p: *io_uring_params) usize { unreachable; }

  /// Call `std.os.linux.io_uring_enter(fd: fd_t, to_submit: u32, min_complete: u32, flags: u32, sig: ?*sigset_t)`. The result type is `usize`.
  pub fn io_uring_enter(fd: fd_t, to_submit: u32, min_complete: u32, flags: u32, sig: ?*sigset_t) usize { unreachable; }

  /// Call `std.os.linux.io_uring_register(fd: fd_t, opcode: IORING_REGISTER, arg: ?*const anyopaque, nr_args: u32)`. The result type is `usize`.
  pub fn io_uring_register(fd: fd_t, opcode: IORING_REGISTER, arg: ?*const anyopaque, nr_args: u32) usize { unreachable; }

  /// Call `std.os.linux.memfd_create(name: [*:0]const u8, flags: u32)`. The result type is `usize`.
  pub fn memfd_create(name: [*:0]const u8, flags: u32) usize { unreachable; }

  /// Call `std.os.linux.getrusage(who: i32, usage: *rusage)`. The result type is `usize`.
  pub fn getrusage(who: i32, usage: *rusage) usize { unreachable; }

  /// Call `std.os.linux.tcgetattr(fd: fd_t, termios_p: *termios)`. The result type is `usize`.
  pub fn tcgetattr(fd: fd_t, termios_p: *termios) usize { unreachable; }

  /// Call `std.os.linux.tcsetattr(fd: fd_t, optional_action: TCSA, termios_p: *const termios)`. The result type is `usize`.
  pub fn tcsetattr(fd: fd_t, optional_action: TCSA, termios_p: *const termios) usize { unreachable; }

  /// Call `std.os.linux.tcgetpgrp(fd: fd_t, pgrp: *pid_t)`. The result type is `usize`.
  pub fn tcgetpgrp(fd: fd_t, pgrp: *pid_t) usize { unreachable; }

  /// Call `std.os.linux.tcsetpgrp(fd: fd_t, pgrp: *const pid_t)`. The result type is `usize`.
  pub fn tcsetpgrp(fd: fd_t, pgrp: *const pid_t) usize { unreachable; }

  /// Call `std.os.linux.tcdrain(fd: fd_t)`. The result type is `usize`.
  pub fn tcdrain(fd: fd_t) usize { unreachable; }

  /// Call `std.os.linux.ioctl(fd: fd_t, request: u32, arg: usize)`. The result type is `usize`.
  pub fn ioctl(fd: fd_t, request: u32, arg: usize) usize { unreachable; }

  /// Call `std.os.linux.signalfd(fd: fd_t, mask: *const sigset_t, flags: u32)`. The result type is `usize`.
  pub fn signalfd(fd: fd_t, mask: *const sigset_t, flags: u32) usize { unreachable; }

  /// Call `std.os.linux.copy_file_range(fd_in: fd_t, off_in: ?*off_t, fd_out: fd_t, off_out: ?*off_t, len: usize, flags: u32)`. The result type is `usize`.
  pub fn copy_file_range(fd_in: fd_t, off_in: ?*off_t, fd_out: fd_t, off_out: ?*off_t, len: usize, flags: u32) usize { unreachable; }

  /// Call `std.os.linux.bpf(cmd: BPF.Cmd, attr: *BPF.Attr, size: u32)`. The result type is `usize`.
  pub fn bpf(cmd: BPF.Cmd, attr: *BPF.Attr, size: u32) usize { unreachable; }

  /// Call `std.os.linux.sync()`. The result type is `void`.
  pub fn sync() void { unreachable; }

  /// Call `std.os.linux.syncfs(fd: fd_t)`. The result type is `usize`.
  pub fn syncfs(fd: fd_t) usize { unreachable; }

  /// Call `std.os.linux.fsync(fd: fd_t)`. The result type is `usize`.
  pub fn fsync(fd: fd_t) usize { unreachable; }

  /// Call `std.os.linux.fdatasync(fd: fd_t)`. The result type is `usize`.
  pub fn fdatasync(fd: fd_t) usize { unreachable; }

  /// Call `std.os.linux.prctl(option: i32, arg2: usize, arg3: usize, arg4: usize, arg5: usize)`. The result type is `usize`.
  pub fn prctl(option: i32, arg2: usize, arg3: usize, arg4: usize, arg5: usize) usize { unreachable; }

  /// Call `std.os.linux.getrlimit(resource: rlimit_resource, rlim: *rlimit)`. The result type is `usize`.
  pub fn getrlimit(resource: rlimit_resource, rlim: *rlimit) usize { unreachable; }

  /// Call `std.os.linux.setrlimit(resource: rlimit_resource, rlim: *const rlimit)`. The result type is `usize`.
  pub fn setrlimit(resource: rlimit_resource, rlim: *const rlimit) usize { unreachable; }

  /// Call `std.os.linux.prlimit(pid: pid_t, resource: rlimit_resource, new_limit: ?*const rlimit, old_limit: ?*rlimit)`. The result type is `usize`.
  pub fn prlimit(pid: pid_t, resource: rlimit_resource, new_limit: ?*const rlimit, old_limit: ?*rlimit) usize { unreachable; }

  /// Call `std.os.linux.mincore(address: [*]u8, len: usize, vec: [*]u8)`. The result type is `usize`.
  pub fn mincore(address: [*]u8, len: usize, vec: [*]u8) usize { unreachable; }

  /// Call `std.os.linux.madvise(address: [*]u8, len: usize, advice: u32)`. The result type is `usize`.
  pub fn madvise(address: [*]u8, len: usize, advice: u32) usize { unreachable; }

  /// Call `std.os.linux.pidfd_open(pid: pid_t, flags: u32)`. The result type is `usize`.
  pub fn pidfd_open(pid: pid_t, flags: u32) usize { unreachable; }

  /// Call `std.os.linux.pidfd_getfd(pidfd: fd_t, targetfd: fd_t, flags: u32)`. The result type is `usize`.
  pub fn pidfd_getfd(pidfd: fd_t, targetfd: fd_t, flags: u32) usize { unreachable; }

  /// Call `std.os.linux.pidfd_send_signal(pidfd: fd_t, sig: SIG, info: ?*siginfo_t, flags: u32)`. The result type is `usize`.
  pub fn pidfd_send_signal(pidfd: fd_t, sig: SIG, info: ?*siginfo_t, flags: u32) usize { unreachable; }

  /// Call `std.os.linux.process_vm_readv(pid: pid_t, local: []const iovec, remote: []const iovec_const, flags: usize)`. The result type is `usize`.
  pub fn process_vm_readv(pid: pid_t, local: []const iovec, remote: []const iovec_const, flags: usize) usize { unreachable; }

  /// Call `std.os.linux.process_vm_writev(pid: pid_t, local: []const iovec_const, remote: []const iovec_const, flags: usize)`. The result type is `usize`.
  pub fn process_vm_writev(pid: pid_t, local: []const iovec_const, remote: []const iovec_const, flags: usize) usize { unreachable; }

  /// Call `std.os.linux.fadvise(fd: fd_t, offset: i64, len: i64, advice: usize)`. The result type is `usize`.
  pub fn fadvise(fd: fd_t, offset: i64, len: i64, advice: usize) usize { unreachable; }

  /// Call `std.os.linux.perf_event_open(attr: *perf_event_attr, pid: pid_t, cpu: i32, group_fd: fd_t, flags: usize)`. The result type is `usize`.
  pub fn perf_event_open(attr: *perf_event_attr, pid: pid_t, cpu: i32, group_fd: fd_t, flags: usize) usize { unreachable; }

  /// Call `std.os.linux.seccomp(operation: u32, flags: u32, args: ?*const anyopaque)`. The result type is `usize`.
  pub fn seccomp(operation: u32, flags: u32, args: ?*const anyopaque) usize { unreachable; }

  /// Call `std.os.linux.ptrace(req: u32, pid: pid_t, addr: usize, data: usize, addr2: usize)`. The result type is `usize`.
  pub fn ptrace(req: u32, pid: pid_t, addr: usize, data: usize, addr2: usize) usize { unreachable; }

  /// Query the page cache statistics of a file.
  pub fn cachestat(fd: fd_t, cstat_range: *const cache_stat_range, cstat: *cache_stat, flags: u32) usize { unreachable; }

  /// Call `std.os.linux.map_shadow_stack(addr: usize, size: usize, flags: u32)`. The result type is `usize`.
  pub fn map_shadow_stack(addr: usize, size: usize, flags: u32) usize { unreachable; }

  /// Call `std.os.linux.tee(src: fd_t, dest: fd_t, len: usize, flags: u32)`. The result type is `usize`.
  pub fn tee(src: fd_t, dest: fd_t, len: usize, flags: u32) usize { unreachable; }

  /// Use `std.os.linux.Sysinfo` from `std.os.linux`. See `linux.zig` for the target-specific definition.
  pub const Sysinfo = undefined;

  /// Call `std.os.linux.sysinfo(info: *Sysinfo)`. The result type is `usize`.
  pub fn sysinfo(info: *Sysinfo) usize { unreachable; }

  /// Call `std.os.linux.sys_riscv_hwprobe(pairs: [*]riscv_hwprobe, pair_count: usize, cpusetsize: usize, cpus: ?[*]cpu_set_t, flags: u32)`. The result type is `usize`.
  pub fn sys_riscv_hwprobe(pairs: [*]riscv_hwprobe, pair_count: usize, cpusetsize: usize, cpus: ?[*]cpu_set_t, flags: u32) usize { unreachable; }

  /// Use `std.os.linux.E` from `std.os.linux`. See `linux.zig` for the target-specific definition.
  pub const E = undefined;

  /// Use `std.os.linux.NAME_MAX` from `std.os.linux`. Defined as `255`.
  pub const NAME_MAX = 255;

  /// Use `std.os.linux.PATH_MAX` from `std.os.linux`. Defined as `4096`.
  pub const PATH_MAX = 4096;

  /// Use `std.os.linux.IOV_MAX` from `std.os.linux`. Defined as `1024`.
  pub const IOV_MAX = 1024;

  /// Largest hardware address length
  /// e.g. a mac address is a type of hardware address
  pub const MAX_ADDR_LEN = 32;

  /// Use `std.os.linux.STDIN_FILENO` from `std.os.linux`. Defined as `0`.
  pub const STDIN_FILENO = 0;

  /// Use `std.os.linux.STDOUT_FILENO` from `std.os.linux`. Defined as `1`.
  pub const STDOUT_FILENO = 1;

  /// Use `std.os.linux.STDERR_FILENO` from `std.os.linux`. Defined as `2`.
  pub const STDERR_FILENO = 2;

  /// The `std.os.linux.AT` struct in `std.os.linux`.
  pub const AT = struct {

    /// Special value used to indicate openat should use the current working directory
    pub const FDCWD = -100;

    /// Do not follow symbolic links
    pub const SYMLINK_NOFOLLOW = 0x100;

    /// Remove directory instead of unlinking file
    pub const REMOVEDIR = 0x200;

    /// Follow symbolic links.
    pub const SYMLINK_FOLLOW = 0x400;

    /// Suppress terminal automount traversal
    pub const NO_AUTOMOUNT = 0x800;

    /// Allow empty relative pathname
    pub const EMPTY_PATH = 0x1000;

    /// Type of synchronisation required from statx()
    pub const STATX_SYNC_TYPE = 0x6000;

    /// - Do whatever stat() does
    pub const STATX_SYNC_AS_STAT = 0x0000;

    /// - Force the attributes to be sync'd with the server
    pub const STATX_FORCE_SYNC = 0x2000;

    /// - Don't sync attributes with the server
    pub const STATX_DONT_SYNC = 0x4000;

    /// Apply to the entire subtree
    pub const RECURSIVE = 0x8000;

    /// Use `std.os.linux.AT.HANDLE_FID` from `std.os.linux.AT`. Defined as `REMOVEDIR`.
    pub const HANDLE_FID = REMOVEDIR;
  };

  /// The `std.os.linux.FALLOC` struct in `std.os.linux`.
  pub const FALLOC = struct {

    /// Default is extend size
    pub const FL_KEEP_SIZE = 0x01;

    /// De-allocates range
    pub const FL_PUNCH_HOLE = 0x02;

    /// Reserved codepoint
    pub const FL_NO_HIDE_STALE = 0x04;

    /// Removes a range of a file without leaving a hole in the file
    pub const FL_COLLAPSE_RANGE = 0x08;

    /// Converts a range of file to zeros preferably without issuing data IO
    pub const FL_ZERO_RANGE = 0x10;

    /// Inserts space within the file size without overwriting any existing data
    pub const FL_INSERT_RANGE = 0x20;

    /// Unshares shared blocks within the file size without overwriting any existing data
    pub const FL_UNSHARE_RANGE = 0x40;
  };

  /// The `std.os.linux.FUTEX_COMMAND` enum in `std.os.linux`.
  pub const FUTEX_COMMAND = enum {

    /// Use `.WAIT` when a `std.os.linux.FUTEX_COMMAND` value is expected.
    WAIT,

    /// Use `.WAKE` when a `std.os.linux.FUTEX_COMMAND` value is expected.
    WAKE,

    /// Use `.FD` when a `std.os.linux.FUTEX_COMMAND` value is expected.
    FD,

    /// Use `.REQUEUE` when a `std.os.linux.FUTEX_COMMAND` value is expected.
    REQUEUE,

    /// Use `.CMP_REQUEUE` when a `std.os.linux.FUTEX_COMMAND` value is expected.
    CMP_REQUEUE,

    /// Use `.WAKE_OP` when a `std.os.linux.FUTEX_COMMAND` value is expected.
    WAKE_OP,

    /// Use `.LOCK_PI` when a `std.os.linux.FUTEX_COMMAND` value is expected.
    LOCK_PI,

    /// Use `.UNLOCK_PI` when a `std.os.linux.FUTEX_COMMAND` value is expected.
    UNLOCK_PI,

    /// Use `.TRYLOCK_PI` when a `std.os.linux.FUTEX_COMMAND` value is expected.
    TRYLOCK_PI,

    /// Use `.WAIT_BITSET` when a `std.os.linux.FUTEX_COMMAND` value is expected.
    WAIT_BITSET,

    /// Use `.WAKE_BITSET` when a `std.os.linux.FUTEX_COMMAND` value is expected.
    WAKE_BITSET,

    /// Use `.WAIT_REQUEUE_PI` when a `std.os.linux.FUTEX_COMMAND` value is expected.
    WAIT_REQUEUE_PI,

    /// Use `.CMP_REQUEUE_PI` when a `std.os.linux.FUTEX_COMMAND` value is expected.
    CMP_REQUEUE_PI,
  };

  /// Futex v1 API command and flags for the `futex_op` parameter
  pub const FUTEX_OP = struct {

    /// Field of `std.os.linux.FUTEX_OP` with type `FUTEX_COMMAND`.
    cmd: FUTEX_COMMAND,

    /// Field of `std.os.linux.FUTEX_OP` with type `bool`.
    private: bool,

    /// Field of `std.os.linux.FUTEX_OP` with type `u23`. Defaults to `0`.
    _reserved: u23,
  };

  /// Futex v1 FUTEX_WAKE_OP `val3` operation:
  pub const FUTEX_WAKE_OP = struct {

    /// Field of `std.os.linux.FUTEX_WAKE_OP` with type `FUTEX_WAKE_OP_CMD`.
    cmd: FUTEX_WAKE_OP_CMD,

    /// From C API `FUTEX_OP_ARG_SHIFT`:  Use (1 << oparg) as operand
    arg_shift: bool,

    /// Field of `std.os.linux.FUTEX_WAKE_OP` with type `FUTEX_WAKE_OP_CMP`.
    cmp: FUTEX_WAKE_OP_CMP,

    /// Field of `std.os.linux.FUTEX_WAKE_OP` with type `u12`.
    oparg: u12,

    /// Field of `std.os.linux.FUTEX_WAKE_OP` with type `u12`.
    cmdarg: u12,
  };

  /// Futex v1 cmd for FUTEX_WAKE_OP `val3` command.
  pub const FUTEX_WAKE_OP_CMD = enum {

    /// uaddr2 = oparg
    SET,

    /// uaddr2 += oparg
    ADD,

    /// uaddr2 |= oparg
    OR,

    /// uaddr2 &= ~oparg
    ANDN,

    /// uaddr2 ^= oparg
    XOR,
  };

  /// Futex v1 comparison op for FUTEX_WAKE_OP `val3` cmp
  pub const FUTEX_WAKE_OP_CMP = enum {

    /// Use `.EQ` when a `std.os.linux.FUTEX_WAKE_OP_CMP` value is expected.
    EQ,

    /// Use `.NE` when a `std.os.linux.FUTEX_WAKE_OP_CMP` value is expected.
    NE,

    /// Use `.LT` when a `std.os.linux.FUTEX_WAKE_OP_CMP` value is expected.
    LT,

    /// Use `.LE` when a `std.os.linux.FUTEX_WAKE_OP_CMP` value is expected.
    LE,

    /// Use `.GT` when a `std.os.linux.FUTEX_WAKE_OP_CMP` value is expected.
    GT,

    /// Use `.GE` when a `std.os.linux.FUTEX_WAKE_OP_CMP` value is expected.
    GE,
  };

  /// Max numbers of elements in a `futex2_waitone` array.
  pub const FUTEX2_WAITONE_MAX = 128;

  /// For futex v2 API, the size of the futex at the uaddr.  v1 futex are
  /// always implicitly U32.  As of kernel v6.14, only U32 is implemented
  /// for v2 futexes.
  pub const FUTEX2_SIZE = enum {

    /// Use `.U8` when a `std.os.linux.FUTEX2_SIZE` value is expected.
    U8,

    /// Use `.U16` when a `std.os.linux.FUTEX2_SIZE` value is expected.
    U16,

    /// Use `.U32` when a `std.os.linux.FUTEX2_SIZE` value is expected.
    U32,

    /// Use `.U64` when a `std.os.linux.FUTEX2_SIZE` value is expected.
    U64,
  };

  /// As of kernel 6.14 there are no defined flags to futex2_waitv.
  pub const FUTEX2_FLAGS_WAITV = struct {

    /// Field of `std.os.linux.FUTEX2_FLAGS_WAITV` with type `u32`. Defaults to `0`.
    _reserved: u32,
  };

  /// As of kernel 6.14 there are no defined flags to futex2_requeue.
  pub const FUTEX2_FLAGS_REQUEUE = struct {

    /// Field of `std.os.linux.FUTEX2_FLAGS_REQUEUE` with type `u32`. Defaults to `0`.
    _reserved: u32,
  };

  /// Flags for futex v2 APIs (futex2_wait, futex2_wake, futex2_requeue, but
  /// not the futex2_waitv syscall, but also used in the futex2_waitone struct).
  pub const FUTEX2_FLAGS = struct {

    /// Field of `std.os.linux.FUTEX2_FLAGS` with type `FUTEX2_SIZE`.
    size: FUTEX2_SIZE,

    /// Field of `std.os.linux.FUTEX2_FLAGS` with type `bool`. Defaults to `false`.
    numa: bool,

    /// Field of `std.os.linux.FUTEX2_FLAGS` with type `u4`. Defaults to `0`.
    _reserved: u4,

    /// Field of `std.os.linux.FUTEX2_FLAGS` with type `bool`.
    private: bool,

    /// Field of `std.os.linux.FUTEX2_FLAGS` with type `u24`. Defaults to `0`.
    _undefined: u24,
  };

  /// Use `std.os.linux.PROT` from `std.os.linux`. See `linux.zig` for the target-specific definition.
  pub const PROT = undefined;

  /// Use `std.os.linux.FD_CLOEXEC` from `std.os.linux`. Defined as `1`.
  pub const FD_CLOEXEC = 1;

  /// Use `std.os.linux.F_OK` from `std.os.linux`. Defined as `0`.
  pub const F_OK = 0;

  /// Use `std.os.linux.X_OK` from `std.os.linux`. Defined as `1`.
  pub const X_OK = 1;

  /// Use `std.os.linux.W_OK` from `std.os.linux`. Defined as `2`.
  pub const W_OK = 2;

  /// Use `std.os.linux.R_OK` from `std.os.linux`. Defined as `4`.
  pub const R_OK = 4;

  /// The `std.os.linux.W` struct in `std.os.linux`.
  pub const W = struct {

    /// Use `std.os.linux.W.NOHANG` from `std.os.linux.W`. Defined as `1`.
    pub const NOHANG = 1;

    /// Use `std.os.linux.W.UNTRACED` from `std.os.linux.W`. Defined as `2`.
    pub const UNTRACED = 2;

    /// Use `std.os.linux.W.STOPPED` from `std.os.linux.W`. Defined as `2`.
    pub const STOPPED = 2;

    /// Use `std.os.linux.W.EXITED` from `std.os.linux.W`. Defined as `4`.
    pub const EXITED = 4;

    /// Use `std.os.linux.W.CONTINUED` from `std.os.linux.W`. Defined as `8`.
    pub const CONTINUED = 8;

    /// Use `std.os.linux.W.NOWAIT` from `std.os.linux.W`. Defined as `0x1000000`.
    pub const NOWAIT = 0x1000000;

    /// Call `std.os.linux.W.EXITSTATUS(s: u32)`. The result type is `u8`.
    pub fn EXITSTATUS(s: u32) u8 { unreachable; }

    /// Call `std.os.linux.W.TERMSIG(s: u32)`. The result type is `SIG`.
    pub fn TERMSIG(s: u32) SIG { unreachable; }

    /// Call `std.os.linux.W.STOPSIG(s: u32)`. The result type is `SIG`.
    pub fn STOPSIG(s: u32) SIG { unreachable; }

    /// Call `std.os.linux.W.IFEXITED(s: u32)`. The result type is `bool`.
    pub fn IFEXITED(s: u32) bool { unreachable; }

    /// Call `std.os.linux.W.IFSTOPPED(s: u32)`. The result type is `bool`.
    pub fn IFSTOPPED(s: u32) bool { unreachable; }

    /// Call `std.os.linux.W.IFSIGNALED(s: u32)`. The result type is `bool`.
    pub fn IFSIGNALED(s: u32) bool { unreachable; }
  };

  /// The `std.os.linux.P` enum in `std.os.linux`.
  pub const P = enum {

    /// Use `.ALL` when a `std.os.linux.P` value is expected.
    ALL,

    /// Use `.PID` when a `std.os.linux.P` value is expected.
    PID,

    /// Use `.PGID` when a `std.os.linux.P` value is expected.
    PGID,

    /// Use `.PIDFD` when a `std.os.linux.P` value is expected.
    PIDFD,
  };

  /// The `std.os.linux.SA` struct in `std.os.linux`.
  pub const SA = struct {

    /// Use `std.os.linux.SA.NOCLDSTOP` from `std.os.linux.SA`. Defined as `1`.
    pub const NOCLDSTOP = 1;

    /// Use `std.os.linux.SA.NOCLDWAIT` from `std.os.linux.SA`. Defined as `0x10000`.
    pub const NOCLDWAIT = 0x10000;

    /// Use `std.os.linux.SA.SIGINFO` from `std.os.linux.SA`. Defined as `8`.
    pub const SIGINFO = 8;

    /// Use `std.os.linux.SA.RESTART` from `std.os.linux.SA`. Defined as `0x10000000`.
    pub const RESTART = 0x10000000;

    /// Use `std.os.linux.SA.RESETHAND` from `std.os.linux.SA`. Defined as `0x80000000`.
    pub const RESETHAND = 0x80000000;

    /// Use `std.os.linux.SA.ONSTACK` from `std.os.linux.SA`. Defined as `0x08000000`.
    pub const ONSTACK = 0x08000000;

    /// Use `std.os.linux.SA.NODEFER` from `std.os.linux.SA`. Defined as `0x40000000`.
    pub const NODEFER = 0x40000000;
  };

  /// The `std.os.linux.SIG` enum in `std.os.linux`.
  pub const SIG = enum {

    /// Use `std.os.linux.SIG.BLOCK` from `std.os.linux.SIG`. Defined as `1`.
    pub const BLOCK = 1;

    /// Use `std.os.linux.SIG.UNBLOCK` from `std.os.linux.SIG`. Defined as `2`.
    pub const UNBLOCK = 2;

    /// Use `std.os.linux.SIG.SETMASK` from `std.os.linux.SIG`. Defined as `3`.
    pub const SETMASK = 3;

    /// Use `std.os.linux.SIG.ERR` from `std.os.linux.SIG`. Defined as `@ptrFromInt(maxInt(usize))`.
    pub const ERR: ?Sigaction.handler_fn = @ptrFromInt(maxInt(usize));

    /// Use `std.os.linux.SIG.DFL` from `std.os.linux.SIG`. Defined as `@ptrFromInt(0)`.
    pub const DFL: ?Sigaction.handler_fn = @ptrFromInt(0);

    /// Use `std.os.linux.SIG.IGN` from `std.os.linux.SIG`. Defined as `@ptrFromInt(1)`.
    pub const IGN: ?Sigaction.handler_fn = @ptrFromInt(1);

    /// Use `std.os.linux.SIG.IOT` from `std.os.linux.SIG`. Defined as `.ABRT`.
    pub const IOT: SIG = .ABRT;

    /// Use `std.os.linux.SIG.POLL` from `std.os.linux.SIG`. Defined as `.IO`.
    pub const POLL: SIG = .IO;

    /// Use `.HUP` when a `std.os.linux.SIG` value is expected.
    HUP,

    /// Use `.INT` when a `std.os.linux.SIG` value is expected.
    INT,

    /// Use `.QUIT` when a `std.os.linux.SIG` value is expected.
    QUIT,

    /// Use `.ILL` when a `std.os.linux.SIG` value is expected.
    ILL,

    /// Use `.TRAP` when a `std.os.linux.SIG` value is expected.
    TRAP,

    /// Use `.ABRT` when a `std.os.linux.SIG` value is expected.
    ABRT,

    /// Use `.EMT` when a `std.os.linux.SIG` value is expected.
    EMT,

    /// Use `.FPE` when a `std.os.linux.SIG` value is expected.
    FPE,

    /// Use `.KILL` when a `std.os.linux.SIG` value is expected.
    KILL,

    /// Use `.BUS` when a `std.os.linux.SIG` value is expected.
    BUS,

    /// Use `.SEGV` when a `std.os.linux.SIG` value is expected.
    SEGV,

    /// Use `.SYS` when a `std.os.linux.SIG` value is expected.
    SYS,

    /// Use `.PIPE` when a `std.os.linux.SIG` value is expected.
    PIPE,

    /// Use `.ALRM` when a `std.os.linux.SIG` value is expected.
    ALRM,

    /// Use `.TERM` when a `std.os.linux.SIG` value is expected.
    TERM,

    /// Use `.USR1` when a `std.os.linux.SIG` value is expected.
    USR1,

    /// Use `.USR2` when a `std.os.linux.SIG` value is expected.
    USR2,

    /// Use `.CHLD` when a `std.os.linux.SIG` value is expected.
    CHLD,

    /// Use `.PWR` when a `std.os.linux.SIG` value is expected.
    PWR,

    /// Use `.WINCH` when a `std.os.linux.SIG` value is expected.
    WINCH,

    /// Use `.URG` when a `std.os.linux.SIG` value is expected.
    URG,

    /// Use `.IO` when a `std.os.linux.SIG` value is expected.
    IO,

    /// Use `.STOP` when a `std.os.linux.SIG` value is expected.
    STOP,

    /// Use `.TSTP` when a `std.os.linux.SIG` value is expected.
    TSTP,

    /// Use `.CONT` when a `std.os.linux.SIG` value is expected.
    CONT,

    /// Use `.TTIN` when a `std.os.linux.SIG` value is expected.
    TTIN,

    /// Use `.TTOU` when a `std.os.linux.SIG` value is expected.
    TTOU,

    /// Use `.VTALRM` when a `std.os.linux.SIG` value is expected.
    VTALRM,

    /// Use `.PROF` when a `std.os.linux.SIG` value is expected.
    PROF,

    /// Use `.XCPU` when a `std.os.linux.SIG` value is expected.
    XCPU,

    /// Use `.XFZ` when a `std.os.linux.SIG` value is expected.
    XFZ,
  };

  /// Use `std.os.linux.kernel_rwf` from `std.os.linux`. Defined as `u32`.
  pub const kernel_rwf = u32;

  /// The `std.os.linux.RWF` struct in `std.os.linux`.
  pub const RWF = struct {

    /// Use `std.os.linux.RWF.HIPRI` from `std.os.linux.RWF`. Defined as `0x00000001`.
    pub const HIPRI: kernel_rwf = 0x00000001;

    /// Use `std.os.linux.RWF.DSYNC` from `std.os.linux.RWF`. Defined as `0x00000002`.
    pub const DSYNC: kernel_rwf = 0x00000002;

    /// Use `std.os.linux.RWF.SYNC` from `std.os.linux.RWF`. Defined as `0x00000004`.
    pub const SYNC: kernel_rwf = 0x00000004;

    /// Use `std.os.linux.RWF.NOWAIT` from `std.os.linux.RWF`. Defined as `0x00000008`.
    pub const NOWAIT: kernel_rwf = 0x00000008;

    /// Use `std.os.linux.RWF.APPEND` from `std.os.linux.RWF`. Defined as `0x00000010`.
    pub const APPEND: kernel_rwf = 0x00000010;
  };

  /// The `std.os.linux.SEEK` struct in `std.os.linux`.
  pub const SEEK = struct {

    /// Use `std.os.linux.SEEK.SET` from `std.os.linux.SEEK`. Defined as `0`.
    pub const SET = 0;

    /// Use `std.os.linux.SEEK.CUR` from `std.os.linux.SEEK`. Defined as `1`.
    pub const CUR = 1;

    /// Use `std.os.linux.SEEK.END` from `std.os.linux.SEEK`. Defined as `2`.
    pub const END = 2;
  };

  /// The `std.os.linux.SHUT` struct in `std.os.linux`.
  pub const SHUT = struct {

    /// Use `std.os.linux.SHUT.RD` from `std.os.linux.SHUT`. Defined as `0`.
    pub const RD = 0;

    /// Use `std.os.linux.SHUT.WR` from `std.os.linux.SHUT`. Defined as `1`.
    pub const WR = 1;

    /// Use `std.os.linux.SHUT.RDWR` from `std.os.linux.SHUT`. Defined as `2`.
    pub const RDWR = 2;
  };

  /// The `std.os.linux.SOCK` struct in `std.os.linux`.
  pub const SOCK = struct {

    /// Use `std.os.linux.SOCK.STREAM` from `std.os.linux.SOCK`. Defined as `if (is_mips) 2 else 1`.
    pub const STREAM = if (is_mips) 2 else 1;

    /// Use `std.os.linux.SOCK.DGRAM` from `std.os.linux.SOCK`. Defined as `if (is_mips) 1 else 2`.
    pub const DGRAM = if (is_mips) 1 else 2;

    /// Use `std.os.linux.SOCK.RAW` from `std.os.linux.SOCK`. Defined as `3`.
    pub const RAW = 3;

    /// Use `std.os.linux.SOCK.RDM` from `std.os.linux.SOCK`. Defined as `4`.
    pub const RDM = 4;

    /// Use `std.os.linux.SOCK.SEQPACKET` from `std.os.linux.SOCK`. Defined as `5`.
    pub const SEQPACKET = 5;

    /// Use `std.os.linux.SOCK.DCCP` from `std.os.linux.SOCK`. Defined as `6`.
    pub const DCCP = 6;

    /// Use `std.os.linux.SOCK.PACKET` from `std.os.linux.SOCK`. Defined as `10`.
    pub const PACKET = 10;

    /// Use `std.os.linux.SOCK.CLOEXEC` from `std.os.linux.SOCK`. See `linux.zig` for the target-specific definition.
    pub const CLOEXEC = undefined;

    /// Use `std.os.linux.SOCK.NONBLOCK` from `std.os.linux.SOCK`. See `linux.zig` for the target-specific definition.
    pub const NONBLOCK = undefined;
  };

  /// The `std.os.linux.TCP` struct in `std.os.linux`.
  pub const TCP = struct {

    /// Turn off Nagle's algorithm
    pub const NODELAY = 1;

    /// Limit MSS
    pub const MAXSEG = 2;

    /// Never send partially complete segments.
    pub const CORK = 3;

    /// Start keeplives after this period, in seconds
    pub const KEEPIDLE = 4;

    /// Interval between keepalives
    pub const KEEPINTVL = 5;

    /// Number of keepalives before death
    pub const KEEPCNT = 6;

    /// Number of SYN retransmits
    pub const SYNCNT = 7;

    /// Life time of orphaned FIN-WAIT-2 state
    pub const LINGER2 = 8;

    /// Wake up listener only when data arrive
    pub const DEFER_ACCEPT = 9;

    /// Bound advertised window
    pub const WINDOW_CLAMP = 10;

    /// Information about this connection.
    pub const INFO = 11;

    /// Block/reenable quick acks
    pub const QUICKACK = 12;

    /// Congestion control algorithm
    pub const CONGESTION = 13;

    /// TCP MD5 Signature (RFC2385)
    pub const MD5SIG = 14;

    /// Use linear timeouts for thin streams
    pub const THIN_LINEAR_TIMEOUTS = 16;

    /// Fast retrans. after 1 dupack
    pub const THIN_DUPACK = 17;

    /// How long for loss retry before timeout
    pub const USER_TIMEOUT = 18;

    /// TCP sock is under repair right now
    pub const REPAIR = 19;

    /// Use `std.os.linux.TCP.REPAIR_QUEUE` from `std.os.linux.TCP`. Defined as `20`.
    pub const REPAIR_QUEUE = 20;

    /// Use `std.os.linux.TCP.QUEUE_SEQ` from `std.os.linux.TCP`. Defined as `21`.
    pub const QUEUE_SEQ = 21;

    /// Use `std.os.linux.TCP.REPAIR_OPTIONS` from `std.os.linux.TCP`. Defined as `22`.
    pub const REPAIR_OPTIONS = 22;

    /// Enable FastOpen on listeners
    pub const FASTOPEN = 23;

    /// Use `std.os.linux.TCP.TIMESTAMP` from `std.os.linux.TCP`. Defined as `24`.
    pub const TIMESTAMP = 24;

    /// limit number of unsent bytes in write queue
    pub const NOTSENT_LOWAT = 25;

    /// Get Congestion Control (optional) info
    pub const CC_INFO = 26;

    /// Record SYN headers for new connections
    pub const SAVE_SYN = 27;

    /// Get SYN headers recorded for connection
    pub const SAVED_SYN = 28;

    /// Get/set window parameters
    pub const REPAIR_WINDOW = 29;

    /// Attempt FastOpen with connect
    pub const FASTOPEN_CONNECT = 30;

    /// Attach a ULP to a TCP connection
    pub const ULP = 31;

    /// TCP MD5 Signature with extensions
    pub const MD5SIG_EXT = 32;

    /// Set the key for Fast Open (cookie)
    pub const FASTOPEN_KEY = 33;

    /// Enable TFO without a TFO cookie
    pub const FASTOPEN_NO_COOKIE = 34;

    /// Use `std.os.linux.TCP.ZEROCOPY_RECEIVE` from `std.os.linux.TCP`. Defined as `35`.
    pub const ZEROCOPY_RECEIVE = 35;

    /// Notify bytes available to read as a cmsg on read
    pub const INQ = 36;

    /// Use `std.os.linux.TCP.CM_INQ` from `std.os.linux.TCP`. Defined as `INQ`.
    pub const CM_INQ = INQ;

    /// delay outgoing packets by XX usec
    pub const TX_DELAY = 37;

    /// Use `std.os.linux.TCP.REPAIR_ON` from `std.os.linux.TCP`. Defined as `1`.
    pub const REPAIR_ON = 1;

    /// Use `std.os.linux.TCP.REPAIR_OFF` from `std.os.linux.TCP`. Defined as `0`.
    pub const REPAIR_OFF = 0;

    /// Turn off without window probes
    pub const REPAIR_OFF_NO_WP = -1;
  };

  /// The `std.os.linux.UDP` struct in `std.os.linux`.
  pub const UDP = struct {

    /// Never send partially complete segments
    pub const CORK = 1;

    /// Set the socket to accept encapsulated packets
    pub const ENCAP = 100;

    /// Disable sending checksum for UDP6X
    pub const NO_CHECK6_TX = 101;

    /// Disable accepting checksum for UDP6
    pub const NO_CHECK6_RX = 102;

    /// Set GSO segmentation size
    pub const SEGMENT = 103;

    /// This socket can receive UDP GRO packets
    pub const GRO = 104;
  };

  /// The `std.os.linux.UDP_ENCAP` struct in `std.os.linux`.
  pub const UDP_ENCAP = struct {

    /// Use `std.os.linux.UDP_ENCAP.ESPINUDP_NON_IKE` from `std.os.linux.UDP_ENCAP`. Defined as `1`.
    pub const ESPINUDP_NON_IKE = 1;

    /// Use `std.os.linux.UDP_ENCAP.ESPINUDP` from `std.os.linux.UDP_ENCAP`. Defined as `2`.
    pub const ESPINUDP = 2;

    /// Use `std.os.linux.UDP_ENCAP.L2TPINUDP` from `std.os.linux.UDP_ENCAP`. Defined as `3`.
    pub const L2TPINUDP = 3;

    /// Use `std.os.linux.UDP_ENCAP.GTP0` from `std.os.linux.UDP_ENCAP`. Defined as `4`.
    pub const GTP0 = 4;

    /// Use `std.os.linux.UDP_ENCAP.GTP1U` from `std.os.linux.UDP_ENCAP`. Defined as `5`.
    pub const GTP1U = 5;

    /// Use `std.os.linux.UDP_ENCAP.RXRPC` from `std.os.linux.UDP_ENCAP`. Defined as `6`.
    pub const RXRPC = 6;
  };

  /// The `std.os.linux.PF` struct in `std.os.linux`.
  pub const PF = struct {

    /// Use `std.os.linux.PF.UNSPEC` from `std.os.linux.PF`. Defined as `0`.
    pub const UNSPEC = 0;

    /// Use `std.os.linux.PF.LOCAL` from `std.os.linux.PF`. Defined as `1`.
    pub const LOCAL = 1;

    /// Use `std.os.linux.PF.UNIX` from `std.os.linux.PF`. Defined as `LOCAL`.
    pub const UNIX = LOCAL;

    /// Use `std.os.linux.PF.FILE` from `std.os.linux.PF`. Defined as `LOCAL`.
    pub const FILE = LOCAL;

    /// Use `std.os.linux.PF.INET` from `std.os.linux.PF`. Defined as `2`.
    pub const INET = 2;

    /// Use `std.os.linux.PF.AX25` from `std.os.linux.PF`. Defined as `3`.
    pub const AX25 = 3;

    /// Use `std.os.linux.PF.IPX` from `std.os.linux.PF`. Defined as `4`.
    pub const IPX = 4;

    /// Use `std.os.linux.PF.APPLETALK` from `std.os.linux.PF`. Defined as `5`.
    pub const APPLETALK = 5;

    /// Use `std.os.linux.PF.NETROM` from `std.os.linux.PF`. Defined as `6`.
    pub const NETROM = 6;

    /// Use `std.os.linux.PF.BRIDGE` from `std.os.linux.PF`. Defined as `7`.
    pub const BRIDGE = 7;

    /// Use `std.os.linux.PF.ATMPVC` from `std.os.linux.PF`. Defined as `8`.
    pub const ATMPVC = 8;

    /// Use `std.os.linux.PF.X25` from `std.os.linux.PF`. Defined as `9`.
    pub const X25 = 9;

    /// Use `std.os.linux.PF.INET6` from `std.os.linux.PF`. Defined as `10`.
    pub const INET6 = 10;

    /// Use `std.os.linux.PF.ROSE` from `std.os.linux.PF`. Defined as `11`.
    pub const ROSE = 11;

    /// Use `std.os.linux.PF.DECnet` from `std.os.linux.PF`. Defined as `12`.
    pub const DECnet = 12;

    /// Use `std.os.linux.PF.NETBEUI` from `std.os.linux.PF`. Defined as `13`.
    pub const NETBEUI = 13;

    /// Use `std.os.linux.PF.SECURITY` from `std.os.linux.PF`. Defined as `14`.
    pub const SECURITY = 14;

    /// Use `std.os.linux.PF.KEY` from `std.os.linux.PF`. Defined as `15`.
    pub const KEY = 15;

    /// Use `std.os.linux.PF.NETLINK` from `std.os.linux.PF`. Defined as `16`.
    pub const NETLINK = 16;

    /// Use `std.os.linux.PF.ROUTE` from `std.os.linux.PF`. Defined as `PF.NETLINK`.
    pub const ROUTE = PF.NETLINK;

    /// Use `std.os.linux.PF.PACKET` from `std.os.linux.PF`. Defined as `17`.
    pub const PACKET = 17;

    /// Use `std.os.linux.PF.ASH` from `std.os.linux.PF`. Defined as `18`.
    pub const ASH = 18;

    /// Use `std.os.linux.PF.ECONET` from `std.os.linux.PF`. Defined as `19`.
    pub const ECONET = 19;

    /// Use `std.os.linux.PF.ATMSVC` from `std.os.linux.PF`. Defined as `20`.
    pub const ATMSVC = 20;

    /// Use `std.os.linux.PF.RDS` from `std.os.linux.PF`. Defined as `21`.
    pub const RDS = 21;

    /// Use `std.os.linux.PF.SNA` from `std.os.linux.PF`. Defined as `22`.
    pub const SNA = 22;

    /// Use `std.os.linux.PF.IRDA` from `std.os.linux.PF`. Defined as `23`.
    pub const IRDA = 23;

    /// Use `std.os.linux.PF.PPPOX` from `std.os.linux.PF`. Defined as `24`.
    pub const PPPOX = 24;

    /// Use `std.os.linux.PF.WANPIPE` from `std.os.linux.PF`. Defined as `25`.
    pub const WANPIPE = 25;

    /// Use `std.os.linux.PF.LLC` from `std.os.linux.PF`. Defined as `26`.
    pub const LLC = 26;

    /// Use `std.os.linux.PF.IB` from `std.os.linux.PF`. Defined as `27`.
    pub const IB = 27;

    /// Use `std.os.linux.PF.MPLS` from `std.os.linux.PF`. Defined as `28`.
    pub const MPLS = 28;

    /// Use `std.os.linux.PF.CAN` from `std.os.linux.PF`. Defined as `29`.
    pub const CAN = 29;

    /// Use `std.os.linux.PF.TIPC` from `std.os.linux.PF`. Defined as `30`.
    pub const TIPC = 30;

    /// Use `std.os.linux.PF.BLUETOOTH` from `std.os.linux.PF`. Defined as `31`.
    pub const BLUETOOTH = 31;

    /// Use `std.os.linux.PF.IUCV` from `std.os.linux.PF`. Defined as `32`.
    pub const IUCV = 32;

    /// Use `std.os.linux.PF.RXRPC` from `std.os.linux.PF`. Defined as `33`.
    pub const RXRPC = 33;

    /// Use `std.os.linux.PF.ISDN` from `std.os.linux.PF`. Defined as `34`.
    pub const ISDN = 34;

    /// Use `std.os.linux.PF.PHONET` from `std.os.linux.PF`. Defined as `35`.
    pub const PHONET = 35;

    /// Use `std.os.linux.PF.IEEE802154` from `std.os.linux.PF`. Defined as `36`.
    pub const IEEE802154 = 36;

    /// Use `std.os.linux.PF.CAIF` from `std.os.linux.PF`. Defined as `37`.
    pub const CAIF = 37;

    /// Use `std.os.linux.PF.ALG` from `std.os.linux.PF`. Defined as `38`.
    pub const ALG = 38;

    /// Use `std.os.linux.PF.NFC` from `std.os.linux.PF`. Defined as `39`.
    pub const NFC = 39;

    /// Use `std.os.linux.PF.VSOCK` from `std.os.linux.PF`. Defined as `40`.
    pub const VSOCK = 40;

    /// Use `std.os.linux.PF.KCM` from `std.os.linux.PF`. Defined as `41`.
    pub const KCM = 41;

    /// Use `std.os.linux.PF.QIPCRTR` from `std.os.linux.PF`. Defined as `42`.
    pub const QIPCRTR = 42;

    /// Use `std.os.linux.PF.SMC` from `std.os.linux.PF`. Defined as `43`.
    pub const SMC = 43;

    /// Use `std.os.linux.PF.XDP` from `std.os.linux.PF`. Defined as `44`.
    pub const XDP = 44;

    /// Use `std.os.linux.PF.MAX` from `std.os.linux.PF`. Defined as `45`.
    pub const MAX = 45;
  };

  /// The `std.os.linux.AF` struct in `std.os.linux`.
  pub const AF = struct {

    /// Use `std.os.linux.AF.UNSPEC` from `std.os.linux.AF`. Defined as `PF.UNSPEC`.
    pub const UNSPEC = PF.UNSPEC;

    /// Use `std.os.linux.AF.LOCAL` from `std.os.linux.AF`. Defined as `PF.LOCAL`.
    pub const LOCAL = PF.LOCAL;

    /// Use `std.os.linux.AF.UNIX` from `std.os.linux.AF`. Defined as `AF.LOCAL`.
    pub const UNIX = AF.LOCAL;

    /// Use `std.os.linux.AF.FILE` from `std.os.linux.AF`. Defined as `AF.LOCAL`.
    pub const FILE = AF.LOCAL;

    /// Use `std.os.linux.AF.INET` from `std.os.linux.AF`. Defined as `PF.INET`.
    pub const INET = PF.INET;

    /// Use `std.os.linux.AF.AX25` from `std.os.linux.AF`. Defined as `PF.AX25`.
    pub const AX25 = PF.AX25;

    /// Use `std.os.linux.AF.IPX` from `std.os.linux.AF`. Defined as `PF.IPX`.
    pub const IPX = PF.IPX;

    /// Use `std.os.linux.AF.APPLETALK` from `std.os.linux.AF`. Defined as `PF.APPLETALK`.
    pub const APPLETALK = PF.APPLETALK;

    /// Use `std.os.linux.AF.NETROM` from `std.os.linux.AF`. Defined as `PF.NETROM`.
    pub const NETROM = PF.NETROM;

    /// Use `std.os.linux.AF.BRIDGE` from `std.os.linux.AF`. Defined as `PF.BRIDGE`.
    pub const BRIDGE = PF.BRIDGE;

    /// Use `std.os.linux.AF.ATMPVC` from `std.os.linux.AF`. Defined as `PF.ATMPVC`.
    pub const ATMPVC = PF.ATMPVC;

    /// Use `std.os.linux.AF.X25` from `std.os.linux.AF`. Defined as `PF.X25`.
    pub const X25 = PF.X25;

    /// Use `std.os.linux.AF.INET6` from `std.os.linux.AF`. Defined as `PF.INET6`.
    pub const INET6 = PF.INET6;

    /// Use `std.os.linux.AF.ROSE` from `std.os.linux.AF`. Defined as `PF.ROSE`.
    pub const ROSE = PF.ROSE;

    /// Use `std.os.linux.AF.DECnet` from `std.os.linux.AF`. Defined as `PF.DECnet`.
    pub const DECnet = PF.DECnet;

    /// Use `std.os.linux.AF.NETBEUI` from `std.os.linux.AF`. Defined as `PF.NETBEUI`.
    pub const NETBEUI = PF.NETBEUI;

    /// Use `std.os.linux.AF.SECURITY` from `std.os.linux.AF`. Defined as `PF.SECURITY`.
    pub const SECURITY = PF.SECURITY;

    /// Use `std.os.linux.AF.KEY` from `std.os.linux.AF`. Defined as `PF.KEY`.
    pub const KEY = PF.KEY;

    /// Use `std.os.linux.AF.NETLINK` from `std.os.linux.AF`. Defined as `PF.NETLINK`.
    pub const NETLINK = PF.NETLINK;

    /// Use `std.os.linux.AF.ROUTE` from `std.os.linux.AF`. Defined as `PF.ROUTE`.
    pub const ROUTE = PF.ROUTE;

    /// Use `std.os.linux.AF.PACKET` from `std.os.linux.AF`. Defined as `PF.PACKET`.
    pub const PACKET = PF.PACKET;

    /// Use `std.os.linux.AF.ASH` from `std.os.linux.AF`. Defined as `PF.ASH`.
    pub const ASH = PF.ASH;

    /// Use `std.os.linux.AF.ECONET` from `std.os.linux.AF`. Defined as `PF.ECONET`.
    pub const ECONET = PF.ECONET;

    /// Use `std.os.linux.AF.ATMSVC` from `std.os.linux.AF`. Defined as `PF.ATMSVC`.
    pub const ATMSVC = PF.ATMSVC;

    /// Use `std.os.linux.AF.RDS` from `std.os.linux.AF`. Defined as `PF.RDS`.
    pub const RDS = PF.RDS;

    /// Use `std.os.linux.AF.SNA` from `std.os.linux.AF`. Defined as `PF.SNA`.
    pub const SNA = PF.SNA;

    /// Use `std.os.linux.AF.IRDA` from `std.os.linux.AF`. Defined as `PF.IRDA`.
    pub const IRDA = PF.IRDA;

    /// Use `std.os.linux.AF.PPPOX` from `std.os.linux.AF`. Defined as `PF.PPPOX`.
    pub const PPPOX = PF.PPPOX;

    /// Use `std.os.linux.AF.WANPIPE` from `std.os.linux.AF`. Defined as `PF.WANPIPE`.
    pub const WANPIPE = PF.WANPIPE;

    /// Use `std.os.linux.AF.LLC` from `std.os.linux.AF`. Defined as `PF.LLC`.
    pub const LLC = PF.LLC;

    /// Use `std.os.linux.AF.IB` from `std.os.linux.AF`. Defined as `PF.IB`.
    pub const IB = PF.IB;

    /// Use `std.os.linux.AF.MPLS` from `std.os.linux.AF`. Defined as `PF.MPLS`.
    pub const MPLS = PF.MPLS;

    /// Use `std.os.linux.AF.CAN` from `std.os.linux.AF`. Defined as `PF.CAN`.
    pub const CAN = PF.CAN;

    /// Use `std.os.linux.AF.TIPC` from `std.os.linux.AF`. Defined as `PF.TIPC`.
    pub const TIPC = PF.TIPC;

    /// Use `std.os.linux.AF.BLUETOOTH` from `std.os.linux.AF`. Defined as `PF.BLUETOOTH`.
    pub const BLUETOOTH = PF.BLUETOOTH;

    /// Use `std.os.linux.AF.IUCV` from `std.os.linux.AF`. Defined as `PF.IUCV`.
    pub const IUCV = PF.IUCV;

    /// Use `std.os.linux.AF.RXRPC` from `std.os.linux.AF`. Defined as `PF.RXRPC`.
    pub const RXRPC = PF.RXRPC;

    /// Use `std.os.linux.AF.ISDN` from `std.os.linux.AF`. Defined as `PF.ISDN`.
    pub const ISDN = PF.ISDN;

    /// Use `std.os.linux.AF.PHONET` from `std.os.linux.AF`. Defined as `PF.PHONET`.
    pub const PHONET = PF.PHONET;

    /// Use `std.os.linux.AF.IEEE802154` from `std.os.linux.AF`. Defined as `PF.IEEE802154`.
    pub const IEEE802154 = PF.IEEE802154;

    /// Use `std.os.linux.AF.CAIF` from `std.os.linux.AF`. Defined as `PF.CAIF`.
    pub const CAIF = PF.CAIF;

    /// Use `std.os.linux.AF.ALG` from `std.os.linux.AF`. Defined as `PF.ALG`.
    pub const ALG = PF.ALG;

    /// Use `std.os.linux.AF.NFC` from `std.os.linux.AF`. Defined as `PF.NFC`.
    pub const NFC = PF.NFC;

    /// Use `std.os.linux.AF.VSOCK` from `std.os.linux.AF`. Defined as `PF.VSOCK`.
    pub const VSOCK = PF.VSOCK;

    /// Use `std.os.linux.AF.KCM` from `std.os.linux.AF`. Defined as `PF.KCM`.
    pub const KCM = PF.KCM;

    /// Use `std.os.linux.AF.QIPCRTR` from `std.os.linux.AF`. Defined as `PF.QIPCRTR`.
    pub const QIPCRTR = PF.QIPCRTR;

    /// Use `std.os.linux.AF.SMC` from `std.os.linux.AF`. Defined as `PF.SMC`.
    pub const SMC = PF.SMC;

    /// Use `std.os.linux.AF.XDP` from `std.os.linux.AF`. Defined as `PF.XDP`.
    pub const XDP = PF.XDP;

    /// Use `std.os.linux.AF.MAX` from `std.os.linux.AF`. Defined as `PF.MAX`.
    pub const MAX = PF.MAX;
  };

  /// The `std.os.linux.SO` struct in `std.os.linux`.
  pub const SO = struct {

    /// Use `std.os.linux.SO.DEBUG` from `std.os.linux.SO`. Defined as `1`.
    pub const DEBUG = 1;

    /// Use `std.os.linux.SO.REUSEADDR` from `std.os.linux.SO`. Defined as `0x0004`.
    pub const REUSEADDR = 0x0004;

    /// Use `std.os.linux.SO.KEEPALIVE` from `std.os.linux.SO`. Defined as `0x0008`.
    pub const KEEPALIVE = 0x0008;

    /// Use `std.os.linux.SO.DONTROUTE` from `std.os.linux.SO`. Defined as `0x0010`.
    pub const DONTROUTE = 0x0010;

    /// Use `std.os.linux.SO.BROADCAST` from `std.os.linux.SO`. Defined as `0x0020`.
    pub const BROADCAST = 0x0020;

    /// Use `std.os.linux.SO.LINGER` from `std.os.linux.SO`. Defined as `0x0080`.
    pub const LINGER = 0x0080;

    /// Use `std.os.linux.SO.OOBINLINE` from `std.os.linux.SO`. Defined as `0x0100`.
    pub const OOBINLINE = 0x0100;

    /// Use `std.os.linux.SO.REUSEPORT` from `std.os.linux.SO`. Defined as `0x0200`.
    pub const REUSEPORT = 0x0200;

    /// Use `std.os.linux.SO.SNDBUF` from `std.os.linux.SO`. Defined as `0x1001`.
    pub const SNDBUF = 0x1001;

    /// Use `std.os.linux.SO.RCVBUF` from `std.os.linux.SO`. Defined as `0x1002`.
    pub const RCVBUF = 0x1002;

    /// Use `std.os.linux.SO.SNDLOWAT` from `std.os.linux.SO`. Defined as `0x1003`.
    pub const SNDLOWAT = 0x1003;

    /// Use `std.os.linux.SO.RCVLOWAT` from `std.os.linux.SO`. Defined as `0x1004`.
    pub const RCVLOWAT = 0x1004;

    /// Use `std.os.linux.SO.RCVTIMEO` from `std.os.linux.SO`. Defined as `0x1006`.
    pub const RCVTIMEO = 0x1006;

    /// Use `std.os.linux.SO.SNDTIMEO` from `std.os.linux.SO`. Defined as `0x1005`.
    pub const SNDTIMEO = 0x1005;

    /// Use `std.os.linux.SO.ERROR` from `std.os.linux.SO`. Defined as `0x1007`.
    pub const ERROR = 0x1007;

    /// Use `std.os.linux.SO.TYPE` from `std.os.linux.SO`. Defined as `0x1008`.
    pub const TYPE = 0x1008;

    /// Use `std.os.linux.SO.ACCEPTCONN` from `std.os.linux.SO`. Defined as `0x1009`.
    pub const ACCEPTCONN = 0x1009;

    /// Use `std.os.linux.SO.PROTOCOL` from `std.os.linux.SO`. Defined as `0x1028`.
    pub const PROTOCOL = 0x1028;

    /// Use `std.os.linux.SO.DOMAIN` from `std.os.linux.SO`. Defined as `0x1029`.
    pub const DOMAIN = 0x1029;

    /// Use `std.os.linux.SO.NO_CHECK` from `std.os.linux.SO`. Defined as `11`.
    pub const NO_CHECK = 11;

    /// Use `std.os.linux.SO.PRIORITY` from `std.os.linux.SO`. Defined as `12`.
    pub const PRIORITY = 12;

    /// Use `std.os.linux.SO.BSDCOMPAT` from `std.os.linux.SO`. Defined as `14`.
    pub const BSDCOMPAT = 14;

    /// Use `std.os.linux.SO.PASSCRED` from `std.os.linux.SO`. Defined as `17`.
    pub const PASSCRED = 17;

    /// Use `std.os.linux.SO.PEERCRED` from `std.os.linux.SO`. Defined as `18`.
    pub const PEERCRED = 18;

    /// Use `std.os.linux.SO.PEERSEC` from `std.os.linux.SO`. Defined as `30`.
    pub const PEERSEC = 30;

    /// Use `std.os.linux.SO.SNDBUFFORCE` from `std.os.linux.SO`. Defined as `31`.
    pub const SNDBUFFORCE = 31;

    /// Use `std.os.linux.SO.RCVBUFFORCE` from `std.os.linux.SO`. Defined as `33`.
    pub const RCVBUFFORCE = 33;

    /// Use `std.os.linux.SO.SECURITY_AUTHENTICATION` from `std.os.linux.SO`. Defined as `22`.
    pub const SECURITY_AUTHENTICATION = 22;

    /// Use `std.os.linux.SO.SECURITY_ENCRYPTION_TRANSPORT` from `std.os.linux.SO`. Defined as `23`.
    pub const SECURITY_ENCRYPTION_TRANSPORT = 23;

    /// Use `std.os.linux.SO.SECURITY_ENCRYPTION_NETWORK` from `std.os.linux.SO`. Defined as `24`.
    pub const SECURITY_ENCRYPTION_NETWORK = 24;

    /// Use `std.os.linux.SO.BINDTODEVICE` from `std.os.linux.SO`. Defined as `25`.
    pub const BINDTODEVICE = 25;

    /// Use `std.os.linux.SO.ATTACH_FILTER` from `std.os.linux.SO`. Defined as `26`.
    pub const ATTACH_FILTER = 26;

    /// Use `std.os.linux.SO.DETACH_FILTER` from `std.os.linux.SO`. Defined as `27`.
    pub const DETACH_FILTER = 27;

    /// Use `std.os.linux.SO.GET_FILTER` from `std.os.linux.SO`. Defined as `ATTACH_FILTER`.
    pub const GET_FILTER = ATTACH_FILTER;

    /// Use `std.os.linux.SO.PEERNAME` from `std.os.linux.SO`. Defined as `28`.
    pub const PEERNAME = 28;

    /// Use `std.os.linux.SO.TIMESTAMP_OLD` from `std.os.linux.SO`. Defined as `29`.
    pub const TIMESTAMP_OLD = 29;

    /// Use `std.os.linux.SO.PASSSEC` from `std.os.linux.SO`. Defined as `34`.
    pub const PASSSEC = 34;

    /// Use `std.os.linux.SO.TIMESTAMPNS_OLD` from `std.os.linux.SO`. Defined as `35`.
    pub const TIMESTAMPNS_OLD = 35;

    /// Use `std.os.linux.SO.MARK` from `std.os.linux.SO`. Defined as `36`.
    pub const MARK = 36;

    /// Use `std.os.linux.SO.TIMESTAMPING_OLD` from `std.os.linux.SO`. Defined as `37`.
    pub const TIMESTAMPING_OLD = 37;

    /// Use `std.os.linux.SO.RXQ_OVFL` from `std.os.linux.SO`. Defined as `40`.
    pub const RXQ_OVFL = 40;

    /// Use `std.os.linux.SO.WIFI_STATUS` from `std.os.linux.SO`. Defined as `41`.
    pub const WIFI_STATUS = 41;

    /// Use `std.os.linux.SO.PEEK_OFF` from `std.os.linux.SO`. Defined as `42`.
    pub const PEEK_OFF = 42;

    /// Use `std.os.linux.SO.NOFCS` from `std.os.linux.SO`. Defined as `43`.
    pub const NOFCS = 43;

    /// Use `std.os.linux.SO.LOCK_FILTER` from `std.os.linux.SO`. Defined as `44`.
    pub const LOCK_FILTER = 44;

    /// Use `std.os.linux.SO.SELECT_ERR_QUEUE` from `std.os.linux.SO`. Defined as `45`.
    pub const SELECT_ERR_QUEUE = 45;

    /// Use `std.os.linux.SO.BUSY_POLL` from `std.os.linux.SO`. Defined as `46`.
    pub const BUSY_POLL = 46;

    /// Use `std.os.linux.SO.MAX_PACING_RATE` from `std.os.linux.SO`. Defined as `47`.
    pub const MAX_PACING_RATE = 47;

    /// Use `std.os.linux.SO.BPF_EXTENSIONS` from `std.os.linux.SO`. Defined as `48`.
    pub const BPF_EXTENSIONS = 48;

    /// Use `std.os.linux.SO.INCOMING_CPU` from `std.os.linux.SO`. Defined as `49`.
    pub const INCOMING_CPU = 49;

    /// Use `std.os.linux.SO.ATTACH_BPF` from `std.os.linux.SO`. Defined as `50`.
    pub const ATTACH_BPF = 50;

    /// Use `std.os.linux.SO.DETACH_BPF` from `std.os.linux.SO`. Defined as `DETACH_FILTER`.
    pub const DETACH_BPF = DETACH_FILTER;

    /// Use `std.os.linux.SO.ATTACH_REUSEPORT_CBPF` from `std.os.linux.SO`. Defined as `51`.
    pub const ATTACH_REUSEPORT_CBPF = 51;

    /// Use `std.os.linux.SO.ATTACH_REUSEPORT_EBPF` from `std.os.linux.SO`. Defined as `52`.
    pub const ATTACH_REUSEPORT_EBPF = 52;

    /// Use `std.os.linux.SO.CNX_ADVICE` from `std.os.linux.SO`. Defined as `53`.
    pub const CNX_ADVICE = 53;

    /// Use `std.os.linux.SO.MEMINFO` from `std.os.linux.SO`. Defined as `55`.
    pub const MEMINFO = 55;

    /// Use `std.os.linux.SO.INCOMING_NAPI_ID` from `std.os.linux.SO`. Defined as `56`.
    pub const INCOMING_NAPI_ID = 56;

    /// Use `std.os.linux.SO.COOKIE` from `std.os.linux.SO`. Defined as `57`.
    pub const COOKIE = 57;

    /// Use `std.os.linux.SO.PEERGROUPS` from `std.os.linux.SO`. Defined as `59`.
    pub const PEERGROUPS = 59;

    /// Use `std.os.linux.SO.ZEROCOPY` from `std.os.linux.SO`. Defined as `60`.
    pub const ZEROCOPY = 60;

    /// Use `std.os.linux.SO.TXTIME` from `std.os.linux.SO`. Defined as `61`.
    pub const TXTIME = 61;

    /// Use `std.os.linux.SO.BINDTOIFINDEX` from `std.os.linux.SO`. Defined as `62`.
    pub const BINDTOIFINDEX = 62;

    /// Use `std.os.linux.SO.TIMESTAMP_NEW` from `std.os.linux.SO`. Defined as `63`.
    pub const TIMESTAMP_NEW = 63;

    /// Use `std.os.linux.SO.TIMESTAMPNS_NEW` from `std.os.linux.SO`. Defined as `64`.
    pub const TIMESTAMPNS_NEW = 64;

    /// Use `std.os.linux.SO.TIMESTAMPING_NEW` from `std.os.linux.SO`. Defined as `65`.
    pub const TIMESTAMPING_NEW = 65;

    /// Use `std.os.linux.SO.RCVTIMEO_NEW` from `std.os.linux.SO`. Defined as `66`.
    pub const RCVTIMEO_NEW = 66;

    /// Use `std.os.linux.SO.SNDTIMEO_NEW` from `std.os.linux.SO`. Defined as `67`.
    pub const SNDTIMEO_NEW = 67;

    /// Use `std.os.linux.SO.DETACH_REUSEPORT_BPF` from `std.os.linux.SO`. Defined as `68`.
    pub const DETACH_REUSEPORT_BPF = 68;
  };

  /// The `std.os.linux.SCM` struct in `std.os.linux`.
  pub const SCM = struct {

    /// Use `std.os.linux.SCM.RIGHTS` from `std.os.linux.SCM`. Defined as `1`.
    pub const RIGHTS = 1;

    /// Use `std.os.linux.SCM.CREDENTIALS` from `std.os.linux.SCM`. Defined as `2`.
    pub const CREDENTIALS = 2;

    /// Use `std.os.linux.SCM.SECURITY` from `std.os.linux.SCM`. Defined as `3`.
    pub const SECURITY = 3;

    /// Use `std.os.linux.SCM.PIDFD` from `std.os.linux.SCM`. Defined as `4`.
    pub const PIDFD = 4;

    /// Use `std.os.linux.SCM.WIFI_STATUS` from `std.os.linux.SCM`. Defined as `SO.WIFI_STATUS`.
    pub const WIFI_STATUS = SO.WIFI_STATUS;

    /// Use `std.os.linux.SCM.TIMESTAMPING_OPT_STATS` from `std.os.linux.SCM`. Defined as `54`.
    pub const TIMESTAMPING_OPT_STATS = 54;

    /// Use `std.os.linux.SCM.TIMESTAMPING_PKTINFO` from `std.os.linux.SCM`. Defined as `58`.
    pub const TIMESTAMPING_PKTINFO = 58;

    /// Use `std.os.linux.SCM.TXTIME` from `std.os.linux.SCM`. Defined as `SO.TXTIME`.
    pub const TXTIME = SO.TXTIME;
  };

  /// The `std.os.linux.SOL` struct in `std.os.linux`.
  pub const SOL = struct {

    /// Use `std.os.linux.SOL.SOCKET` from `std.os.linux.SOL`. See `linux.zig` for the target-specific definition.
    pub const SOCKET = undefined;

    /// Use `std.os.linux.SOL.IP` from `std.os.linux.SOL`. Defined as `0`.
    pub const IP = 0;

    /// Use `std.os.linux.SOL.IPV6` from `std.os.linux.SOL`. Defined as `41`.
    pub const IPV6 = 41;

    /// Use `std.os.linux.SOL.ICMPV6` from `std.os.linux.SOL`. Defined as `58`.
    pub const ICMPV6 = 58;

    /// Use `std.os.linux.SOL.RAW` from `std.os.linux.SOL`. Defined as `255`.
    pub const RAW = 255;

    /// Use `std.os.linux.SOL.DECNET` from `std.os.linux.SOL`. Defined as `261`.
    pub const DECNET = 261;

    /// Use `std.os.linux.SOL.X25` from `std.os.linux.SOL`. Defined as `262`.
    pub const X25 = 262;

    /// Use `std.os.linux.SOL.PACKET` from `std.os.linux.SOL`. Defined as `263`.
    pub const PACKET = 263;

    /// Use `std.os.linux.SOL.ATM` from `std.os.linux.SOL`. Defined as `264`.
    pub const ATM = 264;

    /// Use `std.os.linux.SOL.AAL` from `std.os.linux.SOL`. Defined as `265`.
    pub const AAL = 265;

    /// Use `std.os.linux.SOL.IRDA` from `std.os.linux.SOL`. Defined as `266`.
    pub const IRDA = 266;

    /// Use `std.os.linux.SOL.NETBEUI` from `std.os.linux.SOL`. Defined as `267`.
    pub const NETBEUI = 267;

    /// Use `std.os.linux.SOL.LLC` from `std.os.linux.SOL`. Defined as `268`.
    pub const LLC = 268;

    /// Use `std.os.linux.SOL.DCCP` from `std.os.linux.SOL`. Defined as `269`.
    pub const DCCP = 269;

    /// Use `std.os.linux.SOL.NETLINK` from `std.os.linux.SOL`. Defined as `270`.
    pub const NETLINK = 270;

    /// Use `std.os.linux.SOL.TIPC` from `std.os.linux.SOL`. Defined as `271`.
    pub const TIPC = 271;

    /// Use `std.os.linux.SOL.RXRPC` from `std.os.linux.SOL`. Defined as `272`.
    pub const RXRPC = 272;

    /// Use `std.os.linux.SOL.PPPOL2TP` from `std.os.linux.SOL`. Defined as `273`.
    pub const PPPOL2TP = 273;

    /// Use `std.os.linux.SOL.BLUETOOTH` from `std.os.linux.SOL`. Defined as `274`.
    pub const BLUETOOTH = 274;

    /// Use `std.os.linux.SOL.PNPIPE` from `std.os.linux.SOL`. Defined as `275`.
    pub const PNPIPE = 275;

    /// Use `std.os.linux.SOL.RDS` from `std.os.linux.SOL`. Defined as `276`.
    pub const RDS = 276;

    /// Use `std.os.linux.SOL.IUCV` from `std.os.linux.SOL`. Defined as `277`.
    pub const IUCV = 277;

    /// Use `std.os.linux.SOL.CAIF` from `std.os.linux.SOL`. Defined as `278`.
    pub const CAIF = 278;

    /// Use `std.os.linux.SOL.ALG` from `std.os.linux.SOL`. Defined as `279`.
    pub const ALG = 279;

    /// Use `std.os.linux.SOL.NFC` from `std.os.linux.SOL`. Defined as `280`.
    pub const NFC = 280;

    /// Use `std.os.linux.SOL.KCM` from `std.os.linux.SOL`. Defined as `281`.
    pub const KCM = 281;

    /// Use `std.os.linux.SOL.TLS` from `std.os.linux.SOL`. Defined as `282`.
    pub const TLS = 282;

    /// Use `std.os.linux.SOL.XDP` from `std.os.linux.SOL`. Defined as `283`.
    pub const XDP = 283;
  };

  /// Use `std.os.linux.SOMAXCONN` from `std.os.linux`. Defined as `128`.
  pub const SOMAXCONN = 128;

  /// The `std.os.linux.IP` struct in `std.os.linux`.
  pub const IP = struct {

    /// Use `std.os.linux.IP.TOS` from `std.os.linux.IP`. Defined as `1`.
    pub const TOS = 1;

    /// Use `std.os.linux.IP.TTL` from `std.os.linux.IP`. Defined as `2`.
    pub const TTL = 2;

    /// Use `std.os.linux.IP.HDRINCL` from `std.os.linux.IP`. Defined as `3`.
    pub const HDRINCL = 3;

    /// Use `std.os.linux.IP.OPTIONS` from `std.os.linux.IP`. Defined as `4`.
    pub const OPTIONS = 4;

    /// Use `std.os.linux.IP.ROUTER_ALERT` from `std.os.linux.IP`. Defined as `5`.
    pub const ROUTER_ALERT = 5;

    /// Use `std.os.linux.IP.RECVOPTS` from `std.os.linux.IP`. Defined as `6`.
    pub const RECVOPTS = 6;

    /// Use `std.os.linux.IP.RETOPTS` from `std.os.linux.IP`. Defined as `7`.
    pub const RETOPTS = 7;

    /// Use `std.os.linux.IP.PKTINFO` from `std.os.linux.IP`. Defined as `8`.
    pub const PKTINFO = 8;

    /// Use `std.os.linux.IP.PKTOPTIONS` from `std.os.linux.IP`. Defined as `9`.
    pub const PKTOPTIONS = 9;

    /// Use `std.os.linux.IP.PMTUDISC` from `std.os.linux.IP`. Defined as `10`.
    pub const PMTUDISC = 10;

    /// Use `std.os.linux.IP.MTU_DISCOVER` from `std.os.linux.IP`. Defined as `10`.
    pub const MTU_DISCOVER = 10;

    /// Use `std.os.linux.IP.RECVERR` from `std.os.linux.IP`. Defined as `11`.
    pub const RECVERR = 11;

    /// Use `std.os.linux.IP.RECVTTL` from `std.os.linux.IP`. Defined as `12`.
    pub const RECVTTL = 12;

    /// Use `std.os.linux.IP.RECVTOS` from `std.os.linux.IP`. Defined as `13`.
    pub const RECVTOS = 13;

    /// Use `std.os.linux.IP.MTU` from `std.os.linux.IP`. Defined as `14`.
    pub const MTU = 14;

    /// Use `std.os.linux.IP.FREEBIND` from `std.os.linux.IP`. Defined as `15`.
    pub const FREEBIND = 15;

    /// Use `std.os.linux.IP.IPSEC_POLICY` from `std.os.linux.IP`. Defined as `16`.
    pub const IPSEC_POLICY = 16;

    /// Use `std.os.linux.IP.XFRM_POLICY` from `std.os.linux.IP`. Defined as `17`.
    pub const XFRM_POLICY = 17;

    /// Use `std.os.linux.IP.PASSSEC` from `std.os.linux.IP`. Defined as `18`.
    pub const PASSSEC = 18;

    /// Use `std.os.linux.IP.TRANSPARENT` from `std.os.linux.IP`. Defined as `19`.
    pub const TRANSPARENT = 19;

    /// Use `std.os.linux.IP.ORIGDSTADDR` from `std.os.linux.IP`. Defined as `20`.
    pub const ORIGDSTADDR = 20;

    /// Use `std.os.linux.IP.RECVORIGDSTADDR` from `std.os.linux.IP`. Defined as `IP.ORIGDSTADDR`.
    pub const RECVORIGDSTADDR = IP.ORIGDSTADDR;

    /// Use `std.os.linux.IP.MINTTL` from `std.os.linux.IP`. Defined as `21`.
    pub const MINTTL = 21;

    /// Use `std.os.linux.IP.NODEFRAG` from `std.os.linux.IP`. Defined as `22`.
    pub const NODEFRAG = 22;

    /// Use `std.os.linux.IP.CHECKSUM` from `std.os.linux.IP`. Defined as `23`.
    pub const CHECKSUM = 23;

    /// Use `std.os.linux.IP.BIND_ADDRESS_NO_PORT` from `std.os.linux.IP`. Defined as `24`.
    pub const BIND_ADDRESS_NO_PORT = 24;

    /// Use `std.os.linux.IP.RECVFRAGSIZE` from `std.os.linux.IP`. Defined as `25`.
    pub const RECVFRAGSIZE = 25;

    /// Use `std.os.linux.IP.MULTICAST_IF` from `std.os.linux.IP`. Defined as `32`.
    pub const MULTICAST_IF = 32;

    /// Use `std.os.linux.IP.MULTICAST_TTL` from `std.os.linux.IP`. Defined as `33`.
    pub const MULTICAST_TTL = 33;

    /// Use `std.os.linux.IP.MULTICAST_LOOP` from `std.os.linux.IP`. Defined as `34`.
    pub const MULTICAST_LOOP = 34;

    /// Use `std.os.linux.IP.ADD_MEMBERSHIP` from `std.os.linux.IP`. Defined as `35`.
    pub const ADD_MEMBERSHIP = 35;

    /// Use `std.os.linux.IP.DROP_MEMBERSHIP` from `std.os.linux.IP`. Defined as `36`.
    pub const DROP_MEMBERSHIP = 36;

    /// Use `std.os.linux.IP.UNBLOCK_SOURCE` from `std.os.linux.IP`. Defined as `37`.
    pub const UNBLOCK_SOURCE = 37;

    /// Use `std.os.linux.IP.BLOCK_SOURCE` from `std.os.linux.IP`. Defined as `38`.
    pub const BLOCK_SOURCE = 38;

    /// Use `std.os.linux.IP.ADD_SOURCE_MEMBERSHIP` from `std.os.linux.IP`. Defined as `39`.
    pub const ADD_SOURCE_MEMBERSHIP = 39;

    /// Use `std.os.linux.IP.DROP_SOURCE_MEMBERSHIP` from `std.os.linux.IP`. Defined as `40`.
    pub const DROP_SOURCE_MEMBERSHIP = 40;

    /// Use `std.os.linux.IP.MSFILTER` from `std.os.linux.IP`. Defined as `41`.
    pub const MSFILTER = 41;

    /// Use `std.os.linux.IP.MULTICAST_ALL` from `std.os.linux.IP`. Defined as `49`.
    pub const MULTICAST_ALL = 49;

    /// Use `std.os.linux.IP.UNICAST_IF` from `std.os.linux.IP`. Defined as `50`.
    pub const UNICAST_IF = 50;

    /// Use `std.os.linux.IP.RECVRETOPTS` from `std.os.linux.IP`. Defined as `IP.RETOPTS`.
    pub const RECVRETOPTS = IP.RETOPTS;

    /// Use `std.os.linux.IP.PMTUDISC_DONT` from `std.os.linux.IP`. Defined as `0`.
    pub const PMTUDISC_DONT = 0;

    /// Use `std.os.linux.IP.PMTUDISC_WANT` from `std.os.linux.IP`. Defined as `1`.
    pub const PMTUDISC_WANT = 1;

    /// Use `std.os.linux.IP.PMTUDISC_DO` from `std.os.linux.IP`. Defined as `2`.
    pub const PMTUDISC_DO = 2;

    /// Use `std.os.linux.IP.PMTUDISC_PROBE` from `std.os.linux.IP`. Defined as `3`.
    pub const PMTUDISC_PROBE = 3;

    /// Use `std.os.linux.IP.PMTUDISC_INTERFACE` from `std.os.linux.IP`. Defined as `4`.
    pub const PMTUDISC_INTERFACE = 4;

    /// Use `std.os.linux.IP.PMTUDISC_OMIT` from `std.os.linux.IP`. Defined as `5`.
    pub const PMTUDISC_OMIT = 5;

    /// Use `std.os.linux.IP.DEFAULT_MULTICAST_TTL` from `std.os.linux.IP`. Defined as `1`.
    pub const DEFAULT_MULTICAST_TTL = 1;

    /// Use `std.os.linux.IP.DEFAULT_MULTICAST_LOOP` from `std.os.linux.IP`. Defined as `1`.
    pub const DEFAULT_MULTICAST_LOOP = 1;

    /// Use `std.os.linux.IP.MAX_MEMBERSHIPS` from `std.os.linux.IP`. Defined as `20`.
    pub const MAX_MEMBERSHIPS = 20;
  };

  /// IPv6 socket options
  pub const IPV6 = struct {

    /// Use `std.os.linux.IPV6.ADDRFORM` from `std.os.linux.IPV6`. Defined as `1`.
    pub const ADDRFORM = 1;

    /// Use `std.os.linux.IPV6.CHECKSUM` from `std.os.linux.IPV6`. Defined as `7`.
    pub const CHECKSUM = 7;

    /// Use `std.os.linux.IPV6.NEXTHOP` from `std.os.linux.IPV6`. Defined as `9`.
    pub const NEXTHOP = 9;

    /// Use `std.os.linux.IPV6.AUTHHDR` from `std.os.linux.IPV6`. Defined as `10`.
    pub const AUTHHDR = 10;

    /// Use `std.os.linux.IPV6.FLOWINFO` from `std.os.linux.IPV6`. Defined as `11`.
    pub const FLOWINFO = 11;

    /// Use `std.os.linux.IPV6.UNICAST_HOPS` from `std.os.linux.IPV6`. Defined as `16`.
    pub const UNICAST_HOPS = 16;

    /// Use `std.os.linux.IPV6.MULTICAST_IF` from `std.os.linux.IPV6`. Defined as `17`.
    pub const MULTICAST_IF = 17;

    /// Use `std.os.linux.IPV6.MULTICAST_HOPS` from `std.os.linux.IPV6`. Defined as `18`.
    pub const MULTICAST_HOPS = 18;

    /// Use `std.os.linux.IPV6.MULTICAST_LOOP` from `std.os.linux.IPV6`. Defined as `19`.
    pub const MULTICAST_LOOP = 19;

    /// Use `std.os.linux.IPV6.ADD_MEMBERSHIP` from `std.os.linux.IPV6`. Defined as `20`.
    pub const ADD_MEMBERSHIP = 20;

    /// Use `std.os.linux.IPV6.DROP_MEMBERSHIP` from `std.os.linux.IPV6`. Defined as `21`.
    pub const DROP_MEMBERSHIP = 21;

    /// Use `std.os.linux.IPV6.ROUTER_ALERT` from `std.os.linux.IPV6`. Defined as `22`.
    pub const ROUTER_ALERT = 22;

    /// Use `std.os.linux.IPV6.MTU_DISCOVER` from `std.os.linux.IPV6`. Defined as `23`.
    pub const MTU_DISCOVER = 23;

    /// Use `std.os.linux.IPV6.MTU` from `std.os.linux.IPV6`. Defined as `24`.
    pub const MTU = 24;

    /// Use `std.os.linux.IPV6.RECVERR` from `std.os.linux.IPV6`. Defined as `25`.
    pub const RECVERR = 25;

    /// Use `std.os.linux.IPV6.V6ONLY` from `std.os.linux.IPV6`. Defined as `26`.
    pub const V6ONLY = 26;

    /// Use `std.os.linux.IPV6.JOIN_ANYCAST` from `std.os.linux.IPV6`. Defined as `27`.
    pub const JOIN_ANYCAST = 27;

    /// Use `std.os.linux.IPV6.LEAVE_ANYCAST` from `std.os.linux.IPV6`. Defined as `28`.
    pub const LEAVE_ANYCAST = 28;

    /// Use `std.os.linux.IPV6.PMTUDISC_DONT` from `std.os.linux.IPV6`. Defined as `0`.
    pub const PMTUDISC_DONT = 0;

    /// Use `std.os.linux.IPV6.PMTUDISC_WANT` from `std.os.linux.IPV6`. Defined as `1`.
    pub const PMTUDISC_WANT = 1;

    /// Use `std.os.linux.IPV6.PMTUDISC_DO` from `std.os.linux.IPV6`. Defined as `2`.
    pub const PMTUDISC_DO = 2;

    /// Use `std.os.linux.IPV6.PMTUDISC_PROBE` from `std.os.linux.IPV6`. Defined as `3`.
    pub const PMTUDISC_PROBE = 3;

    /// Use `std.os.linux.IPV6.PMTUDISC_INTERFACE` from `std.os.linux.IPV6`. Defined as `4`.
    pub const PMTUDISC_INTERFACE = 4;

    /// Use `std.os.linux.IPV6.PMTUDISC_OMIT` from `std.os.linux.IPV6`. Defined as `5`.
    pub const PMTUDISC_OMIT = 5;

    /// Use `std.os.linux.IPV6.FLOWLABEL_MGR` from `std.os.linux.IPV6`. Defined as `32`.
    pub const FLOWLABEL_MGR = 32;

    /// Use `std.os.linux.IPV6.FLOWINFO_SEND` from `std.os.linux.IPV6`. Defined as `33`.
    pub const FLOWINFO_SEND = 33;

    /// Use `std.os.linux.IPV6.IPSEC_POLICY` from `std.os.linux.IPV6`. Defined as `34`.
    pub const IPSEC_POLICY = 34;

    /// Use `std.os.linux.IPV6.XFRM_POLICY` from `std.os.linux.IPV6`. Defined as `35`.
    pub const XFRM_POLICY = 35;

    /// Use `std.os.linux.IPV6.HDRINCL` from `std.os.linux.IPV6`. Defined as `36`.
    pub const HDRINCL = 36;

    /// Use `std.os.linux.IPV6.RECVPKTINFO` from `std.os.linux.IPV6`. Defined as `49`.
    pub const RECVPKTINFO = 49;

    /// Use `std.os.linux.IPV6.PKTINFO` from `std.os.linux.IPV6`. Defined as `50`.
    pub const PKTINFO = 50;

    /// Use `std.os.linux.IPV6.RECVHOPLIMIT` from `std.os.linux.IPV6`. Defined as `51`.
    pub const RECVHOPLIMIT = 51;

    /// Use `std.os.linux.IPV6.HOPLIMIT` from `std.os.linux.IPV6`. Defined as `52`.
    pub const HOPLIMIT = 52;

    /// Use `std.os.linux.IPV6.RECVHOPOPTS` from `std.os.linux.IPV6`. Defined as `53`.
    pub const RECVHOPOPTS = 53;

    /// Use `std.os.linux.IPV6.HOPOPTS` from `std.os.linux.IPV6`. Defined as `54`.
    pub const HOPOPTS = 54;

    /// Use `std.os.linux.IPV6.RTHDRDSTOPTS` from `std.os.linux.IPV6`. Defined as `55`.
    pub const RTHDRDSTOPTS = 55;

    /// Use `std.os.linux.IPV6.RECVRTHDR` from `std.os.linux.IPV6`. Defined as `56`.
    pub const RECVRTHDR = 56;

    /// Use `std.os.linux.IPV6.RTHDR` from `std.os.linux.IPV6`. Defined as `57`.
    pub const RTHDR = 57;

    /// Use `std.os.linux.IPV6.RECVDSTOPTS` from `std.os.linux.IPV6`. Defined as `58`.
    pub const RECVDSTOPTS = 58;

    /// Use `std.os.linux.IPV6.DSTOPTS` from `std.os.linux.IPV6`. Defined as `59`.
    pub const DSTOPTS = 59;

    /// Use `std.os.linux.IPV6.RECVPATHMTU` from `std.os.linux.IPV6`. Defined as `60`.
    pub const RECVPATHMTU = 60;

    /// Use `std.os.linux.IPV6.PATHMTU` from `std.os.linux.IPV6`. Defined as `61`.
    pub const PATHMTU = 61;

    /// Use `std.os.linux.IPV6.DONTFRAG` from `std.os.linux.IPV6`. Defined as `62`.
    pub const DONTFRAG = 62;

    /// Use `std.os.linux.IPV6.RECVTCLASS` from `std.os.linux.IPV6`. Defined as `66`.
    pub const RECVTCLASS = 66;

    /// Use `std.os.linux.IPV6.TCLASS` from `std.os.linux.IPV6`. Defined as `67`.
    pub const TCLASS = 67;

    /// Use `std.os.linux.IPV6.AUTOFLOWLABEL` from `std.os.linux.IPV6`. Defined as `70`.
    pub const AUTOFLOWLABEL = 70;

    /// Use `std.os.linux.IPV6.ADDR_PREFERENCES` from `std.os.linux.IPV6`. Defined as `72`.
    pub const ADDR_PREFERENCES = 72;

    /// Use `std.os.linux.IPV6.PREFER_SRC_TMP` from `std.os.linux.IPV6`. Defined as `0x0001`.
    pub const PREFER_SRC_TMP = 0x0001;

    /// Use `std.os.linux.IPV6.PREFER_SRC_PUBLIC` from `std.os.linux.IPV6`. Defined as `0x0002`.
    pub const PREFER_SRC_PUBLIC = 0x0002;

    /// Use `std.os.linux.IPV6.PREFER_SRC_PUBTMP_DEFAULT` from `std.os.linux.IPV6`. Defined as `0x0100`.
    pub const PREFER_SRC_PUBTMP_DEFAULT = 0x0100;

    /// Use `std.os.linux.IPV6.PREFER_SRC_COA` from `std.os.linux.IPV6`. Defined as `0x0004`.
    pub const PREFER_SRC_COA = 0x0004;

    /// Use `std.os.linux.IPV6.PREFER_SRC_HOME` from `std.os.linux.IPV6`. Defined as `0x0400`.
    pub const PREFER_SRC_HOME = 0x0400;

    /// Use `std.os.linux.IPV6.PREFER_SRC_CGA` from `std.os.linux.IPV6`. Defined as `0x0008`.
    pub const PREFER_SRC_CGA = 0x0008;

    /// Use `std.os.linux.IPV6.PREFER_SRC_NONCGA` from `std.os.linux.IPV6`. Defined as `0x0800`.
    pub const PREFER_SRC_NONCGA = 0x0800;

    /// Use `std.os.linux.IPV6.MINHOPCOUNT` from `std.os.linux.IPV6`. Defined as `73`.
    pub const MINHOPCOUNT = 73;

    /// Use `std.os.linux.IPV6.ORIGDSTADDR` from `std.os.linux.IPV6`. Defined as `74`.
    pub const ORIGDSTADDR = 74;

    /// Use `std.os.linux.IPV6.RECVORIGDSTADDR` from `std.os.linux.IPV6`. Defined as `IPV6.ORIGDSTADDR`.
    pub const RECVORIGDSTADDR = IPV6.ORIGDSTADDR;

    /// Use `std.os.linux.IPV6.TRANSPARENT` from `std.os.linux.IPV6`. Defined as `75`.
    pub const TRANSPARENT = 75;

    /// Use `std.os.linux.IPV6.UNICAST_IF` from `std.os.linux.IPV6`. Defined as `76`.
    pub const UNICAST_IF = 76;

    /// Use `std.os.linux.IPV6.RECVFRAGSIZE` from `std.os.linux.IPV6`. Defined as `77`.
    pub const RECVFRAGSIZE = 77;

    /// Use `std.os.linux.IPV6.FREEBIND` from `std.os.linux.IPV6`. Defined as `78`.
    pub const FREEBIND = 78;
  };

  /// The `std.os.linux.IPTOS` struct in `std.os.linux`.
  pub const IPTOS = struct {

    /// Use `std.os.linux.IPTOS.TOS_MASK` from `std.os.linux.IPTOS`. Defined as `0x1e`.
    pub const TOS_MASK = 0x1e;

    /// Call `std.os.linux.IPTOS.TOS(t: anytype)`. The result type is `@TypeOf(t)`.
    pub fn TOS(t: anytype) @TypeOf(t) { unreachable; }

    /// Use `std.os.linux.IPTOS.MINCOST` from `std.os.linux.IPTOS`. Defined as `0x02`.
    pub const MINCOST = 0x02;

    /// Use `std.os.linux.IPTOS.RELIABILITY` from `std.os.linux.IPTOS`. Defined as `0x04`.
    pub const RELIABILITY = 0x04;

    /// Use `std.os.linux.IPTOS.THROUGHPUT` from `std.os.linux.IPTOS`. Defined as `0x08`.
    pub const THROUGHPUT = 0x08;

    /// Use `std.os.linux.IPTOS.LOWDELAY` from `std.os.linux.IPTOS`. Defined as `0x10`.
    pub const LOWDELAY = 0x10;

    /// Use `std.os.linux.IPTOS.PREC_MASK` from `std.os.linux.IPTOS`. Defined as `0xe0`.
    pub const PREC_MASK = 0xe0;

    /// Call `std.os.linux.IPTOS.PREC(t: anytype)`. The result type is `@TypeOf(t)`.
    pub fn PREC(t: anytype) @TypeOf(t) { unreachable; }

    /// Use `std.os.linux.IPTOS.PREC_ROUTINE` from `std.os.linux.IPTOS`. Defined as `0x00`.
    pub const PREC_ROUTINE = 0x00;

    /// Use `std.os.linux.IPTOS.PREC_PRIORITY` from `std.os.linux.IPTOS`. Defined as `0x20`.
    pub const PREC_PRIORITY = 0x20;

    /// Use `std.os.linux.IPTOS.PREC_IMMEDIATE` from `std.os.linux.IPTOS`. Defined as `0x40`.
    pub const PREC_IMMEDIATE = 0x40;

    /// Use `std.os.linux.IPTOS.PREC_FLASH` from `std.os.linux.IPTOS`. Defined as `0x60`.
    pub const PREC_FLASH = 0x60;

    /// Use `std.os.linux.IPTOS.PREC_FLASHOVERRIDE` from `std.os.linux.IPTOS`. Defined as `0x80`.
    pub const PREC_FLASHOVERRIDE = 0x80;

    /// Use `std.os.linux.IPTOS.PREC_CRITIC_ECP` from `std.os.linux.IPTOS`. Defined as `0xa0`.
    pub const PREC_CRITIC_ECP = 0xa0;

    /// Use `std.os.linux.IPTOS.PREC_INTERNETCONTROL` from `std.os.linux.IPTOS`. Defined as `0xc0`.
    pub const PREC_INTERNETCONTROL = 0xc0;

    /// Use `std.os.linux.IPTOS.PREC_NETCONTROL` from `std.os.linux.IPTOS`. Defined as `0xe0`.
    pub const PREC_NETCONTROL = 0xe0;
  };

  /// The `std.os.linux.linger` struct in `std.os.linux`.
  pub const linger = struct {
  };

  /// The `std.os.linux.in_pktinfo` struct in `std.os.linux`.
  pub const in_pktinfo = struct {

    /// Field of `std.os.linux.in_pktinfo` with type `i32`.
    ifindex: i32,

    /// Field of `std.os.linux.in_pktinfo` with type `u32`.
    spec_dst: u32,

    /// Field of `std.os.linux.in_pktinfo` with type `u32`.
    addr: u32,
  };

  /// The `std.os.linux.in6_pktinfo` struct in `std.os.linux`.
  pub const in6_pktinfo = struct {

    /// Field of `std.os.linux.in6_pktinfo` with type `[16]u8`.
    addr: [16]u8,

    /// Field of `std.os.linux.in6_pktinfo` with type `i32`.
    ifindex: i32,
  };

  /// IEEE 802.3 Ethernet magic constants. The frame sizes omit the preamble
  /// and FCS/CRC (frame check sequence).
  pub const ETH = struct {

    /// Octets in one ethernet addr
    pub const ALEN = 6;

    /// Octets in ethernet type field
    pub const TLEN = 2;

    /// Total octets in header
    pub const HLEN = 14;

    /// Min. octets in frame sans FC
    pub const ZLEN = 60;

    /// Max. octets in payload
    pub const DATA_LEN = 1500;

    /// Max. octets in frame sans FCS
    pub const FRAME_LEN = 1514;

    /// Octets in the FCS
    pub const FCS_LEN = 4;

    /// Min IPv4 MTU per RFC791
    pub const MIN_MTU = 68;

    /// 65535, same as IP_MAX_MTU
    pub const MAX_MTU = 0xFFFF;

    /// These are the defined Ethernet Protocol ID's.
    pub const P = struct {

      /// Ethernet Loopback packet
      pub const LOOP = 0x0060;

      /// Xerox PUP packet
      pub const PUP = 0x0200;

      /// Xerox PUP Addr Trans packet
      pub const PUPAT = 0x0201;

      /// TSN (IEEE 1722) packet
      pub const TSN = 0x22F0;

      /// ERSPAN version 2 (type III)
      pub const ERSPAN2 = 0x22EB;

      /// Internet Protocol packet
      pub const IP = 0x0800;

      /// CCITT X.25
      pub const X25 = 0x0805;

      /// Address Resolution packet
      pub const ARP = 0x0806;

      /// G8BPQ AX.25 Ethernet Packet [ NOT AN OFFICIALLY REGISTERED ID ]
      pub const BPQ = 0x08FF;

      /// Xerox IEEE802.3 PUP packet
      pub const IEEEPUP = 0x0a00;

      /// Xerox IEEE802.3 PUP Addr Trans packet
      pub const IEEEPUPAT = 0x0a01;

      /// B.A.T.M.A.N.-Advanced packet [ NOT AN OFFICIALLY REGISTERED ID ]
      pub const BATMAN = 0x4305;

      /// DEC Assigned proto
      pub const DEC = 0x6000;

      /// DEC DNA Dump/Load
      pub const DNA_DL = 0x6001;

      /// DEC DNA Remote Console
      pub const DNA_RC = 0x6002;

      /// DEC DNA Routing
      pub const DNA_RT = 0x6003;

      /// DEC LAT
      pub const LAT = 0x6004;

      /// DEC Diagnostics
      pub const DIAG = 0x6005;

      /// DEC Customer use
      pub const CUST = 0x6006;

      /// DEC Systems Comms Arch
      pub const SCA = 0x6007;

      /// Trans Ether Bridging
      pub const TEB = 0x6558;

      /// Reverse Addr Res packet
      pub const RARP = 0x8035;

      /// Appletalk DDP
      pub const ATALK = 0x809B;

      /// Appletalk AARP
      pub const AARP = 0x80F3;

      /// 802.1Q VLAN Extended Header
      pub const P_8021Q = 0x8100;

      /// ERSPAN type II
      pub const ERSPAN = 0x88BE;

      /// IPX over DIX
      pub const IPX = 0x8137;

      /// IPv6 over bluebook
      pub const IPV6 = 0x86DD;

      /// IEEE Pause frames. See 802.3 31B
      pub const PAUSE = 0x8808;

      /// Slow Protocol. See 802.3ad 43B
      pub const SLOW = 0x8809;

      /// Web-cache coordination protocol defined in draft-wilson-wrec-wccp-v2-00.txt
      pub const WCCP = 0x883E;

      /// MPLS Unicast traffic
      pub const MPLS_UC = 0x8847;

      /// MPLS Multicast traffic
      pub const MPLS_MC = 0x8848;

      /// MultiProtocol Over ATM
      pub const ATMMPOA = 0x884c;

      /// PPPoE discovery messages
      pub const PPP_DISC = 0x8863;

      /// PPPoE session messages
      pub const PPP_SES = 0x8864;

      /// HPNA, wlan link local tunnel
      pub const LINK_CTL = 0x886c;

      /// Frame-based ATM Transport over Ethernet
      pub const ATMFATE = 0x8884;

      /// Port Access Entity (IEEE 802.1X)
      pub const PAE = 0x888E;

      /// PROFINET
      pub const PROFINET = 0x8892;

      /// Multiple proprietary protocols
      pub const REALTEK = 0x8899;

      /// ATA over Ethernet
      pub const AOE = 0x88A2;

      /// EtherCAT
      pub const ETHERCAT = 0x88A4;

      /// 802.11 Preauthentication
      pub const PREAUTH = 0x88C7;

      /// TIPC
      pub const TIPC = 0x88CA;

      /// Link Layer Discovery Protocol
      pub const LLDP = 0x88CC;

      /// Media Redundancy Protocol
      pub const MRP = 0x88E3;

      /// 802.1ae MACsec
      pub const MACSEC = 0x88E5;

      /// 802.1Q MVRP
      pub const MVRP = 0x88F5;

      /// NCSI protocol
      pub const NCSI = 0x88F8;

      /// IEC 62439-3 PRP/HSRv0
      pub const PRP = 0x88FB;

      /// Connectivity Fault Management
      pub const CFM = 0x8902;

      /// Fibre Channel over Ethernet
      pub const FCOE = 0x8906;

      /// Infiniband over Ethernet
      pub const IBOE = 0x8915;

      /// TDLS
      pub const TDLS = 0x890D;

      /// FCoE Initialization Protocol
      pub const FIP = 0x8914;

      /// IEC 62439-3 HSRv1
      pub const HSR = 0x892F;

      /// Network Service Header
      pub const NSH = 0x894F;

      /// Ethernet loopback packet, per IEEE 802.3
      pub const LOOPBACK = 0x9000;

      /// deprecated QinQ VLAN [ NOT AN OFFICIALLY REGISTERED ID ]
      pub const QINQ1 = 0x9100;

      /// deprecated QinQ VLAN [ NOT AN OFFICIALLY REGISTERED ID ]
      pub const QINQ2 = 0x9200;

      /// deprecated QinQ VLAN [ NOT AN OFFICIALLY REGISTERED ID ]
      pub const QINQ3 = 0x9300;

      /// Ethertype DSA [ NOT AN OFFICIALLY REGISTERED ID ]
      pub const EDSA = 0xDADA;

      /// Fake VLAN Header for DSA [ NOT AN OFFICIALLY REGISTERED ID ]
      pub const DSA_8021Q = 0xDADB;

      /// A5PSW Tag Value [ NOT AN OFFICIALLY REGISTERED ID ]
      pub const DSA_A5PSW = 0xE001;

      /// ForCES inter-FE LFB type
      pub const IFE = 0xED3E;

      /// IBM af_iucv [ NOT AN OFFICIALLY REGISTERED ID ]
      pub const AF_IUCV = 0xFBFB;

      /// Dummy protocol id for AX.25
      pub const AX25 = 0x0002;

      /// Every packet (be careful!!!)
      pub const ALL = 0x0003;

      /// Internal only
      pub const SNAP = 0x0005;

      /// DEC DDCMP: Internal only
      pub const DDCMP = 0x0006;

      /// Dummy type for WAN PPP frames
      pub const WAN_PPP = 0x0007;

      /// Dummy type for PPP MP frames
      pub const PPP_MP = 0x0008;

      /// Localtalk pseudo type
      pub const LOCALTALK = 0x0009;

      /// CAN: Controller Area Network
      pub const CAN = 0x000C;

      /// CANFD: CAN flexible data rate
      pub const CANFD = 0x000D;

      /// CANXL: eXtended frame Length
      pub const CANXL = 0x000E;

      /// Dummy type for Atalk over PPP
      pub const PPPTALK = 0x0010;

      /// 802.2 frames
      pub const TR_802_2 = 0x0011;

      /// Mobitex (kaz@cafe.net)
      pub const MOBITEX = 0x0015;

      /// Card specific control frames
      pub const CONTROL = 0x0016;

      /// Linux-IrDA
      pub const IRDA = 0x0017;

      /// Acorn Econet
      pub const ECONET = 0x0018;

      /// HDLC frames
      pub const HDLC = 0x0019;

      /// 1A for ArcNet :-)
      pub const ARCNET = 0x001A;

      /// Distributed Switch Arch.
      pub const DSA = 0x001B;

      /// Trailer switch tagging
      pub const TRAILER = 0x001C;

      /// Nokia Phonet frames
      pub const PHONET = 0x00F5;

      /// IEEE802.15.4 frame
      pub const IEEE802154 = 0x00F6;

      /// ST-Ericsson CAIF protocol
      pub const CAIF = 0x00F7;

      /// Multiplexed DSA protocol
      pub const XDSA = 0x00F8;

      /// Qualcomm multiplexing and aggregation protocol
      pub const MAP = 0x00F9;

      /// Management component transport protocol packets
      pub const MCTP = 0x00FA;
    };
  };

  /// The `std.os.linux.MSG` struct in `std.os.linux`.
  pub const MSG = struct {

    /// Use `std.os.linux.MSG.OOB` from `std.os.linux.MSG`. Defined as `0x0001`.
    pub const OOB = 0x0001;

    /// Use `std.os.linux.MSG.PEEK` from `std.os.linux.MSG`. Defined as `0x0002`.
    pub const PEEK = 0x0002;

    /// Use `std.os.linux.MSG.DONTROUTE` from `std.os.linux.MSG`. Defined as `0x0004`.
    pub const DONTROUTE = 0x0004;

    /// Use `std.os.linux.MSG.CTRUNC` from `std.os.linux.MSG`. Defined as `0x0008`.
    pub const CTRUNC = 0x0008;

    /// Use `std.os.linux.MSG.PROXY` from `std.os.linux.MSG`. Defined as `0x0010`.
    pub const PROXY = 0x0010;

    /// Use `std.os.linux.MSG.TRUNC` from `std.os.linux.MSG`. Defined as `0x0020`.
    pub const TRUNC = 0x0020;

    /// Use `std.os.linux.MSG.DONTWAIT` from `std.os.linux.MSG`. Defined as `0x0040`.
    pub const DONTWAIT = 0x0040;

    /// Use `std.os.linux.MSG.EOR` from `std.os.linux.MSG`. Defined as `0x0080`.
    pub const EOR = 0x0080;

    /// Use `std.os.linux.MSG.WAITALL` from `std.os.linux.MSG`. Defined as `0x0100`.
    pub const WAITALL = 0x0100;

    /// Use `std.os.linux.MSG.FIN` from `std.os.linux.MSG`. Defined as `0x0200`.
    pub const FIN = 0x0200;

    /// Use `std.os.linux.MSG.SYN` from `std.os.linux.MSG`. Defined as `0x0400`.
    pub const SYN = 0x0400;

    /// Use `std.os.linux.MSG.CONFIRM` from `std.os.linux.MSG`. Defined as `0x0800`.
    pub const CONFIRM = 0x0800;

    /// Use `std.os.linux.MSG.RST` from `std.os.linux.MSG`. Defined as `0x1000`.
    pub const RST = 0x1000;

    /// Use `std.os.linux.MSG.ERRQUEUE` from `std.os.linux.MSG`. Defined as `0x2000`.
    pub const ERRQUEUE = 0x2000;

    /// Use `std.os.linux.MSG.NOSIGNAL` from `std.os.linux.MSG`. Defined as `0x4000`.
    pub const NOSIGNAL = 0x4000;

    /// Use `std.os.linux.MSG.MORE` from `std.os.linux.MSG`. Defined as `0x8000`.
    pub const MORE = 0x8000;

    /// Use `std.os.linux.MSG.WAITFORONE` from `std.os.linux.MSG`. Defined as `0x10000`.
    pub const WAITFORONE = 0x10000;

    /// Use `std.os.linux.MSG.BATCH` from `std.os.linux.MSG`. Defined as `0x40000`.
    pub const BATCH = 0x40000;

    /// Use `std.os.linux.MSG.ZEROCOPY` from `std.os.linux.MSG`. Defined as `0x4000000`.
    pub const ZEROCOPY = 0x4000000;

    /// Use `std.os.linux.MSG.FASTOPEN` from `std.os.linux.MSG`. Defined as `0x20000000`.
    pub const FASTOPEN = 0x20000000;

    /// Use `std.os.linux.MSG.CMSG_CLOEXEC` from `std.os.linux.MSG`. Defined as `0x40000000`.
    pub const CMSG_CLOEXEC = 0x40000000;
  };

  /// The `std.os.linux.DT` struct in `std.os.linux`.
  pub const DT = struct {

    /// Use `std.os.linux.DT.UNKNOWN` from `std.os.linux.DT`. Defined as `0`.
    pub const UNKNOWN = 0;

    /// Use `std.os.linux.DT.FIFO` from `std.os.linux.DT`. Defined as `1`.
    pub const FIFO = 1;

    /// Use `std.os.linux.DT.CHR` from `std.os.linux.DT`. Defined as `2`.
    pub const CHR = 2;

    /// Use `std.os.linux.DT.DIR` from `std.os.linux.DT`. Defined as `4`.
    pub const DIR = 4;

    /// Use `std.os.linux.DT.BLK` from `std.os.linux.DT`. Defined as `6`.
    pub const BLK = 6;

    /// Use `std.os.linux.DT.REG` from `std.os.linux.DT`. Defined as `8`.
    pub const REG = 8;

    /// Use `std.os.linux.DT.LNK` from `std.os.linux.DT`. Defined as `10`.
    pub const LNK = 10;

    /// Use `std.os.linux.DT.SOCK` from `std.os.linux.DT`. Defined as `12`.
    pub const SOCK = 12;

    /// Use `std.os.linux.DT.WHT` from `std.os.linux.DT`. Defined as `14`.
    pub const WHT = 14;
  };

  /// The `std.os.linux.T` struct in `std.os.linux`.
  pub const T = struct {

    /// Use `std.os.linux.T.CGETA` from `std.os.linux.T`. Defined as `0x5401`.
    pub const CGETA = 0x5401;

    /// Use `std.os.linux.T.CSETA` from `std.os.linux.T`. Defined as `0x5402`.
    pub const CSETA = 0x5402;

    /// Use `std.os.linux.T.CSETAW` from `std.os.linux.T`. Defined as `0x5403`.
    pub const CSETAW = 0x5403;

    /// Use `std.os.linux.T.CSETAF` from `std.os.linux.T`. Defined as `0x5404`.
    pub const CSETAF = 0x5404;

    /// Use `std.os.linux.T.CSBRK` from `std.os.linux.T`. Defined as `0x5405`.
    pub const CSBRK = 0x5405;

    /// Use `std.os.linux.T.CXONC` from `std.os.linux.T`. Defined as `0x5406`.
    pub const CXONC = 0x5406;

    /// Use `std.os.linux.T.CFLSH` from `std.os.linux.T`. Defined as `0x5407`.
    pub const CFLSH = 0x5407;

    /// Use `std.os.linux.T.CGETS` from `std.os.linux.T`. Defined as `0x540d`.
    pub const CGETS = 0x540d;

    /// Use `std.os.linux.T.CSETS` from `std.os.linux.T`. Defined as `0x540e`.
    pub const CSETS = 0x540e;

    /// Use `std.os.linux.T.CSETSW` from `std.os.linux.T`. Defined as `0x540f`.
    pub const CSETSW = 0x540f;

    /// Use `std.os.linux.T.CSETSF` from `std.os.linux.T`. Defined as `0x5410`.
    pub const CSETSF = 0x5410;

    /// Use `std.os.linux.T.IOCEXCL` from `std.os.linux.T`. Defined as `0x740d`.
    pub const IOCEXCL = 0x740d;

    /// Use `std.os.linux.T.IOCNXCL` from `std.os.linux.T`. Defined as `0x740e`.
    pub const IOCNXCL = 0x740e;

    /// Use `std.os.linux.T.IOCOUTQ` from `std.os.linux.T`. Defined as `0x7472`.
    pub const IOCOUTQ = 0x7472;

    /// Use `std.os.linux.T.IOCSTI` from `std.os.linux.T`. Defined as `0x5472`.
    pub const IOCSTI = 0x5472;

    /// Use `std.os.linux.T.IOCMGET` from `std.os.linux.T`. Defined as `0x741d`.
    pub const IOCMGET = 0x741d;

    /// Use `std.os.linux.T.IOCMBIS` from `std.os.linux.T`. Defined as `0x741b`.
    pub const IOCMBIS = 0x741b;

    /// Use `std.os.linux.T.IOCMBIC` from `std.os.linux.T`. Defined as `0x741c`.
    pub const IOCMBIC = 0x741c;

    /// Use `std.os.linux.T.IOCMSET` from `std.os.linux.T`. Defined as `0x741a`.
    pub const IOCMSET = 0x741a;

    /// Use `std.os.linux.T.IOCPKT` from `std.os.linux.T`. Defined as `0x5470`.
    pub const IOCPKT = 0x5470;

    /// Use `std.os.linux.T.IOCPKT_DATA` from `std.os.linux.T`. Defined as `0x00`.
    pub const IOCPKT_DATA = 0x00;

    /// Use `std.os.linux.T.IOCPKT_FLUSHREAD` from `std.os.linux.T`. Defined as `0x01`.
    pub const IOCPKT_FLUSHREAD = 0x01;

    /// Use `std.os.linux.T.IOCPKT_FLUSHWRITE` from `std.os.linux.T`. Defined as `0x02`.
    pub const IOCPKT_FLUSHWRITE = 0x02;

    /// Use `std.os.linux.T.IOCPKT_STOP` from `std.os.linux.T`. Defined as `0x04`.
    pub const IOCPKT_STOP = 0x04;

    /// Use `std.os.linux.T.IOCPKT_START` from `std.os.linux.T`. Defined as `0x08`.
    pub const IOCPKT_START = 0x08;

    /// Use `std.os.linux.T.IOCPKT_NOSTOP` from `std.os.linux.T`. Defined as `0x10`.
    pub const IOCPKT_NOSTOP = 0x10;

    /// Use `std.os.linux.T.IOCPKT_DOSTOP` from `std.os.linux.T`. Defined as `0x20`.
    pub const IOCPKT_DOSTOP = 0x20;

    /// Use `std.os.linux.T.IOCPKT_IOCTL` from `std.os.linux.T`. Defined as `0x40`.
    pub const IOCPKT_IOCTL = 0x40;

    /// Use `std.os.linux.T.IOCSWINSZ` from `std.os.linux.T`. Defined as `IOCTL.IOW('t', 103, winsize)`.
    pub const IOCSWINSZ = IOCTL.IOW('t', 103, winsize);

    /// Use `std.os.linux.T.IOCGWINSZ` from `std.os.linux.T`. Defined as `IOCTL.IOR('t', 104, winsize)`.
    pub const IOCGWINSZ = IOCTL.IOR('t', 104, winsize);

    /// Use `std.os.linux.T.IOCNOTTY` from `std.os.linux.T`. Defined as `0x5471`.
    pub const IOCNOTTY = 0x5471;

    /// Use `std.os.linux.T.IOCSETD` from `std.os.linux.T`. Defined as `0x7401`.
    pub const IOCSETD = 0x7401;

    /// Use `std.os.linux.T.IOCGETD` from `std.os.linux.T`. Defined as `0x7400`.
    pub const IOCGETD = 0x7400;

    /// Use `std.os.linux.T.FIOCLEX` from `std.os.linux.T`. Defined as `0x6601`.
    pub const FIOCLEX = 0x6601;

    /// Use `std.os.linux.T.FIONCLEX` from `std.os.linux.T`. Defined as `0x6602`.
    pub const FIONCLEX = 0x6602;

    /// Use `std.os.linux.T.FIOASYNC` from `std.os.linux.T`. Defined as `0x667d`.
    pub const FIOASYNC = 0x667d;

    /// Use `std.os.linux.T.FIONBIO` from `std.os.linux.T`. Defined as `0x667e`.
    pub const FIONBIO = 0x667e;

    /// Use `std.os.linux.T.FIOQSIZE` from `std.os.linux.T`. Defined as `0x667f`.
    pub const FIOQSIZE = 0x667f;

    /// Use `std.os.linux.T.IOCGLTC` from `std.os.linux.T`. Defined as `0x7474`.
    pub const IOCGLTC = 0x7474;

    /// Use `std.os.linux.T.IOCSLTC` from `std.os.linux.T`. Defined as `0x7475`.
    pub const IOCSLTC = 0x7475;

    /// Use `std.os.linux.T.IOCSPGRP` from `std.os.linux.T`. Defined as `IOCTL.IOW('t', 118, c_int)`.
    pub const IOCSPGRP = IOCTL.IOW('t', 118, c_int);

    /// Use `std.os.linux.T.IOCGPGRP` from `std.os.linux.T`. Defined as `IOCTL.IOR('t', 119, c_int)`.
    pub const IOCGPGRP = IOCTL.IOR('t', 119, c_int);

    /// Use `std.os.linux.T.IOCCONS` from `std.os.linux.T`. Defined as `IOCTL.IOW('t', 120, c_int)`.
    pub const IOCCONS = IOCTL.IOW('t', 120, c_int);

    /// Use `std.os.linux.T.FIONREAD` from `std.os.linux.T`. Defined as `0x467f`.
    pub const FIONREAD = 0x467f;

    /// Use `std.os.linux.T.IOCINQ` from `std.os.linux.T`. Defined as `FIONREAD`.
    pub const IOCINQ = FIONREAD;

    /// Use `std.os.linux.T.IOCGETP` from `std.os.linux.T`. Defined as `0x7408`.
    pub const IOCGETP = 0x7408;

    /// Use `std.os.linux.T.IOCSETP` from `std.os.linux.T`. Defined as `0x7409`.
    pub const IOCSETP = 0x7409;

    /// Use `std.os.linux.T.IOCSETN` from `std.os.linux.T`. Defined as `0x740a`.
    pub const IOCSETN = 0x740a;

    /// Use `std.os.linux.T.IOCSBRK` from `std.os.linux.T`. Defined as `0x5427`.
    pub const IOCSBRK = 0x5427;

    /// Use `std.os.linux.T.IOCCBRK` from `std.os.linux.T`. Defined as `0x5428`.
    pub const IOCCBRK = 0x5428;

    /// Use `std.os.linux.T.IOCGSID` from `std.os.linux.T`. Defined as `0x7416`.
    pub const IOCGSID = 0x7416;

    /// Use `std.os.linux.T.CGETS2` from `std.os.linux.T`. Defined as `IOCTL.IOR('T', 0x2a, termios2)`.
    pub const CGETS2 = IOCTL.IOR('T', 0x2a, termios2);

    /// Use `std.os.linux.T.CSETS2` from `std.os.linux.T`. Defined as `IOCTL.IOW('T', 0x2b, termios2)`.
    pub const CSETS2 = IOCTL.IOW('T', 0x2b, termios2);

    /// Use `std.os.linux.T.CSETSW2` from `std.os.linux.T`. Defined as `IOCTL.IOW('T', 0x2c, termios2)`.
    pub const CSETSW2 = IOCTL.IOW('T', 0x2c, termios2);

    /// Use `std.os.linux.T.CSETSF2` from `std.os.linux.T`. Defined as `IOCTL.IOW('T', 0x2d, termios2)`.
    pub const CSETSF2 = IOCTL.IOW('T', 0x2d, termios2);

    /// Use `std.os.linux.T.IOCGRS485` from `std.os.linux.T`. Defined as `IOCTL.IOR('T', 0x2e, serial_rs485)`.
    pub const IOCGRS485 = IOCTL.IOR('T', 0x2e, serial_rs485);

    /// Use `std.os.linux.T.IOCSRS485` from `std.os.linux.T`. Defined as `IOCTL.IOWR('T', 0x2f, serial_rs485)`.
    pub const IOCSRS485 = IOCTL.IOWR('T', 0x2f, serial_rs485);

    /// Use `std.os.linux.T.IOCGPTN` from `std.os.linux.T`. Defined as `IOCTL.IOR('T', 0x30, c_uint)`.
    pub const IOCGPTN = IOCTL.IOR('T', 0x30, c_uint);

    /// Use `std.os.linux.T.IOCSPTLCK` from `std.os.linux.T`. Defined as `IOCTL.IOW('T', 0x31, c_int)`.
    pub const IOCSPTLCK = IOCTL.IOW('T', 0x31, c_int);

    /// Use `std.os.linux.T.IOCGDEV` from `std.os.linux.T`. Defined as `IOCTL.IOR('T', 0x32, c_uint)`.
    pub const IOCGDEV = IOCTL.IOR('T', 0x32, c_uint);

    /// Use `std.os.linux.T.IOCSIG` from `std.os.linux.T`. Defined as `IOCTL.IOW('T', 0x36, c_int)`.
    pub const IOCSIG = IOCTL.IOW('T', 0x36, c_int);

    /// Use `std.os.linux.T.IOCVHANGUP` from `std.os.linux.T`. Defined as `0x5437`.
    pub const IOCVHANGUP = 0x5437;

    /// Use `std.os.linux.T.IOCGPKT` from `std.os.linux.T`. Defined as `IOCTL.IOR('T', 0x38, c_int)`.
    pub const IOCGPKT = IOCTL.IOR('T', 0x38, c_int);

    /// Use `std.os.linux.T.IOCGPTLCK` from `std.os.linux.T`. Defined as `IOCTL.IOR('T', 0x39, c_int)`.
    pub const IOCGPTLCK = IOCTL.IOR('T', 0x39, c_int);

    /// Use `std.os.linux.T.IOCGEXCL` from `std.os.linux.T`. Defined as `IOCTL.IOR('T', 0x40, c_int)`.
    pub const IOCGEXCL = IOCTL.IOR('T', 0x40, c_int);

    /// Use `std.os.linux.T.IOCGPTPEER` from `std.os.linux.T`. Defined as `IOCTL.IO('T', 0x41)`.
    pub const IOCGPTPEER = IOCTL.IO('T', 0x41);

    /// Use `std.os.linux.T.IOCGISO7816` from `std.os.linux.T`. Defined as `IOCTL.IOR('T', 0x42, serial_iso7816)`.
    pub const IOCGISO7816 = IOCTL.IOR('T', 0x42, serial_iso7816);

    /// Use `std.os.linux.T.IOCSISO7816` from `std.os.linux.T`. Defined as `IOCTL.IOWR('T', 0x43, serial_iso7816)`.
    pub const IOCSISO7816 = IOCTL.IOWR('T', 0x43, serial_iso7816);

    /// Use `std.os.linux.T.IOCSCTTY` from `std.os.linux.T`. Defined as `0x5480`.
    pub const IOCSCTTY = 0x5480;

    /// Use `std.os.linux.T.IOCGSOFTCAR` from `std.os.linux.T`. Defined as `0x5481`.
    pub const IOCGSOFTCAR = 0x5481;

    /// Use `std.os.linux.T.IOCSSOFTCAR` from `std.os.linux.T`. Defined as `0x5482`.
    pub const IOCSSOFTCAR = 0x5482;

    /// Use `std.os.linux.T.IOCLINUX` from `std.os.linux.T`. Defined as `0x5483`.
    pub const IOCLINUX = 0x5483;

    /// Use `std.os.linux.T.IOCGSERIAL` from `std.os.linux.T`. Defined as `0x5484`.
    pub const IOCGSERIAL = 0x5484;

    /// Use `std.os.linux.T.IOCSSERIAL` from `std.os.linux.T`. Defined as `0x5485`.
    pub const IOCSSERIAL = 0x5485;

    /// Use `std.os.linux.T.CSBRKP` from `std.os.linux.T`. Defined as `0x5486`.
    pub const CSBRKP = 0x5486;

    /// Use `std.os.linux.T.IOCSERCONFIG` from `std.os.linux.T`. Defined as `0x5488`.
    pub const IOCSERCONFIG = 0x5488;

    /// Use `std.os.linux.T.IOCSERGWILD` from `std.os.linux.T`. Defined as `0x5489`.
    pub const IOCSERGWILD = 0x5489;

    /// Use `std.os.linux.T.IOCSERSWILD` from `std.os.linux.T`. Defined as `0x548a`.
    pub const IOCSERSWILD = 0x548a;

    /// Use `std.os.linux.T.IOCGLCKTRMIOS` from `std.os.linux.T`. Defined as `0x548b`.
    pub const IOCGLCKTRMIOS = 0x548b;

    /// Use `std.os.linux.T.IOCSLCKTRMIOS` from `std.os.linux.T`. Defined as `0x548c`.
    pub const IOCSLCKTRMIOS = 0x548c;

    /// Use `std.os.linux.T.IOCSERGSTRUCT` from `std.os.linux.T`. Defined as `0x548d`.
    pub const IOCSERGSTRUCT = 0x548d;

    /// Use `std.os.linux.T.IOCSERGETLSR` from `std.os.linux.T`. Defined as `0x548e`.
    pub const IOCSERGETLSR = 0x548e;

    /// Use `std.os.linux.T.IOCSERGETMULTI` from `std.os.linux.T`. Defined as `0x548f`.
    pub const IOCSERGETMULTI = 0x548f;

    /// Use `std.os.linux.T.IOCSERSETMULTI` from `std.os.linux.T`. Defined as `0x5490`.
    pub const IOCSERSETMULTI = 0x5490;

    /// Use `std.os.linux.T.IOCMIWAIT` from `std.os.linux.T`. Defined as `0x5491`.
    pub const IOCMIWAIT = 0x5491;

    /// Use `std.os.linux.T.IOCGICOUNT` from `std.os.linux.T`. Defined as `0x5492`.
    pub const IOCGICOUNT = 0x5492;
  };

  /// The `std.os.linux.serial_rs485` struct in `std.os.linux`.
  pub const serial_rs485 = struct {

    /// Field of `std.os.linux.serial_rs485` with type `u32`.
    flags: u32,

    /// Field of `std.os.linux.serial_rs485` with type `u32`.
    delay_rts_before_send: u32,

    /// Field of `std.os.linux.serial_rs485` with type `u32`.
    delay_rts_after_send: u32,
  };

  /// The `std.os.linux.serial_iso7816` struct in `std.os.linux`.
  pub const serial_iso7816 = struct {

    /// Field of `std.os.linux.serial_iso7816` with type `u32`.
    flags: u32,

    /// Field of `std.os.linux.serial_iso7816` with type `u32`.
    tg: u32,

    /// Field of `std.os.linux.serial_iso7816` with type `u32`.
    sc_fi: u32,

    /// Field of `std.os.linux.serial_iso7816` with type `u32`.
    sc_di: u32,

    /// Field of `std.os.linux.serial_iso7816` with type `u32`.
    clk: u32,

    /// Field of `std.os.linux.serial_iso7816` with type `[5]u32`.
    _reserved: [5]u32,
  };

  /// The `std.os.linux.SER` struct in `std.os.linux`.
  pub const SER = struct {

    /// The `std.os.linux.SER.RS485` struct in `std.os.linux.SER`.
    pub const RS485 = struct {

      /// Use `std.os.linux.SER.RS485.ENABLED` from `std.os.linux.SER.RS485`. Defined as `1 << 0`.
      pub const ENABLED = 1 << 0;

      /// Use `std.os.linux.SER.RS485.RTS_ON_SEND` from `std.os.linux.SER.RS485`. Defined as `1 << 1`.
      pub const RTS_ON_SEND = 1 << 1;

      /// Use `std.os.linux.SER.RS485.RTS_AFTER_SEND` from `std.os.linux.SER.RS485`. Defined as `1 << 2`.
      pub const RTS_AFTER_SEND = 1 << 2;

      /// Use `std.os.linux.SER.RS485.RX_DURING_TX` from `std.os.linux.SER.RS485`. Defined as `1 << 4`.
      pub const RX_DURING_TX = 1 << 4;

      /// Use `std.os.linux.SER.RS485.TERMINATE_BUS` from `std.os.linux.SER.RS485`. Defined as `1 << 5`.
      pub const TERMINATE_BUS = 1 << 5;

      /// Use `std.os.linux.SER.RS485.ADDRB` from `std.os.linux.SER.RS485`. Defined as `1 << 6`.
      pub const ADDRB = 1 << 6;

      /// Use `std.os.linux.SER.RS485.ADDR_RECV` from `std.os.linux.SER.RS485`. Defined as `1 << 7`.
      pub const ADDR_RECV = 1 << 7;

      /// Use `std.os.linux.SER.RS485.ADDR_DEST` from `std.os.linux.SER.RS485`. Defined as `1 << 8`.
      pub const ADDR_DEST = 1 << 8;
    };

    /// The `std.os.linux.SER.ISO7816` struct in `std.os.linux.SER`.
    pub const ISO7816 = struct {

      /// Use `std.os.linux.SER.ISO7816.ENABLED` from `std.os.linux.SER.ISO7816`. Defined as `1 << 0`.
      pub const ENABLED = 1 << 0;

      /// Use `std.os.linux.SER.ISO7816.T_PARAM` from `std.os.linux.SER.ISO7816`. Defined as `0x0f << 4`.
      pub const T_PARAM = 0x0f << 4;

      /// Call `std.os.linux.SER.ISO7816.T(t: anytype)`. The result type is `@TypeOf(t)`.
      pub fn T(t: anytype) @TypeOf(t) { unreachable; }
    };
  };

  /// The `std.os.linux.EPOLL` struct in `std.os.linux`.
  pub const EPOLL = struct {

    /// Use `std.os.linux.EPOLL.CLOEXEC` from `std.os.linux.EPOLL`. Defined as `1 << @bitOffsetOf(O, "CLOEXEC")`.
    pub const CLOEXEC = 1 << @bitOffsetOf(O, "CLOEXEC");

    /// Use `std.os.linux.EPOLL.CTL_ADD` from `std.os.linux.EPOLL`. Defined as `1`.
    pub const CTL_ADD = 1;

    /// Use `std.os.linux.EPOLL.CTL_DEL` from `std.os.linux.EPOLL`. Defined as `2`.
    pub const CTL_DEL = 2;

    /// Use `std.os.linux.EPOLL.CTL_MOD` from `std.os.linux.EPOLL`. Defined as `3`.
    pub const CTL_MOD = 3;

    /// Use `std.os.linux.EPOLL.IN` from `std.os.linux.EPOLL`. Defined as `0x001`.
    pub const IN = 0x001;

    /// Use `std.os.linux.EPOLL.PRI` from `std.os.linux.EPOLL`. Defined as `0x002`.
    pub const PRI = 0x002;

    /// Use `std.os.linux.EPOLL.OUT` from `std.os.linux.EPOLL`. Defined as `0x004`.
    pub const OUT = 0x004;

    /// Use `std.os.linux.EPOLL.RDNORM` from `std.os.linux.EPOLL`. Defined as `0x040`.
    pub const RDNORM = 0x040;

    /// Use `std.os.linux.EPOLL.RDBAND` from `std.os.linux.EPOLL`. Defined as `0x080`.
    pub const RDBAND = 0x080;

    /// Use `std.os.linux.EPOLL.WRNORM` from `std.os.linux.EPOLL`. Defined as `if (is_mips) 0x004 else 0x100`.
    pub const WRNORM = if (is_mips) 0x004 else 0x100;

    /// Use `std.os.linux.EPOLL.WRBAND` from `std.os.linux.EPOLL`. Defined as `if (is_mips) 0x100 else 0x200`.
    pub const WRBAND = if (is_mips) 0x100 else 0x200;

    /// Use `std.os.linux.EPOLL.MSG` from `std.os.linux.EPOLL`. Defined as `0x400`.
    pub const MSG = 0x400;

    /// Use `std.os.linux.EPOLL.ERR` from `std.os.linux.EPOLL`. Defined as `0x008`.
    pub const ERR = 0x008;

    /// Use `std.os.linux.EPOLL.HUP` from `std.os.linux.EPOLL`. Defined as `0x010`.
    pub const HUP = 0x010;

    /// Use `std.os.linux.EPOLL.RDHUP` from `std.os.linux.EPOLL`. Defined as `0x2000`.
    pub const RDHUP = 0x2000;

    /// Use `std.os.linux.EPOLL.EXCLUSIVE` from `std.os.linux.EPOLL`. Defined as `(@as(u32, 1) << 28)`.
    pub const EXCLUSIVE = (@as(u32, 1) << 28);

    /// Use `std.os.linux.EPOLL.WAKEUP` from `std.os.linux.EPOLL`. Defined as `(@as(u32, 1) << 29)`.
    pub const WAKEUP = (@as(u32, 1) << 29);

    /// Use `std.os.linux.EPOLL.ONESHOT` from `std.os.linux.EPOLL`. Defined as `(@as(u32, 1) << 30)`.
    pub const ONESHOT = (@as(u32, 1) << 30);

    /// Use `std.os.linux.EPOLL.ET` from `std.os.linux.EPOLL`. Defined as `(@as(u32, 1) << 31)`.
    pub const ET = (@as(u32, 1) << 31);
  };

  /// Use `std.os.linux.CLOCK` from `std.os.linux`. Defined as `clockid_t`.
  pub const CLOCK = clockid_t;

  /// The `std.os.linux.clockid_t` enum in `std.os.linux`.
  pub const clockid_t = enum {

    /// Use `.REALTIME` when a `std.os.linux.clockid_t` value is expected.
    REALTIME,

    /// Use `.MONOTONIC` when a `std.os.linux.clockid_t` value is expected.
    MONOTONIC,

    /// Use `.PROCESS_CPUTIME_ID` when a `std.os.linux.clockid_t` value is expected.
    PROCESS_CPUTIME_ID,

    /// Use `.THREAD_CPUTIME_ID` when a `std.os.linux.clockid_t` value is expected.
    THREAD_CPUTIME_ID,

    /// Use `.MONOTONIC_RAW` when a `std.os.linux.clockid_t` value is expected.
    MONOTONIC_RAW,

    /// Use `.REALTIME_COARSE` when a `std.os.linux.clockid_t` value is expected.
    REALTIME_COARSE,

    /// Use `.MONOTONIC_COARSE` when a `std.os.linux.clockid_t` value is expected.
    MONOTONIC_COARSE,

    /// Use `.BOOTTIME` when a `std.os.linux.clockid_t` value is expected.
    BOOTTIME,

    /// Use `.REALTIME_ALARM` when a `std.os.linux.clockid_t` value is expected.
    REALTIME_ALARM,

    /// Use `.BOOTTIME_ALARM` when a `std.os.linux.clockid_t` value is expected.
    BOOTTIME_ALARM,
  };

  /// Use `std.os.linux.TIMERFD_CLOCK` from `std.os.linux`. Defined as `timerfd_clockid_t`.
  pub const TIMERFD_CLOCK = timerfd_clockid_t;

  /// The `std.os.linux.timerfd_clockid_t` enum in `std.os.linux`.
  pub const timerfd_clockid_t = enum {

    /// Use `.REALTIME` when a `std.os.linux.timerfd_clockid_t` value is expected.
    REALTIME,

    /// Use `.MONOTONIC` when a `std.os.linux.timerfd_clockid_t` value is expected.
    MONOTONIC,

    /// Use `.BOOTTIME` when a `std.os.linux.timerfd_clockid_t` value is expected.
    BOOTTIME,

    /// Use `.REALTIME_ALARM` when a `std.os.linux.timerfd_clockid_t` value is expected.
    REALTIME_ALARM,

    /// Use `.BOOTTIME_ALARM` when a `std.os.linux.timerfd_clockid_t` value is expected.
    BOOTTIME_ALARM,
  };

  /// The `std.os.linux.TIMER` struct in `std.os.linux`.
  pub const TIMER = struct {

    /// Field of `std.os.linux.TIMER` with type `bool`.
    ABSTIME: bool,

    /// Field of `std.os.linux.TIMER` with type `u31`. Defaults to `0`.
    _: u31,
  };

  /// Use `std.os.linux.CSIGNAL` from `std.os.linux`. Defined as `0x000000ff`.
  pub const CSIGNAL = 0x000000ff;

  /// The `std.os.linux.CLONE` struct in `std.os.linux`.
  pub const CLONE = struct {

    /// Use `std.os.linux.CLONE.VM` from `std.os.linux.CLONE`. Defined as `0x00000100`.
    pub const VM = 0x00000100;

    /// Use `std.os.linux.CLONE.FS` from `std.os.linux.CLONE`. Defined as `0x00000200`.
    pub const FS = 0x00000200;

    /// Use `std.os.linux.CLONE.FILES` from `std.os.linux.CLONE`. Defined as `0x00000400`.
    pub const FILES = 0x00000400;

    /// Use `std.os.linux.CLONE.SIGHAND` from `std.os.linux.CLONE`. Defined as `0x00000800`.
    pub const SIGHAND = 0x00000800;

    /// Use `std.os.linux.CLONE.PIDFD` from `std.os.linux.CLONE`. Defined as `0x00001000`.
    pub const PIDFD = 0x00001000;

    /// Use `std.os.linux.CLONE.PTRACE` from `std.os.linux.CLONE`. Defined as `0x00002000`.
    pub const PTRACE = 0x00002000;

    /// Use `std.os.linux.CLONE.VFORK` from `std.os.linux.CLONE`. Defined as `0x00004000`.
    pub const VFORK = 0x00004000;

    /// Use `std.os.linux.CLONE.PARENT` from `std.os.linux.CLONE`. Defined as `0x00008000`.
    pub const PARENT = 0x00008000;

    /// Use `std.os.linux.CLONE.THREAD` from `std.os.linux.CLONE`. Defined as `0x00010000`.
    pub const THREAD = 0x00010000;

    /// Use `std.os.linux.CLONE.NEWNS` from `std.os.linux.CLONE`. Defined as `0x00020000`.
    pub const NEWNS = 0x00020000;

    /// Use `std.os.linux.CLONE.SYSVSEM` from `std.os.linux.CLONE`. Defined as `0x00040000`.
    pub const SYSVSEM = 0x00040000;

    /// Use `std.os.linux.CLONE.SETTLS` from `std.os.linux.CLONE`. Defined as `0x00080000`.
    pub const SETTLS = 0x00080000;

    /// Use `std.os.linux.CLONE.PARENT_SETTID` from `std.os.linux.CLONE`. Defined as `0x00100000`.
    pub const PARENT_SETTID = 0x00100000;

    /// Use `std.os.linux.CLONE.CHILD_CLEARTID` from `std.os.linux.CLONE`. Defined as `0x00200000`.
    pub const CHILD_CLEARTID = 0x00200000;

    /// Use `std.os.linux.CLONE.DETACHED` from `std.os.linux.CLONE`. Defined as `0x00400000`.
    pub const DETACHED = 0x00400000;

    /// Use `std.os.linux.CLONE.UNTRACED` from `std.os.linux.CLONE`. Defined as `0x00800000`.
    pub const UNTRACED = 0x00800000;

    /// Use `std.os.linux.CLONE.CHILD_SETTID` from `std.os.linux.CLONE`. Defined as `0x01000000`.
    pub const CHILD_SETTID = 0x01000000;

    /// Use `std.os.linux.CLONE.NEWCGROUP` from `std.os.linux.CLONE`. Defined as `0x02000000`.
    pub const NEWCGROUP = 0x02000000;

    /// Use `std.os.linux.CLONE.NEWUTS` from `std.os.linux.CLONE`. Defined as `0x04000000`.
    pub const NEWUTS = 0x04000000;

    /// Use `std.os.linux.CLONE.NEWIPC` from `std.os.linux.CLONE`. Defined as `0x08000000`.
    pub const NEWIPC = 0x08000000;

    /// Use `std.os.linux.CLONE.NEWUSER` from `std.os.linux.CLONE`. Defined as `0x10000000`.
    pub const NEWUSER = 0x10000000;

    /// Use `std.os.linux.CLONE.NEWPID` from `std.os.linux.CLONE`. Defined as `0x20000000`.
    pub const NEWPID = 0x20000000;

    /// Use `std.os.linux.CLONE.NEWNET` from `std.os.linux.CLONE`. Defined as `0x40000000`.
    pub const NEWNET = 0x40000000;

    /// Use `std.os.linux.CLONE.IO` from `std.os.linux.CLONE`. Defined as `0x80000000`.
    pub const IO = 0x80000000;

    /// Clear any signal handler and reset to SIG_DFL.
    pub const CLEAR_SIGHAND = 0x100000000;

    /// Clone into a specific cgroup given the right permissions.
    pub const INTO_CGROUP = 0x200000000;

    /// New time namespace
    pub const NEWTIME = 0x00000080;
  };

  /// The `std.os.linux.EFD` struct in `std.os.linux`.
  pub const EFD = struct {

    /// Use `std.os.linux.EFD.SEMAPHORE` from `std.os.linux.EFD`. Defined as `1`.
    pub const SEMAPHORE = 1;

    /// Use `std.os.linux.EFD.CLOEXEC` from `std.os.linux.EFD`. Defined as `1 << @bitOffsetOf(O, "CLOEXEC")`.
    pub const CLOEXEC = 1 << @bitOffsetOf(O, "CLOEXEC");

    /// Use `std.os.linux.EFD.NONBLOCK` from `std.os.linux.EFD`. Defined as `1 << @bitOffsetOf(O, "NONBLOCK")`.
    pub const NONBLOCK = 1 << @bitOffsetOf(O, "NONBLOCK");
  };

  /// The `std.os.linux.MS` struct in `std.os.linux`.
  pub const MS = struct {

    /// Use `std.os.linux.MS.RDONLY` from `std.os.linux.MS`. Defined as `1`.
    pub const RDONLY = 1;

    /// Use `std.os.linux.MS.NOSUID` from `std.os.linux.MS`. Defined as `2`.
    pub const NOSUID = 2;

    /// Use `std.os.linux.MS.NODEV` from `std.os.linux.MS`. Defined as `4`.
    pub const NODEV = 4;

    /// Use `std.os.linux.MS.NOEXEC` from `std.os.linux.MS`. Defined as `8`.
    pub const NOEXEC = 8;

    /// Use `std.os.linux.MS.SYNCHRONOUS` from `std.os.linux.MS`. Defined as `16`.
    pub const SYNCHRONOUS = 16;

    /// Use `std.os.linux.MS.REMOUNT` from `std.os.linux.MS`. Defined as `32`.
    pub const REMOUNT = 32;

    /// Use `std.os.linux.MS.MANDLOCK` from `std.os.linux.MS`. Defined as `64`.
    pub const MANDLOCK = 64;

    /// Use `std.os.linux.MS.DIRSYNC` from `std.os.linux.MS`. Defined as `128`.
    pub const DIRSYNC = 128;

    /// Use `std.os.linux.MS.NOATIME` from `std.os.linux.MS`. Defined as `1024`.
    pub const NOATIME = 1024;

    /// Use `std.os.linux.MS.NODIRATIME` from `std.os.linux.MS`. Defined as `2048`.
    pub const NODIRATIME = 2048;

    /// Use `std.os.linux.MS.BIND` from `std.os.linux.MS`. Defined as `4096`.
    pub const BIND = 4096;

    /// Use `std.os.linux.MS.MOVE` from `std.os.linux.MS`. Defined as `8192`.
    pub const MOVE = 8192;

    /// Use `std.os.linux.MS.REC` from `std.os.linux.MS`. Defined as `16384`.
    pub const REC = 16384;

    /// Use `std.os.linux.MS.SILENT` from `std.os.linux.MS`. Defined as `32768`.
    pub const SILENT = 32768;

    /// Use `std.os.linux.MS.POSIXACL` from `std.os.linux.MS`. Defined as `(1 << 16)`.
    pub const POSIXACL = (1 << 16);

    /// Use `std.os.linux.MS.UNBINDABLE` from `std.os.linux.MS`. Defined as `(1 << 17)`.
    pub const UNBINDABLE = (1 << 17);

    /// Use `std.os.linux.MS.PRIVATE` from `std.os.linux.MS`. Defined as `(1 << 18)`.
    pub const PRIVATE = (1 << 18);

    /// Use `std.os.linux.MS.SLAVE` from `std.os.linux.MS`. Defined as `(1 << 19)`.
    pub const SLAVE = (1 << 19);

    /// Use `std.os.linux.MS.SHARED` from `std.os.linux.MS`. Defined as `(1 << 20)`.
    pub const SHARED = (1 << 20);

    /// Use `std.os.linux.MS.RELATIME` from `std.os.linux.MS`. Defined as `(1 << 21)`.
    pub const RELATIME = (1 << 21);

    /// Use `std.os.linux.MS.KERNMOUNT` from `std.os.linux.MS`. Defined as `(1 << 22)`.
    pub const KERNMOUNT = (1 << 22);

    /// Use `std.os.linux.MS.I_VERSION` from `std.os.linux.MS`. Defined as `(1 << 23)`.
    pub const I_VERSION = (1 << 23);

    /// Use `std.os.linux.MS.STRICTATIME` from `std.os.linux.MS`. Defined as `(1 << 24)`.
    pub const STRICTATIME = (1 << 24);

    /// Use `std.os.linux.MS.LAZYTIME` from `std.os.linux.MS`. Defined as `(1 << 25)`.
    pub const LAZYTIME = (1 << 25);

    /// Use `std.os.linux.MS.NOREMOTELOCK` from `std.os.linux.MS`. Defined as `(1 << 27)`.
    pub const NOREMOTELOCK = (1 << 27);

    /// Use `std.os.linux.MS.NOSEC` from `std.os.linux.MS`. Defined as `(1 << 28)`.
    pub const NOSEC = (1 << 28);

    /// Use `std.os.linux.MS.BORN` from `std.os.linux.MS`. Defined as `(1 << 29)`.
    pub const BORN = (1 << 29);

    /// Use `std.os.linux.MS.ACTIVE` from `std.os.linux.MS`. Defined as `(1 << 30)`.
    pub const ACTIVE = (1 << 30);

    /// Use `std.os.linux.MS.NOUSER` from `std.os.linux.MS`. Defined as `(1 << 31)`.
    pub const NOUSER = (1 << 31);

    /// Use `std.os.linux.MS.RMT_MASK` from `std.os.linux.MS`. Defined as `(RDONLY | SYNCHRONOUS | MANDLOCK | I_VERSION | LAZYTIME)`.
    pub const RMT_MASK = (RDONLY | SYNCHRONOUS | MANDLOCK | I_VERSION | LAZYTIME);

    /// Use `std.os.linux.MS.MGC_VAL` from `std.os.linux.MS`. Defined as `0xc0ed0000`.
    pub const MGC_VAL = 0xc0ed0000;

    /// Use `std.os.linux.MS.MGC_MSK` from `std.os.linux.MS`. Defined as `0xffff0000`.
    pub const MGC_MSK = 0xffff0000;
  };

  /// The `std.os.linux.MNT` struct in `std.os.linux`.
  pub const MNT = struct {

    /// Use `std.os.linux.MNT.FORCE` from `std.os.linux.MNT`. Defined as `1`.
    pub const FORCE = 1;

    /// Use `std.os.linux.MNT.DETACH` from `std.os.linux.MNT`. Defined as `2`.
    pub const DETACH = 2;

    /// Use `std.os.linux.MNT.EXPIRE` from `std.os.linux.MNT`. Defined as `4`.
    pub const EXPIRE = 4;
  };

  /// Use `std.os.linux.UMOUNT_NOFOLLOW` from `std.os.linux`. Defined as `8`.
  pub const UMOUNT_NOFOLLOW = 8;

  /// The `std.os.linux.IN` struct in `std.os.linux`.
  pub const IN = struct {

    /// Use `std.os.linux.IN.CLOEXEC` from `std.os.linux.IN`. Defined as `1 << @bitOffsetOf(O, "CLOEXEC")`.
    pub const CLOEXEC = 1 << @bitOffsetOf(O, "CLOEXEC");

    /// Use `std.os.linux.IN.NONBLOCK` from `std.os.linux.IN`. Defined as `1 << @bitOffsetOf(O, "NONBLOCK")`.
    pub const NONBLOCK = 1 << @bitOffsetOf(O, "NONBLOCK");

    /// Use `std.os.linux.IN.ACCESS` from `std.os.linux.IN`. Defined as `0x00000001`.
    pub const ACCESS = 0x00000001;

    /// Use `std.os.linux.IN.MODIFY` from `std.os.linux.IN`. Defined as `0x00000002`.
    pub const MODIFY = 0x00000002;

    /// Use `std.os.linux.IN.ATTRIB` from `std.os.linux.IN`. Defined as `0x00000004`.
    pub const ATTRIB = 0x00000004;

    /// Use `std.os.linux.IN.CLOSE_WRITE` from `std.os.linux.IN`. Defined as `0x00000008`.
    pub const CLOSE_WRITE = 0x00000008;

    /// Use `std.os.linux.IN.CLOSE_NOWRITE` from `std.os.linux.IN`. Defined as `0x00000010`.
    pub const CLOSE_NOWRITE = 0x00000010;

    /// Use `std.os.linux.IN.CLOSE` from `std.os.linux.IN`. Defined as `CLOSE_WRITE | CLOSE_NOWRITE`.
    pub const CLOSE = CLOSE_WRITE | CLOSE_NOWRITE;

    /// Use `std.os.linux.IN.OPEN` from `std.os.linux.IN`. Defined as `0x00000020`.
    pub const OPEN = 0x00000020;

    /// Use `std.os.linux.IN.MOVED_FROM` from `std.os.linux.IN`. Defined as `0x00000040`.
    pub const MOVED_FROM = 0x00000040;

    /// Use `std.os.linux.IN.MOVED_TO` from `std.os.linux.IN`. Defined as `0x00000080`.
    pub const MOVED_TO = 0x00000080;

    /// Use `std.os.linux.IN.MOVE` from `std.os.linux.IN`. Defined as `MOVED_FROM | MOVED_TO`.
    pub const MOVE = MOVED_FROM | MOVED_TO;

    /// Use `std.os.linux.IN.CREATE` from `std.os.linux.IN`. Defined as `0x00000100`.
    pub const CREATE = 0x00000100;

    /// Use `std.os.linux.IN.DELETE` from `std.os.linux.IN`. Defined as `0x00000200`.
    pub const DELETE = 0x00000200;

    /// Use `std.os.linux.IN.DELETE_SELF` from `std.os.linux.IN`. Defined as `0x00000400`.
    pub const DELETE_SELF = 0x00000400;

    /// Use `std.os.linux.IN.MOVE_SELF` from `std.os.linux.IN`. Defined as `0x00000800`.
    pub const MOVE_SELF = 0x00000800;

    /// Use `std.os.linux.IN.ALL_EVENTS` from `std.os.linux.IN`. Defined as `0x00000fff`.
    pub const ALL_EVENTS = 0x00000fff;

    /// Use `std.os.linux.IN.UNMOUNT` from `std.os.linux.IN`. Defined as `0x00002000`.
    pub const UNMOUNT = 0x00002000;

    /// Use `std.os.linux.IN.Q_OVERFLOW` from `std.os.linux.IN`. Defined as `0x00004000`.
    pub const Q_OVERFLOW = 0x00004000;

    /// Use `std.os.linux.IN.IGNORED` from `std.os.linux.IN`. Defined as `0x00008000`.
    pub const IGNORED = 0x00008000;

    /// Use `std.os.linux.IN.ONLYDIR` from `std.os.linux.IN`. Defined as `0x01000000`.
    pub const ONLYDIR = 0x01000000;

    /// Use `std.os.linux.IN.DONT_FOLLOW` from `std.os.linux.IN`. Defined as `0x02000000`.
    pub const DONT_FOLLOW = 0x02000000;

    /// Use `std.os.linux.IN.EXCL_UNLINK` from `std.os.linux.IN`. Defined as `0x04000000`.
    pub const EXCL_UNLINK = 0x04000000;

    /// Use `std.os.linux.IN.MASK_CREATE` from `std.os.linux.IN`. Defined as `0x10000000`.
    pub const MASK_CREATE = 0x10000000;

    /// Use `std.os.linux.IN.MASK_ADD` from `std.os.linux.IN`. Defined as `0x20000000`.
    pub const MASK_ADD = 0x20000000;

    /// Use `std.os.linux.IN.ISDIR` from `std.os.linux.IN`. Defined as `0x40000000`.
    pub const ISDIR = 0x40000000;

    /// Use `std.os.linux.IN.ONESHOT` from `std.os.linux.IN`. Defined as `0x80000000`.
    pub const ONESHOT = 0x80000000;
  };

  /// The `std.os.linux.fanotify` struct in `std.os.linux`.
  pub const fanotify = struct {

    /// The `std.os.linux.fanotify.InitFlags` struct in `std.os.linux.fanotify`.
    pub const InitFlags = struct {

      /// Field of `std.os.linux.fanotify.InitFlags` with type `bool`. Defaults to `false`.
      CLOEXEC: bool,

      /// Field of `std.os.linux.fanotify.InitFlags` with type `bool`. Defaults to `false`.
      NONBLOCK: bool,

      /// Field of `std.os.linux.fanotify.InitFlags` with type `bool`. Defaults to `false`.
      UNLIMITED_QUEUE: bool,

      /// Field of `std.os.linux.fanotify.InitFlags` with type `bool`. Defaults to `false`.
      UNLIMITED_MARKS: bool,

      /// Field of `std.os.linux.fanotify.InitFlags` with type `bool`. Defaults to `false`.
      ENABLE_AUDIT: bool,

      /// Field of `std.os.linux.fanotify.InitFlags` with type `bool`. Defaults to `false`.
      REPORT_PIDFD: bool,

      /// Field of `std.os.linux.fanotify.InitFlags` with type `bool`. Defaults to `false`.
      REPORT_TID: bool,

      /// Field of `std.os.linux.fanotify.InitFlags` with type `bool`. Defaults to `false`.
      REPORT_FID: bool,

      /// Field of `std.os.linux.fanotify.InitFlags` with type `bool`. Defaults to `false`.
      REPORT_DIR_FID: bool,

      /// Field of `std.os.linux.fanotify.InitFlags` with type `bool`. Defaults to `false`.
      REPORT_NAME: bool,

      /// Field of `std.os.linux.fanotify.InitFlags` with type `bool`. Defaults to `false`.
      REPORT_TARGET_FID: bool,

      /// Field of `std.os.linux.fanotify.InitFlags` with type `u19`. Defaults to `0`.
      _: u19,
    };

    /// The `std.os.linux.fanotify.MarkFlags` struct in `std.os.linux.fanotify`.
    pub const MarkFlags = struct {

      /// Field of `std.os.linux.fanotify.MarkFlags` with type `bool`. Defaults to `false`.
      ADD: bool,

      /// Field of `std.os.linux.fanotify.MarkFlags` with type `bool`. Defaults to `false`.
      REMOVE: bool,

      /// Field of `std.os.linux.fanotify.MarkFlags` with type `bool`. Defaults to `false`.
      DONT_FOLLOW: bool,

      /// Field of `std.os.linux.fanotify.MarkFlags` with type `bool`. Defaults to `false`.
      ONLYDIR: bool,

      /// Field of `std.os.linux.fanotify.MarkFlags` with type `bool`. Defaults to `false`.
      MOUNT: bool,

      /// Mutually exclusive with `IGNORE`
      IGNORED_MASK: bool,

      /// Field of `std.os.linux.fanotify.MarkFlags` with type `bool`. Defaults to `false`.
      IGNORED_SURV_MODIFY: bool,

      /// Field of `std.os.linux.fanotify.MarkFlags` with type `bool`. Defaults to `false`.
      FLUSH: bool,

      /// Field of `std.os.linux.fanotify.MarkFlags` with type `bool`. Defaults to `false`.
      FILESYSTEM: bool,

      /// Field of `std.os.linux.fanotify.MarkFlags` with type `bool`. Defaults to `false`.
      EVICTABLE: bool,

      /// Mutually exclusive with `IGNORED_MASK`
      IGNORE: bool,

      /// Field of `std.os.linux.fanotify.MarkFlags` with type `u21`. Defaults to `0`.
      _: u21,
    };

    /// The `std.os.linux.fanotify.MarkMask` struct in `std.os.linux.fanotify`.
    pub const MarkMask = struct {

      /// File was accessed
      ACCESS: bool,

      /// File was modified
      MODIFY: bool,

      /// Metadata changed
      ATTRIB: bool,

      /// Writtable file closed
      CLOSE_WRITE: bool,

      /// Unwrittable file closed
      CLOSE_NOWRITE: bool,

      /// File was opened
      OPEN: bool,

      /// File was moved from X
      MOVED_FROM: bool,

      /// File was moved to Y
      MOVED_TO: bool,

      /// Subfile was created
      CREATE: bool,

      /// Subfile was deleted
      DELETE: bool,

      /// Self was deleted
      DELETE_SELF: bool,

      /// Self was moved
      MOVE_SELF: bool,

      /// File was opened for exec
      OPEN_EXEC: bool,

      /// Field of `std.os.linux.fanotify.MarkMask` with type `u1`. Defaults to `0`.
      reserved13: u1,

      /// Event queued overflowed
      Q_OVERFLOW: bool,

      /// Filesystem error
      FS_ERROR: bool,

      /// File open in perm check
      OPEN_PERM: bool,

      /// File accessed in perm check
      ACCESS_PERM: bool,

      /// File open/exec in perm check
      OPEN_EXEC_PERM: bool,

      /// Field of `std.os.linux.fanotify.MarkMask` with type `u8`. Defaults to `0`.
      reserved19: u8,

      /// Interested in child events
      EVENT_ON_CHILD: bool,

      /// File was renamed
      RENAME: bool,

      /// Field of `std.os.linux.fanotify.MarkMask` with type `u1`. Defaults to `0`.
      reserved30: u1,

      /// Event occurred against dir
      ONDIR: bool,

      /// Field of `std.os.linux.fanotify.MarkMask` with type `u33`. Defaults to `0`.
      reserved31: u33,
    };

    /// The `std.os.linux.fanotify.event_metadata` struct in `std.os.linux.fanotify`.
    pub const event_metadata = struct {

      /// Field of `std.os.linux.fanotify.event_metadata` with type `u32`.
      event_len: u32,

      /// Field of `std.os.linux.fanotify.event_metadata` with type `u8`.
      vers: u8,

      /// Field of `std.os.linux.fanotify.event_metadata` with type `u8`.
      reserved: u8,

      /// Field of `std.os.linux.fanotify.event_metadata` with type `u16`.
      metadata_len: u16,

      /// Field of `std.os.linux.fanotify.event_metadata` with type `MarkMask align(8)`.
      mask: MarkMask align(8),

      /// Field of `std.os.linux.fanotify.event_metadata` with type `i32`.
      fd: i32,

      /// Field of `std.os.linux.fanotify.event_metadata` with type `i32`.
      pid: i32,

      /// Use `std.os.linux.fanotify.event_metadata.VERSION` from `std.os.linux.fanotify.event_metadata`. Defined as `3`.
      pub const VERSION = 3;
    };

    /// The `std.os.linux.fanotify.response` struct in `std.os.linux.fanotify`.
    pub const response = struct {

      /// Field of `std.os.linux.fanotify.response` with type `i32`.
      fd: i32,

      /// Field of `std.os.linux.fanotify.response` with type `u32`.
      response: u32,
    };

    /// Unique file identifier info record.
    ///
    /// This structure is used for records of types `EVENT_INFO_TYPE.FID`.
    /// `EVENT_INFO_TYPE.DFID` and `EVENT_INFO_TYPE.DFID_NAME`.
    ///
    /// For `EVENT_INFO_TYPE.DFID_NAME` there is additionally a null terminated
    /// name immediately after the file handle.
    pub const event_info_fid = struct {

      /// Field of `std.os.linux.fanotify.event_info_fid` with type `event_info_header`.
      hdr: event_info_header,

      /// Field of `std.os.linux.fanotify.event_info_fid` with type `kernel_fsid_t`.
      fsid: kernel_fsid_t,

      /// Following is an opaque struct file_handle that can be passed as
      /// an argument to open_by_handle_at(2).
      handle: [0]u8,
    };

    /// Variable length info record following event metadata.
    pub const event_info_header = struct {

      /// Field of `std.os.linux.fanotify.event_info_header` with type `EVENT_INFO_TYPE`.
      info_type: EVENT_INFO_TYPE,

      /// Field of `std.os.linux.fanotify.event_info_header` with type `u8`.
      pad: u8,

      /// Field of `std.os.linux.fanotify.event_info_header` with type `u16`.
      len: u16,
    };

    /// The `std.os.linux.fanotify.EVENT_INFO_TYPE` enum in `std.os.linux.fanotify`.
    pub const EVENT_INFO_TYPE = enum {

      /// Use `.FID` when a `std.os.linux.fanotify.EVENT_INFO_TYPE` value is expected.
      FID,

      /// Use `.DFID_NAME` when a `std.os.linux.fanotify.EVENT_INFO_TYPE` value is expected.
      DFID_NAME,

      /// Use `.DFID` when a `std.os.linux.fanotify.EVENT_INFO_TYPE` value is expected.
      DFID,

      /// Use `.PIDFD` when a `std.os.linux.fanotify.EVENT_INFO_TYPE` value is expected.
      PIDFD,

      /// Use `.ERROR` when a `std.os.linux.fanotify.EVENT_INFO_TYPE` value is expected.
      ERROR,

      /// Use `.OLD_DFID_NAME` when a `std.os.linux.fanotify.EVENT_INFO_TYPE` value is expected.
      OLD_DFID_NAME,

      /// Use `.OLD_DFID` when a `std.os.linux.fanotify.EVENT_INFO_TYPE` value is expected.
      OLD_DFID,

      /// Use `.NEW_DFID_NAME` when a `std.os.linux.fanotify.EVENT_INFO_TYPE` value is expected.
      NEW_DFID_NAME,

      /// Use `.NEW_DFID` when a `std.os.linux.fanotify.EVENT_INFO_TYPE` value is expected.
      NEW_DFID,
    };
  };

  /// The `std.os.linux.file_handle` struct in `std.os.linux`.
  pub const file_handle = struct {

    /// Field of `std.os.linux.file_handle` with type `u32`.
    handle_bytes: u32,

    /// Field of `std.os.linux.file_handle` with type `i32`.
    handle_type: i32,

    /// Field of `std.os.linux.file_handle` with type `[0]u8`.
    f_handle: [0]u8,
  };

  /// Use `std.os.linux.kernel_fsid_t` from `std.os.linux`. Defined as `fsid_t`.
  pub const kernel_fsid_t = fsid_t;

  /// Use `std.os.linux.fsid_t` from `std.os.linux`. Defined as `[2]i32`.
  pub const fsid_t = [2]i32;

  /// The `std.os.linux.S` struct in `std.os.linux`.
  pub const S = struct {

    /// Use `std.os.linux.S.IFMT` from `std.os.linux.S`. Defined as `0o170000`.
    pub const IFMT = 0o170000;

    /// Use `std.os.linux.S.IFDIR` from `std.os.linux.S`. Defined as `0o040000`.
    pub const IFDIR = 0o040000;

    /// Use `std.os.linux.S.IFCHR` from `std.os.linux.S`. Defined as `0o020000`.
    pub const IFCHR = 0o020000;

    /// Use `std.os.linux.S.IFBLK` from `std.os.linux.S`. Defined as `0o060000`.
    pub const IFBLK = 0o060000;

    /// Use `std.os.linux.S.IFREG` from `std.os.linux.S`. Defined as `0o100000`.
    pub const IFREG = 0o100000;

    /// Use `std.os.linux.S.IFIFO` from `std.os.linux.S`. Defined as `0o010000`.
    pub const IFIFO = 0o010000;

    /// Use `std.os.linux.S.IFLNK` from `std.os.linux.S`. Defined as `0o120000`.
    pub const IFLNK = 0o120000;

    /// Use `std.os.linux.S.IFSOCK` from `std.os.linux.S`. Defined as `0o140000`.
    pub const IFSOCK = 0o140000;

    /// Use `std.os.linux.S.ISUID` from `std.os.linux.S`. Defined as `0o4000`.
    pub const ISUID = 0o4000;

    /// Use `std.os.linux.S.ISGID` from `std.os.linux.S`. Defined as `0o2000`.
    pub const ISGID = 0o2000;

    /// Use `std.os.linux.S.ISVTX` from `std.os.linux.S`. Defined as `0o1000`.
    pub const ISVTX = 0o1000;

    /// Use `std.os.linux.S.IRUSR` from `std.os.linux.S`. Defined as `0o400`.
    pub const IRUSR = 0o400;

    /// Use `std.os.linux.S.IWUSR` from `std.os.linux.S`. Defined as `0o200`.
    pub const IWUSR = 0o200;

    /// Use `std.os.linux.S.IXUSR` from `std.os.linux.S`. Defined as `0o100`.
    pub const IXUSR = 0o100;

    /// Use `std.os.linux.S.IRWXU` from `std.os.linux.S`. Defined as `0o700`.
    pub const IRWXU = 0o700;

    /// Use `std.os.linux.S.IRGRP` from `std.os.linux.S`. Defined as `0o040`.
    pub const IRGRP = 0o040;

    /// Use `std.os.linux.S.IWGRP` from `std.os.linux.S`. Defined as `0o020`.
    pub const IWGRP = 0o020;

    /// Use `std.os.linux.S.IXGRP` from `std.os.linux.S`. Defined as `0o010`.
    pub const IXGRP = 0o010;

    /// Use `std.os.linux.S.IRWXG` from `std.os.linux.S`. Defined as `0o070`.
    pub const IRWXG = 0o070;

    /// Use `std.os.linux.S.IROTH` from `std.os.linux.S`. Defined as `0o004`.
    pub const IROTH = 0o004;

    /// Use `std.os.linux.S.IWOTH` from `std.os.linux.S`. Defined as `0o002`.
    pub const IWOTH = 0o002;

    /// Use `std.os.linux.S.IXOTH` from `std.os.linux.S`. Defined as `0o001`.
    pub const IXOTH = 0o001;

    /// Use `std.os.linux.S.IRWXO` from `std.os.linux.S`. Defined as `0o007`.
    pub const IRWXO = 0o007;

    /// Call `std.os.linux.S.ISREG(m: mode_t)`. The result type is `bool`.
    pub fn ISREG(m: mode_t) bool { unreachable; }

    /// Call `std.os.linux.S.ISDIR(m: mode_t)`. The result type is `bool`.
    pub fn ISDIR(m: mode_t) bool { unreachable; }

    /// Call `std.os.linux.S.ISCHR(m: mode_t)`. The result type is `bool`.
    pub fn ISCHR(m: mode_t) bool { unreachable; }

    /// Call `std.os.linux.S.ISBLK(m: mode_t)`. The result type is `bool`.
    pub fn ISBLK(m: mode_t) bool { unreachable; }

    /// Call `std.os.linux.S.ISFIFO(m: mode_t)`. The result type is `bool`.
    pub fn ISFIFO(m: mode_t) bool { unreachable; }

    /// Call `std.os.linux.S.ISLNK(m: mode_t)`. The result type is `bool`.
    pub fn ISLNK(m: mode_t) bool { unreachable; }

    /// Call `std.os.linux.S.ISSOCK(m: mode_t)`. The result type is `bool`.
    pub fn ISSOCK(m: mode_t) bool { unreachable; }
  };

  /// Use `std.os.linux.TFD` from `std.os.linux`. See `linux.zig` for the target-specific definition.
  pub const TFD = undefined;

  /// Kernel sigaction struct, as expected by the `rt_sigaction` syscall.  Includes `restorer` on
  /// targets where userspace is responsible for hooking up `rt_sigreturn`.
  pub const k_sigaction = undefined;

  /// Kernel Sigaction wrapper for the actual ABI `k_sigaction`.  The Zig
  /// linux.zig wrapper library still does some pre-processing on
  /// sigaction() calls (to add the `restorer` field).
  ///
  /// Renamed from `sigaction` to `Sigaction` to avoid conflict with the syscall.
  pub const Sigaction = struct {

    /// Use `std.os.linux.Sigaction.handler_fn` from `std.os.linux.Sigaction`. Defined as `*align(1) const fn (SIG) callconv(.c) void`.
    pub const handler_fn = *align(1) const fn (SIG) callconv(.c) void;

    /// Use `std.os.linux.Sigaction.sigaction_fn` from `std.os.linux.Sigaction`. Defined as `*const fn (SIG, *const siginfo_t, ?*anyopaque) callconv(.c) void`.
    pub const sigaction_fn = *const fn (SIG, *const siginfo_t, ?*anyopaque) callconv(.c) void;

    /// Field of `std.os.linux.Sigaction` with type `sigset_t`.
    mask: sigset_t,
  };

  /// The `std.os.linux.SFD` struct in `std.os.linux`.
  pub const SFD = struct {

    /// Use `std.os.linux.SFD.CLOEXEC` from `std.os.linux.SFD`. Defined as `1 << @bitOffsetOf(O, "CLOEXEC")`.
    pub const CLOEXEC = 1 << @bitOffsetOf(O, "CLOEXEC");

    /// Use `std.os.linux.SFD.NONBLOCK` from `std.os.linux.SFD`. Defined as `1 << @bitOffsetOf(O, "NONBLOCK")`.
    pub const NONBLOCK = 1 << @bitOffsetOf(O, "NONBLOCK");
  };

  /// The `std.os.linux.signalfd_siginfo` struct in `std.os.linux`.
  pub const signalfd_siginfo = struct {

    /// Field of `std.os.linux.signalfd_siginfo` with type `u32`.
    signo: u32,

    /// Field of `std.os.linux.signalfd_siginfo` with type `i32`.
    errno: i32,

    /// Field of `std.os.linux.signalfd_siginfo` with type `i32`.
    code: i32,

    /// Field of `std.os.linux.signalfd_siginfo` with type `u32`.
    pid: u32,

    /// Field of `std.os.linux.signalfd_siginfo` with type `uid_t`.
    uid: uid_t,

    /// Field of `std.os.linux.signalfd_siginfo` with type `i32`.
    fd: i32,

    /// Field of `std.os.linux.signalfd_siginfo` with type `u32`.
    tid: u32,

    /// Field of `std.os.linux.signalfd_siginfo` with type `u32`.
    band: u32,

    /// Field of `std.os.linux.signalfd_siginfo` with type `u32`.
    overrun: u32,

    /// Field of `std.os.linux.signalfd_siginfo` with type `u32`.
    trapno: u32,

    /// Field of `std.os.linux.signalfd_siginfo` with type `i32`.
    status: i32,

    /// Field of `std.os.linux.signalfd_siginfo` with type `i32`.
    int: i32,

    /// Field of `std.os.linux.signalfd_siginfo` with type `u64`.
    ptr: u64,

    /// Field of `std.os.linux.signalfd_siginfo` with type `u64`.
    utime: u64,

    /// Field of `std.os.linux.signalfd_siginfo` with type `u64`.
    stime: u64,

    /// Field of `std.os.linux.signalfd_siginfo` with type `u64`.
    addr: u64,

    /// Field of `std.os.linux.signalfd_siginfo` with type `u16`.
    addr_lsb: u16,

    /// Field of `std.os.linux.signalfd_siginfo` with type `u16`.
    __pad2: u16,

    /// Field of `std.os.linux.signalfd_siginfo` with type `i32`.
    syscall: i32,

    /// Field of `std.os.linux.signalfd_siginfo` with type `u64`.
    call_addr: u64,

    /// Field of `std.os.linux.signalfd_siginfo` with type `u32`.
    native_arch: u32,

    /// Field of `std.os.linux.signalfd_siginfo` with type `[28]u8`.
    __pad: [28]u8,
  };

  /// Use `std.os.linux.in_port_t` from `std.os.linux`. Defined as `u16`.
  pub const in_port_t = u16;

  /// Use `std.os.linux.sa_family_t` from `std.os.linux`. Defined as `u16`.
  pub const sa_family_t = u16;

  /// Use `std.os.linux.socklen_t` from `std.os.linux`. Defined as `u32`.
  pub const socklen_t = u32;

  /// The `std.os.linux.sockaddr` struct in `std.os.linux`.
  pub const sockaddr = struct {

    /// Field of `std.os.linux.sockaddr` with type `sa_family_t`.
    family: sa_family_t,

    /// Field of `std.os.linux.sockaddr` with type `[14]u8`.
    data: [14]u8,

    /// Use `std.os.linux.sockaddr.SS_MAXSIZE` from `std.os.linux.sockaddr`. Defined as `128`.
    pub const SS_MAXSIZE = 128;

    /// The `std.os.linux.sockaddr.storage` struct in `std.os.linux.sockaddr`.
    pub const storage = struct {

      /// Field of `std.os.linux.sockaddr.storage` with type `sa_family_t align(8)`.
      family: sa_family_t align(8),

      /// Field of `std.os.linux.sockaddr.storage` with type `[SS_MAXSIZE - @sizeOf(sa_family_t)]u8`. Defaults to `undefined`.
      padding: [SS_MAXSIZE - @sizeOf(sa_family_t)]u8,
    };

    /// IPv4 socket address
    pub const in = struct {

      /// Field of `std.os.linux.sockaddr.in` with type `sa_family_t`. Defaults to `AF.INET`.
      family: sa_family_t,

      /// Field of `std.os.linux.sockaddr.in` with type `in_port_t`.
      port: in_port_t,

      /// Field of `std.os.linux.sockaddr.in` with type `u32`.
      addr: u32,

      /// Field of `std.os.linux.sockaddr.in` with type `[8]u8`. Defaults to `[8]u8{ 0, 0, 0, 0, 0, 0, 0, 0 }`.
      zero: [8]u8,
    };

    /// IPv6 socket address
    pub const in6 = struct {

      /// Field of `std.os.linux.sockaddr.in6` with type `sa_family_t`. Defaults to `AF.INET6`.
      family: sa_family_t,

      /// Field of `std.os.linux.sockaddr.in6` with type `in_port_t`.
      port: in_port_t,

      /// Field of `std.os.linux.sockaddr.in6` with type `u32`.
      flowinfo: u32,

      /// Field of `std.os.linux.sockaddr.in6` with type `[16]u8`.
      addr: [16]u8,

      /// Field of `std.os.linux.sockaddr.in6` with type `u32`.
      scope_id: u32,
    };

    /// UNIX domain socket address
    pub const un = struct {

      /// Field of `std.os.linux.sockaddr.un` with type `sa_family_t`. Defaults to `AF.UNIX`.
      family: sa_family_t,

      /// Field of `std.os.linux.sockaddr.un` with type `[108]u8`.
      path: [108]u8,
    };

    /// Packet socket address
    pub const ll = struct {

      /// Field of `std.os.linux.sockaddr.ll` with type `sa_family_t`. Defaults to `AF.PACKET`.
      family: sa_family_t,

      /// Field of `std.os.linux.sockaddr.ll` with type `u16`.
      protocol: u16,

      /// Field of `std.os.linux.sockaddr.ll` with type `i32`.
      ifindex: i32,

      /// Field of `std.os.linux.sockaddr.ll` with type `u16`.
      hatype: u16,

      /// Field of `std.os.linux.sockaddr.ll` with type `u8`.
      pkttype: u8,

      /// Field of `std.os.linux.sockaddr.ll` with type `u8`.
      halen: u8,

      /// Field of `std.os.linux.sockaddr.ll` with type `[8]u8`.
      addr: [8]u8,
    };

    /// Netlink socket address
    pub const nl = struct {

      /// Field of `std.os.linux.sockaddr.nl` with type `sa_family_t`. Defaults to `AF.NETLINK`.
      family: sa_family_t,

      /// Field of `std.os.linux.sockaddr.nl` with type `c_ushort`. Defaults to `0`.
      __pad1: c_ushort,

      /// port ID
      pid: u32,

      /// multicast groups mask
      groups: u32,
    };

    /// The `std.os.linux.sockaddr.xdp` struct in `std.os.linux.sockaddr`.
    pub const xdp = struct {

      /// Field of `std.os.linux.sockaddr.xdp` with type `u16`. Defaults to `AF.XDP`.
      family: u16,

      /// Field of `std.os.linux.sockaddr.xdp` with type `u16`.
      flags: u16,

      /// Field of `std.os.linux.sockaddr.xdp` with type `u32`.
      ifindex: u32,

      /// Field of `std.os.linux.sockaddr.xdp` with type `u32`.
      queue_id: u32,

      /// Field of `std.os.linux.sockaddr.xdp` with type `u32`.
      shared_umem_fd: u32,
    };

    /// Address structure for vSockets
    pub const vm = struct {

      /// Field of `std.os.linux.sockaddr.vm` with type `sa_family_t`. Defaults to `AF.VSOCK`.
      family: sa_family_t,

      /// Field of `std.os.linux.sockaddr.vm` with type `u16`. Defaults to `0`.
      reserved1: u16,

      /// Field of `std.os.linux.sockaddr.vm` with type `u32`.
      port: u32,

      /// Field of `std.os.linux.sockaddr.vm` with type `u32`.
      cid: u32,

      /// Field of `std.os.linux.sockaddr.vm` with type `u8`.
      flags: u8,

      /// The total size of this structure should be exactly the same as that of struct sockaddr.
      zero: [3]u8,
    };
  };

  /// The `std.os.linux.mmsghdr` struct in `std.os.linux`.
  pub const mmsghdr = struct {

    /// Field of `std.os.linux.mmsghdr` with type `msghdr`.
    hdr: msghdr,

    /// Field of `std.os.linux.mmsghdr` with type `u32`.
    len: u32,
  };

  /// The `std.os.linux.epoll_data` union in `std.os.linux`.
  pub const epoll_data = union {

    /// Use `.ptr` when a `std.os.linux.epoll_data` value is expected.
    ptr,

    /// Use `.fd` when a `std.os.linux.epoll_data` value is expected.
    fd,

    /// Use `.u32` when a `std.os.linux.epoll_data` value is expected.
    u32,

    /// Use `.u64` when a `std.os.linux.epoll_data` value is expected.
    u64,
  };

  /// The `std.os.linux.epoll_event` struct in `std.os.linux`.
  pub const epoll_event = struct {

    /// Field of `std.os.linux.epoll_event` with type `u32`.
    events: u32,
  };

  /// Use `std.os.linux.VFS_CAP_REVISION_MASK` from `std.os.linux`. Defined as `0xFF000000`.
  pub const VFS_CAP_REVISION_MASK = 0xFF000000;

  /// Use `std.os.linux.VFS_CAP_REVISION_SHIFT` from `std.os.linux`. Defined as `24`.
  pub const VFS_CAP_REVISION_SHIFT = 24;

  /// Use `std.os.linux.VFS_CAP_FLAGS_MASK` from `std.os.linux`. Defined as `~@as(u32, VFS_CAP_REVISION_MASK)`.
  pub const VFS_CAP_FLAGS_MASK = ~@as(u32, VFS_CAP_REVISION_MASK);

  /// Use `std.os.linux.VFS_CAP_FLAGS_EFFECTIVE` from `std.os.linux`. Defined as `0x000001`.
  pub const VFS_CAP_FLAGS_EFFECTIVE = 0x000001;

  /// Use `std.os.linux.VFS_CAP_REVISION_1` from `std.os.linux`. Defined as `0x01000000`.
  pub const VFS_CAP_REVISION_1 = 0x01000000;

  /// Use `std.os.linux.VFS_CAP_U32_1` from `std.os.linux`. Defined as `1`.
  pub const VFS_CAP_U32_1 = 1;

  /// Use `std.os.linux.XATTR_CAPS_SZ_1` from `std.os.linux`. Defined as `@sizeOf(u32) * (1 + 2 * VFS_CAP_U32_1)`.
  pub const XATTR_CAPS_SZ_1 = @sizeOf(u32) * (1 + 2 * VFS_CAP_U32_1);

  /// Use `std.os.linux.VFS_CAP_REVISION_2` from `std.os.linux`. Defined as `0x02000000`.
  pub const VFS_CAP_REVISION_2 = 0x02000000;

  /// Use `std.os.linux.VFS_CAP_U32_2` from `std.os.linux`. Defined as `2`.
  pub const VFS_CAP_U32_2 = 2;

  /// Use `std.os.linux.XATTR_CAPS_SZ_2` from `std.os.linux`. Defined as `@sizeOf(u32) * (1 + 2 * VFS_CAP_U32_2)`.
  pub const XATTR_CAPS_SZ_2 = @sizeOf(u32) * (1 + 2 * VFS_CAP_U32_2);

  /// Use `std.os.linux.XATTR_CAPS_SZ` from `std.os.linux`. Defined as `XATTR_CAPS_SZ_2`.
  pub const XATTR_CAPS_SZ = XATTR_CAPS_SZ_2;

  /// Use `std.os.linux.VFS_CAP_U32` from `std.os.linux`. Defined as `VFS_CAP_U32_2`.
  pub const VFS_CAP_U32 = VFS_CAP_U32_2;

  /// Use `std.os.linux.VFS_CAP_REVISION` from `std.os.linux`. Defined as `VFS_CAP_REVISION_2`.
  pub const VFS_CAP_REVISION = VFS_CAP_REVISION_2;

  /// The `std.os.linux.vfs_cap_data` struct in `std.os.linux`.
  pub const vfs_cap_data = struct {

    /// Field of `std.os.linux.vfs_cap_data` with type `u32`.
    magic_etc: u32,

    /// Field of `std.os.linux.vfs_cap_data` with type `[VFS_CAP_U32]Data`.
    data: [VFS_CAP_U32]Data,
  };

  /// The `std.os.linux.CAP` struct in `std.os.linux`.
  pub const CAP = struct {

    /// Use `std.os.linux.CAP.CHOWN` from `std.os.linux.CAP`. Defined as `0`.
    pub const CHOWN = 0;

    /// Use `std.os.linux.CAP.DAC_OVERRIDE` from `std.os.linux.CAP`. Defined as `1`.
    pub const DAC_OVERRIDE = 1;

    /// Use `std.os.linux.CAP.DAC_READ_SEARCH` from `std.os.linux.CAP`. Defined as `2`.
    pub const DAC_READ_SEARCH = 2;

    /// Use `std.os.linux.CAP.FOWNER` from `std.os.linux.CAP`. Defined as `3`.
    pub const FOWNER = 3;

    /// Use `std.os.linux.CAP.FSETID` from `std.os.linux.CAP`. Defined as `4`.
    pub const FSETID = 4;

    /// Use `std.os.linux.CAP.KILL` from `std.os.linux.CAP`. Defined as `5`.
    pub const KILL = 5;

    /// Use `std.os.linux.CAP.SETGID` from `std.os.linux.CAP`. Defined as `6`.
    pub const SETGID = 6;

    /// Use `std.os.linux.CAP.SETUID` from `std.os.linux.CAP`. Defined as `7`.
    pub const SETUID = 7;

    /// Use `std.os.linux.CAP.SETPCAP` from `std.os.linux.CAP`. Defined as `8`.
    pub const SETPCAP = 8;

    /// Use `std.os.linux.CAP.LINUX_IMMUTABLE` from `std.os.linux.CAP`. Defined as `9`.
    pub const LINUX_IMMUTABLE = 9;

    /// Use `std.os.linux.CAP.NET_BIND_SERVICE` from `std.os.linux.CAP`. Defined as `10`.
    pub const NET_BIND_SERVICE = 10;

    /// Use `std.os.linux.CAP.NET_BROADCAST` from `std.os.linux.CAP`. Defined as `11`.
    pub const NET_BROADCAST = 11;

    /// Use `std.os.linux.CAP.NET_ADMIN` from `std.os.linux.CAP`. Defined as `12`.
    pub const NET_ADMIN = 12;

    /// Use `std.os.linux.CAP.NET_RAW` from `std.os.linux.CAP`. Defined as `13`.
    pub const NET_RAW = 13;

    /// Use `std.os.linux.CAP.IPC_LOCK` from `std.os.linux.CAP`. Defined as `14`.
    pub const IPC_LOCK = 14;

    /// Use `std.os.linux.CAP.IPC_OWNER` from `std.os.linux.CAP`. Defined as `15`.
    pub const IPC_OWNER = 15;

    /// Use `std.os.linux.CAP.SYS_MODULE` from `std.os.linux.CAP`. Defined as `16`.
    pub const SYS_MODULE = 16;

    /// Use `std.os.linux.CAP.SYS_RAWIO` from `std.os.linux.CAP`. Defined as `17`.
    pub const SYS_RAWIO = 17;

    /// Use `std.os.linux.CAP.SYS_CHROOT` from `std.os.linux.CAP`. Defined as `18`.
    pub const SYS_CHROOT = 18;

    /// Use `std.os.linux.CAP.SYS_PTRACE` from `std.os.linux.CAP`. Defined as `19`.
    pub const SYS_PTRACE = 19;

    /// Use `std.os.linux.CAP.SYS_PACCT` from `std.os.linux.CAP`. Defined as `20`.
    pub const SYS_PACCT = 20;

    /// Use `std.os.linux.CAP.SYS_ADMIN` from `std.os.linux.CAP`. Defined as `21`.
    pub const SYS_ADMIN = 21;

    /// Use `std.os.linux.CAP.SYS_BOOT` from `std.os.linux.CAP`. Defined as `22`.
    pub const SYS_BOOT = 22;

    /// Use `std.os.linux.CAP.SYS_NICE` from `std.os.linux.CAP`. Defined as `23`.
    pub const SYS_NICE = 23;

    /// Use `std.os.linux.CAP.SYS_RESOURCE` from `std.os.linux.CAP`. Defined as `24`.
    pub const SYS_RESOURCE = 24;

    /// Use `std.os.linux.CAP.SYS_TIME` from `std.os.linux.CAP`. Defined as `25`.
    pub const SYS_TIME = 25;

    /// Use `std.os.linux.CAP.SYS_TTY_CONFIG` from `std.os.linux.CAP`. Defined as `26`.
    pub const SYS_TTY_CONFIG = 26;

    /// Use `std.os.linux.CAP.MKNOD` from `std.os.linux.CAP`. Defined as `27`.
    pub const MKNOD = 27;

    /// Use `std.os.linux.CAP.LEASE` from `std.os.linux.CAP`. Defined as `28`.
    pub const LEASE = 28;

    /// Use `std.os.linux.CAP.AUDIT_WRITE` from `std.os.linux.CAP`. Defined as `29`.
    pub const AUDIT_WRITE = 29;

    /// Use `std.os.linux.CAP.AUDIT_CONTROL` from `std.os.linux.CAP`. Defined as `30`.
    pub const AUDIT_CONTROL = 30;

    /// Use `std.os.linux.CAP.SETFCAP` from `std.os.linux.CAP`. Defined as `31`.
    pub const SETFCAP = 31;

    /// Use `std.os.linux.CAP.MAC_OVERRIDE` from `std.os.linux.CAP`. Defined as `32`.
    pub const MAC_OVERRIDE = 32;

    /// Use `std.os.linux.CAP.MAC_ADMIN` from `std.os.linux.CAP`. Defined as `33`.
    pub const MAC_ADMIN = 33;

    /// Use `std.os.linux.CAP.SYSLOG` from `std.os.linux.CAP`. Defined as `34`.
    pub const SYSLOG = 34;

    /// Use `std.os.linux.CAP.WAKE_ALARM` from `std.os.linux.CAP`. Defined as `35`.
    pub const WAKE_ALARM = 35;

    /// Use `std.os.linux.CAP.BLOCK_SUSPEND` from `std.os.linux.CAP`. Defined as `36`.
    pub const BLOCK_SUSPEND = 36;

    /// Use `std.os.linux.CAP.AUDIT_READ` from `std.os.linux.CAP`. Defined as `37`.
    pub const AUDIT_READ = 37;

    /// Use `std.os.linux.CAP.PERFMON` from `std.os.linux.CAP`. Defined as `38`.
    pub const PERFMON = 38;

    /// Use `std.os.linux.CAP.BPF` from `std.os.linux.CAP`. Defined as `39`.
    pub const BPF = 39;

    /// Use `std.os.linux.CAP.CHECKPOINT_RESTORE` from `std.os.linux.CAP`. Defined as `40`.
    pub const CHECKPOINT_RESTORE = 40;

    /// Use `std.os.linux.CAP.LAST_CAP` from `std.os.linux.CAP`. Defined as `CHECKPOINT_RESTORE`.
    pub const LAST_CAP = CHECKPOINT_RESTORE;

    /// Call `std.os.linux.CAP.valid(x: u8)`. The result type is `bool`.
    pub fn valid(x: u8) bool { unreachable; }

    /// Call `std.os.linux.CAP.TO_MASK(cap: u8)`. The result type is `u32`.
    pub fn TO_MASK(cap: u8) u32 { unreachable; }

    /// Call `std.os.linux.CAP.TO_INDEX(cap: u8)`. The result type is `u8`.
    pub fn TO_INDEX(cap: u8) u8 { unreachable; }
  };

  /// The `std.os.linux.cap_t` struct in `std.os.linux`.
  pub const cap_t = struct {

    /// Field of `std.os.linux.cap_t` with type `*cap_user_header_t`.
    hdrp: *cap_user_header_t,

    /// Field of `std.os.linux.cap_t` with type `*cap_user_data_t`.
    datap: *cap_user_data_t,
  };

  /// The `std.os.linux.cap_user_header_t` struct in `std.os.linux`.
  pub const cap_user_header_t = struct {

    /// Field of `std.os.linux.cap_user_header_t` with type `u32`.
    version: u32,

    /// Field of `std.os.linux.cap_user_header_t` with type `usize`.
    pid: usize,
  };

  /// The `std.os.linux.cap_user_data_t` struct in `std.os.linux`.
  pub const cap_user_data_t = struct {

    /// Field of `std.os.linux.cap_user_data_t` with type `u32`.
    effective: u32,

    /// Field of `std.os.linux.cap_user_data_t` with type `u32`.
    permitted: u32,

    /// Field of `std.os.linux.cap_user_data_t` with type `u32`.
    inheritable: u32,
  };

  /// The `std.os.linux.inotify_event` struct in `std.os.linux`.
  pub const inotify_event = struct {

    /// Field of `std.os.linux.inotify_event` with type `i32`.
    wd: i32,

    /// Field of `std.os.linux.inotify_event` with type `u32`.
    mask: u32,

    /// Field of `std.os.linux.inotify_event` with type `u32`.
    cookie: u32,

    /// Field of `std.os.linux.inotify_event` with type `u32`.
    len: u32,

    /// Call `std.os.linux.inotify_event.getName(self: *const inotify_event)`. The result type is `?[:0]const u8`.
    pub fn getName(self: *const inotify_event) ?[:0]const u8 { unreachable; }
  };

  /// The `std.os.linux.dirent64` struct in `std.os.linux`.
  pub const dirent64 = struct {

    /// Field of `std.os.linux.dirent64` with type `u64`.
    ino: u64,

    /// Field of `std.os.linux.dirent64` with type `u64`.
    off: u64,

    /// Field of `std.os.linux.dirent64` with type `u16`.
    reclen: u16,

    /// Field of `std.os.linux.dirent64` with type `u8`.
    type: u8,

    /// Field of `std.os.linux.dirent64` with type `[0]u8`.
    name: [0]u8,
  };

  /// The `std.os.linux.dl_phdr_info` struct in `std.os.linux`.
  pub const dl_phdr_info = struct {

    /// Field of `std.os.linux.dl_phdr_info` with type `usize`.
    addr: usize,

    /// Field of `std.os.linux.dl_phdr_info` with type `?[*:0]const u8`.
    name: ?[*:0]const u8,

    /// Field of `std.os.linux.dl_phdr_info` with type `[*]std.elf.ElfN.Phdr`.
    phdr: [*]std.elf.ElfN.Phdr,

    /// Field of `std.os.linux.dl_phdr_info` with type `u16`.
    phnum: u16,
  };

  /// Use `std.os.linux.CPU_SETSIZE` from `std.os.linux`. Defined as `128`.
  pub const CPU_SETSIZE = 128;

  /// Use `std.os.linux.cpu_set_t` from `std.os.linux`. Defined as `[CPU_SETSIZE / @sizeOf(usize)]usize`.
  pub const cpu_set_t = [CPU_SETSIZE / @sizeOf(usize)]usize;

  /// Use `std.os.linux.cpu_count_t` from `std.os.linux`. Defined as `@Int(.unsigned, std.math.log2(CPU_SETSIZE * 8))`.
  pub const cpu_count_t = @Int(.unsigned, std.math.log2(CPU_SETSIZE * 8));

  /// Call `std.os.linux.CPU_COUNT(set: cpu_set_t)`. The result type is `cpu_count_t`.
  pub fn CPU_COUNT(set: cpu_set_t) cpu_count_t { unreachable; }

  /// Use `std.os.linux.MINSIGSTKSZ` from `std.os.linux`. See `linux.zig` for the target-specific definition.
  pub const MINSIGSTKSZ = undefined;

  /// Use `std.os.linux.SIGSTKSZ` from `std.os.linux`. See `linux.zig` for the target-specific definition.
  pub const SIGSTKSZ = undefined;

  /// The `std.os.linux.SS` struct in `std.os.linux`.
  pub const SS = struct {

    /// Use `std.os.linux.SS.ONSTACK` from `std.os.linux.SS`. Defined as `1`.
    pub const ONSTACK = 1;

    /// Use `std.os.linux.SS.DISABLE` from `std.os.linux.SS`. Defined as `2`.
    pub const DISABLE = 2;

    /// Use `std.os.linux.SS.AUTODISARM` from `std.os.linux.SS`. Defined as `1 << 31`.
    pub const AUTODISARM = 1 << 31;
  };

  /// Use `std.os.linux.stack_t` from `std.os.linux`. See `linux.zig` for the target-specific definition.
  pub const stack_t = undefined;

  /// The `std.os.linux.sigval` union in `std.os.linux`.
  pub const sigval = union {

    /// Use `.int` when a `std.os.linux.sigval` value is expected.
    int,

    /// Use `.ptr` when a `std.os.linux.sigval` value is expected.
    ptr,
  };

  /// The `std.os.linux.CLD` enum in `std.os.linux`.
  pub const CLD = enum {

    /// Use `.EXITED` when a `std.os.linux.CLD` value is expected.
    EXITED,

    /// Use `.KILLED` when a `std.os.linux.CLD` value is expected.
    KILLED,

    /// Use `.DUMPED` when a `std.os.linux.CLD` value is expected.
    DUMPED,

    /// Use `.TRAPPED` when a `std.os.linux.CLD` value is expected.
    TRAPPED,

    /// Use `.STOPPED` when a `std.os.linux.CLD` value is expected.
    STOPPED,

    /// Use `.CONTINUED` when a `std.os.linux.CLD` value is expected.
    CONTINUED,
  };

  /// Use `std.os.linux.siginfo_t` from `std.os.linux`. See `linux.zig` for the target-specific definition.
  pub const siginfo_t = undefined;

  /// io_context is polled
  pub const IORING_SETUP_IOPOLL = 1 << 0;

  /// SQ poll thread
  pub const IORING_SETUP_SQPOLL = 1 << 1;

  /// sq_thread_cpu is valid
  pub const IORING_SETUP_SQ_AFF = 1 << 2;

  /// app defines CQ size
  pub const IORING_SETUP_CQSIZE = 1 << 3;

  /// clamp SQ/CQ ring sizes
  pub const IORING_SETUP_CLAMP = 1 << 4;

  /// attach to existing wq
  pub const IORING_SETUP_ATTACH_WQ = 1 << 5;

  /// start with ring disabled
  pub const IORING_SETUP_R_DISABLED = 1 << 6;

  /// continue submit on error
  pub const IORING_SETUP_SUBMIT_ALL = 1 << 7;

  /// Cooperative task running. When requests complete, they often require
  /// forcing the submitter to transition to the kernel to complete. If this
  /// flag is set, work will be done when the task transitions anyway, rather
  /// than force an inter-processor interrupt reschedule. This avoids interrupting
  /// a task running in userspace, and saves an IPI.
  pub const IORING_SETUP_COOP_TASKRUN = 1 << 8;

  /// If COOP_TASKRUN is set, get notified if task work is available for
  /// running and a kernel transition would be needed to run it. This sets
  /// IORING_SQ_TASKRUN in the sq ring flags. Not valid with COOP_TASKRUN.
  pub const IORING_SETUP_TASKRUN_FLAG = 1 << 9;

  /// SQEs are 128 byte
  pub const IORING_SETUP_SQE128 = 1 << 10;

  /// CQEs are 32 byte
  pub const IORING_SETUP_CQE32 = 1 << 11;

  /// Only one task is allowed to submit requests
  pub const IORING_SETUP_SINGLE_ISSUER = 1 << 12;

  /// Defer running task work to get events.
  /// Rather than running bits of task work whenever the task transitions
  /// try to do it just before it is needed.
  pub const IORING_SETUP_DEFER_TASKRUN = 1 << 13;

  /// Application provides ring memory
  pub const IORING_SETUP_NO_MMAP = 1 << 14;

  /// Register the ring fd in itself for use with
  /// IORING_REGISTER_USE_REGISTERED_RING; return a registered fd index rather
  /// than an fd.
  pub const IORING_SETUP_REGISTERED_FD_ONLY = 1 << 15;

  /// Removes indirection through the SQ index array.
  pub const IORING_SETUP_NO_SQARRAY = 1 << 16;

  /// IO submission data structure (Submission Queue Entry)
  pub const io_uring_sqe = @import("linux/io_uring_sqe.zig").io_uring_sqe;

  /// If sqe->file_index is set to this for opcodes that instantiate a new
  /// direct descriptor (like openat/openat2/accept), then io_uring will allocate
  /// an available direct descriptor instead of having the application pass one
  /// in. The picked direct descriptor will be returned in cqe->res, or -ENFILE
  /// if the space is full.
  /// Available since Linux 5.19
  pub const IORING_FILE_INDEX_ALLOC = maxInt(u32);

  /// The `std.os.linux.IOSQE_BIT` enum in `std.os.linux`.
  pub const IOSQE_BIT = enum {

    /// Use `.FIXED_FILE` when a `std.os.linux.IOSQE_BIT` value is expected.
    FIXED_FILE,

    /// Use `.IO_DRAIN` when a `std.os.linux.IOSQE_BIT` value is expected.
    IO_DRAIN,

    /// Use `.IO_LINK` when a `std.os.linux.IOSQE_BIT` value is expected.
    IO_LINK,

    /// Use `.IO_HARDLINK` when a `std.os.linux.IOSQE_BIT` value is expected.
    IO_HARDLINK,

    /// Use `.ASYNC` when a `std.os.linux.IOSQE_BIT` value is expected.
    ASYNC,

    /// Use `.BUFFER_SELECT` when a `std.os.linux.IOSQE_BIT` value is expected.
    BUFFER_SELECT,

    /// Use `.CQE_SKIP_SUCCESS` when a `std.os.linux.IOSQE_BIT` value is expected.
    CQE_SKIP_SUCCESS,
  };

  /// use fixed fileset
  pub const IOSQE_FIXED_FILE = 1 << @backingInt(IOSQE_BIT.FIXED_FILE);

  /// issue after inflight IO
  pub const IOSQE_IO_DRAIN = 1 << @backingInt(IOSQE_BIT.IO_DRAIN);

  /// links next sqe
  pub const IOSQE_IO_LINK = 1 << @backingInt(IOSQE_BIT.IO_LINK);

  /// like LINK, but stronger
  pub const IOSQE_IO_HARDLINK = 1 << @backingInt(IOSQE_BIT.IO_HARDLINK);

  /// always go async
  pub const IOSQE_ASYNC = 1 << @backingInt(IOSQE_BIT.ASYNC);

  /// select buffer from buf_group
  pub const IOSQE_BUFFER_SELECT = 1 << @backingInt(IOSQE_BIT.BUFFER_SELECT);

  /// don't post CQE if request succeeded
  /// Available since Linux 5.17
  pub const IOSQE_CQE_SKIP_SUCCESS = 1 << @backingInt(IOSQE_BIT.CQE_SKIP_SUCCESS);

  /// The `std.os.linux.IORING_OP` enum in `std.os.linux`.
  pub const IORING_OP = enum {

    /// Use `.NOP` when a `std.os.linux.IORING_OP` value is expected.
    NOP,

    /// Use `.READV` when a `std.os.linux.IORING_OP` value is expected.
    READV,

    /// Use `.WRITEV` when a `std.os.linux.IORING_OP` value is expected.
    WRITEV,

    /// Use `.FSYNC` when a `std.os.linux.IORING_OP` value is expected.
    FSYNC,

    /// Use `.READ_FIXED` when a `std.os.linux.IORING_OP` value is expected.
    READ_FIXED,

    /// Use `.WRITE_FIXED` when a `std.os.linux.IORING_OP` value is expected.
    WRITE_FIXED,

    /// Use `.POLL_ADD` when a `std.os.linux.IORING_OP` value is expected.
    POLL_ADD,

    /// Use `.POLL_REMOVE` when a `std.os.linux.IORING_OP` value is expected.
    POLL_REMOVE,

    /// Use `.SYNC_FILE_RANGE` when a `std.os.linux.IORING_OP` value is expected.
    SYNC_FILE_RANGE,

    /// Use `.SENDMSG` when a `std.os.linux.IORING_OP` value is expected.
    SENDMSG,

    /// Use `.RECVMSG` when a `std.os.linux.IORING_OP` value is expected.
    RECVMSG,

    /// Use `.TIMEOUT` when a `std.os.linux.IORING_OP` value is expected.
    TIMEOUT,

    /// Use `.TIMEOUT_REMOVE` when a `std.os.linux.IORING_OP` value is expected.
    TIMEOUT_REMOVE,

    /// Use `.ACCEPT` when a `std.os.linux.IORING_OP` value is expected.
    ACCEPT,

    /// Use `.ASYNC_CANCEL` when a `std.os.linux.IORING_OP` value is expected.
    ASYNC_CANCEL,

    /// Use `.LINK_TIMEOUT` when a `std.os.linux.IORING_OP` value is expected.
    LINK_TIMEOUT,

    /// Use `.CONNECT` when a `std.os.linux.IORING_OP` value is expected.
    CONNECT,

    /// Use `.FALLOCATE` when a `std.os.linux.IORING_OP` value is expected.
    FALLOCATE,

    /// Use `.OPENAT` when a `std.os.linux.IORING_OP` value is expected.
    OPENAT,

    /// Use `.CLOSE` when a `std.os.linux.IORING_OP` value is expected.
    CLOSE,

    /// Use `.FILES_UPDATE` when a `std.os.linux.IORING_OP` value is expected.
    FILES_UPDATE,

    /// Use `.STATX` when a `std.os.linux.IORING_OP` value is expected.
    STATX,

    /// Use `.READ` when a `std.os.linux.IORING_OP` value is expected.
    READ,

    /// Use `.WRITE` when a `std.os.linux.IORING_OP` value is expected.
    WRITE,

    /// Use `.FADVISE` when a `std.os.linux.IORING_OP` value is expected.
    FADVISE,

    /// Use `.MADVISE` when a `std.os.linux.IORING_OP` value is expected.
    MADVISE,

    /// Use `.SEND` when a `std.os.linux.IORING_OP` value is expected.
    SEND,

    /// Use `.RECV` when a `std.os.linux.IORING_OP` value is expected.
    RECV,

    /// Use `.OPENAT2` when a `std.os.linux.IORING_OP` value is expected.
    OPENAT2,

    /// Use `.EPOLL_CTL` when a `std.os.linux.IORING_OP` value is expected.
    EPOLL_CTL,

    /// Use `.SPLICE` when a `std.os.linux.IORING_OP` value is expected.
    SPLICE,

    /// Use `.PROVIDE_BUFFERS` when a `std.os.linux.IORING_OP` value is expected.
    PROVIDE_BUFFERS,

    /// Use `.REMOVE_BUFFERS` when a `std.os.linux.IORING_OP` value is expected.
    REMOVE_BUFFERS,

    /// Use `.TEE` when a `std.os.linux.IORING_OP` value is expected.
    TEE,

    /// Use `.SHUTDOWN` when a `std.os.linux.IORING_OP` value is expected.
    SHUTDOWN,

    /// Use `.RENAMEAT` when a `std.os.linux.IORING_OP` value is expected.
    RENAMEAT,

    /// Use `.UNLINKAT` when a `std.os.linux.IORING_OP` value is expected.
    UNLINKAT,

    /// Use `.MKDIRAT` when a `std.os.linux.IORING_OP` value is expected.
    MKDIRAT,

    /// Use `.SYMLINKAT` when a `std.os.linux.IORING_OP` value is expected.
    SYMLINKAT,

    /// Use `.LINKAT` when a `std.os.linux.IORING_OP` value is expected.
    LINKAT,

    /// Use `.MSG_RING` when a `std.os.linux.IORING_OP` value is expected.
    MSG_RING,

    /// Use `.FSETXATTR` when a `std.os.linux.IORING_OP` value is expected.
    FSETXATTR,

    /// Use `.SETXATTR` when a `std.os.linux.IORING_OP` value is expected.
    SETXATTR,

    /// Use `.FGETXATTR` when a `std.os.linux.IORING_OP` value is expected.
    FGETXATTR,

    /// Use `.GETXATTR` when a `std.os.linux.IORING_OP` value is expected.
    GETXATTR,

    /// Use `.SOCKET` when a `std.os.linux.IORING_OP` value is expected.
    SOCKET,

    /// Use `.URING_CMD` when a `std.os.linux.IORING_OP` value is expected.
    URING_CMD,

    /// Use `.SEND_ZC` when a `std.os.linux.IORING_OP` value is expected.
    SEND_ZC,

    /// Use `.SENDMSG_ZC` when a `std.os.linux.IORING_OP` value is expected.
    SENDMSG_ZC,

    /// Use `.READ_MULTISHOT` when a `std.os.linux.IORING_OP` value is expected.
    READ_MULTISHOT,

    /// Use `.WAITID` when a `std.os.linux.IORING_OP` value is expected.
    WAITID,

    /// Use `.FUTEX_WAIT` when a `std.os.linux.IORING_OP` value is expected.
    FUTEX_WAIT,

    /// Use `.FUTEX_WAKE` when a `std.os.linux.IORING_OP` value is expected.
    FUTEX_WAKE,

    /// Use `.FUTEX_WAITV` when a `std.os.linux.IORING_OP` value is expected.
    FUTEX_WAITV,

    /// Use `.FIXED_FD_INSTALL` when a `std.os.linux.IORING_OP` value is expected.
    FIXED_FD_INSTALL,

    /// Use `.FTRUNCATE` when a `std.os.linux.IORING_OP` value is expected.
    FTRUNCATE,

    /// Use `.BIND` when a `std.os.linux.IORING_OP` value is expected.
    BIND,

    /// Use `.LISTEN` when a `std.os.linux.IORING_OP` value is expected.
    LISTEN,

    /// Use `.RECV_ZC` when a `std.os.linux.IORING_OP` value is expected.
    RECV_ZC,
  };

  /// use registered buffer; pass thig flag along with setting sqe->buf_index.
  pub const IORING_URING_CMD_FIXED = 1 << 0;

  /// Use `std.os.linux.IORING_FSYNC_DATASYNC` from `std.os.linux`. Defined as `1 << 0`.
  pub const IORING_FSYNC_DATASYNC = 1 << 0;

  /// Use `std.os.linux.IORING_TIMEOUT_ABS` from `std.os.linux`. Defined as `1 << 0`.
  pub const IORING_TIMEOUT_ABS = 1 << 0;

  /// Use `std.os.linux.IORING_TIMEOUT_UPDATE` from `std.os.linux`. See `linux.zig` for the target-specific definition.
  pub const IORING_TIMEOUT_UPDATE = undefined;

  /// Use `std.os.linux.IORING_TIMEOUT_BOOTTIME` from `std.os.linux`. See `linux.zig` for the target-specific definition.
  pub const IORING_TIMEOUT_BOOTTIME = undefined;

  /// Use `std.os.linux.IORING_TIMEOUT_REALTIME` from `std.os.linux`. See `linux.zig` for the target-specific definition.
  pub const IORING_TIMEOUT_REALTIME = undefined;

  /// Use `std.os.linux.IORING_LINK_TIMEOUT_UPDATE` from `std.os.linux`. See `linux.zig` for the target-specific definition.
  pub const IORING_LINK_TIMEOUT_UPDATE = undefined;

  /// Use `std.os.linux.IORING_TIMEOUT_ETIME_SUCCESS` from `std.os.linux`. See `linux.zig` for the target-specific definition.
  pub const IORING_TIMEOUT_ETIME_SUCCESS = undefined;

  /// Use `std.os.linux.IORING_TIMEOUT_CLOCK_MASK` from `std.os.linux`. Defined as `IORING_TIMEOUT_BOOTTIME | IORING_TIMEOUT_REALTIME`.
  pub const IORING_TIMEOUT_CLOCK_MASK = IORING_TIMEOUT_BOOTTIME | IORING_TIMEOUT_REALTIME;

  /// Use `std.os.linux.IORING_TIMEOUT_UPDATE_MASK` from `std.os.linux`. Defined as `IORING_TIMEOUT_UPDATE | IORING_LINK_TIMEOUT_UPDATE`.
  pub const IORING_TIMEOUT_UPDATE_MASK = IORING_TIMEOUT_UPDATE | IORING_LINK_TIMEOUT_UPDATE;

  /// Use `std.os.linux.IORING_SPLICE_F_FD_IN_FIXED` from `std.os.linux`. Defined as `1 << 31`.
  pub const IORING_SPLICE_F_FD_IN_FIXED = 1 << 31;

  /// Multishot poll. Sets IORING_CQE_F_MORE if the poll handler will continue to report CQEs on behalf of the same SQE.
  pub const IORING_POLL_ADD_MULTI = 1 << 0;

  /// Update existing poll request, matching sqe->addr as the old user_data field.
  pub const IORING_POLL_UPDATE_EVENTS = 1 << 1;

  /// Use `std.os.linux.IORING_POLL_UPDATE_USER_DATA` from `std.os.linux`. Defined as `1 << 2`.
  pub const IORING_POLL_UPDATE_USER_DATA = 1 << 2;

  /// Use `std.os.linux.IORING_POLL_ADD_LEVEL` from `std.os.linux`. Defined as `1 << 3`.
  pub const IORING_POLL_ADD_LEVEL = 1 << 3;

  /// Cancel all requests that match the given key
  pub const IORING_ASYNC_CANCEL_ALL = 1 << 0;

  /// Key off 'fd' for cancelation rather than the request 'user_data'.
  pub const IORING_ASYNC_CANCEL_FD = 1 << 1;

  /// Match any request
  pub const IORING_ASYNC_CANCEL_ANY = 1 << 2;

  /// 'fd' passed in is a fixed descriptor. Available since Linux 6.0
  pub const IORING_ASYNC_CANCEL_FD_FIXED = 1 << 3;

  /// If set, instead of first attempting to send or receive and arm poll if that yields an -EAGAIN result,
  /// arm poll upfront and skip the initial transfer attempt.
  pub const IORING_RECVSEND_POLL_FIRST = 1 << 0;

  /// Multishot recv. Sets IORING_CQE_F_MORE if the handler will continue to report CQEs on behalf of the same SQE.
  pub const IORING_RECV_MULTISHOT = 1 << 1;

  /// Use registered buffers, the index is stored in the buf_index field.
  pub const IORING_RECVSEND_FIXED_BUF = 1 << 2;

  /// If set, SEND[MSG]_ZC should report the zerocopy usage in cqe.res for the IORING_CQE_F_NOTIF cqe.
  pub const IORING_SEND_ZC_REPORT_USAGE = 1 << 3;

  /// If set, send or recv will grab as many buffers from the buffer group ID given and send them all.
  /// The completion result will be the number of buffers send, with the starting buffer ID in cqe as per usual.
  /// The buffers be contigious from the starting buffer ID.
  /// Used with IOSQE_BUFFER_SELECT.
  pub const IORING_RECVSEND_BUNDLE = 1 << 4;

  /// CQE.RES FOR IORING_CQE_F_NOTIF if IORING_SEND_ZC_REPORT_USAGE was requested
  pub const IORING_NOTIF_USAGE_ZC_COPIED = 1 << 31;

  /// accept flags stored in sqe->iopri
  pub const IORING_ACCEPT_MULTISHOT = 1 << 0;

  /// IORING_OP_MSG_RING command types, stored in sqe->addr
  pub const IORING_MSG_RING_COMMAND = enum {

    /// pass sqe->len as 'res' and off as user_data
    DATA,

    /// send a registered fd to another ring
    SEND_FD,
  };

  /// Don't post a CQE to the target ring. Not applicable for IORING_MSG_DATA, obviously.
  pub const IORING_MSG_RING_CQE_SKIP = 1 << 0;

  /// Pass through the flags from sqe->file_index (splice_fd_in in the zig struct) to cqe->flags */
  pub const IORING_MSG_RING_FLAGS_PASS = 1 << 1;

  /// The `std.os.linux.io_uring_cqe` struct in `std.os.linux`.
  pub const io_uring_cqe = struct {

    /// io_uring_sqe.data submission passed back
    user_data: u64,

    /// result code for this event
    res: i32,

    /// Field of `std.os.linux.io_uring_cqe` with type `u32`.
    flags: u32,

    /// Call `std.os.linux.io_uring_cqe.err(self: io_uring_cqe)`. The result type is `E`.
    pub fn err(self: io_uring_cqe) E { unreachable; }

    /// Call `std.os.linux.io_uring_cqe.buffer_id(self: io_uring_cqe)`. The result type is `!u16`.
    pub fn buffer_id(self: io_uring_cqe) !u16 { unreachable; }
  };

  /// If set, the upper 16 bits are the buffer ID
  pub const IORING_CQE_F_BUFFER = 1 << 0;

  /// If set, parent SQE will generate more CQE entries.
  /// Available since Linux 5.13.
  pub const IORING_CQE_F_MORE = 1 << 1;

  /// If set, more data to read after socket recv
  pub const IORING_CQE_F_SOCK_NONEMPTY = 1 << 2;

  /// Set for notification CQEs. Can be used to distinct them from sends.
  pub const IORING_CQE_F_NOTIF = 1 << 3;

  /// If set, the buffer ID set in the completion will get more completions.
  pub const IORING_CQE_F_BUF_MORE = 1 << 4;

  /// Use `std.os.linux.IORING_CQE_F_SKIP` from `std.os.linux`. Defined as `1 << 5`.
  pub const IORING_CQE_F_SKIP = 1 << 5;

  /// Use `std.os.linux.IORING_CQE_F_32` from `std.os.linux`. Defined as `1 << 15`.
  pub const IORING_CQE_F_32 = 1 << 15;

  /// Use `std.os.linux.IORING_CQE_BUFFER_SHIFT` from `std.os.linux`. Defined as `16`.
  pub const IORING_CQE_BUFFER_SHIFT = 16;

  /// Magic offsets for the application to mmap the data it needs
  pub const IORING_OFF_SQ_RING = 0;

  /// Use `std.os.linux.IORING_OFF_CQ_RING` from `std.os.linux`. Defined as `0x8000000`.
  pub const IORING_OFF_CQ_RING = 0x8000000;

  /// Use `std.os.linux.IORING_OFF_SQES` from `std.os.linux`. Defined as `0x10000000`.
  pub const IORING_OFF_SQES = 0x10000000;

  /// Filled with the offset for mmap(2)
  pub const io_sqring_offsets = struct {

    /// offset of ring head
    head: u32,

    /// offset of ring tail
    tail: u32,

    /// ring mask value
    ring_mask: u32,

    /// entries in ring
    ring_entries: u32,

    /// ring flags
    flags: u32,

    /// number of sqes not submitted
    dropped: u32,

    /// sqe index array
    array: u32,

    /// Field of `std.os.linux.io_sqring_offsets` with type `u32`.
    resv1: u32,

    /// Field of `std.os.linux.io_sqring_offsets` with type `u64`.
    user_addr: u64,
  };

  /// needs io_uring_enter wakeup
  pub const IORING_SQ_NEED_WAKEUP = 1 << 0;

  /// kernel has cqes waiting beyond the cq ring
  pub const IORING_SQ_CQ_OVERFLOW = 1 << 1;

  /// task should enter the kernel
  pub const IORING_SQ_TASKRUN = 1 << 2;

  /// The `std.os.linux.io_cqring_offsets` struct in `std.os.linux`.
  pub const io_cqring_offsets = struct {

    /// Field of `std.os.linux.io_cqring_offsets` with type `u32`.
    head: u32,

    /// Field of `std.os.linux.io_cqring_offsets` with type `u32`.
    tail: u32,

    /// Field of `std.os.linux.io_cqring_offsets` with type `u32`.
    ring_mask: u32,

    /// Field of `std.os.linux.io_cqring_offsets` with type `u32`.
    ring_entries: u32,

    /// Field of `std.os.linux.io_cqring_offsets` with type `u32`.
    overflow: u32,

    /// Field of `std.os.linux.io_cqring_offsets` with type `u32`.
    cqes: u32,

    /// Field of `std.os.linux.io_cqring_offsets` with type `u32`.
    flags: u32,

    /// Field of `std.os.linux.io_cqring_offsets` with type `u32`.
    resv: u32,

    /// Field of `std.os.linux.io_cqring_offsets` with type `u64`.
    user_addr: u64,
  };

  /// disable eventfd notifications
  pub const IORING_CQ_EVENTFD_DISABLED = 1 << 0;

  /// Use `std.os.linux.IORING_ENTER_GETEVENTS` from `std.os.linux`. Defined as `1 << 0`.
  pub const IORING_ENTER_GETEVENTS = 1 << 0;

  /// Use `std.os.linux.IORING_ENTER_SQ_WAKEUP` from `std.os.linux`. Defined as `1 << 1`.
  pub const IORING_ENTER_SQ_WAKEUP = 1 << 1;

  /// Use `std.os.linux.IORING_ENTER_SQ_WAIT` from `std.os.linux`. Defined as `1 << 2`.
  pub const IORING_ENTER_SQ_WAIT = 1 << 2;

  /// Use `std.os.linux.IORING_ENTER_EXT_ARG` from `std.os.linux`. Defined as `1 << 3`.
  pub const IORING_ENTER_EXT_ARG = 1 << 3;

  /// Use `std.os.linux.IORING_ENTER_REGISTERED_RING` from `std.os.linux`. Defined as `1 << 4`.
  pub const IORING_ENTER_REGISTERED_RING = 1 << 4;

  /// The `std.os.linux.io_uring_params` struct in `std.os.linux`.
  pub const io_uring_params = struct {

    /// Field of `std.os.linux.io_uring_params` with type `u32`.
    sq_entries: u32,

    /// Field of `std.os.linux.io_uring_params` with type `u32`.
    cq_entries: u32,

    /// Field of `std.os.linux.io_uring_params` with type `u32`.
    flags: u32,

    /// Field of `std.os.linux.io_uring_params` with type `u32`.
    sq_thread_cpu: u32,

    /// Field of `std.os.linux.io_uring_params` with type `u32`.
    sq_thread_idle: u32,

    /// Field of `std.os.linux.io_uring_params` with type `u32`.
    features: u32,

    /// Field of `std.os.linux.io_uring_params` with type `u32`.
    wq_fd: u32,

    /// Field of `std.os.linux.io_uring_params` with type `[3]u32`.
    resv: [3]u32,

    /// Field of `std.os.linux.io_uring_params` with type `io_sqring_offsets`.
    sq_off: io_sqring_offsets,

    /// Field of `std.os.linux.io_uring_params` with type `io_cqring_offsets`.
    cq_off: io_cqring_offsets,
  };

  /// Use `std.os.linux.IORING_FEAT_SINGLE_MMAP` from `std.os.linux`. Defined as `1 << 0`.
  pub const IORING_FEAT_SINGLE_MMAP = 1 << 0;

  /// Use `std.os.linux.IORING_FEAT_NODROP` from `std.os.linux`. Defined as `1 << 1`.
  pub const IORING_FEAT_NODROP = 1 << 1;

  /// Use `std.os.linux.IORING_FEAT_SUBMIT_STABLE` from `std.os.linux`. Defined as `1 << 2`.
  pub const IORING_FEAT_SUBMIT_STABLE = 1 << 2;

  /// Use `std.os.linux.IORING_FEAT_RW_CUR_POS` from `std.os.linux`. Defined as `1 << 3`.
  pub const IORING_FEAT_RW_CUR_POS = 1 << 3;

  /// Use `std.os.linux.IORING_FEAT_CUR_PERSONALITY` from `std.os.linux`. Defined as `1 << 4`.
  pub const IORING_FEAT_CUR_PERSONALITY = 1 << 4;

  /// Use `std.os.linux.IORING_FEAT_FAST_POLL` from `std.os.linux`. Defined as `1 << 5`.
  pub const IORING_FEAT_FAST_POLL = 1 << 5;

  /// Use `std.os.linux.IORING_FEAT_POLL_32BITS` from `std.os.linux`. Defined as `1 << 6`.
  pub const IORING_FEAT_POLL_32BITS = 1 << 6;

  /// Use `std.os.linux.IORING_FEAT_SQPOLL_NONFIXED` from `std.os.linux`. Defined as `1 << 7`.
  pub const IORING_FEAT_SQPOLL_NONFIXED = 1 << 7;

  /// Use `std.os.linux.IORING_FEAT_EXT_ARG` from `std.os.linux`. Defined as `1 << 8`.
  pub const IORING_FEAT_EXT_ARG = 1 << 8;

  /// Use `std.os.linux.IORING_FEAT_NATIVE_WORKERS` from `std.os.linux`. Defined as `1 << 9`.
  pub const IORING_FEAT_NATIVE_WORKERS = 1 << 9;

  /// Use `std.os.linux.IORING_FEAT_RSRC_TAGS` from `std.os.linux`. Defined as `1 << 10`.
  pub const IORING_FEAT_RSRC_TAGS = 1 << 10;

  /// Use `std.os.linux.IORING_FEAT_CQE_SKIP` from `std.os.linux`. Defined as `1 << 11`.
  pub const IORING_FEAT_CQE_SKIP = 1 << 11;

  /// Use `std.os.linux.IORING_FEAT_LINKED_FILE` from `std.os.linux`. Defined as `1 << 12`.
  pub const IORING_FEAT_LINKED_FILE = 1 << 12;

  /// The `std.os.linux.IORING_REGISTER` enum in `std.os.linux`.
  pub const IORING_REGISTER = enum {

    /// Use `.REGISTER_BUFFERS` when a `std.os.linux.IORING_REGISTER` value is expected.
    REGISTER_BUFFERS,

    /// Use `.UNREGISTER_BUFFERS` when a `std.os.linux.IORING_REGISTER` value is expected.
    UNREGISTER_BUFFERS,

    /// Use `.REGISTER_FILES` when a `std.os.linux.IORING_REGISTER` value is expected.
    REGISTER_FILES,

    /// Use `.UNREGISTER_FILES` when a `std.os.linux.IORING_REGISTER` value is expected.
    UNREGISTER_FILES,

    /// Use `.REGISTER_EVENTFD` when a `std.os.linux.IORING_REGISTER` value is expected.
    REGISTER_EVENTFD,

    /// Use `.UNREGISTER_EVENTFD` when a `std.os.linux.IORING_REGISTER` value is expected.
    UNREGISTER_EVENTFD,

    /// Use `.REGISTER_FILES_UPDATE` when a `std.os.linux.IORING_REGISTER` value is expected.
    REGISTER_FILES_UPDATE,

    /// Use `.REGISTER_EVENTFD_ASYNC` when a `std.os.linux.IORING_REGISTER` value is expected.
    REGISTER_EVENTFD_ASYNC,

    /// Use `.REGISTER_PROBE` when a `std.os.linux.IORING_REGISTER` value is expected.
    REGISTER_PROBE,

    /// Use `.REGISTER_PERSONALITY` when a `std.os.linux.IORING_REGISTER` value is expected.
    REGISTER_PERSONALITY,

    /// Use `.UNREGISTER_PERSONALITY` when a `std.os.linux.IORING_REGISTER` value is expected.
    UNREGISTER_PERSONALITY,

    /// Use `.REGISTER_RESTRICTIONS` when a `std.os.linux.IORING_REGISTER` value is expected.
    REGISTER_RESTRICTIONS,

    /// Use `.REGISTER_ENABLE_RINGS` when a `std.os.linux.IORING_REGISTER` value is expected.
    REGISTER_ENABLE_RINGS,

    /// Use `.REGISTER_FILES2` when a `std.os.linux.IORING_REGISTER` value is expected.
    REGISTER_FILES2,

    /// Use `.REGISTER_FILES_UPDATE2` when a `std.os.linux.IORING_REGISTER` value is expected.
    REGISTER_FILES_UPDATE2,

    /// Use `.REGISTER_BUFFERS2` when a `std.os.linux.IORING_REGISTER` value is expected.
    REGISTER_BUFFERS2,

    /// Use `.REGISTER_BUFFERS_UPDATE` when a `std.os.linux.IORING_REGISTER` value is expected.
    REGISTER_BUFFERS_UPDATE,

    /// Use `.REGISTER_IOWQ_AFF` when a `std.os.linux.IORING_REGISTER` value is expected.
    REGISTER_IOWQ_AFF,

    /// Use `.UNREGISTER_IOWQ_AFF` when a `std.os.linux.IORING_REGISTER` value is expected.
    UNREGISTER_IOWQ_AFF,

    /// Use `.REGISTER_IOWQ_MAX_WORKERS` when a `std.os.linux.IORING_REGISTER` value is expected.
    REGISTER_IOWQ_MAX_WORKERS,

    /// Use `.REGISTER_RING_FDS` when a `std.os.linux.IORING_REGISTER` value is expected.
    REGISTER_RING_FDS,

    /// Use `.UNREGISTER_RING_FDS` when a `std.os.linux.IORING_REGISTER` value is expected.
    UNREGISTER_RING_FDS,

    /// Use `.REGISTER_PBUF_RING` when a `std.os.linux.IORING_REGISTER` value is expected.
    REGISTER_PBUF_RING,

    /// Use `.UNREGISTER_PBUF_RING` when a `std.os.linux.IORING_REGISTER` value is expected.
    UNREGISTER_PBUF_RING,

    /// Use `.REGISTER_SYNC_CANCEL` when a `std.os.linux.IORING_REGISTER` value is expected.
    REGISTER_SYNC_CANCEL,

    /// Use `.REGISTER_FILE_ALLOC_RANGE` when a `std.os.linux.IORING_REGISTER` value is expected.
    REGISTER_FILE_ALLOC_RANGE,

    /// Use `.REGISTER_PBUF_STATUS` when a `std.os.linux.IORING_REGISTER` value is expected.
    REGISTER_PBUF_STATUS,

    /// Use `.REGISTER_NAPI` when a `std.os.linux.IORING_REGISTER` value is expected.
    REGISTER_NAPI,

    /// Use `.UNREGISTER_NAPI` when a `std.os.linux.IORING_REGISTER` value is expected.
    UNREGISTER_NAPI,

    /// Use `.REGISTER_CLOCK` when a `std.os.linux.IORING_REGISTER` value is expected.
    REGISTER_CLOCK,

    /// Use `.REGISTER_CLONE_BUFFERS` when a `std.os.linux.IORING_REGISTER` value is expected.
    REGISTER_CLONE_BUFFERS,

    /// Use `.REGISTER_SEND_MSG_RING` when a `std.os.linux.IORING_REGISTER` value is expected.
    REGISTER_SEND_MSG_RING,

    /// Use `.REGISTER_ZCRX_IFQ` when a `std.os.linux.IORING_REGISTER` value is expected.
    REGISTER_ZCRX_IFQ,

    /// Use `.REGISTER_RESIZE_RINGS` when a `std.os.linux.IORING_REGISTER` value is expected.
    REGISTER_RESIZE_RINGS,

    /// Use `.REGISTER_MEM_REGION` when a `std.os.linux.IORING_REGISTER` value is expected.
    REGISTER_MEM_REGION,

    /// Use `.REGISTER_USE_REGISTERED_RING` when a `std.os.linux.IORING_REGISTER` value is expected.
    REGISTER_USE_REGISTERED_RING,
  };

  /// io_uring_restriction->opcode values
  pub const IOWQ_CATEGORIES = enum {

    /// Use `.BOUND` when a `std.os.linux.IOWQ_CATEGORIES` value is expected.
    BOUND,

    /// Use `.UNBOUND` when a `std.os.linux.IOWQ_CATEGORIES` value is expected.
    UNBOUND,
  };

  /// deprecated, see struct io_uring_rsrc_update
  pub const io_uring_files_update = struct {

    /// Field of `std.os.linux.io_uring_files_update` with type `u32`.
    offset: u32,

    /// Field of `std.os.linux.io_uring_files_update` with type `u32`.
    resv: u32,

    /// Field of `std.os.linux.io_uring_files_update` with type `u64`.
    fds: u64,
  };

  /// Register a fully sparse file space, rather than pass in an array of all -1 file descriptors.
  pub const IORING_RSRC_REGISTER_SPARSE = 1 << 0;

  /// The `std.os.linux.io_uring_rsrc_register` struct in `std.os.linux`.
  pub const io_uring_rsrc_register = struct {

    /// Field of `std.os.linux.io_uring_rsrc_register` with type `u32`.
    nr: u32,

    /// Field of `std.os.linux.io_uring_rsrc_register` with type `u32`.
    flags: u32,

    /// Field of `std.os.linux.io_uring_rsrc_register` with type `u64`.
    resv2: u64,

    /// Field of `std.os.linux.io_uring_rsrc_register` with type `u64`.
    data: u64,

    /// Field of `std.os.linux.io_uring_rsrc_register` with type `u64`.
    tags: u64,
  };

  /// The `std.os.linux.io_uring_rsrc_update` struct in `std.os.linux`.
  pub const io_uring_rsrc_update = struct {

    /// Field of `std.os.linux.io_uring_rsrc_update` with type `u32`.
    offset: u32,

    /// Field of `std.os.linux.io_uring_rsrc_update` with type `u32`.
    resv: u32,

    /// Field of `std.os.linux.io_uring_rsrc_update` with type `u64`.
    data: u64,
  };

  /// The `std.os.linux.io_uring_rsrc_update2` struct in `std.os.linux`.
  pub const io_uring_rsrc_update2 = struct {

    /// Field of `std.os.linux.io_uring_rsrc_update2` with type `u32`.
    offset: u32,

    /// Field of `std.os.linux.io_uring_rsrc_update2` with type `u32`.
    resv: u32,

    /// Field of `std.os.linux.io_uring_rsrc_update2` with type `u64`.
    data: u64,

    /// Field of `std.os.linux.io_uring_rsrc_update2` with type `u64`.
    tags: u64,

    /// Field of `std.os.linux.io_uring_rsrc_update2` with type `u32`.
    nr: u32,

    /// Field of `std.os.linux.io_uring_rsrc_update2` with type `u32`.
    resv2: u32,
  };

  /// The `std.os.linux.io_uring_notification_slot` struct in `std.os.linux`.
  pub const io_uring_notification_slot = struct {

    /// Field of `std.os.linux.io_uring_notification_slot` with type `u64`.
    tag: u64,

    /// Field of `std.os.linux.io_uring_notification_slot` with type `[3]u64`.
    resv: [3]u64,
  };

  /// The `std.os.linux.io_uring_notification_register` struct in `std.os.linux`.
  pub const io_uring_notification_register = struct {

    /// Field of `std.os.linux.io_uring_notification_register` with type `u32`.
    nr_slots: u32,

    /// Field of `std.os.linux.io_uring_notification_register` with type `u32`.
    resv: u32,

    /// Field of `std.os.linux.io_uring_notification_register` with type `u64`.
    resv2: u64,

    /// Field of `std.os.linux.io_uring_notification_register` with type `u64`.
    data: u64,

    /// Field of `std.os.linux.io_uring_notification_register` with type `u64`.
    resv3: u64,
  };

  /// The `std.os.linux.io_uring_napi` struct in `std.os.linux`.
  pub const io_uring_napi = struct {

    /// Field of `std.os.linux.io_uring_napi` with type `u32`.
    busy_poll_to: u32,

    /// Field of `std.os.linux.io_uring_napi` with type `u8`.
    prefer_busy_poll: u8,

    /// Field of `std.os.linux.io_uring_napi` with type `[3]u8`.
    _pad: [3]u8,

    /// Field of `std.os.linux.io_uring_napi` with type `u64`.
    resv: u64,
  };

  /// Skip updating fd indexes set to this value in the fd table */
  pub const IORING_REGISTER_FILES_SKIP = -2;

  /// Use `std.os.linux.IO_URING_OP_SUPPORTED` from `std.os.linux`. Defined as `1 << 0`.
  pub const IO_URING_OP_SUPPORTED = 1 << 0;

  /// The `std.os.linux.io_uring_probe_op` struct in `std.os.linux`.
  pub const io_uring_probe_op = struct {

    /// Field of `std.os.linux.io_uring_probe_op` with type `IORING_OP`.
    op: IORING_OP,

    /// Field of `std.os.linux.io_uring_probe_op` with type `u8`.
    resv: u8,

    /// IO_URING_OP_* flags
    flags: u16,

    /// Field of `std.os.linux.io_uring_probe_op` with type `u32`.
    resv2: u32,

    /// Call `std.os.linux.io_uring_probe_op.is_supported(self: @This())`. The result type is `bool`.
    pub fn is_supported(self: @This()) bool { unreachable; }
  };

  /// The `std.os.linux.io_uring_probe` struct in `std.os.linux`.
  pub const io_uring_probe = struct {

    /// Last opcode supported
    last_op: IORING_OP,

    /// Length of ops[] array below
    ops_len: u8,

    /// Field of `std.os.linux.io_uring_probe` with type `u16`.
    resv: u16,

    /// Field of `std.os.linux.io_uring_probe` with type `[3]u32`.
    resv2: [3]u32,

    /// Field of `std.os.linux.io_uring_probe` with type `[256]io_uring_probe_op`.
    ops: [256]io_uring_probe_op,

    /// Is the operation supported on the running kernel.
    pub fn is_supported(self: @This(), op: IORING_OP) bool { unreachable; }
  };

  /// The `std.os.linux.io_uring_restriction` struct in `std.os.linux`.
  pub const io_uring_restriction = struct {

    /// Field of `std.os.linux.io_uring_restriction` with type `IORING_RESTRICTION`.
    opcode: IORING_RESTRICTION,

    /// Field of `std.os.linux.io_uring_restriction` with type `u8`.
    resv: u8,

    /// Field of `std.os.linux.io_uring_restriction` with type `[3]u32`.
    resv2: [3]u32,
  };

  /// io_uring_restriction->opcode values
  pub const IORING_RESTRICTION = enum {

    /// Allow an io_uring_register(2) opcode
    REGISTER_OP,

    /// Allow an sqe opcode
    SQE_OP,

    /// Allow sqe flags
    SQE_FLAGS_ALLOWED,

    /// Require sqe flags (these flags must be set on each submission)
    SQE_FLAGS_REQUIRED,
  };

  /// The `std.os.linux.IO_URING_SOCKET_OP` enum in `std.os.linux`.
  pub const IO_URING_SOCKET_OP = enum {

    /// Use `.SIOCIN` when a `std.os.linux.IO_URING_SOCKET_OP` value is expected.
    SIOCIN,

    /// Use `.SIOCOUTQ` when a `std.os.linux.IO_URING_SOCKET_OP` value is expected.
    SIOCOUTQ,

    /// Use `.GETSOCKOPT` when a `std.os.linux.IO_URING_SOCKET_OP` value is expected.
    GETSOCKOPT,

    /// Use `.SETSOCKOPT` when a `std.os.linux.IO_URING_SOCKET_OP` value is expected.
    SETSOCKOPT,
  };

  /// The `std.os.linux.io_uring_buf` struct in `std.os.linux`.
  pub const io_uring_buf = struct {

    /// Field of `std.os.linux.io_uring_buf` with type `u64`.
    addr: u64,

    /// Field of `std.os.linux.io_uring_buf` with type `u32`.
    len: u32,

    /// Field of `std.os.linux.io_uring_buf` with type `u16`.
    bid: u16,

    /// Field of `std.os.linux.io_uring_buf` with type `u16`.
    resv: u16,
  };

  /// The `std.os.linux.io_uring_buf_ring` struct in `std.os.linux`.
  pub const io_uring_buf_ring = struct {

    /// Field of `std.os.linux.io_uring_buf_ring` with type `u64`.
    resv1: u64,

    /// Field of `std.os.linux.io_uring_buf_ring` with type `u32`.
    resv2: u32,

    /// Field of `std.os.linux.io_uring_buf_ring` with type `u16`.
    resv3: u16,

    /// Field of `std.os.linux.io_uring_buf_ring` with type `u16`.
    tail: u16,
  };

  /// argument for IORING_(UN)REGISTER_PBUF_RING
  pub const io_uring_buf_reg = struct {

    /// Field of `std.os.linux.io_uring_buf_reg` with type `u64`.
    ring_addr: u64,

    /// Field of `std.os.linux.io_uring_buf_reg` with type `u32`.
    ring_entries: u32,

    /// Field of `std.os.linux.io_uring_buf_reg` with type `u16`.
    bgid: u16,

    /// Field of `std.os.linux.io_uring_buf_reg` with type `Flags`.
    flags: Flags,

    /// Field of `std.os.linux.io_uring_buf_reg` with type `[3]u64`.
    resv: [3]u64,

    /// The `std.os.linux.io_uring_buf_reg.Flags` struct in `std.os.linux.io_uring_buf_reg`.
    pub const Flags = struct {

      /// Field of `std.os.linux.io_uring_buf_reg.Flags` with type `u1`. Defaults to `0`.
      _0: u1,

      /// Incremental buffer consumption.
      inc: bool,

      /// Field of `std.os.linux.io_uring_buf_reg.Flags` with type `u14`. Defaults to `0`.
      _: u14,
    };
  };

  /// The `std.os.linux.io_uring_getevents_arg` struct in `std.os.linux`.
  pub const io_uring_getevents_arg = struct {

    /// Field of `std.os.linux.io_uring_getevents_arg` with type `u64`.
    sigmask: u64,

    /// Field of `std.os.linux.io_uring_getevents_arg` with type `u32`.
    sigmask_sz: u32,

    /// Field of `std.os.linux.io_uring_getevents_arg` with type `u32`.
    pad: u32,

    /// Field of `std.os.linux.io_uring_getevents_arg` with type `u64`.
    ts: u64,
  };

  /// Argument for IORING_REGISTER_SYNC_CANCEL
  pub const io_uring_sync_cancel_reg = struct {

    /// Field of `std.os.linux.io_uring_sync_cancel_reg` with type `u64`.
    addr: u64,

    /// Field of `std.os.linux.io_uring_sync_cancel_reg` with type `i32`.
    fd: i32,

    /// Field of `std.os.linux.io_uring_sync_cancel_reg` with type `u32`.
    flags: u32,

    /// Field of `std.os.linux.io_uring_sync_cancel_reg` with type `kernel_timespec`.
    timeout: kernel_timespec,

    /// Field of `std.os.linux.io_uring_sync_cancel_reg` with type `[4]u64`.
    pad: [4]u64,
  };

  /// Argument for IORING_REGISTER_FILE_ALLOC_RANGE
  /// The range is specified as [off, off + len)
  pub const io_uring_file_index_range = struct {

    /// Field of `std.os.linux.io_uring_file_index_range` with type `u32`.
    off: u32,

    /// Field of `std.os.linux.io_uring_file_index_range` with type `u32`.
    len: u32,

    /// Field of `std.os.linux.io_uring_file_index_range` with type `u64`.
    resv: u64,
  };

  /// The `std.os.linux.io_uring_recvmsg_out` struct in `std.os.linux`.
  pub const io_uring_recvmsg_out = struct {

    /// Field of `std.os.linux.io_uring_recvmsg_out` with type `u32`.
    namelen: u32,

    /// Field of `std.os.linux.io_uring_recvmsg_out` with type `u32`.
    controllen: u32,

    /// Field of `std.os.linux.io_uring_recvmsg_out` with type `u32`.
    payloadlen: u32,

    /// Field of `std.os.linux.io_uring_recvmsg_out` with type `u32`.
    flags: u32,
  };

  /// The `std.os.linux.utsname` struct in `std.os.linux`.
  pub const utsname = struct {

    /// Field of `std.os.linux.utsname` with type `[64:0]u8`.
    sysname: [64:0]u8,

    /// Field of `std.os.linux.utsname` with type `[64:0]u8`.
    nodename: [64:0]u8,

    /// Field of `std.os.linux.utsname` with type `[64:0]u8`.
    release: [64:0]u8,

    /// Field of `std.os.linux.utsname` with type `[64:0]u8`.
    version: [64:0]u8,

    /// Field of `std.os.linux.utsname` with type `[64:0]u8`.
    machine: [64:0]u8,

    /// Field of `std.os.linux.utsname` with type `[64:0]u8`.
    domainname: [64:0]u8,
  };

  /// Use `std.os.linux.HOST_NAME_MAX` from `std.os.linux`. Defined as `64`.
  pub const HOST_NAME_MAX = 64;

  /// The `std.os.linux.STATX` struct in `std.os.linux`.
  pub const STATX = struct {

    /// Want `mode & S.IFMT`.
    TYPE: bool,

    /// Want `mode & ~S.IFMT`.
    MODE: bool,

    /// Want the `nlink` member.
    NLINK: bool,

    /// Want the `uid` member.
    UID: bool,

    /// Want the `gid` member.
    GID: bool,

    /// Want the `atime` member.
    ATIME: bool,

    /// Want the `mtime` member.
    MTIME: bool,

    /// Want the `ctime` member.
    CTIME: bool,

    /// Want the `ino` member.
    INO: bool,

    /// Want the `size` member.
    SIZE: bool,

    /// Want the `blocks` member.
    BLOCKS: bool,

    /// Want the `btime` member.
    BTIME: bool,

    /// Want the `mnt_id` member.
    MNT_ID: bool,

    /// Want the `dio_mem_align` and `dio_offset_align` members.
    DIOALIGN: bool,

    /// Want the `stx_mnt_id` member.
    MNT_ID_UNIQUE: bool,

    /// Want the `sub` member.
    SUBVOL: bool,

    /// Want the `atomic_write_unit_min`, `atomic_write_unit_max` and
    /// `atomic_write_segments_max` members.
    WRITE_ATOMIC: bool,

    /// Want the `dio_read_offset_align` member.
    DIO_READ_ALIGN: bool,

    /// Field of `std.os.linux.STATX` with type `u13`. Defaults to `0`.
    __pad: u13,

    /// Reserved for future expansion; must not be set.
    __RESERVED: bool,

    /// Use `std.os.linux.STATX.BASIC_STATS` from `std.os.linux.STATX`. Defined as `@bitCast(@as(u32, 0x7ff))`.
    pub const BASIC_STATS: STATX = @bitCast(@as(u32, 0x7ff));
  };

  /// Attributes about the state or features of a file as a bitmask.
  /// Flags marked [I] correspond to the `FS_IOC_SETFLAGS` values semantically.
  /// See [FS_IOC_SETFLAGS(2const)](https://man7.org/linux/man-pages/man2/FS_IOC_GETFLAGS.2const.html)
  /// for more.
  pub const STATX_ATTR = struct {

    /// Field of `std.os.linux.STATX_ATTR` with type `u3`. Defaults to `0`.
    __pad1: u3,

    /// [I] File is compressed by the fs.
    COMPRESSED: bool,

    /// Field of `std.os.linux.STATX_ATTR` with type `u1`. Defaults to `0`.
    __pad2: u1,

    /// [I] File is marked immutable.
    IMMUTABLE: bool,

    /// [I] File is append-only.
    APPEND: bool,

    /// [I] File is not to be dumped.
    NODUMP: bool,

    /// [I] File requires a key to decrypt in the filesystem.
    ENCRYPTED: bool,

    /// File names a directory that triggers an automount.
    AUTOMOUNT: bool,

    /// File names the root of a mount.
    MOUNT_ROOT: bool,

    /// [I] File is protected by the `dm-verity` device.
    VERITY: bool,

    /// File is currently in the CPU direct access state.
    /// Does not correspond to the per-inode DAX flag that some filesystems support.
    DAX: bool,

    /// File supports atomic write operations.
    WRITE_ATOMIC: bool,

    /// Field of `std.os.linux.STATX_ATTR` with type `u50`. Defaults to `0`.
    __pad3: u50,
  };

  /// The `std.os.linux.statx_timestamp` struct in `std.os.linux`.
  pub const statx_timestamp = struct {

    /// Number of seconds before or after `1970-01-01T00:00:00Z`.
    sec: i64,

    /// Number of nanoseconds (0..999,999,999) after `sec`.
    nsec: u32,

    /// Field of `std.os.linux.statx_timestamp` with type `u32`.
    __pad1: u32,
  };

  /// Renamed to `Statx` to not conflict with the `statx` function.
  pub const Statx = struct {

    /// Mask of bits indicating filled fields. Updated with what information
    /// the kernel returned. Callers must check this field since support varies
    /// by kernel version and filesystem.
    mask: STATX,

    /// Block size for filesystem I/O.
    blksize: u32,

    /// Extra file attribute indicators.
    attributes: STATX_ATTR,

    /// Number of hard links.
    nlink: u32,

    /// User ID of owner.
    uid: uid_t,

    /// Group ID of owner.
    gid: gid_t,

    /// File type and mode.
    mode: u16,

    /// Field of `std.os.linux.Statx` with type `u16`.
    __spare0: u16,

    /// Inode number.
    ino: u64,

    /// Total size in bytes.
    size: u64,

    /// Number of 512B blocks allocated.
    blocks: u64,

    /// Mask to show what's supported in `attributes`.
    attributes_mask: STATX_ATTR,

    /// Last access file timestamp.
    atime: statx_timestamp,

    /// Creation file timestamp.
    btime: statx_timestamp,

    /// Last status change file timestamp.
    ctime: statx_timestamp,

    /// Last modification file timestamp.
    mtime: statx_timestamp,

    /// Major ID, if this file represents a device.
    rdev_major: u32,

    /// Minor ID, if this file represents a device.
    rdev_minor: u32,

    /// Major ID of the device containing the filesystem where this file resides.
    dev_major: u32,

    /// Minor ID of the device containing the filesystem where this file resides.
    dev_minor: u32,

    /// Mount ID
    mnt_id: u64,

    /// Memory buffer alignment for direct I/O.
    dio_mem_align: u32,

    /// File offset alignment for direct I/O.
    dio_offset_align: u32,

    /// Subvolume identifier.
    subvol: u64,

    /// Min atomic write unit in bytes.
    atomic_write_unit_min: u32,

    /// Max atomic write unit in bytes.
    atomic_write_unit_max: u32,

    /// Max atomic write segment count.
    atomic_write_segments_max: u32,

    /// File offset alignment for direct I/O reads.
    dio_read_offset_align: u32,

    /// Optimised max atomic write unit in bytes.
    atomic_write_unit_max_opt: u32,

    /// Field of `std.os.linux.Statx` with type `[1]u32`.
    __spare2: [1]u32,

    /// Field of `std.os.linux.Statx` with type `[8]u64`.
    __spare3: [8]u64,
  };

  /// The `std.os.linux.addrinfo` struct in `std.os.linux`.
  pub const addrinfo = struct {

    /// Field of `std.os.linux.addrinfo` with type `AI`.
    flags: AI,

    /// Field of `std.os.linux.addrinfo` with type `i32`.
    family: i32,

    /// Field of `std.os.linux.addrinfo` with type `i32`.
    socktype: i32,

    /// Field of `std.os.linux.addrinfo` with type `i32`.
    protocol: i32,

    /// Field of `std.os.linux.addrinfo` with type `socklen_t`.
    addrlen: socklen_t,

    /// Field of `std.os.linux.addrinfo` with type `?*sockaddr`.
    addr: ?*sockaddr,

    /// Field of `std.os.linux.addrinfo` with type `?[*:0]u8`.
    canonname: ?[*:0]u8,

    /// Field of `std.os.linux.addrinfo` with type `?*addrinfo`.
    next: ?*addrinfo,
  };

  /// The `std.os.linux.AI` struct in `std.os.linux`.
  pub const AI = struct {

    /// Field of `std.os.linux.AI` with type `bool`. Defaults to `false`.
    PASSIVE: bool,

    /// Field of `std.os.linux.AI` with type `bool`. Defaults to `false`.
    CANONNAME: bool,

    /// Field of `std.os.linux.AI` with type `bool`. Defaults to `false`.
    NUMERICHOST: bool,

    /// Field of `std.os.linux.AI` with type `bool`. Defaults to `false`.
    V4MAPPED: bool,

    /// Field of `std.os.linux.AI` with type `bool`. Defaults to `false`.
    ALL: bool,

    /// Field of `std.os.linux.AI` with type `bool`. Defaults to `false`.
    ADDRCONFIG: bool,

    /// Field of `std.os.linux.AI` with type `u4`. Defaults to `0`.
    _6: u4,

    /// Field of `std.os.linux.AI` with type `bool`. Defaults to `false`.
    NUMERICSERV: bool,

    /// Field of `std.os.linux.AI` with type `u21`. Defaults to `0`.
    _: u21,
  };

  /// Use `std.os.linux.IPPORT_RESERVED` from `std.os.linux`. Defined as `1024`.
  pub const IPPORT_RESERVED = 1024;

  /// The `std.os.linux.IPPROTO` struct in `std.os.linux`.
  pub const IPPROTO = struct {

    /// Use `std.os.linux.IPPROTO.IP` from `std.os.linux.IPPROTO`. Defined as `0`.
    pub const IP = 0;

    /// Use `std.os.linux.IPPROTO.HOPOPTS` from `std.os.linux.IPPROTO`. Defined as `0`.
    pub const HOPOPTS = 0;

    /// Use `std.os.linux.IPPROTO.ICMP` from `std.os.linux.IPPROTO`. Defined as `1`.
    pub const ICMP = 1;

    /// Use `std.os.linux.IPPROTO.IGMP` from `std.os.linux.IPPROTO`. Defined as `2`.
    pub const IGMP = 2;

    /// Use `std.os.linux.IPPROTO.IPIP` from `std.os.linux.IPPROTO`. Defined as `4`.
    pub const IPIP = 4;

    /// Use `std.os.linux.IPPROTO.TCP` from `std.os.linux.IPPROTO`. Defined as `6`.
    pub const TCP = 6;

    /// Use `std.os.linux.IPPROTO.EGP` from `std.os.linux.IPPROTO`. Defined as `8`.
    pub const EGP = 8;

    /// Use `std.os.linux.IPPROTO.PUP` from `std.os.linux.IPPROTO`. Defined as `12`.
    pub const PUP = 12;

    /// Use `std.os.linux.IPPROTO.UDP` from `std.os.linux.IPPROTO`. Defined as `17`.
    pub const UDP = 17;

    /// Use `std.os.linux.IPPROTO.IDP` from `std.os.linux.IPPROTO`. Defined as `22`.
    pub const IDP = 22;

    /// Use `std.os.linux.IPPROTO.TP` from `std.os.linux.IPPROTO`. Defined as `29`.
    pub const TP = 29;

    /// Use `std.os.linux.IPPROTO.DCCP` from `std.os.linux.IPPROTO`. Defined as `33`.
    pub const DCCP = 33;

    /// Use `std.os.linux.IPPROTO.IPV6` from `std.os.linux.IPPROTO`. Defined as `41`.
    pub const IPV6 = 41;

    /// Use `std.os.linux.IPPROTO.ROUTING` from `std.os.linux.IPPROTO`. Defined as `43`.
    pub const ROUTING = 43;

    /// Use `std.os.linux.IPPROTO.FRAGMENT` from `std.os.linux.IPPROTO`. Defined as `44`.
    pub const FRAGMENT = 44;

    /// Use `std.os.linux.IPPROTO.RSVP` from `std.os.linux.IPPROTO`. Defined as `46`.
    pub const RSVP = 46;

    /// Use `std.os.linux.IPPROTO.GRE` from `std.os.linux.IPPROTO`. Defined as `47`.
    pub const GRE = 47;

    /// Use `std.os.linux.IPPROTO.ESP` from `std.os.linux.IPPROTO`. Defined as `50`.
    pub const ESP = 50;

    /// Use `std.os.linux.IPPROTO.AH` from `std.os.linux.IPPROTO`. Defined as `51`.
    pub const AH = 51;

    /// Use `std.os.linux.IPPROTO.ICMPV6` from `std.os.linux.IPPROTO`. Defined as `58`.
    pub const ICMPV6 = 58;

    /// Use `std.os.linux.IPPROTO.NONE` from `std.os.linux.IPPROTO`. Defined as `59`.
    pub const NONE = 59;

    /// Use `std.os.linux.IPPROTO.DSTOPTS` from `std.os.linux.IPPROTO`. Defined as `60`.
    pub const DSTOPTS = 60;

    /// Use `std.os.linux.IPPROTO.MTP` from `std.os.linux.IPPROTO`. Defined as `92`.
    pub const MTP = 92;

    /// Use `std.os.linux.IPPROTO.BEETPH` from `std.os.linux.IPPROTO`. Defined as `94`.
    pub const BEETPH = 94;

    /// Use `std.os.linux.IPPROTO.ENCAP` from `std.os.linux.IPPROTO`. Defined as `98`.
    pub const ENCAP = 98;

    /// Use `std.os.linux.IPPROTO.PIM` from `std.os.linux.IPPROTO`. Defined as `103`.
    pub const PIM = 103;

    /// Use `std.os.linux.IPPROTO.COMP` from `std.os.linux.IPPROTO`. Defined as `108`.
    pub const COMP = 108;

    /// Use `std.os.linux.IPPROTO.SCTP` from `std.os.linux.IPPROTO`. Defined as `132`.
    pub const SCTP = 132;

    /// Use `std.os.linux.IPPROTO.MH` from `std.os.linux.IPPROTO`. Defined as `135`.
    pub const MH = 135;

    /// Use `std.os.linux.IPPROTO.UDPLITE` from `std.os.linux.IPPROTO`. Defined as `136`.
    pub const UDPLITE = 136;

    /// Use `std.os.linux.IPPROTO.MPLS` from `std.os.linux.IPPROTO`. Defined as `137`.
    pub const MPLS = 137;

    /// Use `std.os.linux.IPPROTO.RAW` from `std.os.linux.IPPROTO`. Defined as `255`.
    pub const RAW = 255;

    /// Use `std.os.linux.IPPROTO.MAX` from `std.os.linux.IPPROTO`. Defined as `256`.
    pub const MAX = 256;
  };

  /// The `std.os.linux.tcp_repair_opt` struct in `std.os.linux`.
  pub const tcp_repair_opt = struct {

    /// Field of `std.os.linux.tcp_repair_opt` with type `u32`.
    opt_code: u32,

    /// Field of `std.os.linux.tcp_repair_opt` with type `u32`.
    opt_val: u32,
  };

  /// The `std.os.linux.tcp_repair_window` struct in `std.os.linux`.
  pub const tcp_repair_window = struct {

    /// Field of `std.os.linux.tcp_repair_window` with type `u32`.
    snd_wl1: u32,

    /// Field of `std.os.linux.tcp_repair_window` with type `u32`.
    snd_wnd: u32,

    /// Field of `std.os.linux.tcp_repair_window` with type `u32`.
    max_window: u32,

    /// Field of `std.os.linux.tcp_repair_window` with type `u32`.
    rcv_wnd: u32,

    /// Field of `std.os.linux.tcp_repair_window` with type `u32`.
    rcv_wup: u32,
  };

  /// The `std.os.linux.TcpRepairOption` enum in `std.os.linux`.
  pub const TcpRepairOption = enum {

    /// Use `.TCP_NO_QUEUE` when a `std.os.linux.TcpRepairOption` value is expected.
    TCP_NO_QUEUE,

    /// Use `.TCP_RECV_QUEUE` when a `std.os.linux.TcpRepairOption` value is expected.
    TCP_RECV_QUEUE,

    /// Use `.TCP_SEND_QUEUE` when a `std.os.linux.TcpRepairOption` value is expected.
    TCP_SEND_QUEUE,

    /// Use `.TCP_QUEUES_NR` when a `std.os.linux.TcpRepairOption` value is expected.
    TCP_QUEUES_NR,
  };

  /// why fastopen failed from client perspective
  pub const tcp_fastopen_client_fail = enum {

    /// catch-all
    TFO_STATUS_UNSPEC,

    /// if not in TFO_CLIENT_NO_COOKIE mode
    TFO_COOKIE_UNAVAILABLE,

    /// SYN-ACK did not ack SYN data
    TFO_DATA_NOT_ACKED,

    /// SYN-ACK did not ack SYN data after timeout
    TFO_SYN_RETRANSMITTED,
  };

  /// for TCP_INFO socket option
  pub const TCPI_OPT_TIMESTAMPS = 1;

  /// Use `std.os.linux.TCPI_OPT_SACK` from `std.os.linux`. Defined as `2`.
  pub const TCPI_OPT_SACK = 2;

  /// Use `std.os.linux.TCPI_OPT_WSCALE` from `std.os.linux`. Defined as `4`.
  pub const TCPI_OPT_WSCALE = 4;

  /// ECN was negotiated at TCP session init
  pub const TCPI_OPT_ECN = 8;

  /// we received at least one packet with ECT
  pub const TCPI_OPT_ECN_SEEN = 16;

  /// SYN-ACK acked data in SYN sent or rcvd
  pub const TCPI_OPT_SYN_DATA = 32;

  /// Use `std.os.linux.nfds_t` from `std.os.linux`. Defined as `usize`.
  pub const nfds_t = usize;

  /// The `std.os.linux.pollfd` struct in `std.os.linux`.
  pub const pollfd = struct {

    /// Field of `std.os.linux.pollfd` with type `fd_t`.
    fd: fd_t,

    /// Field of `std.os.linux.pollfd` with type `i16`.
    events: i16,

    /// Field of `std.os.linux.pollfd` with type `i16`. Defaults to `undefined`.
    revents: i16,
  };

  /// The `std.os.linux.POLL` struct in `std.os.linux`.
  pub const POLL = struct {

    /// Use `std.os.linux.POLL.IN` from `std.os.linux.POLL`. Defined as `0x001`.
    pub const IN = 0x001;

    /// Use `std.os.linux.POLL.PRI` from `std.os.linux.POLL`. Defined as `0x002`.
    pub const PRI = 0x002;

    /// Use `std.os.linux.POLL.OUT` from `std.os.linux.POLL`. Defined as `0x004`.
    pub const OUT = 0x004;

    /// Use `std.os.linux.POLL.ERR` from `std.os.linux.POLL`. Defined as `0x008`.
    pub const ERR = 0x008;

    /// Use `std.os.linux.POLL.HUP` from `std.os.linux.POLL`. Defined as `0x010`.
    pub const HUP = 0x010;

    /// Use `std.os.linux.POLL.NVAL` from `std.os.linux.POLL`. Defined as `0x020`.
    pub const NVAL = 0x020;

    /// Use `std.os.linux.POLL.RDNORM` from `std.os.linux.POLL`. Defined as `0x040`.
    pub const RDNORM = 0x040;

    /// Use `std.os.linux.POLL.RDBAND` from `std.os.linux.POLL`. Defined as `0x080`.
    pub const RDBAND = 0x080;
  };

  /// Use `std.os.linux.HUGETLB_FLAG_ENCODE_SHIFT` from `std.os.linux`. Defined as `26`.
  pub const HUGETLB_FLAG_ENCODE_SHIFT = 26;

  /// Use `std.os.linux.HUGETLB_FLAG_ENCODE_MASK` from `std.os.linux`. Defined as `0x3f`.
  pub const HUGETLB_FLAG_ENCODE_MASK = 0x3f;

  /// Use `std.os.linux.HUGETLB_FLAG_ENCODE_64KB` from `std.os.linux`. Defined as `16 << HUGETLB_FLAG_ENCODE_SHIFT`.
  pub const HUGETLB_FLAG_ENCODE_64KB = 16 << HUGETLB_FLAG_ENCODE_SHIFT;

  /// Use `std.os.linux.HUGETLB_FLAG_ENCODE_512KB` from `std.os.linux`. Defined as `19 << HUGETLB_FLAG_ENCODE_SHIFT`.
  pub const HUGETLB_FLAG_ENCODE_512KB = 19 << HUGETLB_FLAG_ENCODE_SHIFT;

  /// Use `std.os.linux.HUGETLB_FLAG_ENCODE_1MB` from `std.os.linux`. Defined as `20 << HUGETLB_FLAG_ENCODE_SHIFT`.
  pub const HUGETLB_FLAG_ENCODE_1MB = 20 << HUGETLB_FLAG_ENCODE_SHIFT;

  /// Use `std.os.linux.HUGETLB_FLAG_ENCODE_2MB` from `std.os.linux`. Defined as `21 << HUGETLB_FLAG_ENCODE_SHIFT`.
  pub const HUGETLB_FLAG_ENCODE_2MB = 21 << HUGETLB_FLAG_ENCODE_SHIFT;

  /// Use `std.os.linux.HUGETLB_FLAG_ENCODE_8MB` from `std.os.linux`. Defined as `23 << HUGETLB_FLAG_ENCODE_SHIFT`.
  pub const HUGETLB_FLAG_ENCODE_8MB = 23 << HUGETLB_FLAG_ENCODE_SHIFT;

  /// Use `std.os.linux.HUGETLB_FLAG_ENCODE_16MB` from `std.os.linux`. Defined as `24 << HUGETLB_FLAG_ENCODE_SHIFT`.
  pub const HUGETLB_FLAG_ENCODE_16MB = 24 << HUGETLB_FLAG_ENCODE_SHIFT;

  /// Use `std.os.linux.HUGETLB_FLAG_ENCODE_32MB` from `std.os.linux`. Defined as `25 << HUGETLB_FLAG_ENCODE_SHIFT`.
  pub const HUGETLB_FLAG_ENCODE_32MB = 25 << HUGETLB_FLAG_ENCODE_SHIFT;

  /// Use `std.os.linux.HUGETLB_FLAG_ENCODE_256MB` from `std.os.linux`. Defined as `28 << HUGETLB_FLAG_ENCODE_SHIFT`.
  pub const HUGETLB_FLAG_ENCODE_256MB = 28 << HUGETLB_FLAG_ENCODE_SHIFT;

  /// Use `std.os.linux.HUGETLB_FLAG_ENCODE_512MB` from `std.os.linux`. Defined as `29 << HUGETLB_FLAG_ENCODE_SHIFT`.
  pub const HUGETLB_FLAG_ENCODE_512MB = 29 << HUGETLB_FLAG_ENCODE_SHIFT;

  /// Use `std.os.linux.HUGETLB_FLAG_ENCODE_1GB` from `std.os.linux`. Defined as `30 << HUGETLB_FLAG_ENCODE_SHIFT`.
  pub const HUGETLB_FLAG_ENCODE_1GB = 30 << HUGETLB_FLAG_ENCODE_SHIFT;

  /// Use `std.os.linux.HUGETLB_FLAG_ENCODE_2GB` from `std.os.linux`. Defined as `31 << HUGETLB_FLAG_ENCODE_SHIFT`.
  pub const HUGETLB_FLAG_ENCODE_2GB = 31 << HUGETLB_FLAG_ENCODE_SHIFT;

  /// Use `std.os.linux.HUGETLB_FLAG_ENCODE_16GB` from `std.os.linux`. Defined as `34 << HUGETLB_FLAG_ENCODE_SHIFT`.
  pub const HUGETLB_FLAG_ENCODE_16GB = 34 << HUGETLB_FLAG_ENCODE_SHIFT;

  /// The `std.os.linux.MFD` struct in `std.os.linux`.
  pub const MFD = struct {

    /// Use `std.os.linux.MFD.CLOEXEC` from `std.os.linux.MFD`. Defined as `0x0001`.
    pub const CLOEXEC = 0x0001;

    /// Use `std.os.linux.MFD.ALLOW_SEALING` from `std.os.linux.MFD`. Defined as `0x0002`.
    pub const ALLOW_SEALING = 0x0002;

    /// Use `std.os.linux.MFD.HUGETLB` from `std.os.linux.MFD`. Defined as `0x0004`.
    pub const HUGETLB = 0x0004;

    /// Use `std.os.linux.MFD.ALL_FLAGS` from `std.os.linux.MFD`. Defined as `CLOEXEC | ALLOW_SEALING | HUGETLB`.
    pub const ALL_FLAGS = CLOEXEC | ALLOW_SEALING | HUGETLB;

    /// Use `std.os.linux.MFD.HUGE_SHIFT` from `std.os.linux.MFD`. Defined as `HUGETLB_FLAG_ENCODE_SHIFT`.
    pub const HUGE_SHIFT = HUGETLB_FLAG_ENCODE_SHIFT;

    /// Use `std.os.linux.MFD.HUGE_MASK` from `std.os.linux.MFD`. Defined as `HUGETLB_FLAG_ENCODE_MASK`.
    pub const HUGE_MASK = HUGETLB_FLAG_ENCODE_MASK;

    /// Use `std.os.linux.MFD.HUGE_64KB` from `std.os.linux.MFD`. Defined as `HUGETLB_FLAG_ENCODE_64KB`.
    pub const HUGE_64KB = HUGETLB_FLAG_ENCODE_64KB;

    /// Use `std.os.linux.MFD.HUGE_512KB` from `std.os.linux.MFD`. Defined as `HUGETLB_FLAG_ENCODE_512KB`.
    pub const HUGE_512KB = HUGETLB_FLAG_ENCODE_512KB;

    /// Use `std.os.linux.MFD.HUGE_1MB` from `std.os.linux.MFD`. Defined as `HUGETLB_FLAG_ENCODE_1MB`.
    pub const HUGE_1MB = HUGETLB_FLAG_ENCODE_1MB;

    /// Use `std.os.linux.MFD.HUGE_2MB` from `std.os.linux.MFD`. Defined as `HUGETLB_FLAG_ENCODE_2MB`.
    pub const HUGE_2MB = HUGETLB_FLAG_ENCODE_2MB;

    /// Use `std.os.linux.MFD.HUGE_8MB` from `std.os.linux.MFD`. Defined as `HUGETLB_FLAG_ENCODE_8MB`.
    pub const HUGE_8MB = HUGETLB_FLAG_ENCODE_8MB;

    /// Use `std.os.linux.MFD.HUGE_16MB` from `std.os.linux.MFD`. Defined as `HUGETLB_FLAG_ENCODE_16MB`.
    pub const HUGE_16MB = HUGETLB_FLAG_ENCODE_16MB;

    /// Use `std.os.linux.MFD.HUGE_32MB` from `std.os.linux.MFD`. Defined as `HUGETLB_FLAG_ENCODE_32MB`.
    pub const HUGE_32MB = HUGETLB_FLAG_ENCODE_32MB;

    /// Use `std.os.linux.MFD.HUGE_256MB` from `std.os.linux.MFD`. Defined as `HUGETLB_FLAG_ENCODE_256MB`.
    pub const HUGE_256MB = HUGETLB_FLAG_ENCODE_256MB;

    /// Use `std.os.linux.MFD.HUGE_512MB` from `std.os.linux.MFD`. Defined as `HUGETLB_FLAG_ENCODE_512MB`.
    pub const HUGE_512MB = HUGETLB_FLAG_ENCODE_512MB;

    /// Use `std.os.linux.MFD.HUGE_1GB` from `std.os.linux.MFD`. Defined as `HUGETLB_FLAG_ENCODE_1GB`.
    pub const HUGE_1GB = HUGETLB_FLAG_ENCODE_1GB;

    /// Use `std.os.linux.MFD.HUGE_2GB` from `std.os.linux.MFD`. Defined as `HUGETLB_FLAG_ENCODE_2GB`.
    pub const HUGE_2GB = HUGETLB_FLAG_ENCODE_2GB;

    /// Use `std.os.linux.MFD.HUGE_16GB` from `std.os.linux.MFD`. Defined as `HUGETLB_FLAG_ENCODE_16GB`.
    pub const HUGE_16GB = HUGETLB_FLAG_ENCODE_16GB;
  };

  /// The `std.os.linux.rusage` struct in `std.os.linux`.
  pub const rusage = struct {

    /// Field of `std.os.linux.rusage` with type `timeval`.
    utime: timeval,

    /// Field of `std.os.linux.rusage` with type `timeval`.
    stime: timeval,

    /// Field of `std.os.linux.rusage` with type `isize`.
    maxrss: isize,

    /// Field of `std.os.linux.rusage` with type `isize`.
    ixrss: isize,

    /// Field of `std.os.linux.rusage` with type `isize`.
    idrss: isize,

    /// Field of `std.os.linux.rusage` with type `isize`.
    isrss: isize,

    /// Field of `std.os.linux.rusage` with type `isize`.
    minflt: isize,

    /// Field of `std.os.linux.rusage` with type `isize`.
    majflt: isize,

    /// Field of `std.os.linux.rusage` with type `isize`.
    nswap: isize,

    /// Field of `std.os.linux.rusage` with type `isize`.
    inblock: isize,

    /// Field of `std.os.linux.rusage` with type `isize`.
    oublock: isize,

    /// Field of `std.os.linux.rusage` with type `isize`.
    msgsnd: isize,

    /// Field of `std.os.linux.rusage` with type `isize`.
    msgrcv: isize,

    /// Field of `std.os.linux.rusage` with type `isize`.
    nsignals: isize,

    /// Field of `std.os.linux.rusage` with type `isize`.
    nvcsw: isize,

    /// Field of `std.os.linux.rusage` with type `isize`.
    nivcsw: isize,

    /// Field of `std.os.linux.rusage` with type `[16]isize`. Defaults to `@splat(0)`.
    __reserved: [16]isize,

    /// Use `std.os.linux.rusage.SELF` from `std.os.linux.rusage`. Defined as `0`.
    pub const SELF = 0;

    /// Use `std.os.linux.rusage.CHILDREN` from `std.os.linux.rusage`. Defined as `-1`.
    pub const CHILDREN = -1;

    /// Use `std.os.linux.rusage.THREAD` from `std.os.linux.rusage`. Defined as `1`.
    pub const THREAD = 1;
  };

  /// Use `std.os.linux.NCC` from `std.os.linux`. Defined as `if (is_ppc) 10 else 8`.
  pub const NCC = if (is_ppc) 10 else 8;

  /// Use `std.os.linux.NCCS` from `std.os.linux`. See `linux.zig` for the target-specific definition.
  pub const NCCS = undefined;

  /// The `std.os.linux.speed_t` enum in `std.os.linux`.
  pub const speed_t = enum {

    /// Use `.B0` when a `std.os.linux.speed_t` value is expected.
    B0,

    /// Use `.B50` when a `std.os.linux.speed_t` value is expected.
    B50,

    /// Use `.B75` when a `std.os.linux.speed_t` value is expected.
    B75,

    /// Use `.B110` when a `std.os.linux.speed_t` value is expected.
    B110,

    /// Use `.B134` when a `std.os.linux.speed_t` value is expected.
    B134,

    /// Use `.B150` when a `std.os.linux.speed_t` value is expected.
    B150,

    /// Use `.B200` when a `std.os.linux.speed_t` value is expected.
    B200,

    /// Use `.B300` when a `std.os.linux.speed_t` value is expected.
    B300,

    /// Use `.B600` when a `std.os.linux.speed_t` value is expected.
    B600,

    /// Use `.B1200` when a `std.os.linux.speed_t` value is expected.
    B1200,

    /// Use `.B1800` when a `std.os.linux.speed_t` value is expected.
    B1800,

    /// Use `.B2400` when a `std.os.linux.speed_t` value is expected.
    B2400,

    /// Use `.B4800` when a `std.os.linux.speed_t` value is expected.
    B4800,

    /// Use `.B9600` when a `std.os.linux.speed_t` value is expected.
    B9600,

    /// Use `.B19200` when a `std.os.linux.speed_t` value is expected.
    B19200,

    /// Use `.B38400` when a `std.os.linux.speed_t` value is expected.
    B38400,

    /// Use `.B57600` when a `std.os.linux.speed_t` value is expected.
    B57600,

    /// Use `.B115200` when a `std.os.linux.speed_t` value is expected.
    B115200,

    /// Use `.B230400` when a `std.os.linux.speed_t` value is expected.
    B230400,

    /// Use `.B460800` when a `std.os.linux.speed_t` value is expected.
    B460800,

    /// Use `.B500000` when a `std.os.linux.speed_t` value is expected.
    B500000,

    /// Use `.B576000` when a `std.os.linux.speed_t` value is expected.
    B576000,

    /// Use `.B921600` when a `std.os.linux.speed_t` value is expected.
    B921600,

    /// Use `.B1000000` when a `std.os.linux.speed_t` value is expected.
    B1000000,

    /// Use `.B1152000` when a `std.os.linux.speed_t` value is expected.
    B1152000,

    /// Use `.B1500000` when a `std.os.linux.speed_t` value is expected.
    B1500000,

    /// Use `.B2000000` when a `std.os.linux.speed_t` value is expected.
    B2000000,

    /// Use `.B2500000` when a `std.os.linux.speed_t` value is expected.
    B2500000,

    /// Use `.B3000000` when a `std.os.linux.speed_t` value is expected.
    B3000000,

    /// Use `.B3500000` when a `std.os.linux.speed_t` value is expected.
    B3500000,

    /// Use `.B4000000` when a `std.os.linux.speed_t` value is expected.
    B4000000,

    /// Use `std.os.linux.speed_t.EXTA` from `std.os.linux.speed_t`. Defined as `speed_t.B19200`.
    pub const EXTA = speed_t.B19200;

    /// Use `std.os.linux.speed_t.EXTB` from `std.os.linux.speed_t`. Defined as `speed_t.B38400`.
    pub const EXTB = speed_t.B38400;
  };

  /// Use `std.os.linux.tcflag_t` from `std.os.linux`. Defined as `if (native_arch == .sparc) c_ulong else c_uint`.
  pub const tcflag_t = if (native_arch == .sparc) c_ulong else c_uint;

  /// The `std.os.linux.tc_iflag_t` struct in `std.os.linux`.
  pub const tc_iflag_t = struct {

    /// Field of `std.os.linux.tc_iflag_t` with type `bool`. Defaults to `false`.
    IGNBRK: bool,

    /// Field of `std.os.linux.tc_iflag_t` with type `bool`. Defaults to `false`.
    BRKINT: bool,

    /// Field of `std.os.linux.tc_iflag_t` with type `bool`. Defaults to `false`.
    IGNPAR: bool,

    /// Field of `std.os.linux.tc_iflag_t` with type `bool`. Defaults to `false`.
    PARMRK: bool,

    /// Field of `std.os.linux.tc_iflag_t` with type `bool`. Defaults to `false`.
    INPCK: bool,

    /// Field of `std.os.linux.tc_iflag_t` with type `bool`. Defaults to `false`.
    ISTRIP: bool,

    /// Field of `std.os.linux.tc_iflag_t` with type `bool`. Defaults to `false`.
    INLCR: bool,

    /// Field of `std.os.linux.tc_iflag_t` with type `bool`. Defaults to `false`.
    IGNCR: bool,

    /// Field of `std.os.linux.tc_iflag_t` with type `bool`. Defaults to `false`.
    ICRNL: bool,

    /// Field of `std.os.linux.tc_iflag_t` with type `bool`. Defaults to `false`.
    IXON: bool,

    /// Field of `std.os.linux.tc_iflag_t` with type `bool`. Defaults to `false`.
    IXOFF: bool,

    /// Field of `std.os.linux.tc_iflag_t` with type `bool`. Defaults to `false`.
    IXANY: bool,

    /// Field of `std.os.linux.tc_iflag_t` with type `bool`. Defaults to `false`.
    IUCLC: bool,

    /// Field of `std.os.linux.tc_iflag_t` with type `bool`. Defaults to `false`.
    IMAXBEL: bool,

    /// Field of `std.os.linux.tc_iflag_t` with type `bool`. Defaults to `false`.
    IUTF8: bool,

    /// Field of `std.os.linux.tc_iflag_t` with type `u17`. Defaults to `0`.
    _15: u17,
  };

  /// The `std.os.linux.NLDLY` enum in `std.os.linux`.
  pub const NLDLY = enum {

    /// Use `.NL0` when a `std.os.linux.NLDLY` value is expected.
    NL0,

    /// Use `.NL1` when a `std.os.linux.NLDLY` value is expected.
    NL1,

    /// Use `.NL2` when a `std.os.linux.NLDLY` value is expected.
    NL2,

    /// Use `.NL3` when a `std.os.linux.NLDLY` value is expected.
    NL3,
  };

  /// The `std.os.linux.CRDLY` enum in `std.os.linux`.
  pub const CRDLY = enum {

    /// Use `.CR0` when a `std.os.linux.CRDLY` value is expected.
    CR0,

    /// Use `.CR1` when a `std.os.linux.CRDLY` value is expected.
    CR1,

    /// Use `.CR2` when a `std.os.linux.CRDLY` value is expected.
    CR2,

    /// Use `.CR3` when a `std.os.linux.CRDLY` value is expected.
    CR3,
  };

  /// The `std.os.linux.TABDLY` enum in `std.os.linux`.
  pub const TABDLY = enum {

    /// Use `.TAB0` when a `std.os.linux.TABDLY` value is expected.
    TAB0,

    /// Use `.TAB1` when a `std.os.linux.TABDLY` value is expected.
    TAB1,

    /// Use `.TAB2` when a `std.os.linux.TABDLY` value is expected.
    TAB2,

    /// Use `.TAB3` when a `std.os.linux.TABDLY` value is expected.
    TAB3,

    /// Use `std.os.linux.TABDLY.XTABS` from `std.os.linux.TABDLY`. Defined as `TABDLY.TAB3`.
    pub const XTABS = TABDLY.TAB3;
  };

  /// The `std.os.linux.BSDLY` enum in `std.os.linux`.
  pub const BSDLY = enum {

    /// Use `.BS0` when a `std.os.linux.BSDLY` value is expected.
    BS0,

    /// Use `.BS1` when a `std.os.linux.BSDLY` value is expected.
    BS1,
  };

  /// The `std.os.linux.VTDLY` enum in `std.os.linux`.
  pub const VTDLY = enum {

    /// Use `.VT0` when a `std.os.linux.VTDLY` value is expected.
    VT0,

    /// Use `.VT1` when a `std.os.linux.VTDLY` value is expected.
    VT1,
  };

  /// The `std.os.linux.FFDLY` enum in `std.os.linux`.
  pub const FFDLY = enum {

    /// Use `.FF0` when a `std.os.linux.FFDLY` value is expected.
    FF0,

    /// Use `.FF1` when a `std.os.linux.FFDLY` value is expected.
    FF1,
  };

  /// The `std.os.linux.tc_oflag_t` struct in `std.os.linux`.
  pub const tc_oflag_t = struct {

    /// Field of `std.os.linux.tc_oflag_t` with type `bool`. Defaults to `false`.
    OPOST: bool,

    /// Field of `std.os.linux.tc_oflag_t` with type `bool`. Defaults to `false`.
    ONLCR: bool,

    /// Field of `std.os.linux.tc_oflag_t` with type `bool`. Defaults to `false`.
    OLCUC: bool,

    /// Field of `std.os.linux.tc_oflag_t` with type `bool`. Defaults to `false`.
    OCRNL: bool,

    /// Field of `std.os.linux.tc_oflag_t` with type `bool`. Defaults to `false`.
    ONOCR: bool,

    /// Field of `std.os.linux.tc_oflag_t` with type `bool`. Defaults to `false`.
    ONLRET: bool,

    /// Field of `std.os.linux.tc_oflag_t` with type `bool`. Defaults to `false`.
    OFILL: bool,

    /// Field of `std.os.linux.tc_oflag_t` with type `bool`. Defaults to `false`.
    OFDEL: bool,

    /// Field of `std.os.linux.tc_oflag_t` with type `NLDLY`. Defaults to `.NL0`.
    NLDLY: NLDLY,

    /// Field of `std.os.linux.tc_oflag_t` with type `TABDLY`. Defaults to `.TAB0`.
    TABDLY: TABDLY,

    /// Field of `std.os.linux.tc_oflag_t` with type `CRDLY`. Defaults to `.CR0`.
    CRDLY: CRDLY,

    /// Field of `std.os.linux.tc_oflag_t` with type `FFDLY`. Defaults to `.FF0`.
    FFDLY: FFDLY,

    /// Field of `std.os.linux.tc_oflag_t` with type `BSDLY`. Defaults to `.BS0`.
    BSDLY: BSDLY,

    /// Field of `std.os.linux.tc_oflag_t` with type `VTDLY`. Defaults to `.VT0`.
    VTDLY: VTDLY,

    /// Field of `std.os.linux.tc_oflag_t` with type `u15`. Defaults to `0`.
    _17: u15,
  };

  /// The `std.os.linux.CSIZE` enum in `std.os.linux`.
  pub const CSIZE = enum {

    /// Use `.CS5` when a `std.os.linux.CSIZE` value is expected.
    CS5,

    /// Use `.CS6` when a `std.os.linux.CSIZE` value is expected.
    CS6,

    /// Use `.CS7` when a `std.os.linux.CSIZE` value is expected.
    CS7,

    /// Use `.CS8` when a `std.os.linux.CSIZE` value is expected.
    CS8,
  };

  /// The `std.os.linux.tc_cflag_t` struct in `std.os.linux`.
  pub const tc_cflag_t = struct {

    /// Field of `std.os.linux.tc_cflag_t` with type `u8`. Defaults to `0`.
    _0: u8,

    /// Field of `std.os.linux.tc_cflag_t` with type `CSIZE`. Defaults to `.CS5`.
    CSIZE: CSIZE,

    /// Field of `std.os.linux.tc_cflag_t` with type `bool`. Defaults to `false`.
    CSTOPB: bool,

    /// Field of `std.os.linux.tc_cflag_t` with type `bool`. Defaults to `false`.
    CREAD: bool,

    /// Field of `std.os.linux.tc_cflag_t` with type `bool`. Defaults to `false`.
    PARENB: bool,

    /// Field of `std.os.linux.tc_cflag_t` with type `bool`. Defaults to `false`.
    PARODD: bool,

    /// Field of `std.os.linux.tc_cflag_t` with type `bool`. Defaults to `false`.
    HUPCL: bool,

    /// Field of `std.os.linux.tc_cflag_t` with type `bool`. Defaults to `false`.
    CLOCAL: bool,

    /// Field of `std.os.linux.tc_cflag_t` with type `u13`. Defaults to `0`.
    _16: u13,

    /// Field of `std.os.linux.tc_cflag_t` with type `bool`. Defaults to `false`.
    ADDRB: bool,

    /// Field of `std.os.linux.tc_cflag_t` with type `bool`. Defaults to `false`.
    CMSPAR: bool,

    /// Field of `std.os.linux.tc_cflag_t` with type `bool`. Defaults to `false`.
    CRTSCTS: bool,
  };

  /// The `std.os.linux.tc_lflag_t` struct in `std.os.linux`.
  pub const tc_lflag_t = struct {

    /// Field of `std.os.linux.tc_lflag_t` with type `bool`. Defaults to `false`.
    ISIG: bool,

    /// Field of `std.os.linux.tc_lflag_t` with type `bool`. Defaults to `false`.
    ICANON: bool,

    /// Field of `std.os.linux.tc_lflag_t` with type `bool`. Defaults to `false`.
    XCASE: bool,

    /// Field of `std.os.linux.tc_lflag_t` with type `bool`. Defaults to `false`.
    ECHO: bool,

    /// Field of `std.os.linux.tc_lflag_t` with type `bool`. Defaults to `false`.
    ECHOE: bool,

    /// Field of `std.os.linux.tc_lflag_t` with type `bool`. Defaults to `false`.
    ECHOK: bool,

    /// Field of `std.os.linux.tc_lflag_t` with type `bool`. Defaults to `false`.
    ECHONL: bool,

    /// Field of `std.os.linux.tc_lflag_t` with type `bool`. Defaults to `false`.
    NOFLSH: bool,

    /// Field of `std.os.linux.tc_lflag_t` with type `bool`. Defaults to `false`.
    IEXTEN: bool,

    /// Field of `std.os.linux.tc_lflag_t` with type `bool`. Defaults to `false`.
    ECHOCTL: bool,

    /// Field of `std.os.linux.tc_lflag_t` with type `bool`. Defaults to `false`.
    ECHOPRT: bool,

    /// Field of `std.os.linux.tc_lflag_t` with type `bool`. Defaults to `false`.
    ECHOKE: bool,

    /// Field of `std.os.linux.tc_lflag_t` with type `u1`. Defaults to `0`.
    _12: u1,

    /// Field of `std.os.linux.tc_lflag_t` with type `bool`. Defaults to `false`.
    FLUSHO: bool,

    /// Field of `std.os.linux.tc_lflag_t` with type `bool`. Defaults to `false`.
    PENDIN: bool,

    /// Field of `std.os.linux.tc_lflag_t` with type `bool`. Defaults to `false`.
    TOSTOP: bool,

    /// Field of `std.os.linux.tc_lflag_t` with type `bool`. Defaults to `false`.
    EXTPROC: bool,

    /// Field of `std.os.linux.tc_lflag_t` with type `u15`. Defaults to `0`.
    _17: u15,
  };

  /// Use `std.os.linux.cc_t` from `std.os.linux`. Defined as `u8`.
  pub const cc_t = u8;

  /// Indices into the `cc` array in the `termios` struct.
  pub const V = enum {

    /// Use `.INTR` when a `std.os.linux.V` value is expected.
    INTR,

    /// Use `.QUIT` when a `std.os.linux.V` value is expected.
    QUIT,

    /// Use `.ERASE` when a `std.os.linux.V` value is expected.
    ERASE,

    /// Use `.KILL` when a `std.os.linux.V` value is expected.
    KILL,

    /// Use `.MIN` when a `std.os.linux.V` value is expected.
    MIN,

    /// Use `.TIME` when a `std.os.linux.V` value is expected.
    TIME,

    /// Use `.EOL2` when a `std.os.linux.V` value is expected.
    EOL2,

    /// Use `.SWTC` when a `std.os.linux.V` value is expected.
    SWTC,

    /// Use `.START` when a `std.os.linux.V` value is expected.
    START,

    /// Use `.STOP` when a `std.os.linux.V` value is expected.
    STOP,

    /// Use `.SUSP` when a `std.os.linux.V` value is expected.
    SUSP,

    /// Use `.REPRINT` when a `std.os.linux.V` value is expected.
    REPRINT,

    /// Use `.DISCARD` when a `std.os.linux.V` value is expected.
    DISCARD,

    /// Use `.WERASE` when a `std.os.linux.V` value is expected.
    WERASE,

    /// Use `.LNEXT` when a `std.os.linux.V` value is expected.
    LNEXT,

    /// Use `.EOF` when a `std.os.linux.V` value is expected.
    EOF,

    /// Use `.EOL` when a `std.os.linux.V` value is expected.
    EOL,
  };

  /// Use `std.os.linux.TCSA` from `std.os.linux`. Defined as `std.posix.TCSA`.
  pub const TCSA = std.posix.TCSA;

  /// The `std.os.linux.sgttyb` struct in `std.os.linux`.
  pub const sgttyb = struct {

    /// Field of `std.os.linux.sgttyb` with type `c_char`.
    ispeed: c_char,

    /// Field of `std.os.linux.sgttyb` with type `c_char`.
    ospeed: c_char,

    /// Field of `std.os.linux.sgttyb` with type `c_char`.
    erase: c_char,

    /// Field of `std.os.linux.sgttyb` with type `c_char`.
    kill: c_char,

    /// Field of `std.os.linux.sgttyb` with type `if (is_mips) c_int else c_short`.
    flags: if (is_mips) c_int else c_short,
  };

  /// The `std.os.linux.tchars` struct in `std.os.linux`.
  pub const tchars = struct {

    /// Field of `std.os.linux.tchars` with type `c_char`.
    intrc: c_char,

    /// Field of `std.os.linux.tchars` with type `c_char`.
    quitc: c_char,

    /// Field of `std.os.linux.tchars` with type `c_char`.
    startc: c_char,

    /// Field of `std.os.linux.tchars` with type `c_char`.
    stopc: c_char,

    /// Field of `std.os.linux.tchars` with type `c_char`.
    eofc: c_char,

    /// Field of `std.os.linux.tchars` with type `c_char`.
    brkc: c_char,
  };

  /// The `std.os.linux.ltchars` struct in `std.os.linux`.
  pub const ltchars = struct {

    /// Field of `std.os.linux.ltchars` with type `c_char`.
    suspc: c_char,

    /// Field of `std.os.linux.ltchars` with type `c_char`.
    dsuspc: c_char,

    /// Field of `std.os.linux.ltchars` with type `c_char`.
    rprntc: c_char,

    /// Field of `std.os.linux.ltchars` with type `c_char`.
    flushc: c_char,

    /// Field of `std.os.linux.ltchars` with type `c_char`.
    werasc: c_char,

    /// Field of `std.os.linux.ltchars` with type `c_char`.
    lnextc: c_char,
  };

  /// The `std.os.linux.termio` struct in `std.os.linux`.
  pub const termio = struct {

    /// Field of `std.os.linux.termio` with type `c_ushort`.
    iflag: c_ushort,

    /// Field of `std.os.linux.termio` with type `c_ushort`.
    oflag: c_ushort,

    /// Field of `std.os.linux.termio` with type `c_ushort`.
    cflag: c_ushort,

    /// Field of `std.os.linux.termio` with type `c_ushort`.
    lflag: c_ushort,

    /// Field of `std.os.linux.termio` with type `if (is_mips) c_char else u8`.
    line: if (is_mips) c_char else u8,

    /// Field of `std.os.linux.termio` with type `[if (is_mips) NCCS else NCC]u8`.
    cc: [if (is_mips) NCCS else NCC]u8,
  };

  /// The `std.os.linux.termios` struct in `std.os.linux`.
  pub const termios = struct {

    /// Field of `std.os.linux.termios` with type `tc_iflag_t`.
    iflag: tc_iflag_t,

    /// Field of `std.os.linux.termios` with type `tc_oflag_t`.
    oflag: tc_oflag_t,

    /// Field of `std.os.linux.termios` with type `tc_cflag_t`.
    cflag: tc_cflag_t,

    /// Field of `std.os.linux.termios` with type `tc_lflag_t`.
    lflag: tc_lflag_t,

    /// Field of `std.os.linux.termios` with type `cc_t`.
    line: cc_t,

    /// Field of `std.os.linux.termios` with type `[NCCS]cc_t`.
    cc: [NCCS]cc_t,
  };

  /// The `std.os.linux.termios2` struct in `std.os.linux`.
  pub const termios2 = struct {

    /// Field of `std.os.linux.termios2` with type `tc_iflag_t`.
    iflag: tc_iflag_t,

    /// Field of `std.os.linux.termios2` with type `tc_oflag_t`.
    oflag: tc_oflag_t,

    /// Field of `std.os.linux.termios2` with type `tc_cflag_t`.
    cflag: tc_cflag_t,

    /// Field of `std.os.linux.termios2` with type `tc_lflag_t`.
    lflag: tc_lflag_t,

    /// Field of `std.os.linux.termios2` with type `[NCCS]cc_t`.
    cc: [NCCS]cc_t,

    /// Field of `std.os.linux.termios2` with type `cc_t`.
    line: cc_t,

    /// Field of `std.os.linux.termios2` with type `speed_t`.
    ispeed: speed_t,

    /// Field of `std.os.linux.termios2` with type `speed_t`.
    ospeed: speed_t,
  };

  /// Linux-specific socket ioctls
  pub const SIOCINQ = T.FIONREAD;

  /// Linux-specific socket ioctls
  /// output queue size (not sent + not acked)
  pub const SIOCOUTQ = T.IOCOUTQ;

  /// Use `std.os.linux.SOCK_IOC_TYPE` from `std.os.linux`. Defined as `0x89`.
  pub const SOCK_IOC_TYPE = 0x89;

  /// Use `std.os.linux.SIOCGSTAMP_NEW` from `std.os.linux`. Defined as `IOCTL.IOR(SOCK_IOC_TYPE, 0x06, [2]i64)`.
  pub const SIOCGSTAMP_NEW = IOCTL.IOR(SOCK_IOC_TYPE, 0x06, [2]i64);

  /// Use `std.os.linux.SIOCGSTAMP_OLD` from `std.os.linux`. Defined as `IOCTL.IOR('s', 100, timeval)`.
  pub const SIOCGSTAMP_OLD = IOCTL.IOR('s', 100, timeval);

  /// Get stamp (timeval)
  pub const SIOCGSTAMP = if (native_arch == .x86_64 or @sizeOf(timeval) == 8) SIOCGSTAMP_OLD else SIOCGSTAMP_NEW;

  /// Use `std.os.linux.SIOCGSTAMPNS_NEW` from `std.os.linux`. Defined as `IOCTL.IOR(SOCK_IOC_TYPE, 0x07, [2]i64)`.
  pub const SIOCGSTAMPNS_NEW = IOCTL.IOR(SOCK_IOC_TYPE, 0x07, [2]i64);

  /// Use `std.os.linux.SIOCGSTAMPNS_OLD` from `std.os.linux`. Defined as `IOCTL.IOR('s', 101, kernel_timespec)`.
  pub const SIOCGSTAMPNS_OLD = IOCTL.IOR('s', 101, kernel_timespec);

  /// Get stamp (timespec)
  pub const SIOCGSTAMPNS = if (native_arch == .x86_64 or @sizeOf(timespec) == 8) SIOCGSTAMPNS_OLD else SIOCGSTAMPNS_NEW;

  /// Add routing table entry
  pub const SIOCADDRT = 0x890B;

  /// Delete routing table entry
  pub const SIOCDELRT = 0x890C;

  /// Unused
  pub const SIOCRTMSG = 0x890D;

  /// Get iface name
  pub const SIOCGIFNAME = 0x8910;

  /// Set iface channel
  pub const SIOCSIFLINK = 0x8911;

  /// Get iface list
  pub const SIOCGIFCONF = 0x8912;

  /// Get flags
  pub const SIOCGIFFLAGS = 0x8913;

  /// Set flags
  pub const SIOCSIFFLAGS = 0x8914;

  /// Get PA address
  pub const SIOCGIFADDR = 0x8915;

  /// Set PA address
  pub const SIOCSIFADDR = 0x8916;

  /// Get remote PA address
  pub const SIOCGIFDSTADDR = 0x8917;

  /// Set remote PA address
  pub const SIOCSIFDSTADDR = 0x8918;

  /// Get broadcast PA address
  pub const SIOCGIFBRDADDR = 0x8919;

  /// Set broadcast PA address
  pub const SIOCSIFBRDADDR = 0x891a;

  /// Get network PA mask
  pub const SIOCGIFNETMASK = 0x891b;

  /// Set network PA mask
  pub const SIOCSIFNETMASK = 0x891c;

  /// Get metric
  pub const SIOCGIFMETRIC = 0x891d;

  /// Set metric
  pub const SIOCSIFMETRIC = 0x891e;

  /// Get memory address (BSD)
  pub const SIOCGIFMEM = 0x891f;

  /// Set memory address (BSD)
  pub const SIOCSIFMEM = 0x8920;

  /// Get MTU size
  pub const SIOCGIFMTU = 0x8921;

  /// Set MTU size
  pub const SIOCSIFMTU = 0x8922;

  /// Set interface name
  pub const SIOCSIFNAME = 0x8923;

  /// Set hardware address
  pub const SIOCSIFHWADDR = 0x8924;

  /// Get encapsulations
  pub const SIOCGIFENCAP = 0x8925;

  /// Set encapsulations
  pub const SIOCSIFENCAP = 0x8926;

  /// Get hardware address
  pub const SIOCGIFHWADDR = 0x8927;

  /// Driver slaving support
  pub const SIOCGIFSLAVE = 0x8929;

  /// Driver slaving support
  pub const SIOCSIFSLAVE = 0x8930;

  /// Add to Multicast address lists
  pub const SIOCADDMULTI = 0x8931;

  /// Delete from Multicast address lists
  pub const SIOCDELMULTI = 0x8932;

  /// name -> if_index mapping
  pub const SIOCGIFINDEX = 0x8933;

  /// Set extended flags set
  pub const SIOCSIFPFLAGS = 0x8934;

  /// Get extended flags set
  pub const SIOCGIFPFLAGS = 0x8935;

  /// Delete PA address
  pub const SIOCDIFADDR = 0x8936;

  /// Set hardware broadcast addr
  pub const SIOCSIFHWBROADCAST = 0x8937;

  /// Get number of devices
  pub const SIOCGIFCOUNT = 0x8938;

  /// Bridging support
  pub const SIOCGIFBR = 0x8940;

  /// Set bridging options
  pub const SIOCSIFBR = 0x8941;

  /// Get the tx queue length
  pub const SIOCGIFTXQLEN = 0x8942;

  /// Set the tx queue length
  pub const SIOCSIFTXQLEN = 0x8943;

  /// Ethtool interface
  pub const SIOCETHTOOL = 0x8946;

  /// Get address of MII PHY in use.
  pub const SIOCGMIIPHY = 0x8947;

  /// Read MII PHY register.
  pub const SIOCGMIIREG = 0x8948;

  /// Write MII PHY register.
  pub const SIOCSMIIREG = 0x8949;

  /// Get / Set netdev parameters
  pub const SIOCWANDEV = 0x894A;

  /// Output queue size (not sent only)
  pub const SIOCOUTQNSD = 0x894B;

  /// Get socket network namespace
  pub const SIOCGSKNS = 0x894C;

  /// Delete ARP table entry
  pub const SIOCDARP = 0x8953;

  /// Get ARP table entry
  pub const SIOCGARP = 0x8954;

  /// Set ARP table entry
  pub const SIOCSARP = 0x8955;

  /// Delete RARP table entry
  pub const SIOCDRARP = 0x8960;

  /// Get RARP table entry
  pub const SIOCGRARP = 0x8961;

  /// Set RARP table entry
  pub const SIOCSRARP = 0x8962;

  /// Get device parameters
  pub const SIOCGIFMAP = 0x8970;

  /// Set device parameters
  pub const SIOCSIFMAP = 0x8971;

  /// Create new DLCI device
  pub const SIOCADDDLCI = 0x8980;

  /// Delete DLCI device
  pub const SIOCDELDLCI = 0x8981;

  /// 802.1Q VLAN support
  pub const SIOCGIFVLAN = 0x8982;

  /// Set 802.1Q VLAN options
  pub const SIOCSIFVLAN = 0x8983;

  /// Enslave a device to the bond
  pub const SIOCBONDENSLAVE = 0x8990;

  /// Release a slave from the bond
  pub const SIOCBONDRELEASE = 0x8991;

  /// Set the hw addr of the bond
  pub const SIOCBONDSETHWADDR = 0x8992;

  /// rtn info about slave state
  pub const SIOCBONDSLAVEINFOQUERY = 0x8993;

  /// rtn info about bond state
  pub const SIOCBONDINFOQUERY = 0x8994;

  /// Update to a new active slave
  pub const SIOCBONDCHANGEACTIVE = 0x8995;

  /// Create new bridge device
  pub const SIOCBRADDBR = 0x89a0;

  /// Remove bridge device
  pub const SIOCBRDELBR = 0x89a1;

  /// Add interface to bridge
  pub const SIOCBRADDIF = 0x89a2;

  /// Remove interface from bridge
  pub const SIOCBRDELIF = 0x89a3;

  /// Get hardware time stamp config
  pub const SIOCSHWTSTAMP = 0x89b0;

  /// Set hardware time stamp config
  pub const SIOCGHWTSTAMP = 0x89b1;

  /// Device private ioctl calls
  pub const SIOCDEVPRIVATE = 0x89F0;

  /// These 16 ioctl calls are protocol private
  pub const SIOCPROTOPRIVATE = 0x89E0;

  /// Use `std.os.linux.IFNAMESIZE` from `std.os.linux`. Defined as `16`.
  pub const IFNAMESIZE = 16;

  /// The `std.os.linux.IFF` struct in `std.os.linux`.
  pub const IFF = struct {

    /// Field of `std.os.linux.IFF` with type `bool`. Defaults to `false`.
    UP: bool,

    /// Field of `std.os.linux.IFF` with type `bool`. Defaults to `false`.
    BROADCAST: bool,

    /// Field of `std.os.linux.IFF` with type `bool`. Defaults to `false`.
    DEBUG: bool,

    /// Field of `std.os.linux.IFF` with type `bool`. Defaults to `false`.
    LOOPBACK: bool,

    /// Field of `std.os.linux.IFF` with type `bool`. Defaults to `false`.
    POINTOPOINT: bool,

    /// Field of `std.os.linux.IFF` with type `bool`. Defaults to `false`.
    NOTRAILERS: bool,

    /// Field of `std.os.linux.IFF` with type `bool`. Defaults to `false`.
    RUNNING: bool,

    /// Field of `std.os.linux.IFF` with type `bool`. Defaults to `false`.
    NOARP: bool,

    /// Field of `std.os.linux.IFF` with type `bool`. Defaults to `false`.
    PROMISC: bool,

    /// Field of `std.os.linux.IFF` with type `u7`. Defaults to `0`.
    _9: u7,
  };

  /// The `std.os.linux.ifmap` struct in `std.os.linux`.
  pub const ifmap = struct {

    /// Field of `std.os.linux.ifmap` with type `usize`.
    mem_start: usize,

    /// Field of `std.os.linux.ifmap` with type `usize`.
    mem_end: usize,

    /// Field of `std.os.linux.ifmap` with type `u16`.
    base_addr: u16,

    /// Field of `std.os.linux.ifmap` with type `u8`.
    irq: u8,

    /// Field of `std.os.linux.ifmap` with type `u8`.
    dma: u8,

    /// Field of `std.os.linux.ifmap` with type `u8`.
    port: u8,
  };

  /// The `std.os.linux.ifreq` struct in `std.os.linux`.
  pub const ifreq = struct {
  };

  /// The `std.os.linux.PACKET` struct in `std.os.linux`.
  pub const PACKET = struct {

    /// Use `std.os.linux.PACKET.HOST` from `std.os.linux.PACKET`. Defined as `0`.
    pub const HOST = 0;

    /// Use `std.os.linux.PACKET.BROADCAST` from `std.os.linux.PACKET`. Defined as `1`.
    pub const BROADCAST = 1;

    /// Use `std.os.linux.PACKET.MULTICAST` from `std.os.linux.PACKET`. Defined as `2`.
    pub const MULTICAST = 2;

    /// Use `std.os.linux.PACKET.OTHERHOST` from `std.os.linux.PACKET`. Defined as `3`.
    pub const OTHERHOST = 3;

    /// Use `std.os.linux.PACKET.OUTGOING` from `std.os.linux.PACKET`. Defined as `4`.
    pub const OUTGOING = 4;

    /// Use `std.os.linux.PACKET.LOOPBACK` from `std.os.linux.PACKET`. Defined as `5`.
    pub const LOOPBACK = 5;

    /// Use `std.os.linux.PACKET.USER` from `std.os.linux.PACKET`. Defined as `6`.
    pub const USER = 6;

    /// Use `std.os.linux.PACKET.KERNEL` from `std.os.linux.PACKET`. Defined as `7`.
    pub const KERNEL = 7;

    /// Use `std.os.linux.PACKET.ADD_MEMBERSHIP` from `std.os.linux.PACKET`. Defined as `1`.
    pub const ADD_MEMBERSHIP = 1;

    /// Use `std.os.linux.PACKET.DROP_MEMBERSHIP` from `std.os.linux.PACKET`. Defined as `2`.
    pub const DROP_MEMBERSHIP = 2;

    /// Use `std.os.linux.PACKET.RECV_OUTPUT` from `std.os.linux.PACKET`. Defined as `3`.
    pub const RECV_OUTPUT = 3;

    /// Use `std.os.linux.PACKET.RX_RING` from `std.os.linux.PACKET`. Defined as `5`.
    pub const RX_RING = 5;

    /// Use `std.os.linux.PACKET.STATISTICS` from `std.os.linux.PACKET`. Defined as `6`.
    pub const STATISTICS = 6;

    /// Use `std.os.linux.PACKET.COPY_THRESH` from `std.os.linux.PACKET`. Defined as `7`.
    pub const COPY_THRESH = 7;

    /// Use `std.os.linux.PACKET.AUXDATA` from `std.os.linux.PACKET`. Defined as `8`.
    pub const AUXDATA = 8;

    /// Use `std.os.linux.PACKET.ORIGDEV` from `std.os.linux.PACKET`. Defined as `9`.
    pub const ORIGDEV = 9;

    /// Use `std.os.linux.PACKET.VERSION` from `std.os.linux.PACKET`. Defined as `10`.
    pub const VERSION = 10;

    /// Use `std.os.linux.PACKET.HDRLEN` from `std.os.linux.PACKET`. Defined as `11`.
    pub const HDRLEN = 11;

    /// Use `std.os.linux.PACKET.RESERVE` from `std.os.linux.PACKET`. Defined as `12`.
    pub const RESERVE = 12;

    /// Use `std.os.linux.PACKET.TX_RING` from `std.os.linux.PACKET`. Defined as `13`.
    pub const TX_RING = 13;

    /// Use `std.os.linux.PACKET.LOSS` from `std.os.linux.PACKET`. Defined as `14`.
    pub const LOSS = 14;

    /// Use `std.os.linux.PACKET.VNET_HDR` from `std.os.linux.PACKET`. Defined as `15`.
    pub const VNET_HDR = 15;

    /// Use `std.os.linux.PACKET.TX_TIMESTAMP` from `std.os.linux.PACKET`. Defined as `16`.
    pub const TX_TIMESTAMP = 16;

    /// Use `std.os.linux.PACKET.TIMESTAMP` from `std.os.linux.PACKET`. Defined as `17`.
    pub const TIMESTAMP = 17;

    /// Use `std.os.linux.PACKET.FANOUT` from `std.os.linux.PACKET`. Defined as `18`.
    pub const FANOUT = 18;

    /// Use `std.os.linux.PACKET.TX_HAS_OFF` from `std.os.linux.PACKET`. Defined as `19`.
    pub const TX_HAS_OFF = 19;

    /// Use `std.os.linux.PACKET.QDISC_BYPASS` from `std.os.linux.PACKET`. Defined as `20`.
    pub const QDISC_BYPASS = 20;

    /// Use `std.os.linux.PACKET.ROLLOVER_STATS` from `std.os.linux.PACKET`. Defined as `21`.
    pub const ROLLOVER_STATS = 21;

    /// Use `std.os.linux.PACKET.FANOUT_DATA` from `std.os.linux.PACKET`. Defined as `22`.
    pub const FANOUT_DATA = 22;

    /// Use `std.os.linux.PACKET.IGNORE_OUTGOING` from `std.os.linux.PACKET`. Defined as `23`.
    pub const IGNORE_OUTGOING = 23;

    /// Use `std.os.linux.PACKET.VNET_HDR_SZ` from `std.os.linux.PACKET`. Defined as `24`.
    pub const VNET_HDR_SZ = 24;

    /// Use `std.os.linux.PACKET.FANOUT_HASH` from `std.os.linux.PACKET`. Defined as `0`.
    pub const FANOUT_HASH = 0;

    /// Use `std.os.linux.PACKET.FANOUT_LB` from `std.os.linux.PACKET`. Defined as `1`.
    pub const FANOUT_LB = 1;

    /// Use `std.os.linux.PACKET.FANOUT_CPU` from `std.os.linux.PACKET`. Defined as `2`.
    pub const FANOUT_CPU = 2;

    /// Use `std.os.linux.PACKET.FANOUT_ROLLOVER` from `std.os.linux.PACKET`. Defined as `3`.
    pub const FANOUT_ROLLOVER = 3;

    /// Use `std.os.linux.PACKET.FANOUT_RND` from `std.os.linux.PACKET`. Defined as `4`.
    pub const FANOUT_RND = 4;

    /// Use `std.os.linux.PACKET.FANOUT_QM` from `std.os.linux.PACKET`. Defined as `5`.
    pub const FANOUT_QM = 5;

    /// Use `std.os.linux.PACKET.FANOUT_CBPF` from `std.os.linux.PACKET`. Defined as `6`.
    pub const FANOUT_CBPF = 6;

    /// Use `std.os.linux.PACKET.FANOUT_EBPF` from `std.os.linux.PACKET`. Defined as `7`.
    pub const FANOUT_EBPF = 7;

    /// Use `std.os.linux.PACKET.FANOUT_FLAG_ROLLOVER` from `std.os.linux.PACKET`. Defined as `0x1000`.
    pub const FANOUT_FLAG_ROLLOVER = 0x1000;

    /// Use `std.os.linux.PACKET.FANOUT_FLAG_UNIQUEID` from `std.os.linux.PACKET`. Defined as `0x2000`.
    pub const FANOUT_FLAG_UNIQUEID = 0x2000;

    /// Use `std.os.linux.PACKET.FANOUT_FLAG_IGNORE_OUTGOING` from `std.os.linux.PACKET`. Defined as `0x4000`.
    pub const FANOUT_FLAG_IGNORE_OUTGOING = 0x4000;

    /// Use `std.os.linux.PACKET.FANOUT_FLAG_DEFRAG` from `std.os.linux.PACKET`. Defined as `0x8000`.
    pub const FANOUT_FLAG_DEFRAG = 0x8000;
  };

  /// The `std.os.linux.tpacket_versions` enum in `std.os.linux`.
  pub const tpacket_versions = enum {

    /// Use `.V1` when a `std.os.linux.tpacket_versions` value is expected.
    V1,

    /// Use `.V2` when a `std.os.linux.tpacket_versions` value is expected.
    V2,

    /// Use `.V3` when a `std.os.linux.tpacket_versions` value is expected.
    V3,
  };

  /// The `std.os.linux.tpacket_req3` struct in `std.os.linux`.
  pub const tpacket_req3 = struct {

    /// Field of `std.os.linux.tpacket_req3` with type `c_uint`.
    feature_req_word: c_uint,
  };

  /// The `std.os.linux.tpacket_bd_ts` struct in `std.os.linux`.
  pub const tpacket_bd_ts = struct {

    /// Field of `std.os.linux.tpacket_bd_ts` with type `c_uint`.
    sec: c_uint,
  };

  /// The `std.os.linux.TP_STATUS` union in `std.os.linux`.
  pub const TP_STATUS = union {
  };

  /// The `std.os.linux.tpacket_hdr_v1` struct in `std.os.linux`.
  pub const tpacket_hdr_v1 = struct {

    /// Field of `std.os.linux.tpacket_hdr_v1` with type `TP_STATUS`.
    block_status: TP_STATUS,

    /// Field of `std.os.linux.tpacket_hdr_v1` with type `u32`.
    num_pkts: u32,

    /// Field of `std.os.linux.tpacket_hdr_v1` with type `u32`.
    offset_to_first_pkt: u32,

    /// Field of `std.os.linux.tpacket_hdr_v1` with type `u32`.
    blk_len: u32,

    /// Field of `std.os.linux.tpacket_hdr_v1` with type `u64 align(8)`.
    seq_num: u64 align(8),

    /// Field of `std.os.linux.tpacket_hdr_v1` with type `tpacket_bd_ts`.
    ts_first_pkt: tpacket_bd_ts,

    /// Field of `std.os.linux.tpacket_hdr_v1` with type `tpacket_bd_ts`.
    ts_last_pkt: tpacket_bd_ts,
  };

  /// The `std.os.linux.tpacket_bd_header_u` union in `std.os.linux`.
  pub const tpacket_bd_header_u = union {

    /// Use `.bh1` when a `std.os.linux.tpacket_bd_header_u` value is expected.
    bh1,
  };

  /// The `std.os.linux.tpacket_block_desc` struct in `std.os.linux`.
  pub const tpacket_block_desc = struct {

    /// Field of `std.os.linux.tpacket_block_desc` with type `u32`.
    version: u32,

    /// Field of `std.os.linux.tpacket_block_desc` with type `u32`.
    offset_to_priv: u32,

    /// Field of `std.os.linux.tpacket_block_desc` with type `tpacket_bd_header_u`.
    hdr: tpacket_bd_header_u,
  };

  /// The `std.os.linux.tpacket_hdr_variant1` struct in `std.os.linux`.
  pub const tpacket_hdr_variant1 = struct {

    /// Field of `std.os.linux.tpacket_hdr_variant1` with type `u32`.
    rxhash: u32,

    /// Field of `std.os.linux.tpacket_hdr_variant1` with type `u32`.
    vlan_tci: u32,

    /// Field of `std.os.linux.tpacket_hdr_variant1` with type `u16`.
    vlan_tpid: u16,

    /// Field of `std.os.linux.tpacket_hdr_variant1` with type `u16`.
    padding: u16,
  };

  /// The `std.os.linux.tpacket3_hdr` struct in `std.os.linux`.
  pub const tpacket3_hdr = struct {

    /// Field of `std.os.linux.tpacket3_hdr` with type `u32`.
    next_offset: u32,

    /// Field of `std.os.linux.tpacket3_hdr` with type `u32`.
    sec: u32,

    /// Field of `std.os.linux.tpacket3_hdr` with type `u32`.
    nsec: u32,

    /// Field of `std.os.linux.tpacket3_hdr` with type `u32`.
    snaplen: u32,

    /// Field of `std.os.linux.tpacket3_hdr` with type `u32`.
    len: u32,

    /// Field of `std.os.linux.tpacket3_hdr` with type `u32`.
    status: u32,

    /// Field of `std.os.linux.tpacket3_hdr` with type `u16`.
    mac: u16,

    /// Field of `std.os.linux.tpacket3_hdr` with type `u16`.
    net: u16,

    /// Field of `std.os.linux.tpacket3_hdr` with type `[8]u8`.
    padding: [8]u8,
  };

  /// The `std.os.linux.tpacket_stats_v3` struct in `std.os.linux`.
  pub const tpacket_stats_v3 = struct {

    /// Field of `std.os.linux.tpacket_stats_v3` with type `c_uint`.
    packets: c_uint,

    /// Field of `std.os.linux.tpacket_stats_v3` with type `c_uint`.
    drops: c_uint,

    /// Field of `std.os.linux.tpacket_stats_v3` with type `c_uint`.
    freeze_q_cnt: c_uint,
  };

  /// The `std.os.linux.rlimit_resource` enum in `std.os.linux`.
  pub const rlimit_resource = enum {

    /// Per-process CPU limit, in seconds.
    CPU,

    /// Largest file that can be created, in bytes.
    FSIZE,

    /// Maximum size of data segment, in bytes.
    DATA,

    /// Maximum size of stack segment, in bytes.
    STACK,

    /// Largest core file that can be created, in bytes.
    CORE,

    /// Number of open files.
    NOFILE,

    /// Address space limit.
    AS,

    /// Largest resident set size, in bytes.
    /// This affects swapping; processes that are exceeding their
    /// resident set size will be more likely to have physical memory
    /// taken from them.
    RSS,

    /// Number of processes.
    NPROC,

    /// Locked-in-memory address space.
    MEMLOCK,

    /// Maximum number of file locks.
    LOCKS,

    /// Maximum number of pending signals.
    SIGPENDING,

    /// Maximum bytes in POSIX message queues.
    MSGQUEUE,

    /// Maximum nice priority allowed to raise to.
    /// Nice levels 19 .. -20 correspond to 0 .. 39
    /// values of this resource limit.
    NICE,

    /// Maximum realtime priority allowed for non-privileged
    /// processes.
    RTPRIO,

    /// Maximum CPU time in µs that a process scheduled under a real-time
    /// scheduling policy may consume without making a blocking system
    /// call before being forcibly descheduled.
    RTTIME,
  };

  /// Use `std.os.linux.rlim_t` from `std.os.linux`. Defined as `u64`.
  pub const rlim_t = u64;

  /// The `std.os.linux.RLIM` struct in `std.os.linux`.
  pub const RLIM = struct {

    /// No limit
    pub const INFINITY: rlim_t = undefined;

    /// Use `std.os.linux.RLIM.SAVED_MAX` from `std.os.linux.RLIM`. Defined as `INFINITY`.
    pub const SAVED_MAX = INFINITY;

    /// Use `std.os.linux.RLIM.SAVED_CUR` from `std.os.linux.RLIM`. Defined as `INFINITY`.
    pub const SAVED_CUR = INFINITY;
  };

  /// The `std.os.linux.rlimit` struct in `std.os.linux`.
  pub const rlimit = struct {

    /// Soft limit
    cur: rlim_t,

    /// Hard limit
    max: rlim_t,
  };

  /// The `std.os.linux.MADV` struct in `std.os.linux`.
  pub const MADV = struct {

    /// Use `std.os.linux.MADV.NORMAL` from `std.os.linux.MADV`. Defined as `0`.
    pub const NORMAL = 0;

    /// Use `std.os.linux.MADV.RANDOM` from `std.os.linux.MADV`. Defined as `1`.
    pub const RANDOM = 1;

    /// Use `std.os.linux.MADV.SEQUENTIAL` from `std.os.linux.MADV`. Defined as `2`.
    pub const SEQUENTIAL = 2;

    /// Use `std.os.linux.MADV.WILLNEED` from `std.os.linux.MADV`. Defined as `3`.
    pub const WILLNEED = 3;

    /// Use `std.os.linux.MADV.DONTNEED` from `std.os.linux.MADV`. Defined as `4`.
    pub const DONTNEED = 4;

    /// Use `std.os.linux.MADV.FREE` from `std.os.linux.MADV`. Defined as `8`.
    pub const FREE = 8;

    /// Use `std.os.linux.MADV.REMOVE` from `std.os.linux.MADV`. Defined as `9`.
    pub const REMOVE = 9;

    /// Use `std.os.linux.MADV.DONTFORK` from `std.os.linux.MADV`. Defined as `10`.
    pub const DONTFORK = 10;

    /// Use `std.os.linux.MADV.DOFORK` from `std.os.linux.MADV`. Defined as `11`.
    pub const DOFORK = 11;

    /// Use `std.os.linux.MADV.MERGEABLE` from `std.os.linux.MADV`. Defined as `12`.
    pub const MERGEABLE = 12;

    /// Use `std.os.linux.MADV.UNMERGEABLE` from `std.os.linux.MADV`. Defined as `13`.
    pub const UNMERGEABLE = 13;

    /// Use `std.os.linux.MADV.HUGEPAGE` from `std.os.linux.MADV`. Defined as `14`.
    pub const HUGEPAGE = 14;

    /// Use `std.os.linux.MADV.NOHUGEPAGE` from `std.os.linux.MADV`. Defined as `15`.
    pub const NOHUGEPAGE = 15;

    /// Use `std.os.linux.MADV.DONTDUMP` from `std.os.linux.MADV`. Defined as `16`.
    pub const DONTDUMP = 16;

    /// Use `std.os.linux.MADV.DODUMP` from `std.os.linux.MADV`. Defined as `17`.
    pub const DODUMP = 17;

    /// Use `std.os.linux.MADV.WIPEONFORK` from `std.os.linux.MADV`. Defined as `18`.
    pub const WIPEONFORK = 18;

    /// Use `std.os.linux.MADV.KEEPONFORK` from `std.os.linux.MADV`. Defined as `19`.
    pub const KEEPONFORK = 19;

    /// Use `std.os.linux.MADV.COLD` from `std.os.linux.MADV`. Defined as `20`.
    pub const COLD = 20;

    /// Use `std.os.linux.MADV.PAGEOUT` from `std.os.linux.MADV`. Defined as `21`.
    pub const PAGEOUT = 21;

    /// Use `std.os.linux.MADV.HWPOISON` from `std.os.linux.MADV`. Defined as `100`.
    pub const HWPOISON = 100;

    /// Use `std.os.linux.MADV.SOFT_OFFLINE` from `std.os.linux.MADV`. Defined as `101`.
    pub const SOFT_OFFLINE = 101;
  };

  /// Use `std.os.linux.POSIX_FADV` from `std.os.linux`. See `linux.zig` for the target-specific definition.
  pub const POSIX_FADV = undefined;

  /// The `std.os.linux.timeval` struct in `std.os.linux`.
  pub const timeval = struct {

    /// Field of `std.os.linux.timeval` with type `isize`.
    sec: isize,

    /// Field of `std.os.linux.timeval` with type `i64`.
    usec: i64,
  };

  /// The `std.os.linux.timezone` struct in `std.os.linux`.
  pub const timezone = struct {

    /// Field of `std.os.linux.timezone` with type `i32`.
    minuteswest: i32,

    /// Field of `std.os.linux.timezone` with type `i32`.
    dsttime: i32,
  };

  /// The timespec struct used by the kernel.
  pub const kernel_timespec = struct {

    /// Field of `std.os.linux.kernel_timespec` with type `i64`.
    sec: i64,

    /// Field of `std.os.linux.kernel_timespec` with type `i64`.
    nsec: i64,

    /// For use with `utimensat` and `futimens`.
    pub const NOW: timespec = undefined;

    /// For use with `utimensat` and `futimens`.
    pub const OMIT: timespec = undefined;
  };

  /// For use with `utimensat` and `futimens`.
  pub const UTIME = struct {

    /// Use `std.os.linux.UTIME.NOW` from `std.os.linux.UTIME`. Defined as `.{ .sec = 0, .nsec = 0x3fffffff }`.
    pub const NOW: timespec = .{ .sec = 0, .nsec = 0x3fffffff };

    /// Use `std.os.linux.UTIME.OMIT` from `std.os.linux.UTIME`. Defined as `.{ .sec = 0, .nsec = 0x3ffffffe }`.
    pub const OMIT: timespec = .{ .sec = 0, .nsec = 0x3ffffffe };
  };

  /// The `std.os.linux.timespec` struct in `std.os.linux`.
  pub const timespec = struct {

    /// Field of `std.os.linux.timespec` with type `isize`.
    sec: isize,

    /// Field of `std.os.linux.timespec` with type `isize`.
    nsec: isize,
  };

  /// The `std.os.linux.XDP` struct in `std.os.linux`.
  pub const XDP = struct {

    /// Use `std.os.linux.XDP.SHARED_UMEM` from `std.os.linux.XDP`. Defined as `(1 << 0)`.
    pub const SHARED_UMEM = (1 << 0);

    /// Use `std.os.linux.XDP.COPY` from `std.os.linux.XDP`. Defined as `(1 << 1)`.
    pub const COPY = (1 << 1);

    /// Use `std.os.linux.XDP.ZEROCOPY` from `std.os.linux.XDP`. Defined as `(1 << 2)`.
    pub const ZEROCOPY = (1 << 2);

    /// Use `std.os.linux.XDP.UMEM_UNALIGNED_CHUNK_FLAG` from `std.os.linux.XDP`. Defined as `(1 << 0)`.
    pub const UMEM_UNALIGNED_CHUNK_FLAG = (1 << 0);

    /// Use `std.os.linux.XDP.USE_NEED_WAKEUP` from `std.os.linux.XDP`. Defined as `(1 << 3)`.
    pub const USE_NEED_WAKEUP = (1 << 3);

    /// Use `std.os.linux.XDP.MMAP_OFFSETS` from `std.os.linux.XDP`. Defined as `1`.
    pub const MMAP_OFFSETS = 1;

    /// Use `std.os.linux.XDP.RX_RING` from `std.os.linux.XDP`. Defined as `2`.
    pub const RX_RING = 2;

    /// Use `std.os.linux.XDP.TX_RING` from `std.os.linux.XDP`. Defined as `3`.
    pub const TX_RING = 3;

    /// Use `std.os.linux.XDP.UMEM_REG` from `std.os.linux.XDP`. Defined as `4`.
    pub const UMEM_REG = 4;

    /// Use `std.os.linux.XDP.UMEM_FILL_RING` from `std.os.linux.XDP`. Defined as `5`.
    pub const UMEM_FILL_RING = 5;

    /// Use `std.os.linux.XDP.UMEM_COMPLETION_RING` from `std.os.linux.XDP`. Defined as `6`.
    pub const UMEM_COMPLETION_RING = 6;

    /// Use `std.os.linux.XDP.STATISTICS` from `std.os.linux.XDP`. Defined as `7`.
    pub const STATISTICS = 7;

    /// Use `std.os.linux.XDP.OPTIONS` from `std.os.linux.XDP`. Defined as `8`.
    pub const OPTIONS = 8;

    /// Use `std.os.linux.XDP.OPTIONS_ZEROCOPY` from `std.os.linux.XDP`. Defined as `(1 << 0)`.
    pub const OPTIONS_ZEROCOPY = (1 << 0);

    /// Use `std.os.linux.XDP.PGOFF_RX_RING` from `std.os.linux.XDP`. Defined as `0`.
    pub const PGOFF_RX_RING = 0;

    /// Use `std.os.linux.XDP.PGOFF_TX_RING` from `std.os.linux.XDP`. Defined as `0x80000000`.
    pub const PGOFF_TX_RING = 0x80000000;

    /// Use `std.os.linux.XDP.UMEM_PGOFF_FILL_RING` from `std.os.linux.XDP`. Defined as `0x100000000`.
    pub const UMEM_PGOFF_FILL_RING = 0x100000000;

    /// Use `std.os.linux.XDP.UMEM_PGOFF_COMPLETION_RING` from `std.os.linux.XDP`. Defined as `0x180000000`.
    pub const UMEM_PGOFF_COMPLETION_RING = 0x180000000;
  };

  /// The `std.os.linux.xdp_ring_offset` struct in `std.os.linux`.
  pub const xdp_ring_offset = struct {

    /// Field of `std.os.linux.xdp_ring_offset` with type `u64`.
    producer: u64,

    /// Field of `std.os.linux.xdp_ring_offset` with type `u64`.
    consumer: u64,

    /// Field of `std.os.linux.xdp_ring_offset` with type `u64`.
    desc: u64,

    /// Field of `std.os.linux.xdp_ring_offset` with type `u64`.
    flags: u64,
  };

  /// The `std.os.linux.xdp_mmap_offsets` struct in `std.os.linux`.
  pub const xdp_mmap_offsets = struct {

    /// Field of `std.os.linux.xdp_mmap_offsets` with type `xdp_ring_offset`.
    rx: xdp_ring_offset,

    /// Field of `std.os.linux.xdp_mmap_offsets` with type `xdp_ring_offset`.
    tx: xdp_ring_offset,

    /// Field of `std.os.linux.xdp_mmap_offsets` with type `xdp_ring_offset`.
    fr: xdp_ring_offset,

    /// Field of `std.os.linux.xdp_mmap_offsets` with type `xdp_ring_offset`.
    cr: xdp_ring_offset,
  };

  /// The `std.os.linux.xdp_umem_reg` struct in `std.os.linux`.
  pub const xdp_umem_reg = struct {

    /// Field of `std.os.linux.xdp_umem_reg` with type `u64`.
    addr: u64,

    /// Field of `std.os.linux.xdp_umem_reg` with type `u64`.
    len: u64,

    /// Field of `std.os.linux.xdp_umem_reg` with type `u32`.
    chunk_size: u32,

    /// Field of `std.os.linux.xdp_umem_reg` with type `u32`.
    headroom: u32,

    /// Field of `std.os.linux.xdp_umem_reg` with type `u32`.
    flags: u32,
  };

  /// The `std.os.linux.xdp_statistics` struct in `std.os.linux`.
  pub const xdp_statistics = struct {

    /// Field of `std.os.linux.xdp_statistics` with type `u64`.
    rx_dropped: u64,

    /// Field of `std.os.linux.xdp_statistics` with type `u64`.
    rx_invalid_descs: u64,

    /// Field of `std.os.linux.xdp_statistics` with type `u64`.
    tx_invalid_descs: u64,

    /// Field of `std.os.linux.xdp_statistics` with type `u64`.
    rx_ring_full: u64,

    /// Field of `std.os.linux.xdp_statistics` with type `u64`.
    rx_fill_ring_empty_descs: u64,

    /// Field of `std.os.linux.xdp_statistics` with type `u64`.
    tx_ring_empty_descs: u64,
  };

  /// The `std.os.linux.xdp_options` struct in `std.os.linux`.
  pub const xdp_options = struct {

    /// Field of `std.os.linux.xdp_options` with type `u32`.
    flags: u32,
  };

  /// Use `std.os.linux.XSK_UNALIGNED_BUF_OFFSET_SHIFT` from `std.os.linux`. Defined as `48`.
  pub const XSK_UNALIGNED_BUF_OFFSET_SHIFT = 48;

  /// Use `std.os.linux.XSK_UNALIGNED_BUF_ADDR_MASK` from `std.os.linux`. Defined as `(1 << XSK_UNALIGNED_BUF_OFFSET_SHIFT) - 1`.
  pub const XSK_UNALIGNED_BUF_ADDR_MASK = (1 << XSK_UNALIGNED_BUF_OFFSET_SHIFT) - 1;

  /// The `std.os.linux.xdp_desc` struct in `std.os.linux`.
  pub const xdp_desc = struct {

    /// Field of `std.os.linux.xdp_desc` with type `u64`.
    addr: u64,

    /// Field of `std.os.linux.xdp_desc` with type `u32`.
    len: u32,

    /// Field of `std.os.linux.xdp_desc` with type `u32`.
    options: u32,
  };

  /// Use `std.os.linux.SECUREBITS_DEFAULT` from `std.os.linux`. Defined as `0x00000000`.
  pub const SECUREBITS_DEFAULT = 0x00000000;

  /// Use `std.os.linux.SECURE_NOROOT` from `std.os.linux`. Defined as `0`.
  pub const SECURE_NOROOT = 0;

  /// Use `std.os.linux.SECURE_NOROOT_LOCKED` from `std.os.linux`. Defined as `1`.
  pub const SECURE_NOROOT_LOCKED = 1;

  /// Use `std.os.linux.SECBIT_NOROOT` from `std.os.linux`. Defined as `issecure_mask(SECURE_NOROOT)`.
  pub const SECBIT_NOROOT = issecure_mask(SECURE_NOROOT);

  /// Use `std.os.linux.SECBIT_NOROOT_LOCKED` from `std.os.linux`. Defined as `issecure_mask(SECURE_NOROOT_LOCKED)`.
  pub const SECBIT_NOROOT_LOCKED = issecure_mask(SECURE_NOROOT_LOCKED);

  /// Use `std.os.linux.SECURE_NO_SETUID_FIXUP` from `std.os.linux`. Defined as `2`.
  pub const SECURE_NO_SETUID_FIXUP = 2;

  /// Use `std.os.linux.SECURE_NO_SETUID_FIXUP_LOCKED` from `std.os.linux`. Defined as `3`.
  pub const SECURE_NO_SETUID_FIXUP_LOCKED = 3;

  /// Use `std.os.linux.SECBIT_NO_SETUID_FIXUP` from `std.os.linux`. Defined as `issecure_mask(SECURE_NO_SETUID_FIXUP)`.
  pub const SECBIT_NO_SETUID_FIXUP = issecure_mask(SECURE_NO_SETUID_FIXUP);

  /// Use `std.os.linux.SECBIT_NO_SETUID_FIXUP_LOCKED` from `std.os.linux`. Defined as `issecure_mask(SECURE_NO_SETUID_FIXUP_LOCKED)`.
  pub const SECBIT_NO_SETUID_FIXUP_LOCKED = issecure_mask(SECURE_NO_SETUID_FIXUP_LOCKED);

  /// Use `std.os.linux.SECURE_KEEP_CAPS` from `std.os.linux`. Defined as `4`.
  pub const SECURE_KEEP_CAPS = 4;

  /// Use `std.os.linux.SECURE_KEEP_CAPS_LOCKED` from `std.os.linux`. Defined as `5`.
  pub const SECURE_KEEP_CAPS_LOCKED = 5;

  /// Use `std.os.linux.SECBIT_KEEP_CAPS` from `std.os.linux`. Defined as `issecure_mask(SECURE_KEEP_CAPS)`.
  pub const SECBIT_KEEP_CAPS = issecure_mask(SECURE_KEEP_CAPS);

  /// Use `std.os.linux.SECBIT_KEEP_CAPS_LOCKED` from `std.os.linux`. Defined as `issecure_mask(SECURE_KEEP_CAPS_LOCKED)`.
  pub const SECBIT_KEEP_CAPS_LOCKED = issecure_mask(SECURE_KEEP_CAPS_LOCKED);

  /// Use `std.os.linux.SECURE_NO_CAP_AMBIENT_RAISE` from `std.os.linux`. Defined as `6`.
  pub const SECURE_NO_CAP_AMBIENT_RAISE = 6;

  /// Use `std.os.linux.SECURE_NO_CAP_AMBIENT_RAISE_LOCKED` from `std.os.linux`. Defined as `7`.
  pub const SECURE_NO_CAP_AMBIENT_RAISE_LOCKED = 7;

  /// Use `std.os.linux.SECBIT_NO_CAP_AMBIENT_RAISE` from `std.os.linux`. Defined as `issecure_mask(SECURE_NO_CAP_AMBIENT_RAISE)`.
  pub const SECBIT_NO_CAP_AMBIENT_RAISE = issecure_mask(SECURE_NO_CAP_AMBIENT_RAISE);

  /// Use `std.os.linux.SECBIT_NO_CAP_AMBIENT_RAISE_LOCKED` from `std.os.linux`. Defined as `issecure_mask(SECURE_NO_CAP_AMBIENT_RAISE_LOCKED)`.
  pub const SECBIT_NO_CAP_AMBIENT_RAISE_LOCKED = issecure_mask(SECURE_NO_CAP_AMBIENT_RAISE_LOCKED);

  /// Use `std.os.linux.SECURE_ALL_BITS` from `std.os.linux`. See `linux.zig` for the target-specific definition.
  pub const SECURE_ALL_BITS = undefined;

  /// Use `std.os.linux.SECURE_ALL_LOCKS` from `std.os.linux`. Defined as `SECURE_ALL_BITS << 1`.
  pub const SECURE_ALL_LOCKS = SECURE_ALL_BITS << 1;

  /// The `std.os.linux.PR` enum in `std.os.linux`.
  pub const PR = enum {

    /// Use `.SET_PDEATHSIG` when a `std.os.linux.PR` value is expected.
    SET_PDEATHSIG,

    /// Use `.GET_PDEATHSIG` when a `std.os.linux.PR` value is expected.
    GET_PDEATHSIG,

    /// Use `.GET_DUMPABLE` when a `std.os.linux.PR` value is expected.
    GET_DUMPABLE,

    /// Use `.SET_DUMPABLE` when a `std.os.linux.PR` value is expected.
    SET_DUMPABLE,

    /// Use `.GET_UNALIGN` when a `std.os.linux.PR` value is expected.
    GET_UNALIGN,

    /// Use `.SET_UNALIGN` when a `std.os.linux.PR` value is expected.
    SET_UNALIGN,

    /// Use `.GET_KEEPCAPS` when a `std.os.linux.PR` value is expected.
    GET_KEEPCAPS,

    /// Use `.SET_KEEPCAPS` when a `std.os.linux.PR` value is expected.
    SET_KEEPCAPS,

    /// Use `.GET_FPEMU` when a `std.os.linux.PR` value is expected.
    GET_FPEMU,

    /// Use `.SET_FPEMU` when a `std.os.linux.PR` value is expected.
    SET_FPEMU,

    /// Use `.GET_FPEXC` when a `std.os.linux.PR` value is expected.
    GET_FPEXC,

    /// Use `.SET_FPEXC` when a `std.os.linux.PR` value is expected.
    SET_FPEXC,

    /// Use `.GET_TIMING` when a `std.os.linux.PR` value is expected.
    GET_TIMING,

    /// Use `.SET_TIMING` when a `std.os.linux.PR` value is expected.
    SET_TIMING,

    /// Use `.SET_NAME` when a `std.os.linux.PR` value is expected.
    SET_NAME,

    /// Use `.GET_NAME` when a `std.os.linux.PR` value is expected.
    GET_NAME,

    /// Use `.GET_ENDIAN` when a `std.os.linux.PR` value is expected.
    GET_ENDIAN,

    /// Use `.SET_ENDIAN` when a `std.os.linux.PR` value is expected.
    SET_ENDIAN,

    /// Use `.GET_SECCOMP` when a `std.os.linux.PR` value is expected.
    GET_SECCOMP,

    /// Use `.SET_SECCOMP` when a `std.os.linux.PR` value is expected.
    SET_SECCOMP,

    /// Use `.CAPBSET_READ` when a `std.os.linux.PR` value is expected.
    CAPBSET_READ,

    /// Use `.CAPBSET_DROP` when a `std.os.linux.PR` value is expected.
    CAPBSET_DROP,

    /// Use `.GET_TSC` when a `std.os.linux.PR` value is expected.
    GET_TSC,

    /// Use `.SET_TSC` when a `std.os.linux.PR` value is expected.
    SET_TSC,

    /// Use `.GET_SECUREBITS` when a `std.os.linux.PR` value is expected.
    GET_SECUREBITS,

    /// Use `.SET_SECUREBITS` when a `std.os.linux.PR` value is expected.
    SET_SECUREBITS,

    /// Use `.SET_TIMERSLACK` when a `std.os.linux.PR` value is expected.
    SET_TIMERSLACK,

    /// Use `.GET_TIMERSLACK` when a `std.os.linux.PR` value is expected.
    GET_TIMERSLACK,

    /// Use `.TASK_PERF_EVENTS_DISABLE` when a `std.os.linux.PR` value is expected.
    TASK_PERF_EVENTS_DISABLE,

    /// Use `.TASK_PERF_EVENTS_ENABLE` when a `std.os.linux.PR` value is expected.
    TASK_PERF_EVENTS_ENABLE,

    /// Use `.MCE_KILL` when a `std.os.linux.PR` value is expected.
    MCE_KILL,

    /// Use `.MCE_KILL_GET` when a `std.os.linux.PR` value is expected.
    MCE_KILL_GET,

    /// Use `.SET_MM` when a `std.os.linux.PR` value is expected.
    SET_MM,

    /// Use `.SET_PTRACER` when a `std.os.linux.PR` value is expected.
    SET_PTRACER,

    /// Use `.SET_CHILD_SUBREAPER` when a `std.os.linux.PR` value is expected.
    SET_CHILD_SUBREAPER,

    /// Use `.GET_CHILD_SUBREAPER` when a `std.os.linux.PR` value is expected.
    GET_CHILD_SUBREAPER,

    /// Use `.SET_NO_NEW_PRIVS` when a `std.os.linux.PR` value is expected.
    SET_NO_NEW_PRIVS,

    /// Use `.GET_NO_NEW_PRIVS` when a `std.os.linux.PR` value is expected.
    GET_NO_NEW_PRIVS,

    /// Use `.GET_TID_ADDRESS` when a `std.os.linux.PR` value is expected.
    GET_TID_ADDRESS,

    /// Use `.SET_THP_DISABLE` when a `std.os.linux.PR` value is expected.
    SET_THP_DISABLE,

    /// Use `.GET_THP_DISABLE` when a `std.os.linux.PR` value is expected.
    GET_THP_DISABLE,

    /// Use `.MPX_ENABLE_MANAGEMENT` when a `std.os.linux.PR` value is expected.
    MPX_ENABLE_MANAGEMENT,

    /// Use `.MPX_DISABLE_MANAGEMENT` when a `std.os.linux.PR` value is expected.
    MPX_DISABLE_MANAGEMENT,

    /// Use `.SET_FP_MODE` when a `std.os.linux.PR` value is expected.
    SET_FP_MODE,

    /// Use `.GET_FP_MODE` when a `std.os.linux.PR` value is expected.
    GET_FP_MODE,

    /// Use `.CAP_AMBIENT` when a `std.os.linux.PR` value is expected.
    CAP_AMBIENT,

    /// Use `.SVE_SET_VL` when a `std.os.linux.PR` value is expected.
    SVE_SET_VL,

    /// Use `.SVE_GET_VL` when a `std.os.linux.PR` value is expected.
    SVE_GET_VL,

    /// Use `.GET_SPECULATION_CTRL` when a `std.os.linux.PR` value is expected.
    GET_SPECULATION_CTRL,

    /// Use `.SET_SPECULATION_CTRL` when a `std.os.linux.PR` value is expected.
    SET_SPECULATION_CTRL,

    /// Use `std.os.linux.PR.UNALIGN_NOPRINT` from `std.os.linux.PR`. Defined as `1`.
    pub const UNALIGN_NOPRINT = 1;

    /// Use `std.os.linux.PR.UNALIGN_SIGBUS` from `std.os.linux.PR`. Defined as `2`.
    pub const UNALIGN_SIGBUS = 2;

    /// Use `std.os.linux.PR.FPEMU_NOPRINT` from `std.os.linux.PR`. Defined as `1`.
    pub const FPEMU_NOPRINT = 1;

    /// Use `std.os.linux.PR.FPEMU_SIGFPE` from `std.os.linux.PR`. Defined as `2`.
    pub const FPEMU_SIGFPE = 2;

    /// Use `std.os.linux.PR.FP_EXC_SW_ENABLE` from `std.os.linux.PR`. Defined as `0x80`.
    pub const FP_EXC_SW_ENABLE = 0x80;

    /// Use `std.os.linux.PR.FP_EXC_DIV` from `std.os.linux.PR`. Defined as `0x010000`.
    pub const FP_EXC_DIV = 0x010000;

    /// Use `std.os.linux.PR.FP_EXC_OVF` from `std.os.linux.PR`. Defined as `0x020000`.
    pub const FP_EXC_OVF = 0x020000;

    /// Use `std.os.linux.PR.FP_EXC_UND` from `std.os.linux.PR`. Defined as `0x040000`.
    pub const FP_EXC_UND = 0x040000;

    /// Use `std.os.linux.PR.FP_EXC_RES` from `std.os.linux.PR`. Defined as `0x080000`.
    pub const FP_EXC_RES = 0x080000;

    /// Use `std.os.linux.PR.FP_EXC_INV` from `std.os.linux.PR`. Defined as `0x100000`.
    pub const FP_EXC_INV = 0x100000;

    /// Use `std.os.linux.PR.FP_EXC_DISABLED` from `std.os.linux.PR`. Defined as `0`.
    pub const FP_EXC_DISABLED = 0;

    /// Use `std.os.linux.PR.FP_EXC_NONRECOV` from `std.os.linux.PR`. Defined as `1`.
    pub const FP_EXC_NONRECOV = 1;

    /// Use `std.os.linux.PR.FP_EXC_ASYNC` from `std.os.linux.PR`. Defined as `2`.
    pub const FP_EXC_ASYNC = 2;

    /// Use `std.os.linux.PR.FP_EXC_PRECISE` from `std.os.linux.PR`. Defined as `3`.
    pub const FP_EXC_PRECISE = 3;

    /// Use `std.os.linux.PR.TIMING_STATISTICAL` from `std.os.linux.PR`. Defined as `0`.
    pub const TIMING_STATISTICAL = 0;

    /// Use `std.os.linux.PR.TIMING_TIMESTAMP` from `std.os.linux.PR`. Defined as `1`.
    pub const TIMING_TIMESTAMP = 1;

    /// Use `std.os.linux.PR.ENDIAN_BIG` from `std.os.linux.PR`. Defined as `0`.
    pub const ENDIAN_BIG = 0;

    /// Use `std.os.linux.PR.ENDIAN_LITTLE` from `std.os.linux.PR`. Defined as `1`.
    pub const ENDIAN_LITTLE = 1;

    /// Use `std.os.linux.PR.ENDIAN_PPC_LITTLE` from `std.os.linux.PR`. Defined as `2`.
    pub const ENDIAN_PPC_LITTLE = 2;

    /// Use `std.os.linux.PR.TSC_ENABLE` from `std.os.linux.PR`. Defined as `1`.
    pub const TSC_ENABLE = 1;

    /// Use `std.os.linux.PR.TSC_SIGSEGV` from `std.os.linux.PR`. Defined as `2`.
    pub const TSC_SIGSEGV = 2;

    /// Use `std.os.linux.PR.MCE_KILL_CLEAR` from `std.os.linux.PR`. Defined as `0`.
    pub const MCE_KILL_CLEAR = 0;

    /// Use `std.os.linux.PR.MCE_KILL_SET` from `std.os.linux.PR`. Defined as `1`.
    pub const MCE_KILL_SET = 1;

    /// Use `std.os.linux.PR.MCE_KILL_LATE` from `std.os.linux.PR`. Defined as `0`.
    pub const MCE_KILL_LATE = 0;

    /// Use `std.os.linux.PR.MCE_KILL_EARLY` from `std.os.linux.PR`. Defined as `1`.
    pub const MCE_KILL_EARLY = 1;

    /// Use `std.os.linux.PR.MCE_KILL_DEFAULT` from `std.os.linux.PR`. Defined as `2`.
    pub const MCE_KILL_DEFAULT = 2;

    /// Use `std.os.linux.PR.SET_MM_START_CODE` from `std.os.linux.PR`. Defined as `1`.
    pub const SET_MM_START_CODE = 1;

    /// Use `std.os.linux.PR.SET_MM_END_CODE` from `std.os.linux.PR`. Defined as `2`.
    pub const SET_MM_END_CODE = 2;

    /// Use `std.os.linux.PR.SET_MM_START_DATA` from `std.os.linux.PR`. Defined as `3`.
    pub const SET_MM_START_DATA = 3;

    /// Use `std.os.linux.PR.SET_MM_END_DATA` from `std.os.linux.PR`. Defined as `4`.
    pub const SET_MM_END_DATA = 4;

    /// Use `std.os.linux.PR.SET_MM_START_STACK` from `std.os.linux.PR`. Defined as `5`.
    pub const SET_MM_START_STACK = 5;

    /// Use `std.os.linux.PR.SET_MM_START_BRK` from `std.os.linux.PR`. Defined as `6`.
    pub const SET_MM_START_BRK = 6;

    /// Use `std.os.linux.PR.SET_MM_BRK` from `std.os.linux.PR`. Defined as `7`.
    pub const SET_MM_BRK = 7;

    /// Use `std.os.linux.PR.SET_MM_ARG_START` from `std.os.linux.PR`. Defined as `8`.
    pub const SET_MM_ARG_START = 8;

    /// Use `std.os.linux.PR.SET_MM_ARG_END` from `std.os.linux.PR`. Defined as `9`.
    pub const SET_MM_ARG_END = 9;

    /// Use `std.os.linux.PR.SET_MM_ENV_START` from `std.os.linux.PR`. Defined as `10`.
    pub const SET_MM_ENV_START = 10;

    /// Use `std.os.linux.PR.SET_MM_ENV_END` from `std.os.linux.PR`. Defined as `11`.
    pub const SET_MM_ENV_END = 11;

    /// Use `std.os.linux.PR.SET_MM_AUXV` from `std.os.linux.PR`. Defined as `12`.
    pub const SET_MM_AUXV = 12;

    /// Use `std.os.linux.PR.SET_MM_EXE_FILE` from `std.os.linux.PR`. Defined as `13`.
    pub const SET_MM_EXE_FILE = 13;

    /// Use `std.os.linux.PR.SET_MM_MAP` from `std.os.linux.PR`. Defined as `14`.
    pub const SET_MM_MAP = 14;

    /// Use `std.os.linux.PR.SET_MM_MAP_SIZE` from `std.os.linux.PR`. Defined as `15`.
    pub const SET_MM_MAP_SIZE = 15;

    /// Use `std.os.linux.PR.SET_PTRACER_ANY` from `std.os.linux.PR`. Defined as `maxInt(c_ulong)`.
    pub const SET_PTRACER_ANY = maxInt(c_ulong);

    /// Use `std.os.linux.PR.FP_MODE_FR` from `std.os.linux.PR`. Defined as `1 << 0`.
    pub const FP_MODE_FR = 1 << 0;

    /// Use `std.os.linux.PR.FP_MODE_FRE` from `std.os.linux.PR`. Defined as `1 << 1`.
    pub const FP_MODE_FRE = 1 << 1;

    /// Use `std.os.linux.PR.CAP_AMBIENT_IS_SET` from `std.os.linux.PR`. Defined as `1`.
    pub const CAP_AMBIENT_IS_SET = 1;

    /// Use `std.os.linux.PR.CAP_AMBIENT_RAISE` from `std.os.linux.PR`. Defined as `2`.
    pub const CAP_AMBIENT_RAISE = 2;

    /// Use `std.os.linux.PR.CAP_AMBIENT_LOWER` from `std.os.linux.PR`. Defined as `3`.
    pub const CAP_AMBIENT_LOWER = 3;

    /// Use `std.os.linux.PR.CAP_AMBIENT_CLEAR_ALL` from `std.os.linux.PR`. Defined as `4`.
    pub const CAP_AMBIENT_CLEAR_ALL = 4;

    /// Use `std.os.linux.PR.SVE_SET_VL_ONEXEC` from `std.os.linux.PR`. Defined as `1 << 18`.
    pub const SVE_SET_VL_ONEXEC = 1 << 18;

    /// Use `std.os.linux.PR.SVE_VL_LEN_MASK` from `std.os.linux.PR`. Defined as `0xffff`.
    pub const SVE_VL_LEN_MASK = 0xffff;

    /// Use `std.os.linux.PR.SVE_VL_INHERIT` from `std.os.linux.PR`. Defined as `1 << 17`.
    pub const SVE_VL_INHERIT = 1 << 17;

    /// Use `std.os.linux.PR.SPEC_STORE_BYPASS` from `std.os.linux.PR`. Defined as `0`.
    pub const SPEC_STORE_BYPASS = 0;

    /// Use `std.os.linux.PR.SPEC_NOT_AFFECTED` from `std.os.linux.PR`. Defined as `0`.
    pub const SPEC_NOT_AFFECTED = 0;

    /// Use `std.os.linux.PR.SPEC_PRCTL` from `std.os.linux.PR`. Defined as `1 << 0`.
    pub const SPEC_PRCTL = 1 << 0;

    /// Use `std.os.linux.PR.SPEC_ENABLE` from `std.os.linux.PR`. Defined as `1 << 1`.
    pub const SPEC_ENABLE = 1 << 1;

    /// Use `std.os.linux.PR.SPEC_DISABLE` from `std.os.linux.PR`. Defined as `1 << 2`.
    pub const SPEC_DISABLE = 1 << 2;

    /// Use `std.os.linux.PR.SPEC_FORCE_DISABLE` from `std.os.linux.PR`. Defined as `1 << 3`.
    pub const SPEC_FORCE_DISABLE = 1 << 3;
  };

  /// The `std.os.linux.prctl_mm_map` struct in `std.os.linux`.
  pub const prctl_mm_map = struct {

    /// Field of `std.os.linux.prctl_mm_map` with type `u64`.
    start_code: u64,

    /// Field of `std.os.linux.prctl_mm_map` with type `u64`.
    end_code: u64,

    /// Field of `std.os.linux.prctl_mm_map` with type `u64`.
    start_data: u64,

    /// Field of `std.os.linux.prctl_mm_map` with type `u64`.
    end_data: u64,

    /// Field of `std.os.linux.prctl_mm_map` with type `u64`.
    start_brk: u64,

    /// Field of `std.os.linux.prctl_mm_map` with type `u64`.
    brk: u64,

    /// Field of `std.os.linux.prctl_mm_map` with type `u64`.
    start_stack: u64,

    /// Field of `std.os.linux.prctl_mm_map` with type `u64`.
    arg_start: u64,

    /// Field of `std.os.linux.prctl_mm_map` with type `u64`.
    arg_end: u64,

    /// Field of `std.os.linux.prctl_mm_map` with type `u64`.
    env_start: u64,

    /// Field of `std.os.linux.prctl_mm_map` with type `u64`.
    env_end: u64,

    /// Field of `std.os.linux.prctl_mm_map` with type `*u64`.
    auxv: *u64,

    /// Field of `std.os.linux.prctl_mm_map` with type `u32`.
    auxv_size: u32,

    /// Field of `std.os.linux.prctl_mm_map` with type `u32`.
    exe_fd: u32,
  };

  /// The `std.os.linux.NETLINK` struct in `std.os.linux`.
  pub const NETLINK = struct {

    /// Routing/device hook
    pub const ROUTE = 0;

    /// Unused number
    pub const UNUSED = 1;

    /// Reserved for user mode socket protocols
    pub const USERSOCK = 2;

    /// Unused number, formerly ip_queue
    pub const FIREWALL = 3;

    /// socket monitoring
    pub const SOCK_DIAG = 4;

    /// netfilter/iptables ULOG
    pub const NFLOG = 5;

    /// ipsec
    pub const XFRM = 6;

    /// SELinux event notifications
    pub const SELINUX = 7;

    /// Open-iSCSI
    pub const ISCSI = 8;

    /// auditing
    pub const AUDIT = 9;

    /// Use `std.os.linux.NETLINK.FIB_LOOKUP` from `std.os.linux.NETLINK`. Defined as `10`.
    pub const FIB_LOOKUP = 10;

    /// Use `std.os.linux.NETLINK.CONNECTOR` from `std.os.linux.NETLINK`. Defined as `11`.
    pub const CONNECTOR = 11;

    /// netfilter subsystem
    pub const NETFILTER = 12;

    /// Use `std.os.linux.NETLINK.IP6_FW` from `std.os.linux.NETLINK`. Defined as `13`.
    pub const IP6_FW = 13;

    /// DECnet routing messages
    pub const DNRTMSG = 14;

    /// Kernel messages to userspace
    pub const KOBJECT_UEVENT = 15;

    /// Use `std.os.linux.NETLINK.GENERIC` from `std.os.linux.NETLINK`. Defined as `16`.
    pub const GENERIC = 16;

    /// SCSI Transports
    pub const SCSITRANSPORT = 18;

    /// Use `std.os.linux.NETLINK.ECRYPTFS` from `std.os.linux.NETLINK`. Defined as `19`.
    pub const ECRYPTFS = 19;

    /// Use `std.os.linux.NETLINK.RDMA` from `std.os.linux.NETLINK`. Defined as `20`.
    pub const RDMA = 20;

    /// Crypto layer
    pub const CRYPTO = 21;

    /// SMC monitoring
    pub const SMC = 22;
  };

  /// It is request message.
  pub const NLM_F_REQUEST = 0x01;

  /// Multipart message, terminated by NLMSG_DONE
  pub const NLM_F_MULTI = 0x02;

  /// Reply with ack, with zero or error code
  pub const NLM_F_ACK = 0x04;

  /// Echo this request
  pub const NLM_F_ECHO = 0x08;

  /// Dump was inconsistent due to sequence change
  pub const NLM_F_DUMP_INTR = 0x10;

  /// Dump was filtered as requested
  pub const NLM_F_DUMP_FILTERED = 0x20;

  /// specify tree root
  pub const NLM_F_ROOT = 0x100;

  /// return all matching
  pub const NLM_F_MATCH = 0x200;

  /// atomic GET
  pub const NLM_F_ATOMIC = 0x400;

  /// Use `std.os.linux.NLM_F_DUMP` from `std.os.linux`. Defined as `NLM_F_ROOT | NLM_F_MATCH`.
  pub const NLM_F_DUMP = NLM_F_ROOT | NLM_F_MATCH;

  /// Override existing
  pub const NLM_F_REPLACE = 0x100;

  /// Do not touch, if it exists
  pub const NLM_F_EXCL = 0x200;

  /// Create, if it does not exist
  pub const NLM_F_CREATE = 0x400;

  /// Add to end of list
  pub const NLM_F_APPEND = 0x800;

  /// Do not delete recursively
  pub const NLM_F_NONREC = 0x100;

  /// request was capped
  pub const NLM_F_CAPPED = 0x100;

  /// extended ACK TVLs were included
  pub const NLM_F_ACK_TLVS = 0x200;

  /// The `std.os.linux.NetlinkMessageType` enum in `std.os.linux`.
  pub const NetlinkMessageType = enum {

    /// < 0x10: reserved control messages
    pub const MIN_TYPE = 0x10;

    /// Nothing.
    NOOP,

    /// Error
    ERROR,

    /// End of a dump
    DONE,

    /// Data lost
    OVERRUN,

    /// Use `.RTM_NEWLINK` when a `std.os.linux.NetlinkMessageType` value is expected.
    RTM_NEWLINK,

    /// Use `.RTM_DELLINK` when a `std.os.linux.NetlinkMessageType` value is expected.
    RTM_DELLINK,

    /// Use `.RTM_GETLINK` when a `std.os.linux.NetlinkMessageType` value is expected.
    RTM_GETLINK,

    /// Use `.RTM_SETLINK` when a `std.os.linux.NetlinkMessageType` value is expected.
    RTM_SETLINK,

    /// Use `.RTM_NEWADDR` when a `std.os.linux.NetlinkMessageType` value is expected.
    RTM_NEWADDR,

    /// Use `.RTM_DELADDR` when a `std.os.linux.NetlinkMessageType` value is expected.
    RTM_DELADDR,

    /// Use `.RTM_GETADDR` when a `std.os.linux.NetlinkMessageType` value is expected.
    RTM_GETADDR,

    /// Use `.RTM_NEWROUTE` when a `std.os.linux.NetlinkMessageType` value is expected.
    RTM_NEWROUTE,

    /// Use `.RTM_DELROUTE` when a `std.os.linux.NetlinkMessageType` value is expected.
    RTM_DELROUTE,

    /// Use `.RTM_GETROUTE` when a `std.os.linux.NetlinkMessageType` value is expected.
    RTM_GETROUTE,

    /// Use `.RTM_NEWNEIGH` when a `std.os.linux.NetlinkMessageType` value is expected.
    RTM_NEWNEIGH,

    /// Use `.RTM_DELNEIGH` when a `std.os.linux.NetlinkMessageType` value is expected.
    RTM_DELNEIGH,

    /// Use `.RTM_GETNEIGH` when a `std.os.linux.NetlinkMessageType` value is expected.
    RTM_GETNEIGH,

    /// Use `.RTM_NEWRULE` when a `std.os.linux.NetlinkMessageType` value is expected.
    RTM_NEWRULE,

    /// Use `.RTM_DELRULE` when a `std.os.linux.NetlinkMessageType` value is expected.
    RTM_DELRULE,

    /// Use `.RTM_GETRULE` when a `std.os.linux.NetlinkMessageType` value is expected.
    RTM_GETRULE,

    /// Use `.RTM_NEWQDISC` when a `std.os.linux.NetlinkMessageType` value is expected.
    RTM_NEWQDISC,

    /// Use `.RTM_DELQDISC` when a `std.os.linux.NetlinkMessageType` value is expected.
    RTM_DELQDISC,

    /// Use `.RTM_GETQDISC` when a `std.os.linux.NetlinkMessageType` value is expected.
    RTM_GETQDISC,

    /// Use `.RTM_NEWTCLASS` when a `std.os.linux.NetlinkMessageType` value is expected.
    RTM_NEWTCLASS,

    /// Use `.RTM_DELTCLASS` when a `std.os.linux.NetlinkMessageType` value is expected.
    RTM_DELTCLASS,

    /// Use `.RTM_GETTCLASS` when a `std.os.linux.NetlinkMessageType` value is expected.
    RTM_GETTCLASS,

    /// Use `.RTM_NEWTFILTER` when a `std.os.linux.NetlinkMessageType` value is expected.
    RTM_NEWTFILTER,

    /// Use `.RTM_DELTFILTER` when a `std.os.linux.NetlinkMessageType` value is expected.
    RTM_DELTFILTER,

    /// Use `.RTM_GETTFILTER` when a `std.os.linux.NetlinkMessageType` value is expected.
    RTM_GETTFILTER,

    /// Use `.RTM_NEWACTION` when a `std.os.linux.NetlinkMessageType` value is expected.
    RTM_NEWACTION,

    /// Use `.RTM_DELACTION` when a `std.os.linux.NetlinkMessageType` value is expected.
    RTM_DELACTION,

    /// Use `.RTM_GETACTION` when a `std.os.linux.NetlinkMessageType` value is expected.
    RTM_GETACTION,

    /// Use `.RTM_NEWPREFIX` when a `std.os.linux.NetlinkMessageType` value is expected.
    RTM_NEWPREFIX,

    /// Use `.RTM_GETMULTICAST` when a `std.os.linux.NetlinkMessageType` value is expected.
    RTM_GETMULTICAST,

    /// Use `.RTM_GETANYCAST` when a `std.os.linux.NetlinkMessageType` value is expected.
    RTM_GETANYCAST,

    /// Use `.RTM_NEWNEIGHTBL` when a `std.os.linux.NetlinkMessageType` value is expected.
    RTM_NEWNEIGHTBL,

    /// Use `.RTM_GETNEIGHTBL` when a `std.os.linux.NetlinkMessageType` value is expected.
    RTM_GETNEIGHTBL,

    /// Use `.RTM_SETNEIGHTBL` when a `std.os.linux.NetlinkMessageType` value is expected.
    RTM_SETNEIGHTBL,

    /// Use `.RTM_NEWNDUSEROPT` when a `std.os.linux.NetlinkMessageType` value is expected.
    RTM_NEWNDUSEROPT,

    /// Use `.RTM_NEWADDRLABEL` when a `std.os.linux.NetlinkMessageType` value is expected.
    RTM_NEWADDRLABEL,

    /// Use `.RTM_DELADDRLABEL` when a `std.os.linux.NetlinkMessageType` value is expected.
    RTM_DELADDRLABEL,

    /// Use `.RTM_GETADDRLABEL` when a `std.os.linux.NetlinkMessageType` value is expected.
    RTM_GETADDRLABEL,

    /// Use `.RTM_GETDCB` when a `std.os.linux.NetlinkMessageType` value is expected.
    RTM_GETDCB,

    /// Use `.RTM_SETDCB` when a `std.os.linux.NetlinkMessageType` value is expected.
    RTM_SETDCB,

    /// Use `.RTM_NEWNETCONF` when a `std.os.linux.NetlinkMessageType` value is expected.
    RTM_NEWNETCONF,

    /// Use `.RTM_DELNETCONF` when a `std.os.linux.NetlinkMessageType` value is expected.
    RTM_DELNETCONF,

    /// Use `.RTM_GETNETCONF` when a `std.os.linux.NetlinkMessageType` value is expected.
    RTM_GETNETCONF,

    /// Use `.RTM_NEWMDB` when a `std.os.linux.NetlinkMessageType` value is expected.
    RTM_NEWMDB,

    /// Use `.RTM_DELMDB` when a `std.os.linux.NetlinkMessageType` value is expected.
    RTM_DELMDB,

    /// Use `.RTM_GETMDB` when a `std.os.linux.NetlinkMessageType` value is expected.
    RTM_GETMDB,

    /// Use `.RTM_NEWNSID` when a `std.os.linux.NetlinkMessageType` value is expected.
    RTM_NEWNSID,

    /// Use `.RTM_DELNSID` when a `std.os.linux.NetlinkMessageType` value is expected.
    RTM_DELNSID,

    /// Use `.RTM_GETNSID` when a `std.os.linux.NetlinkMessageType` value is expected.
    RTM_GETNSID,

    /// Use `.RTM_NEWSTATS` when a `std.os.linux.NetlinkMessageType` value is expected.
    RTM_NEWSTATS,

    /// Use `.RTM_GETSTATS` when a `std.os.linux.NetlinkMessageType` value is expected.
    RTM_GETSTATS,

    /// Use `.RTM_NEWCACHEREPORT` when a `std.os.linux.NetlinkMessageType` value is expected.
    RTM_NEWCACHEREPORT,

    /// Use `.RTM_NEWCHAIN` when a `std.os.linux.NetlinkMessageType` value is expected.
    RTM_NEWCHAIN,

    /// Use `.RTM_DELCHAIN` when a `std.os.linux.NetlinkMessageType` value is expected.
    RTM_DELCHAIN,

    /// Use `.RTM_GETCHAIN` when a `std.os.linux.NetlinkMessageType` value is expected.
    RTM_GETCHAIN,

    /// Use `.RTM_NEWNEXTHOP` when a `std.os.linux.NetlinkMessageType` value is expected.
    RTM_NEWNEXTHOP,

    /// Use `.RTM_DELNEXTHOP` when a `std.os.linux.NetlinkMessageType` value is expected.
    RTM_DELNEXTHOP,

    /// Use `.RTM_GETNEXTHOP` when a `std.os.linux.NetlinkMessageType` value is expected.
    RTM_GETNEXTHOP,
  };

  /// Netlink message header
  /// Specified in RFC 3549 Section 2.3.2
  pub const nlmsghdr = struct {

    /// Length of message including header
    len: u32,

    /// Message content
    type: NetlinkMessageType,

    /// Additional flags
    flags: u16,

    /// Sequence number
    seq: u32,

    /// Sending process port ID
    pid: u32,
  };

  /// The `std.os.linux.ifinfomsg` struct in `std.os.linux`.
  pub const ifinfomsg = struct {

    /// Field of `std.os.linux.ifinfomsg` with type `u8`.
    family: u8,

    /// Field of `std.os.linux.ifinfomsg` with type `u8`. Defaults to `0`.
    __pad1: u8,

    /// ARPHRD_*
    type: c_ushort,

    /// Link index
    index: c_int,

    /// IFF_* flags
    flags: c_uint,

    /// IFF_* change mask
    change: c_uint,
  };

  /// The `std.os.linux.rtattr` struct in `std.os.linux`.
  pub const rtattr = struct {

    /// Length of option
    len: c_ushort,

    /// Use `std.os.linux.rtattr.ALIGNTO` from `std.os.linux.rtattr`. Defined as `4`.
    pub const ALIGNTO = 4;
  };

  /// The `std.os.linux.IFA` enum in `std.os.linux`.
  pub const IFA = enum {

    /// Use `.UNSPEC` when a `std.os.linux.IFA` value is expected.
    UNSPEC,

    /// Use `.ADDRESS` when a `std.os.linux.IFA` value is expected.
    ADDRESS,

    /// Use `.LOCAL` when a `std.os.linux.IFA` value is expected.
    LOCAL,

    /// Use `.LABEL` when a `std.os.linux.IFA` value is expected.
    LABEL,

    /// Use `.BROADCAST` when a `std.os.linux.IFA` value is expected.
    BROADCAST,

    /// Use `.ANYCAST` when a `std.os.linux.IFA` value is expected.
    ANYCAST,

    /// Use `.CACHEINFO` when a `std.os.linux.IFA` value is expected.
    CACHEINFO,

    /// Use `.MULTICAST` when a `std.os.linux.IFA` value is expected.
    MULTICAST,

    /// Use `.FLAGS` when a `std.os.linux.IFA` value is expected.
    FLAGS,

    /// Use `.RT_PRIORITY` when a `std.os.linux.IFA` value is expected.
    RT_PRIORITY,

    /// Use `.TARGET_NETNSID` when a `std.os.linux.IFA` value is expected.
    TARGET_NETNSID,

    /// Use `.PROTO` when a `std.os.linux.IFA` value is expected.
    PROTO,
  };

  /// The `std.os.linux.IFLA` enum in `std.os.linux`.
  pub const IFLA = enum {

    /// Use `.UNSPEC` when a `std.os.linux.IFLA` value is expected.
    UNSPEC,

    /// Use `.ADDRESS` when a `std.os.linux.IFLA` value is expected.
    ADDRESS,

    /// Use `.BROADCAST` when a `std.os.linux.IFLA` value is expected.
    BROADCAST,

    /// Use `.IFNAME` when a `std.os.linux.IFLA` value is expected.
    IFNAME,

    /// Use `.MTU` when a `std.os.linux.IFLA` value is expected.
    MTU,

    /// Use `.LINK` when a `std.os.linux.IFLA` value is expected.
    LINK,

    /// Use `.QDISC` when a `std.os.linux.IFLA` value is expected.
    QDISC,

    /// Use `.STATS` when a `std.os.linux.IFLA` value is expected.
    STATS,

    /// Use `.COST` when a `std.os.linux.IFLA` value is expected.
    COST,

    /// Use `.PRIORITY` when a `std.os.linux.IFLA` value is expected.
    PRIORITY,

    /// Use `.MASTER` when a `std.os.linux.IFLA` value is expected.
    MASTER,

    /// Wireless Extension event
    WIRELESS,

    /// Protocol specific information for a link
    PROTINFO,

    /// Use `.TXQLEN` when a `std.os.linux.IFLA` value is expected.
    TXQLEN,

    /// Use `.MAP` when a `std.os.linux.IFLA` value is expected.
    MAP,

    /// Use `.WEIGHT` when a `std.os.linux.IFLA` value is expected.
    WEIGHT,

    /// Use `.OPERSTATE` when a `std.os.linux.IFLA` value is expected.
    OPERSTATE,

    /// Use `.LINKMODE` when a `std.os.linux.IFLA` value is expected.
    LINKMODE,

    /// Use `.LINKINFO` when a `std.os.linux.IFLA` value is expected.
    LINKINFO,

    /// Use `.NET_NS_PID` when a `std.os.linux.IFLA` value is expected.
    NET_NS_PID,

    /// Use `.IFALIAS` when a `std.os.linux.IFLA` value is expected.
    IFALIAS,

    /// Number of VFs if device is SR-IOV PF
    NUM_VF,

    /// Use `.VFINFO_LIST` when a `std.os.linux.IFLA` value is expected.
    VFINFO_LIST,

    /// Use `.STATS64` when a `std.os.linux.IFLA` value is expected.
    STATS64,

    /// Use `.VF_PORTS` when a `std.os.linux.IFLA` value is expected.
    VF_PORTS,

    /// Use `.PORT_SELF` when a `std.os.linux.IFLA` value is expected.
    PORT_SELF,

    /// Use `.AF_SPEC` when a `std.os.linux.IFLA` value is expected.
    AF_SPEC,

    /// Group the device belongs to
    GROUP,

    /// Use `.NET_NS_FD` when a `std.os.linux.IFLA` value is expected.
    NET_NS_FD,

    /// Extended info mask, VFs, etc
    EXT_MASK,

    /// Promiscuity count: > 0 means acts PROMISC
    PROMISCUITY,

    /// Use `.NUM_TX_QUEUES` when a `std.os.linux.IFLA` value is expected.
    NUM_TX_QUEUES,

    /// Use `.NUM_RX_QUEUES` when a `std.os.linux.IFLA` value is expected.
    NUM_RX_QUEUES,

    /// Use `.CARRIER` when a `std.os.linux.IFLA` value is expected.
    CARRIER,

    /// Use `.PHYS_PORT_ID` when a `std.os.linux.IFLA` value is expected.
    PHYS_PORT_ID,

    /// Use `.CARRIER_CHANGES` when a `std.os.linux.IFLA` value is expected.
    CARRIER_CHANGES,

    /// Use `.PHYS_SWITCH_ID` when a `std.os.linux.IFLA` value is expected.
    PHYS_SWITCH_ID,

    /// Use `.LINK_NETNSID` when a `std.os.linux.IFLA` value is expected.
    LINK_NETNSID,

    /// Use `.PHYS_PORT_NAME` when a `std.os.linux.IFLA` value is expected.
    PHYS_PORT_NAME,

    /// Use `.PROTO_DOWN` when a `std.os.linux.IFLA` value is expected.
    PROTO_DOWN,

    /// Use `.GSO_MAX_SEGS` when a `std.os.linux.IFLA` value is expected.
    GSO_MAX_SEGS,

    /// Use `.GSO_MAX_SIZE` when a `std.os.linux.IFLA` value is expected.
    GSO_MAX_SIZE,

    /// Use `.PAD` when a `std.os.linux.IFLA` value is expected.
    PAD,

    /// Use `.XDP` when a `std.os.linux.IFLA` value is expected.
    XDP,

    /// Use `.EVENT` when a `std.os.linux.IFLA` value is expected.
    EVENT,

    /// Use `.NEW_NETNSID` when a `std.os.linux.IFLA` value is expected.
    NEW_NETNSID,

    /// Use `.IF_NETNSID` when a `std.os.linux.IFLA` value is expected.
    IF_NETNSID,

    /// Use `.CARRIER_UP_COUNT` when a `std.os.linux.IFLA` value is expected.
    CARRIER_UP_COUNT,

    /// Use `.CARRIER_DOWN_COUNT` when a `std.os.linux.IFLA` value is expected.
    CARRIER_DOWN_COUNT,

    /// Use `.NEW_IFINDEX` when a `std.os.linux.IFLA` value is expected.
    NEW_IFINDEX,

    /// Use `.MIN_MTU` when a `std.os.linux.IFLA` value is expected.
    MIN_MTU,

    /// Use `.MAX_MTU` when a `std.os.linux.IFLA` value is expected.
    MAX_MTU,

    /// Use `std.os.linux.IFLA.TARGET_NETNSID` from `std.os.linux.IFLA`. Defined as `.IF_NETNSID`.
    pub const TARGET_NETNSID: IFLA = .IF_NETNSID;
  };

  /// The `std.os.linux.rtnl_link_ifmap` struct in `std.os.linux`.
  pub const rtnl_link_ifmap = struct {

    /// Field of `std.os.linux.rtnl_link_ifmap` with type `u64`.
    mem_start: u64,

    /// Field of `std.os.linux.rtnl_link_ifmap` with type `u64`.
    mem_end: u64,

    /// Field of `std.os.linux.rtnl_link_ifmap` with type `u64`.
    base_addr: u64,

    /// Field of `std.os.linux.rtnl_link_ifmap` with type `u16`.
    irq: u16,

    /// Field of `std.os.linux.rtnl_link_ifmap` with type `u8`.
    dma: u8,

    /// Field of `std.os.linux.rtnl_link_ifmap` with type `u8`.
    port: u8,
  };

  /// The `std.os.linux.rtnl_link_stats` struct in `std.os.linux`.
  pub const rtnl_link_stats = struct {

    /// total packets received
    rx_packets: u32,

    /// total packets transmitted
    tx_packets: u32,

    /// total bytes received
    rx_bytes: u32,

    /// total bytes transmitted
    tx_bytes: u32,

    /// bad packets received
    rx_errors: u32,

    /// packet transmit problems
    tx_errors: u32,

    /// no space in linux buffers
    rx_dropped: u32,

    /// no space available in linux
    tx_dropped: u32,

    /// multicast packets received
    multicast: u32,

    /// Field of `std.os.linux.rtnl_link_stats` with type `u32`.
    collisions: u32,

    /// Field of `std.os.linux.rtnl_link_stats` with type `u32`.
    rx_length_errors: u32,

    /// receiver ring buff overflow
    rx_over_errors: u32,

    /// recved pkt with crc error
    rx_crc_errors: u32,

    /// recv'd frame alignment error
    rx_frame_errors: u32,

    /// recv'r fifo overrun
    rx_fifo_errors: u32,

    /// receiver missed packet
    rx_missed_errors: u32,

    /// Field of `std.os.linux.rtnl_link_stats` with type `u32`.
    tx_aborted_errors: u32,

    /// Field of `std.os.linux.rtnl_link_stats` with type `u32`.
    tx_carrier_errors: u32,

    /// Field of `std.os.linux.rtnl_link_stats` with type `u32`.
    tx_fifo_errors: u32,

    /// Field of `std.os.linux.rtnl_link_stats` with type `u32`.
    tx_heartbeat_errors: u32,

    /// Field of `std.os.linux.rtnl_link_stats` with type `u32`.
    tx_window_errors: u32,

    /// Field of `std.os.linux.rtnl_link_stats` with type `u32`.
    rx_compressed: u32,

    /// Field of `std.os.linux.rtnl_link_stats` with type `u32`.
    tx_compressed: u32,

    /// dropped, no handler found
    rx_nohandler: u32,
  };

  /// The `std.os.linux.rtnl_link_stats64` struct in `std.os.linux`.
  pub const rtnl_link_stats64 = struct {

    /// total packets received
    rx_packets: u64,

    /// total packets transmitted
    tx_packets: u64,

    /// total bytes received
    rx_bytes: u64,

    /// total bytes transmitted
    tx_bytes: u64,

    /// bad packets received
    rx_errors: u64,

    /// packet transmit problems
    tx_errors: u64,

    /// no space in linux buffers
    rx_dropped: u64,

    /// no space available in linux
    tx_dropped: u64,

    /// multicast packets received
    multicast: u64,

    /// Field of `std.os.linux.rtnl_link_stats64` with type `u64`.
    collisions: u64,

    /// Field of `std.os.linux.rtnl_link_stats64` with type `u64`.
    rx_length_errors: u64,

    /// receiver ring buff overflow
    rx_over_errors: u64,

    /// recved pkt with crc error
    rx_crc_errors: u64,

    /// recv'd frame alignment error
    rx_frame_errors: u64,

    /// recv'r fifo overrun
    rx_fifo_errors: u64,

    /// receiver missed packet
    rx_missed_errors: u64,

    /// Field of `std.os.linux.rtnl_link_stats64` with type `u64`.
    tx_aborted_errors: u64,

    /// Field of `std.os.linux.rtnl_link_stats64` with type `u64`.
    tx_carrier_errors: u64,

    /// Field of `std.os.linux.rtnl_link_stats64` with type `u64`.
    tx_fifo_errors: u64,

    /// Field of `std.os.linux.rtnl_link_stats64` with type `u64`.
    tx_heartbeat_errors: u64,

    /// Field of `std.os.linux.rtnl_link_stats64` with type `u64`.
    tx_window_errors: u64,

    /// Field of `std.os.linux.rtnl_link_stats64` with type `u64`.
    rx_compressed: u64,

    /// Field of `std.os.linux.rtnl_link_stats64` with type `u64`.
    tx_compressed: u64,

    /// dropped, no handler found
    rx_nohandler: u64,
  };

  /// The `std.os.linux.perf_event_attr` struct in `std.os.linux`.
  pub const perf_event_attr = struct {

    /// Major type: hardware/software/tracepoint/etc.
    type: PERF.TYPE,

    /// Size of the attr structure, for fwd/bwd compat.
    size: u32,

    /// Type specific configuration information.
    config: u64,

    /// Field of `std.os.linux.perf_event_attr` with type `u64`. Defaults to `0`.
    sample_period_or_freq: u64,

    /// Field of `std.os.linux.perf_event_attr` with type `u64`. Defaults to `0`.
    sample_type: u64,

    /// Field of `std.os.linux.perf_event_attr` with type `u64`. Defaults to `0`.
    read_format: u64,

    /// wakeup every n events, or
    /// bytes before wakeup
    wakeup_events_or_watermark: u32,

    /// Field of `std.os.linux.perf_event_attr` with type `u32`. Defaults to `0`.
    bp_type: u32,

    /// This field is also used for:
    /// bp_addr
    /// kprobe_func for perf_kprobe
    /// uprobe_path for perf_uprobe
    config1: u64,

    /// This field is also used for:
    /// bp_len
    /// kprobe_addr when kprobe_func == null
    /// probe_offset for perf_[k,u]probe
    config2: u64,

    /// enum perf_branch_sample_type
    branch_sample_type: u64,

    /// Defines set of user regs to dump on samples.
    /// See asm/perf_regs.h for details.
    sample_regs_user: u64,

    /// Defines size of the user stack to dump on samples.
    sample_stack_user: u32,

    /// Field of `std.os.linux.perf_event_attr` with type `clockid_t`. Defaults to `.REALTIME`.
    clockid: clockid_t,

    /// Defines set of regs to dump for each sample
    /// state captured on:
    ///  - precise = 0: PMU interrupt
    ///  - precise > 0: sampled instruction
    ///
    /// See asm/perf_regs.h for details.
    sample_regs_intr: u64,

    /// Wakeup watermark for AUX area
    aux_watermark: u32,

    /// Field of `std.os.linux.perf_event_attr` with type `u16`. Defaults to `0`.
    sample_max_stack: u16,

    /// Align to u64
    __reserved_2: u16,

    /// Field of `std.os.linux.perf_event_attr` with type `u32`. Defaults to `0`.
    aux_sample_size: u32,

    /// User provided data if sigtrap == true
    sig_data: u64,

    /// Extension of config2
    config3: u64,
  };

  /// The `std.os.linux.perf_event_header` struct in `std.os.linux`.
  pub const perf_event_header = struct {

    /// Event type: sample/mmap/fork/etc.
    type: PERF.RECORD,

    /// Size of the following record
    size: u16,
  };

  /// The `std.os.linux.perf_event_mmap_page` struct in `std.os.linux`.
  pub const perf_event_mmap_page = struct {

    /// Version number of this struct
    version: u32,

    /// Lowest version this is compatible with
    compt_version: u32,

    /// Seqlock for synchronization
    lock: u32,

    /// Hardware counter identifier
    index: u32,

    /// Add to hardware counter value
    offset: i64,

    /// Time the event was active
    time_enabled: u64,

    /// Time the event was running
    time_running: u64,

    /// If capabilities.user_rdpmc
    /// this field reports the bit-width of the value read with rdpmc() or equivalent
    pcm_width: u16,

    /// If capabilities.user_time the following fields can be used to compute the time
    /// delta since time_enabled (in ns) using RDTSC or similar
    time_shift: u16,

    /// Field of `std.os.linux.perf_event_mmap_page` with type `u32`.
    time_mult: u32,

    /// Field of `std.os.linux.perf_event_mmap_page` with type `u64`.
    time_offset: u64,

    /// If capabilities.user_time_zero the hardware clock can be calculated from
    /// sample timestamps
    time_zero: u64,

    /// Header size
    size: u32,

    /// Field of `std.os.linux.perf_event_mmap_page` with type `u32`.
    __reserved_1: u32,

    /// The following fields are used to compute the timestamp when the hardware clock
    /// is less than 64bit wide
    time_cycles: u64,

    /// Field of `std.os.linux.perf_event_mmap_page` with type `u64`.
    time_mask: u64,

    /// Field of `std.os.linux.perf_event_mmap_page` with type `[116 * 8]u8`.
    __reserved: [116 * 8]u8,

    /// Head in the data section
    data_head: u64,

    /// Userspace written tail
    data_tail: u64,

    /// Where the buffer starts
    data_offset: u64,

    /// Data buffer size
    data_size: u64,

    /// Field of `std.os.linux.perf_event_mmap_page` with type `u64`.
    aux_head: u64,

    /// Field of `std.os.linux.perf_event_mmap_page` with type `u64`.
    aux_tail: u64,

    /// Field of `std.os.linux.perf_event_mmap_page` with type `u64`.
    aux_offset: u64,

    /// Field of `std.os.linux.perf_event_mmap_page` with type `u64`.
    aux_size: u64,
  };

  /// The `std.os.linux.PERF` struct in `std.os.linux`.
  pub const PERF = struct {

    /// The `std.os.linux.PERF.TYPE` enum in `std.os.linux.PERF`.
    pub const TYPE = enum {

      /// Use `.HARDWARE` when a `std.os.linux.PERF.TYPE` value is expected.
      HARDWARE,

      /// Use `.SOFTWARE` when a `std.os.linux.PERF.TYPE` value is expected.
      SOFTWARE,

      /// Use `.TRACEPOINT` when a `std.os.linux.PERF.TYPE` value is expected.
      TRACEPOINT,

      /// Use `.HW_CACHE` when a `std.os.linux.PERF.TYPE` value is expected.
      HW_CACHE,

      /// Use `.RAW` when a `std.os.linux.PERF.TYPE` value is expected.
      RAW,

      /// Use `.BREAKPOINT` when a `std.os.linux.PERF.TYPE` value is expected.
      BREAKPOINT,

      /// Use `.MAX` when a `std.os.linux.PERF.TYPE` value is expected.
      MAX,
    };

    /// The `std.os.linux.PERF.COUNT` struct in `std.os.linux.PERF`.
    pub const COUNT = struct {

      /// The `std.os.linux.PERF.COUNT.HW` enum in `std.os.linux.PERF.COUNT`.
      pub const HW = enum {

        /// Use `.CPU_CYCLES` when a `std.os.linux.PERF.COUNT.HW` value is expected.
        CPU_CYCLES,

        /// Use `.INSTRUCTIONS` when a `std.os.linux.PERF.COUNT.HW` value is expected.
        INSTRUCTIONS,

        /// Use `.CACHE_REFERENCES` when a `std.os.linux.PERF.COUNT.HW` value is expected.
        CACHE_REFERENCES,

        /// Use `.CACHE_MISSES` when a `std.os.linux.PERF.COUNT.HW` value is expected.
        CACHE_MISSES,

        /// Use `.BRANCH_INSTRUCTIONS` when a `std.os.linux.PERF.COUNT.HW` value is expected.
        BRANCH_INSTRUCTIONS,

        /// Use `.BRANCH_MISSES` when a `std.os.linux.PERF.COUNT.HW` value is expected.
        BRANCH_MISSES,

        /// Use `.BUS_CYCLES` when a `std.os.linux.PERF.COUNT.HW` value is expected.
        BUS_CYCLES,

        /// Use `.STALLED_CYCLES_FRONTEND` when a `std.os.linux.PERF.COUNT.HW` value is expected.
        STALLED_CYCLES_FRONTEND,

        /// Use `.STALLED_CYCLES_BACKEND` when a `std.os.linux.PERF.COUNT.HW` value is expected.
        STALLED_CYCLES_BACKEND,

        /// Use `.REF_CPU_CYCLES` when a `std.os.linux.PERF.COUNT.HW` value is expected.
        REF_CPU_CYCLES,

        /// Use `.MAX` when a `std.os.linux.PERF.COUNT.HW` value is expected.
        MAX,

        /// The `std.os.linux.PERF.COUNT.HW.CACHE` enum in `std.os.linux.PERF.COUNT.HW`.
        pub const CACHE = enum {

          /// Use `.L1D` when a `std.os.linux.PERF.COUNT.HW.CACHE` value is expected.
          L1D,

          /// Use `.L1I` when a `std.os.linux.PERF.COUNT.HW.CACHE` value is expected.
          L1I,

          /// Use `.LL` when a `std.os.linux.PERF.COUNT.HW.CACHE` value is expected.
          LL,

          /// Use `.DTLB` when a `std.os.linux.PERF.COUNT.HW.CACHE` value is expected.
          DTLB,

          /// Use `.ITLB` when a `std.os.linux.PERF.COUNT.HW.CACHE` value is expected.
          ITLB,

          /// Use `.BPU` when a `std.os.linux.PERF.COUNT.HW.CACHE` value is expected.
          BPU,

          /// Use `.NODE` when a `std.os.linux.PERF.COUNT.HW.CACHE` value is expected.
          NODE,

          /// Use `.MAX` when a `std.os.linux.PERF.COUNT.HW.CACHE` value is expected.
          MAX,

          /// The `std.os.linux.PERF.COUNT.HW.CACHE.OP` enum in `std.os.linux.PERF.COUNT.HW.CACHE`.
          pub const OP = enum {

            /// Use `.READ` when a `std.os.linux.PERF.COUNT.HW.CACHE.OP` value is expected.
            READ,

            /// Use `.WRITE` when a `std.os.linux.PERF.COUNT.HW.CACHE.OP` value is expected.
            WRITE,

            /// Use `.PREFETCH` when a `std.os.linux.PERF.COUNT.HW.CACHE.OP` value is expected.
            PREFETCH,

            /// Use `.MAX` when a `std.os.linux.PERF.COUNT.HW.CACHE.OP` value is expected.
            MAX,
          };

          /// The `std.os.linux.PERF.COUNT.HW.CACHE.RESULT` enum in `std.os.linux.PERF.COUNT.HW.CACHE`.
          pub const RESULT = enum {

            /// Use `.ACCESS` when a `std.os.linux.PERF.COUNT.HW.CACHE.RESULT` value is expected.
            ACCESS,

            /// Use `.MISS` when a `std.os.linux.PERF.COUNT.HW.CACHE.RESULT` value is expected.
            MISS,

            /// Use `.MAX` when a `std.os.linux.PERF.COUNT.HW.CACHE.RESULT` value is expected.
            MAX,
          };
        };
      };

      /// The `std.os.linux.PERF.COUNT.SW` enum in `std.os.linux.PERF.COUNT`.
      pub const SW = enum {

        /// Use `.CPU_CLOCK` when a `std.os.linux.PERF.COUNT.SW` value is expected.
        CPU_CLOCK,

        /// Use `.TASK_CLOCK` when a `std.os.linux.PERF.COUNT.SW` value is expected.
        TASK_CLOCK,

        /// Use `.PAGE_FAULTS` when a `std.os.linux.PERF.COUNT.SW` value is expected.
        PAGE_FAULTS,

        /// Use `.CONTEXT_SWITCHES` when a `std.os.linux.PERF.COUNT.SW` value is expected.
        CONTEXT_SWITCHES,

        /// Use `.CPU_MIGRATIONS` when a `std.os.linux.PERF.COUNT.SW` value is expected.
        CPU_MIGRATIONS,

        /// Use `.PAGE_FAULTS_MIN` when a `std.os.linux.PERF.COUNT.SW` value is expected.
        PAGE_FAULTS_MIN,

        /// Use `.PAGE_FAULTS_MAJ` when a `std.os.linux.PERF.COUNT.SW` value is expected.
        PAGE_FAULTS_MAJ,

        /// Use `.ALIGNMENT_FAULTS` when a `std.os.linux.PERF.COUNT.SW` value is expected.
        ALIGNMENT_FAULTS,

        /// Use `.EMULATION_FAULTS` when a `std.os.linux.PERF.COUNT.SW` value is expected.
        EMULATION_FAULTS,

        /// Use `.DUMMY` when a `std.os.linux.PERF.COUNT.SW` value is expected.
        DUMMY,

        /// Use `.BPF_OUTPUT` when a `std.os.linux.PERF.COUNT.SW` value is expected.
        BPF_OUTPUT,

        /// Use `.MAX` when a `std.os.linux.PERF.COUNT.SW` value is expected.
        MAX,
      };
    };

    /// The `std.os.linux.PERF.SAMPLE` struct in `std.os.linux.PERF`.
    pub const SAMPLE = struct {

      /// Use `std.os.linux.PERF.SAMPLE.IP` from `std.os.linux.PERF.SAMPLE`. Defined as `1`.
      pub const IP = 1;

      /// Use `std.os.linux.PERF.SAMPLE.TID` from `std.os.linux.PERF.SAMPLE`. Defined as `2`.
      pub const TID = 2;

      /// Use `std.os.linux.PERF.SAMPLE.TIME` from `std.os.linux.PERF.SAMPLE`. Defined as `4`.
      pub const TIME = 4;

      /// Use `std.os.linux.PERF.SAMPLE.ADDR` from `std.os.linux.PERF.SAMPLE`. Defined as `8`.
      pub const ADDR = 8;

      /// Use `std.os.linux.PERF.SAMPLE.READ` from `std.os.linux.PERF.SAMPLE`. Defined as `16`.
      pub const READ = 16;

      /// Use `std.os.linux.PERF.SAMPLE.CALLCHAIN` from `std.os.linux.PERF.SAMPLE`. Defined as `32`.
      pub const CALLCHAIN = 32;

      /// Use `std.os.linux.PERF.SAMPLE.ID` from `std.os.linux.PERF.SAMPLE`. Defined as `64`.
      pub const ID = 64;

      /// Use `std.os.linux.PERF.SAMPLE.CPU` from `std.os.linux.PERF.SAMPLE`. Defined as `128`.
      pub const CPU = 128;

      /// Use `std.os.linux.PERF.SAMPLE.PERIOD` from `std.os.linux.PERF.SAMPLE`. Defined as `256`.
      pub const PERIOD = 256;

      /// Use `std.os.linux.PERF.SAMPLE.STREAM_ID` from `std.os.linux.PERF.SAMPLE`. Defined as `512`.
      pub const STREAM_ID = 512;

      /// Use `std.os.linux.PERF.SAMPLE.RAW` from `std.os.linux.PERF.SAMPLE`. Defined as `1024`.
      pub const RAW = 1024;

      /// Use `std.os.linux.PERF.SAMPLE.BRANCH_STACK` from `std.os.linux.PERF.SAMPLE`. Defined as `2048`.
      pub const BRANCH_STACK = 2048;

      /// Use `std.os.linux.PERF.SAMPLE.REGS_USER` from `std.os.linux.PERF.SAMPLE`. Defined as `4096`.
      pub const REGS_USER = 4096;

      /// Use `std.os.linux.PERF.SAMPLE.STACK_USER` from `std.os.linux.PERF.SAMPLE`. Defined as `8192`.
      pub const STACK_USER = 8192;

      /// Use `std.os.linux.PERF.SAMPLE.WEIGHT` from `std.os.linux.PERF.SAMPLE`. Defined as `16384`.
      pub const WEIGHT = 16384;

      /// Use `std.os.linux.PERF.SAMPLE.DATA_SRC` from `std.os.linux.PERF.SAMPLE`. Defined as `32768`.
      pub const DATA_SRC = 32768;

      /// Use `std.os.linux.PERF.SAMPLE.IDENTIFIER` from `std.os.linux.PERF.SAMPLE`. Defined as `65536`.
      pub const IDENTIFIER = 65536;

      /// Use `std.os.linux.PERF.SAMPLE.TRANSACTION` from `std.os.linux.PERF.SAMPLE`. Defined as `131072`.
      pub const TRANSACTION = 131072;

      /// Use `std.os.linux.PERF.SAMPLE.REGS_INTR` from `std.os.linux.PERF.SAMPLE`. Defined as `262144`.
      pub const REGS_INTR = 262144;

      /// Use `std.os.linux.PERF.SAMPLE.PHYS_ADDR` from `std.os.linux.PERF.SAMPLE`. Defined as `524288`.
      pub const PHYS_ADDR = 524288;

      /// Use `std.os.linux.PERF.SAMPLE.MAX` from `std.os.linux.PERF.SAMPLE`. Defined as `1048576`.
      pub const MAX = 1048576;

      /// The `std.os.linux.PERF.SAMPLE.BRANCH` struct in `std.os.linux.PERF.SAMPLE`.
      pub const BRANCH = struct {

        /// Use `std.os.linux.PERF.SAMPLE.BRANCH.USER` from `std.os.linux.PERF.SAMPLE.BRANCH`. Defined as `1 << 0`.
        pub const USER = 1 << 0;

        /// Use `std.os.linux.PERF.SAMPLE.BRANCH.KERNEL` from `std.os.linux.PERF.SAMPLE.BRANCH`. Defined as `1 << 1`.
        pub const KERNEL = 1 << 1;

        /// Use `std.os.linux.PERF.SAMPLE.BRANCH.HV` from `std.os.linux.PERF.SAMPLE.BRANCH`. Defined as `1 << 2`.
        pub const HV = 1 << 2;

        /// Use `std.os.linux.PERF.SAMPLE.BRANCH.ANY` from `std.os.linux.PERF.SAMPLE.BRANCH`. Defined as `1 << 3`.
        pub const ANY = 1 << 3;

        /// Use `std.os.linux.PERF.SAMPLE.BRANCH.ANY_CALL` from `std.os.linux.PERF.SAMPLE.BRANCH`. Defined as `1 << 4`.
        pub const ANY_CALL = 1 << 4;

        /// Use `std.os.linux.PERF.SAMPLE.BRANCH.ANY_RETURN` from `std.os.linux.PERF.SAMPLE.BRANCH`. Defined as `1 << 5`.
        pub const ANY_RETURN = 1 << 5;

        /// Use `std.os.linux.PERF.SAMPLE.BRANCH.IND_CALL` from `std.os.linux.PERF.SAMPLE.BRANCH`. Defined as `1 << 6`.
        pub const IND_CALL = 1 << 6;

        /// Use `std.os.linux.PERF.SAMPLE.BRANCH.ABORT_TX` from `std.os.linux.PERF.SAMPLE.BRANCH`. Defined as `1 << 7`.
        pub const ABORT_TX = 1 << 7;

        /// Use `std.os.linux.PERF.SAMPLE.BRANCH.IN_TX` from `std.os.linux.PERF.SAMPLE.BRANCH`. Defined as `1 << 8`.
        pub const IN_TX = 1 << 8;

        /// Use `std.os.linux.PERF.SAMPLE.BRANCH.NO_TX` from `std.os.linux.PERF.SAMPLE.BRANCH`. Defined as `1 << 9`.
        pub const NO_TX = 1 << 9;

        /// Use `std.os.linux.PERF.SAMPLE.BRANCH.COND` from `std.os.linux.PERF.SAMPLE.BRANCH`. Defined as `1 << 10`.
        pub const COND = 1 << 10;

        /// Use `std.os.linux.PERF.SAMPLE.BRANCH.CALL_STACK` from `std.os.linux.PERF.SAMPLE.BRANCH`. Defined as `1 << 11`.
        pub const CALL_STACK = 1 << 11;

        /// Use `std.os.linux.PERF.SAMPLE.BRANCH.IND_JUMP` from `std.os.linux.PERF.SAMPLE.BRANCH`. Defined as `1 << 12`.
        pub const IND_JUMP = 1 << 12;

        /// Use `std.os.linux.PERF.SAMPLE.BRANCH.CALL` from `std.os.linux.PERF.SAMPLE.BRANCH`. Defined as `1 << 13`.
        pub const CALL = 1 << 13;

        /// Use `std.os.linux.PERF.SAMPLE.BRANCH.NO_FLAGS` from `std.os.linux.PERF.SAMPLE.BRANCH`. Defined as `1 << 14`.
        pub const NO_FLAGS = 1 << 14;

        /// Use `std.os.linux.PERF.SAMPLE.BRANCH.NO_CYCLES` from `std.os.linux.PERF.SAMPLE.BRANCH`. Defined as `1 << 15`.
        pub const NO_CYCLES = 1 << 15;

        /// Use `std.os.linux.PERF.SAMPLE.BRANCH.TYPE_SAVE` from `std.os.linux.PERF.SAMPLE.BRANCH`. Defined as `1 << 16`.
        pub const TYPE_SAVE = 1 << 16;

        /// Use `std.os.linux.PERF.SAMPLE.BRANCH.MAX` from `std.os.linux.PERF.SAMPLE.BRANCH`. Defined as `1 << 17`.
        pub const MAX = 1 << 17;
      };
    };

    /// The `std.os.linux.PERF.RECORD` enum in `std.os.linux.PERF`.
    pub const RECORD = enum {

      /// Use `.MMAP` when a `std.os.linux.PERF.RECORD` value is expected.
      MMAP,

      /// Use `.LOST` when a `std.os.linux.PERF.RECORD` value is expected.
      LOST,

      /// Use `.COMM` when a `std.os.linux.PERF.RECORD` value is expected.
      COMM,

      /// Use `.EXIT` when a `std.os.linux.PERF.RECORD` value is expected.
      EXIT,

      /// Use `.THROTTLE` when a `std.os.linux.PERF.RECORD` value is expected.
      THROTTLE,

      /// Use `.UNTHROTTLE` when a `std.os.linux.PERF.RECORD` value is expected.
      UNTHROTTLE,

      /// Use `.FORK` when a `std.os.linux.PERF.RECORD` value is expected.
      FORK,

      /// Use `.READ` when a `std.os.linux.PERF.RECORD` value is expected.
      READ,

      /// Use `.SAMPLE` when a `std.os.linux.PERF.RECORD` value is expected.
      SAMPLE,

      /// Use `.MMAP2` when a `std.os.linux.PERF.RECORD` value is expected.
      MMAP2,

      /// Use `.AUX` when a `std.os.linux.PERF.RECORD` value is expected.
      AUX,

      /// Use `.ITRACE_START` when a `std.os.linux.PERF.RECORD` value is expected.
      ITRACE_START,

      /// Use `.LOST_SAMPLES` when a `std.os.linux.PERF.RECORD` value is expected.
      LOST_SAMPLES,

      /// Use `.SWITCH` when a `std.os.linux.PERF.RECORD` value is expected.
      SWITCH,

      /// Use `.SWITCH_CPU_WIDE` when a `std.os.linux.PERF.RECORD` value is expected.
      SWITCH_CPU_WIDE,

      /// Use `.NAMESPACES` when a `std.os.linux.PERF.RECORD` value is expected.
      NAMESPACES,

      /// Use `.KSYMBOL` when a `std.os.linux.PERF.RECORD` value is expected.
      KSYMBOL,

      /// Use `.BPF_EVENT` when a `std.os.linux.PERF.RECORD` value is expected.
      BPF_EVENT,

      /// Use `.CGROUP` when a `std.os.linux.PERF.RECORD` value is expected.
      CGROUP,

      /// Use `.TEXT_POKE` when a `std.os.linux.PERF.RECORD` value is expected.
      TEXT_POKE,

      /// Use `.AUX_OUTPUT_HW_ID` when a `std.os.linux.PERF.RECORD` value is expected.
      AUX_OUTPUT_HW_ID,
    };

    /// The `std.os.linux.PERF.FLAG` struct in `std.os.linux.PERF`.
    pub const FLAG = struct {

      /// Use `std.os.linux.PERF.FLAG.FD_NO_GROUP` from `std.os.linux.PERF.FLAG`. Defined as `1 << 0`.
      pub const FD_NO_GROUP = 1 << 0;

      /// Use `std.os.linux.PERF.FLAG.FD_OUTPUT` from `std.os.linux.PERF.FLAG`. Defined as `1 << 1`.
      pub const FD_OUTPUT = 1 << 1;

      /// Use `std.os.linux.PERF.FLAG.PID_CGROUP` from `std.os.linux.PERF.FLAG`. Defined as `1 << 2`.
      pub const PID_CGROUP = 1 << 2;

      /// Use `std.os.linux.PERF.FLAG.FD_CLOEXEC` from `std.os.linux.PERF.FLAG`. Defined as `1 << 3`.
      pub const FD_CLOEXEC = 1 << 3;
    };

    /// The `std.os.linux.PERF.EVENT_IOC` struct in `std.os.linux.PERF`.
    pub const EVENT_IOC = struct {

      /// Use `std.os.linux.PERF.EVENT_IOC.ENABLE` from `std.os.linux.PERF.EVENT_IOC`. Defined as `9216`.
      pub const ENABLE = 9216;

      /// Use `std.os.linux.PERF.EVENT_IOC.DISABLE` from `std.os.linux.PERF.EVENT_IOC`. Defined as `9217`.
      pub const DISABLE = 9217;

      /// Use `std.os.linux.PERF.EVENT_IOC.REFRESH` from `std.os.linux.PERF.EVENT_IOC`. Defined as `9218`.
      pub const REFRESH = 9218;

      /// Use `std.os.linux.PERF.EVENT_IOC.RESET` from `std.os.linux.PERF.EVENT_IOC`. Defined as `9219`.
      pub const RESET = 9219;

      /// Use `std.os.linux.PERF.EVENT_IOC.PERIOD` from `std.os.linux.PERF.EVENT_IOC`. Defined as `1074275332`.
      pub const PERIOD = 1074275332;

      /// Use `std.os.linux.PERF.EVENT_IOC.SET_OUTPUT` from `std.os.linux.PERF.EVENT_IOC`. Defined as `9221`.
      pub const SET_OUTPUT = 9221;

      /// Use `std.os.linux.PERF.EVENT_IOC.SET_FILTER` from `std.os.linux.PERF.EVENT_IOC`. Defined as `1074275334`.
      pub const SET_FILTER = 1074275334;

      /// Use `std.os.linux.PERF.EVENT_IOC.ID` from `std.os.linux.PERF.EVENT_IOC`. Defined as `2148017159`.
      pub const ID = 2148017159;

      /// Use `std.os.linux.PERF.EVENT_IOC.SET_BPF` from `std.os.linux.PERF.EVENT_IOC`. Defined as `1074013192`.
      pub const SET_BPF = 1074013192;

      /// Use `std.os.linux.PERF.EVENT_IOC.PAUSE_OUTPUT` from `std.os.linux.PERF.EVENT_IOC`. Defined as `1074013193`.
      pub const PAUSE_OUTPUT = 1074013193;

      /// Use `std.os.linux.PERF.EVENT_IOC.QUERY_BPF` from `std.os.linux.PERF.EVENT_IOC`. Defined as `3221758986`.
      pub const QUERY_BPF = 3221758986;

      /// Use `std.os.linux.PERF.EVENT_IOC.MODIFY_ATTRIBUTES` from `std.os.linux.PERF.EVENT_IOC`. Defined as `1074275339`.
      pub const MODIFY_ATTRIBUTES = 1074275339;
    };

    /// Use `std.os.linux.PERF.IOC_FLAG_GROUP` from `std.os.linux.PERF`. Defined as `1`.
    pub const IOC_FLAG_GROUP = 1;
  };

  /// The `std.os.linux.AUDIT` struct in `std.os.linux`.
  pub const AUDIT = struct {

    /// The `std.os.linux.AUDIT.ARCH` enum in `std.os.linux.AUDIT`.
    pub const ARCH = enum {

      /// Use `.AARCH64` when a `std.os.linux.AUDIT.ARCH` value is expected.
      AARCH64,

      /// Use `.ALPHA` when a `std.os.linux.AUDIT.ARCH` value is expected.
      ALPHA,

      /// Use `.ARCOMPACT` when a `std.os.linux.AUDIT.ARCH` value is expected.
      ARCOMPACT,

      /// Use `.ARCOMPACTBE` when a `std.os.linux.AUDIT.ARCH` value is expected.
      ARCOMPACTBE,

      /// Use `.ARCV2` when a `std.os.linux.AUDIT.ARCH` value is expected.
      ARCV2,

      /// Use `.ARCV2BE` when a `std.os.linux.AUDIT.ARCH` value is expected.
      ARCV2BE,

      /// Use `.ARM` when a `std.os.linux.AUDIT.ARCH` value is expected.
      ARM,

      /// Use `.ARMEB` when a `std.os.linux.AUDIT.ARCH` value is expected.
      ARMEB,

      /// Use `.C6X` when a `std.os.linux.AUDIT.ARCH` value is expected.
      C6X,

      /// Use `.C6XBE` when a `std.os.linux.AUDIT.ARCH` value is expected.
      C6XBE,

      /// Use `.CRIS` when a `std.os.linux.AUDIT.ARCH` value is expected.
      CRIS,

      /// Use `.CSKY` when a `std.os.linux.AUDIT.ARCH` value is expected.
      CSKY,

      /// Use `.FRV` when a `std.os.linux.AUDIT.ARCH` value is expected.
      FRV,

      /// Use `.H8300` when a `std.os.linux.AUDIT.ARCH` value is expected.
      H8300,

      /// Use `.HEXAGON` when a `std.os.linux.AUDIT.ARCH` value is expected.
      HEXAGON,

      /// Use `.I386` when a `std.os.linux.AUDIT.ARCH` value is expected.
      I386,

      /// Use `.IA64` when a `std.os.linux.AUDIT.ARCH` value is expected.
      IA64,

      /// Use `.M32R` when a `std.os.linux.AUDIT.ARCH` value is expected.
      M32R,

      /// Use `.M68K` when a `std.os.linux.AUDIT.ARCH` value is expected.
      M68K,

      /// Use `.MICROBLAZE` when a `std.os.linux.AUDIT.ARCH` value is expected.
      MICROBLAZE,

      /// Use `.MIPS` when a `std.os.linux.AUDIT.ARCH` value is expected.
      MIPS,

      /// Use `.MIPSEL` when a `std.os.linux.AUDIT.ARCH` value is expected.
      MIPSEL,

      /// Use `.MIPS64` when a `std.os.linux.AUDIT.ARCH` value is expected.
      MIPS64,

      /// Use `.MIPS64N32` when a `std.os.linux.AUDIT.ARCH` value is expected.
      MIPS64N32,

      /// Use `.MIPSEL64` when a `std.os.linux.AUDIT.ARCH` value is expected.
      MIPSEL64,

      /// Use `.MIPSEL64N32` when a `std.os.linux.AUDIT.ARCH` value is expected.
      MIPSEL64N32,

      /// Use `.NDS32` when a `std.os.linux.AUDIT.ARCH` value is expected.
      NDS32,

      /// Use `.NDS32BE` when a `std.os.linux.AUDIT.ARCH` value is expected.
      NDS32BE,

      /// Use `.NIOS2` when a `std.os.linux.AUDIT.ARCH` value is expected.
      NIOS2,

      /// Use `.OPENRISC` when a `std.os.linux.AUDIT.ARCH` value is expected.
      OPENRISC,

      /// Use `.PARISC` when a `std.os.linux.AUDIT.ARCH` value is expected.
      PARISC,

      /// Use `.PARISC64` when a `std.os.linux.AUDIT.ARCH` value is expected.
      PARISC64,

      /// Use `.PPC` when a `std.os.linux.AUDIT.ARCH` value is expected.
      PPC,

      /// Use `.PPC64` when a `std.os.linux.AUDIT.ARCH` value is expected.
      PPC64,

      /// Use `.PPC64LE` when a `std.os.linux.AUDIT.ARCH` value is expected.
      PPC64LE,

      /// Use `.RISCV32` when a `std.os.linux.AUDIT.ARCH` value is expected.
      RISCV32,

      /// Use `.RISCV64` when a `std.os.linux.AUDIT.ARCH` value is expected.
      RISCV64,

      /// Use `.S390` when a `std.os.linux.AUDIT.ARCH` value is expected.
      S390,

      /// Use `.S390X` when a `std.os.linux.AUDIT.ARCH` value is expected.
      S390X,

      /// Use `.SH` when a `std.os.linux.AUDIT.ARCH` value is expected.
      SH,

      /// Use `.SHEL` when a `std.os.linux.AUDIT.ARCH` value is expected.
      SHEL,

      /// Use `.SH64` when a `std.os.linux.AUDIT.ARCH` value is expected.
      SH64,

      /// Use `.SHEL64` when a `std.os.linux.AUDIT.ARCH` value is expected.
      SHEL64,

      /// Use `.SPARC` when a `std.os.linux.AUDIT.ARCH` value is expected.
      SPARC,

      /// Use `.SPARC64` when a `std.os.linux.AUDIT.ARCH` value is expected.
      SPARC64,

      /// Use `.TILEGX` when a `std.os.linux.AUDIT.ARCH` value is expected.
      TILEGX,

      /// Use `.TILEGX32` when a `std.os.linux.AUDIT.ARCH` value is expected.
      TILEGX32,

      /// Use `.TILEPRO` when a `std.os.linux.AUDIT.ARCH` value is expected.
      TILEPRO,

      /// Use `.UNICORE` when a `std.os.linux.AUDIT.ARCH` value is expected.
      UNICORE,

      /// Use `.X86_64` when a `std.os.linux.AUDIT.ARCH` value is expected.
      X86_64,

      /// Use `.XTENSA` when a `std.os.linux.AUDIT.ARCH` value is expected.
      XTENSA,

      /// Use `.LOONGARCH32` when a `std.os.linux.AUDIT.ARCH` value is expected.
      LOONGARCH32,

      /// Use `.LOONGARCH64` when a `std.os.linux.AUDIT.ARCH` value is expected.
      LOONGARCH64,

      /// Use `std.os.linux.AUDIT.ARCH.current` from `std.os.linux.AUDIT.ARCH`. See `linux.zig` for the target-specific definition.
      pub const current: AUDIT.ARCH = undefined;
    };
  };

  /// The `std.os.linux.PTRACE` struct in `std.os.linux`.
  pub const PTRACE = struct {

    /// Use `std.os.linux.PTRACE.TRACEME` from `std.os.linux.PTRACE`. Defined as `0`.
    pub const TRACEME = 0;

    /// Use `std.os.linux.PTRACE.PEEKTEXT` from `std.os.linux.PTRACE`. Defined as `1`.
    pub const PEEKTEXT = 1;

    /// Use `std.os.linux.PTRACE.PEEKDATA` from `std.os.linux.PTRACE`. Defined as `2`.
    pub const PEEKDATA = 2;

    /// Use `std.os.linux.PTRACE.PEEKUSER` from `std.os.linux.PTRACE`. Defined as `3`.
    pub const PEEKUSER = 3;

    /// Use `std.os.linux.PTRACE.POKETEXT` from `std.os.linux.PTRACE`. Defined as `4`.
    pub const POKETEXT = 4;

    /// Use `std.os.linux.PTRACE.POKEDATA` from `std.os.linux.PTRACE`. Defined as `5`.
    pub const POKEDATA = 5;

    /// Use `std.os.linux.PTRACE.POKEUSER` from `std.os.linux.PTRACE`. Defined as `6`.
    pub const POKEUSER = 6;

    /// Use `std.os.linux.PTRACE.CONT` from `std.os.linux.PTRACE`. Defined as `7`.
    pub const CONT = 7;

    /// Use `std.os.linux.PTRACE.KILL` from `std.os.linux.PTRACE`. Defined as `8`.
    pub const KILL = 8;

    /// Use `std.os.linux.PTRACE.SINGLESTEP` from `std.os.linux.PTRACE`. Defined as `9`.
    pub const SINGLESTEP = 9;

    /// Use `std.os.linux.PTRACE.GETREGS` from `std.os.linux.PTRACE`. Defined as `12`.
    pub const GETREGS = 12;

    /// Use `std.os.linux.PTRACE.SETREGS` from `std.os.linux.PTRACE`. Defined as `13`.
    pub const SETREGS = 13;

    /// Use `std.os.linux.PTRACE.GETFPREGS` from `std.os.linux.PTRACE`. Defined as `14`.
    pub const GETFPREGS = 14;

    /// Use `std.os.linux.PTRACE.SETFPREGS` from `std.os.linux.PTRACE`. Defined as `15`.
    pub const SETFPREGS = 15;

    /// Use `std.os.linux.PTRACE.ATTACH` from `std.os.linux.PTRACE`. Defined as `16`.
    pub const ATTACH = 16;

    /// Use `std.os.linux.PTRACE.DETACH` from `std.os.linux.PTRACE`. Defined as `17`.
    pub const DETACH = 17;

    /// Use `std.os.linux.PTRACE.GETFPXREGS` from `std.os.linux.PTRACE`. Defined as `18`.
    pub const GETFPXREGS = 18;

    /// Use `std.os.linux.PTRACE.SETFPXREGS` from `std.os.linux.PTRACE`. Defined as `19`.
    pub const SETFPXREGS = 19;

    /// Use `std.os.linux.PTRACE.SYSCALL` from `std.os.linux.PTRACE`. Defined as `24`.
    pub const SYSCALL = 24;

    /// Use `std.os.linux.PTRACE.SETOPTIONS` from `std.os.linux.PTRACE`. Defined as `0x4200`.
    pub const SETOPTIONS = 0x4200;

    /// Use `std.os.linux.PTRACE.GETEVENTMSG` from `std.os.linux.PTRACE`. Defined as `0x4201`.
    pub const GETEVENTMSG = 0x4201;

    /// Use `std.os.linux.PTRACE.GETSIGINFO` from `std.os.linux.PTRACE`. Defined as `0x4202`.
    pub const GETSIGINFO = 0x4202;

    /// Use `std.os.linux.PTRACE.SETSIGINFO` from `std.os.linux.PTRACE`. Defined as `0x4203`.
    pub const SETSIGINFO = 0x4203;

    /// Use `std.os.linux.PTRACE.GETREGSET` from `std.os.linux.PTRACE`. Defined as `0x4204`.
    pub const GETREGSET = 0x4204;

    /// Use `std.os.linux.PTRACE.SETREGSET` from `std.os.linux.PTRACE`. Defined as `0x4205`.
    pub const SETREGSET = 0x4205;

    /// Use `std.os.linux.PTRACE.SEIZE` from `std.os.linux.PTRACE`. Defined as `0x4206`.
    pub const SEIZE = 0x4206;

    /// Use `std.os.linux.PTRACE.INTERRUPT` from `std.os.linux.PTRACE`. Defined as `0x4207`.
    pub const INTERRUPT = 0x4207;

    /// Use `std.os.linux.PTRACE.LISTEN` from `std.os.linux.PTRACE`. Defined as `0x4208`.
    pub const LISTEN = 0x4208;

    /// Use `std.os.linux.PTRACE.PEEKSIGINFO` from `std.os.linux.PTRACE`. Defined as `0x4209`.
    pub const PEEKSIGINFO = 0x4209;

    /// Use `std.os.linux.PTRACE.GETSIGMASK` from `std.os.linux.PTRACE`. Defined as `0x420a`.
    pub const GETSIGMASK = 0x420a;

    /// Use `std.os.linux.PTRACE.SETSIGMASK` from `std.os.linux.PTRACE`. Defined as `0x420b`.
    pub const SETSIGMASK = 0x420b;

    /// Use `std.os.linux.PTRACE.SECCOMP_GET_FILTER` from `std.os.linux.PTRACE`. Defined as `0x420c`.
    pub const SECCOMP_GET_FILTER = 0x420c;

    /// Use `std.os.linux.PTRACE.SECCOMP_GET_METADATA` from `std.os.linux.PTRACE`. Defined as `0x420d`.
    pub const SECCOMP_GET_METADATA = 0x420d;

    /// Use `std.os.linux.PTRACE.GET_SYSCALL_INFO` from `std.os.linux.PTRACE`. Defined as `0x420e`.
    pub const GET_SYSCALL_INFO = 0x420e;

    /// The `std.os.linux.PTRACE.EVENT` struct in `std.os.linux.PTRACE`.
    pub const EVENT = struct {

      /// Use `std.os.linux.PTRACE.EVENT.FORK` from `std.os.linux.PTRACE.EVENT`. Defined as `1`.
      pub const FORK = 1;

      /// Use `std.os.linux.PTRACE.EVENT.VFORK` from `std.os.linux.PTRACE.EVENT`. Defined as `2`.
      pub const VFORK = 2;

      /// Use `std.os.linux.PTRACE.EVENT.CLONE` from `std.os.linux.PTRACE.EVENT`. Defined as `3`.
      pub const CLONE = 3;

      /// Use `std.os.linux.PTRACE.EVENT.EXEC` from `std.os.linux.PTRACE.EVENT`. Defined as `4`.
      pub const EXEC = 4;

      /// Use `std.os.linux.PTRACE.EVENT.VFORK_DONE` from `std.os.linux.PTRACE.EVENT`. Defined as `5`.
      pub const VFORK_DONE = 5;

      /// Use `std.os.linux.PTRACE.EVENT.EXIT` from `std.os.linux.PTRACE.EVENT`. Defined as `6`.
      pub const EXIT = 6;

      /// Use `std.os.linux.PTRACE.EVENT.SECCOMP` from `std.os.linux.PTRACE.EVENT`. Defined as `7`.
      pub const SECCOMP = 7;

      /// Use `std.os.linux.PTRACE.EVENT.STOP` from `std.os.linux.PTRACE.EVENT`. Defined as `128`.
      pub const STOP = 128;
    };

    /// The `std.os.linux.PTRACE.O` struct in `std.os.linux.PTRACE`.
    pub const O = struct {

      /// Use `std.os.linux.PTRACE.O.TRACESYSGOOD` from `std.os.linux.PTRACE.O`. Defined as `1`.
      pub const TRACESYSGOOD = 1;

      /// Use `std.os.linux.PTRACE.O.TRACEFORK` from `std.os.linux.PTRACE.O`. Defined as `1 << PTRACE.EVENT.FORK`.
      pub const TRACEFORK = 1 << PTRACE.EVENT.FORK;

      /// Use `std.os.linux.PTRACE.O.TRACEVFORK` from `std.os.linux.PTRACE.O`. Defined as `1 << PTRACE.EVENT.VFORK`.
      pub const TRACEVFORK = 1 << PTRACE.EVENT.VFORK;

      /// Use `std.os.linux.PTRACE.O.TRACECLONE` from `std.os.linux.PTRACE.O`. Defined as `1 << PTRACE.EVENT.CLONE`.
      pub const TRACECLONE = 1 << PTRACE.EVENT.CLONE;

      /// Use `std.os.linux.PTRACE.O.TRACEEXEC` from `std.os.linux.PTRACE.O`. Defined as `1 << PTRACE.EVENT.EXEC`.
      pub const TRACEEXEC = 1 << PTRACE.EVENT.EXEC;

      /// Use `std.os.linux.PTRACE.O.TRACEVFORKDONE` from `std.os.linux.PTRACE.O`. Defined as `1 << PTRACE.EVENT.VFORK_DONE`.
      pub const TRACEVFORKDONE = 1 << PTRACE.EVENT.VFORK_DONE;

      /// Use `std.os.linux.PTRACE.O.TRACEEXIT` from `std.os.linux.PTRACE.O`. Defined as `1 << PTRACE.EVENT.EXIT`.
      pub const TRACEEXIT = 1 << PTRACE.EVENT.EXIT;

      /// Use `std.os.linux.PTRACE.O.TRACESECCOMP` from `std.os.linux.PTRACE.O`. Defined as `1 << PTRACE.EVENT.SECCOMP`.
      pub const TRACESECCOMP = 1 << PTRACE.EVENT.SECCOMP;

      /// Use `std.os.linux.PTRACE.O.EXITKILL` from `std.os.linux.PTRACE.O`. Defined as `1 << 20`.
      pub const EXITKILL = 1 << 20;

      /// Use `std.os.linux.PTRACE.O.SUSPEND_SECCOMP` from `std.os.linux.PTRACE.O`. Defined as `1 << 21`.
      pub const SUSPEND_SECCOMP = 1 << 21;

      /// Use `std.os.linux.PTRACE.O.MASK` from `std.os.linux.PTRACE.O`. Defined as `0x000000ff | PTRACE.O.EXITKILL | PTRACE.O.SUSPEND_SECCOMP`.
      pub const MASK = 0x000000ff | PTRACE.O.EXITKILL | PTRACE.O.SUSPEND_SECCOMP;
    };
  };

  /// For futex2_waitv and futex2_requeue. Arrays of `futex2_waitone` allow
  /// waiting on multiple futexes in one call.
  pub const futex2_waitone = struct {

    /// Expected value at uaddr, should match size of futex.
    val: u64,

    /// User address to wait on.  Top-bits must be 0 on 32-bit.
    uaddr: u64,

    /// Flags for this waiter.
    flags: FUTEX2_FLAGS,

    /// Reserved member to preserve alignment.
    __reserved: u32,
  };

  /// The `std.os.linux.cache_stat_range` struct in `std.os.linux`.
  pub const cache_stat_range = struct {

    /// Field of `std.os.linux.cache_stat_range` with type `u64`.
    off: u64,

    /// Field of `std.os.linux.cache_stat_range` with type `u64`.
    len: u64,
  };

  /// The `std.os.linux.cache_stat` struct in `std.os.linux`.
  pub const cache_stat = struct {

    /// Number of cached pages.
    cache: u64,

    /// Number of dirty pages.
    dirty: u64,

    /// Number of pages marked for writeback.
    writeback: u64,

    /// Number of pages evicted from the cache.
    evicted: u64,

    /// Number of recently evicted pages.
    /// A page is recently evicted if its last eviction was recent enough that its
    /// reentry to the cache would indicate that it is actively being used by the
    /// system, and that there is memory pressure on the system.
    recently_evicted: u64,
  };

  /// The `std.os.linux.SHADOW_STACK` struct in `std.os.linux`.
  pub const SHADOW_STACK = struct {

    /// Set up a restore token in the shadow stack.
    pub const SET_TOKEN: u64 = 1 << 0;
  };

  /// The `std.os.linux.msghdr` struct in `std.os.linux`.
  pub const msghdr = struct {

    /// Field of `std.os.linux.msghdr` with type `?*sockaddr`.
    name: ?*sockaddr,

    /// Field of `std.os.linux.msghdr` with type `socklen_t`.
    namelen: socklen_t,

    /// Field of `std.os.linux.msghdr` with type `[*]iovec`.
    iov: [*]iovec,

    /// The kernel and glibc use `usize` for this field; POSIX and musl use `c_int`.
    iovlen: usize,

    /// Field of `std.os.linux.msghdr` with type `?*anyopaque`.
    control: ?*anyopaque,

    /// The kernel and glibc use `usize` for this field; POSIX and musl use `socklen_t`.
    controllen: usize,

    /// Field of `std.os.linux.msghdr` with type `u32`.
    flags: u32,
  };

  /// The `std.os.linux.msghdr_const` struct in `std.os.linux`.
  pub const msghdr_const = struct {

    /// Field of `std.os.linux.msghdr_const` with type `?*const sockaddr`.
    name: ?*const sockaddr,

    /// Field of `std.os.linux.msghdr_const` with type `socklen_t`.
    namelen: socklen_t,

    /// Field of `std.os.linux.msghdr_const` with type `[*]const iovec_const`.
    iov: [*]const iovec_const,

    /// Field of `std.os.linux.msghdr_const` with type `usize`.
    iovlen: usize,

    /// Field of `std.os.linux.msghdr_const` with type `?*const anyopaque`.
    control: ?*const anyopaque,

    /// Field of `std.os.linux.msghdr_const` with type `usize`.
    controllen: usize,

    /// Field of `std.os.linux.msghdr_const` with type `u32`.
    flags: u32,
  };

  /// The `std.os.linux.cmsghdr` struct in `std.os.linux`.
  pub const cmsghdr = struct {

    /// The kernel and glibc use `usize` for this field; musl uses `socklen_t`.
    len: usize,

    /// Field of `std.os.linux.cmsghdr` with type `i32`.
    level: i32,

    /// Field of `std.os.linux.cmsghdr` with type `i32`.
    type: i32,
  };

  /// Use `std.os.linux.cmsg_align` from `std.os.linux`. Defined as `@sizeOf(c_long)`.
  pub const cmsg_align = @sizeOf(c_long);

  /// The `std.os.linux.riscv_hwprobe` struct in `std.os.linux`.
  pub const riscv_hwprobe = struct {

    /// Field of `std.os.linux.riscv_hwprobe` with type `i64`.
    key: i64,

    /// Field of `std.os.linux.riscv_hwprobe` with type `u64`.
    value: u64,
  };

  /// The `std.os.linux.RISCV_HWPROBE` struct in `std.os.linux`.
  pub const RISCV_HWPROBE = struct {

    /// The `std.os.linux.RISCV_HWPROBE.KEY` struct in `std.os.linux.RISCV_HWPROBE`.
    pub const KEY = struct {

      /// Use `std.os.linux.RISCV_HWPROBE.KEY.MVENDORID` from `std.os.linux.RISCV_HWPROBE.KEY`. Defined as `0`.
      pub const MVENDORID = 0;

      /// Use `std.os.linux.RISCV_HWPROBE.KEY.MARCHID` from `std.os.linux.RISCV_HWPROBE.KEY`. Defined as `1`.
      pub const MARCHID = 1;

      /// Use `std.os.linux.RISCV_HWPROBE.KEY.MIMPID` from `std.os.linux.RISCV_HWPROBE.KEY`. Defined as `2`.
      pub const MIMPID = 2;

      /// Use `std.os.linux.RISCV_HWPROBE.KEY.BASE_BEHAVIOR` from `std.os.linux.RISCV_HWPROBE.KEY`. Defined as `3`.
      pub const BASE_BEHAVIOR = 3;

      /// Use `std.os.linux.RISCV_HWPROBE.KEY.IMA_EXT_0` from `std.os.linux.RISCV_HWPROBE.KEY`. Defined as `4`.
      pub const IMA_EXT_0 = 4;

      /// Use `std.os.linux.RISCV_HWPROBE.KEY.CPUPERF_0` from `std.os.linux.RISCV_HWPROBE.KEY`. Defined as `5`.
      pub const CPUPERF_0 = 5;

      /// Use `std.os.linux.RISCV_HWPROBE.KEY.ZICBOZ_BLOCK_SIZE` from `std.os.linux.RISCV_HWPROBE.KEY`. Defined as `6`.
      pub const ZICBOZ_BLOCK_SIZE = 6;

      /// Use `std.os.linux.RISCV_HWPROBE.KEY.HIGHEST_VIRT_ADDRESS` from `std.os.linux.RISCV_HWPROBE.KEY`. Defined as `7`.
      pub const HIGHEST_VIRT_ADDRESS = 7;

      /// Use `std.os.linux.RISCV_HWPROBE.KEY.TIME_CSR_FREQ` from `std.os.linux.RISCV_HWPROBE.KEY`. Defined as `8`.
      pub const TIME_CSR_FREQ = 8;

      /// Use `std.os.linux.RISCV_HWPROBE.KEY.MISALIGNED_SCALAR_PERF` from `std.os.linux.RISCV_HWPROBE.KEY`. Defined as `9`.
      pub const MISALIGNED_SCALAR_PERF = 9;

      /// Use `std.os.linux.RISCV_HWPROBE.KEY.MISALIGNED_VECTOR_PERF` from `std.os.linux.RISCV_HWPROBE.KEY`. Defined as `10`.
      pub const MISALIGNED_VECTOR_PERF = 10;

      /// Use `std.os.linux.RISCV_HWPROBE.KEY.VENDOR_EXT_THEAD_0` from `std.os.linux.RISCV_HWPROBE.KEY`. Defined as `11`.
      pub const VENDOR_EXT_THEAD_0 = 11;

      /// Use `std.os.linux.RISCV_HWPROBE.KEY.ZICBOM_BLOCK_SIZE` from `std.os.linux.RISCV_HWPROBE.KEY`. Defined as `12`.
      pub const ZICBOM_BLOCK_SIZE = 12;

      /// Use `std.os.linux.RISCV_HWPROBE.KEY.VENDOR_EXT_SIFIVE_0` from `std.os.linux.RISCV_HWPROBE.KEY`. Defined as `13`.
      pub const VENDOR_EXT_SIFIVE_0 = 13;

      /// Use `std.os.linux.RISCV_HWPROBE.KEY.VENDOR_EXT_MIPS_0` from `std.os.linux.RISCV_HWPROBE.KEY`. Defined as `14`.
      pub const VENDOR_EXT_MIPS_0 = 14;

      /// Use `std.os.linux.RISCV_HWPROBE.KEY.ZICBOP_BLOCK_SIZE` from `std.os.linux.RISCV_HWPROBE.KEY`. Defined as `15`.
      pub const ZICBOP_BLOCK_SIZE = 15;

      /// Use `std.os.linux.RISCV_HWPROBE.KEY.IMA_EXT_1` from `std.os.linux.RISCV_HWPROBE.KEY`. Defined as `16`.
      pub const IMA_EXT_1 = 16;
    };

    /// Use `std.os.linux.RISCV_HWPROBE.FLAGS_WHICH_CPUS` from `std.os.linux.RISCV_HWPROBE`. Defined as `1 << 0`.
    pub const FLAGS_WHICH_CPUS = 1 << 0;

    /// Use `std.os.linux.RISCV_HWPROBE.BASE_BEHAVIOR_IMA` from `std.os.linux.RISCV_HWPROBE`. Defined as `1 << 0`.
    pub const BASE_BEHAVIOR_IMA = 1 << 0;

    /// The `std.os.linux.RISCV_HWPROBE.IMA_EXT_0` struct in `std.os.linux.RISCV_HWPROBE`.
    pub const IMA_EXT_0 = struct {

      /// Use `std.os.linux.RISCV_HWPROBE.IMA_EXT_0.IMA_FD` from `std.os.linux.RISCV_HWPROBE.IMA_EXT_0`. Defined as `1 << 0`.
      pub const IMA_FD = 1 << 0;

      /// Use `std.os.linux.RISCV_HWPROBE.IMA_EXT_0.IMA_C` from `std.os.linux.RISCV_HWPROBE.IMA_EXT_0`. Defined as `1 << 1`.
      pub const IMA_C = 1 << 1;

      /// Use `std.os.linux.RISCV_HWPROBE.IMA_EXT_0.IMA_V` from `std.os.linux.RISCV_HWPROBE.IMA_EXT_0`. Defined as `1 << 2`.
      pub const IMA_V = 1 << 2;

      /// Use `std.os.linux.RISCV_HWPROBE.IMA_EXT_0.EXT_ZBA` from `std.os.linux.RISCV_HWPROBE.IMA_EXT_0`. Defined as `1 << 3`.
      pub const EXT_ZBA = 1 << 3;

      /// Use `std.os.linux.RISCV_HWPROBE.IMA_EXT_0.EXT_ZBB` from `std.os.linux.RISCV_HWPROBE.IMA_EXT_0`. Defined as `1 << 4`.
      pub const EXT_ZBB = 1 << 4;

      /// Use `std.os.linux.RISCV_HWPROBE.IMA_EXT_0.EXT_ZBS` from `std.os.linux.RISCV_HWPROBE.IMA_EXT_0`. Defined as `1 << 5`.
      pub const EXT_ZBS = 1 << 5;

      /// Use `std.os.linux.RISCV_HWPROBE.IMA_EXT_0.EXT_ZICBOZ` from `std.os.linux.RISCV_HWPROBE.IMA_EXT_0`. Defined as `1 << 6`.
      pub const EXT_ZICBOZ = 1 << 6;

      /// Use `std.os.linux.RISCV_HWPROBE.IMA_EXT_0.EXT_ZBC` from `std.os.linux.RISCV_HWPROBE.IMA_EXT_0`. Defined as `1 << 7`.
      pub const EXT_ZBC = 1 << 7;

      /// Use `std.os.linux.RISCV_HWPROBE.IMA_EXT_0.EXT_ZBKB` from `std.os.linux.RISCV_HWPROBE.IMA_EXT_0`. Defined as `1 << 8`.
      pub const EXT_ZBKB = 1 << 8;

      /// Use `std.os.linux.RISCV_HWPROBE.IMA_EXT_0.EXT_ZBKC` from `std.os.linux.RISCV_HWPROBE.IMA_EXT_0`. Defined as `1 << 9`.
      pub const EXT_ZBKC = 1 << 9;

      /// Use `std.os.linux.RISCV_HWPROBE.IMA_EXT_0.EXT_ZBKX` from `std.os.linux.RISCV_HWPROBE.IMA_EXT_0`. Defined as `1 << 10`.
      pub const EXT_ZBKX = 1 << 10;

      /// Use `std.os.linux.RISCV_HWPROBE.IMA_EXT_0.EXT_ZKND` from `std.os.linux.RISCV_HWPROBE.IMA_EXT_0`. Defined as `1 << 11`.
      pub const EXT_ZKND = 1 << 11;

      /// Use `std.os.linux.RISCV_HWPROBE.IMA_EXT_0.EXT_ZKNE` from `std.os.linux.RISCV_HWPROBE.IMA_EXT_0`. Defined as `1 << 12`.
      pub const EXT_ZKNE = 1 << 12;

      /// Use `std.os.linux.RISCV_HWPROBE.IMA_EXT_0.EXT_ZKNH` from `std.os.linux.RISCV_HWPROBE.IMA_EXT_0`. Defined as `1 << 13`.
      pub const EXT_ZKNH = 1 << 13;

      /// Use `std.os.linux.RISCV_HWPROBE.IMA_EXT_0.EXT_ZKSED` from `std.os.linux.RISCV_HWPROBE.IMA_EXT_0`. Defined as `1 << 14`.
      pub const EXT_ZKSED = 1 << 14;

      /// Use `std.os.linux.RISCV_HWPROBE.IMA_EXT_0.EXT_ZKSH` from `std.os.linux.RISCV_HWPROBE.IMA_EXT_0`. Defined as `1 << 15`.
      pub const EXT_ZKSH = 1 << 15;

      /// Use `std.os.linux.RISCV_HWPROBE.IMA_EXT_0.EXT_ZKT` from `std.os.linux.RISCV_HWPROBE.IMA_EXT_0`. Defined as `1 << 16`.
      pub const EXT_ZKT = 1 << 16;

      /// Use `std.os.linux.RISCV_HWPROBE.IMA_EXT_0.EXT_ZVBB` from `std.os.linux.RISCV_HWPROBE.IMA_EXT_0`. Defined as `1 << 17`.
      pub const EXT_ZVBB = 1 << 17;

      /// Use `std.os.linux.RISCV_HWPROBE.IMA_EXT_0.EXT_ZVBC` from `std.os.linux.RISCV_HWPROBE.IMA_EXT_0`. Defined as `1 << 18`.
      pub const EXT_ZVBC = 1 << 18;

      /// Use `std.os.linux.RISCV_HWPROBE.IMA_EXT_0.EXT_ZVKB` from `std.os.linux.RISCV_HWPROBE.IMA_EXT_0`. Defined as `1 << 19`.
      pub const EXT_ZVKB = 1 << 19;

      /// Use `std.os.linux.RISCV_HWPROBE.IMA_EXT_0.EXT_ZVKG` from `std.os.linux.RISCV_HWPROBE.IMA_EXT_0`. Defined as `1 << 20`.
      pub const EXT_ZVKG = 1 << 20;

      /// Use `std.os.linux.RISCV_HWPROBE.IMA_EXT_0.EXT_ZVKNED` from `std.os.linux.RISCV_HWPROBE.IMA_EXT_0`. Defined as `1 << 21`.
      pub const EXT_ZVKNED = 1 << 21;

      /// Use `std.os.linux.RISCV_HWPROBE.IMA_EXT_0.EXT_ZVKNHA` from `std.os.linux.RISCV_HWPROBE.IMA_EXT_0`. Defined as `1 << 22`.
      pub const EXT_ZVKNHA = 1 << 22;

      /// Use `std.os.linux.RISCV_HWPROBE.IMA_EXT_0.EXT_ZVKNHB` from `std.os.linux.RISCV_HWPROBE.IMA_EXT_0`. Defined as `1 << 23`.
      pub const EXT_ZVKNHB = 1 << 23;

      /// Use `std.os.linux.RISCV_HWPROBE.IMA_EXT_0.EXT_ZVKSED` from `std.os.linux.RISCV_HWPROBE.IMA_EXT_0`. Defined as `1 << 24`.
      pub const EXT_ZVKSED = 1 << 24;

      /// Use `std.os.linux.RISCV_HWPROBE.IMA_EXT_0.EXT_ZVKSH` from `std.os.linux.RISCV_HWPROBE.IMA_EXT_0`. Defined as `1 << 25`.
      pub const EXT_ZVKSH = 1 << 25;

      /// Use `std.os.linux.RISCV_HWPROBE.IMA_EXT_0.EXT_ZVKT` from `std.os.linux.RISCV_HWPROBE.IMA_EXT_0`. Defined as `1 << 26`.
      pub const EXT_ZVKT = 1 << 26;

      /// Use `std.os.linux.RISCV_HWPROBE.IMA_EXT_0.EXT_ZFH` from `std.os.linux.RISCV_HWPROBE.IMA_EXT_0`. Defined as `1 << 27`.
      pub const EXT_ZFH = 1 << 27;

      /// Use `std.os.linux.RISCV_HWPROBE.IMA_EXT_0.EXT_ZFHMIN` from `std.os.linux.RISCV_HWPROBE.IMA_EXT_0`. Defined as `1 << 28`.
      pub const EXT_ZFHMIN = 1 << 28;

      /// Use `std.os.linux.RISCV_HWPROBE.IMA_EXT_0.EXT_ZIHINTNTL` from `std.os.linux.RISCV_HWPROBE.IMA_EXT_0`. Defined as `1 << 29`.
      pub const EXT_ZIHINTNTL = 1 << 29;

      /// Use `std.os.linux.RISCV_HWPROBE.IMA_EXT_0.EXT_ZVFH` from `std.os.linux.RISCV_HWPROBE.IMA_EXT_0`. Defined as `1 << 30`.
      pub const EXT_ZVFH = 1 << 30;

      /// Use `std.os.linux.RISCV_HWPROBE.IMA_EXT_0.EXT_ZVFHMIN` from `std.os.linux.RISCV_HWPROBE.IMA_EXT_0`. Defined as `1 << 31`.
      pub const EXT_ZVFHMIN = 1 << 31;

      /// Use `std.os.linux.RISCV_HWPROBE.IMA_EXT_0.EXT_ZFA` from `std.os.linux.RISCV_HWPROBE.IMA_EXT_0`. Defined as `1 << 32`.
      pub const EXT_ZFA = 1 << 32;

      /// Use `std.os.linux.RISCV_HWPROBE.IMA_EXT_0.EXT_ZTSO` from `std.os.linux.RISCV_HWPROBE.IMA_EXT_0`. Defined as `1 << 33`.
      pub const EXT_ZTSO = 1 << 33;

      /// Use `std.os.linux.RISCV_HWPROBE.IMA_EXT_0.EXT_ZACAS` from `std.os.linux.RISCV_HWPROBE.IMA_EXT_0`. Defined as `1 << 34`.
      pub const EXT_ZACAS = 1 << 34;

      /// Use `std.os.linux.RISCV_HWPROBE.IMA_EXT_0.EXT_ZICOND` from `std.os.linux.RISCV_HWPROBE.IMA_EXT_0`. Defined as `1 << 35`.
      pub const EXT_ZICOND = 1 << 35;

      /// Use `std.os.linux.RISCV_HWPROBE.IMA_EXT_0.EXT_ZIHINTPAUSE` from `std.os.linux.RISCV_HWPROBE.IMA_EXT_0`. Defined as `1 << 36`.
      pub const EXT_ZIHINTPAUSE = 1 << 36;

      /// Use `std.os.linux.RISCV_HWPROBE.IMA_EXT_0.EXT_ZVE32X` from `std.os.linux.RISCV_HWPROBE.IMA_EXT_0`. Defined as `1 << 37`.
      pub const EXT_ZVE32X = 1 << 37;

      /// Use `std.os.linux.RISCV_HWPROBE.IMA_EXT_0.EXT_ZVE32F` from `std.os.linux.RISCV_HWPROBE.IMA_EXT_0`. Defined as `1 << 38`.
      pub const EXT_ZVE32F = 1 << 38;

      /// Use `std.os.linux.RISCV_HWPROBE.IMA_EXT_0.EXT_ZVE64X` from `std.os.linux.RISCV_HWPROBE.IMA_EXT_0`. Defined as `1 << 39`.
      pub const EXT_ZVE64X = 1 << 39;

      /// Use `std.os.linux.RISCV_HWPROBE.IMA_EXT_0.EXT_ZVE64F` from `std.os.linux.RISCV_HWPROBE.IMA_EXT_0`. Defined as `1 << 40`.
      pub const EXT_ZVE64F = 1 << 40;

      /// Use `std.os.linux.RISCV_HWPROBE.IMA_EXT_0.EXT_ZVE64D` from `std.os.linux.RISCV_HWPROBE.IMA_EXT_0`. Defined as `1 << 41`.
      pub const EXT_ZVE64D = 1 << 41;

      /// Use `std.os.linux.RISCV_HWPROBE.IMA_EXT_0.EXT_ZIMOP` from `std.os.linux.RISCV_HWPROBE.IMA_EXT_0`. Defined as `1 << 42`.
      pub const EXT_ZIMOP = 1 << 42;

      /// Use `std.os.linux.RISCV_HWPROBE.IMA_EXT_0.EXT_ZCA` from `std.os.linux.RISCV_HWPROBE.IMA_EXT_0`. Defined as `1 << 43`.
      pub const EXT_ZCA = 1 << 43;

      /// Use `std.os.linux.RISCV_HWPROBE.IMA_EXT_0.EXT_ZCB` from `std.os.linux.RISCV_HWPROBE.IMA_EXT_0`. Defined as `1 << 44`.
      pub const EXT_ZCB = 1 << 44;

      /// Use `std.os.linux.RISCV_HWPROBE.IMA_EXT_0.EXT_ZCD` from `std.os.linux.RISCV_HWPROBE.IMA_EXT_0`. Defined as `1 << 45`.
      pub const EXT_ZCD = 1 << 45;

      /// Use `std.os.linux.RISCV_HWPROBE.IMA_EXT_0.EXT_ZCF` from `std.os.linux.RISCV_HWPROBE.IMA_EXT_0`. Defined as `1 << 46`.
      pub const EXT_ZCF = 1 << 46;

      /// Use `std.os.linux.RISCV_HWPROBE.IMA_EXT_0.EXT_ZCMOP` from `std.os.linux.RISCV_HWPROBE.IMA_EXT_0`. Defined as `1 << 47`.
      pub const EXT_ZCMOP = 1 << 47;

      /// Use `std.os.linux.RISCV_HWPROBE.IMA_EXT_0.EXT_ZAWRS` from `std.os.linux.RISCV_HWPROBE.IMA_EXT_0`. Defined as `1 << 48`.
      pub const EXT_ZAWRS = 1 << 48;

      /// Use `std.os.linux.RISCV_HWPROBE.IMA_EXT_0.EXT_SUPM` from `std.os.linux.RISCV_HWPROBE.IMA_EXT_0`. Defined as `1 << 49`.
      pub const EXT_SUPM = 1 << 49;

      /// Use `std.os.linux.RISCV_HWPROBE.IMA_EXT_0.EXT_ZICNTR` from `std.os.linux.RISCV_HWPROBE.IMA_EXT_0`. Defined as `1 << 50`.
      pub const EXT_ZICNTR = 1 << 50;

      /// Use `std.os.linux.RISCV_HWPROBE.IMA_EXT_0.EXT_ZIHPM` from `std.os.linux.RISCV_HWPROBE.IMA_EXT_0`. Defined as `1 << 51`.
      pub const EXT_ZIHPM = 1 << 51;

      /// Use `std.os.linux.RISCV_HWPROBE.IMA_EXT_0.EXT_ZFBFMIN` from `std.os.linux.RISCV_HWPROBE.IMA_EXT_0`. Defined as `1 << 52`.
      pub const EXT_ZFBFMIN = 1 << 52;

      /// Use `std.os.linux.RISCV_HWPROBE.IMA_EXT_0.EXT_ZVFBFMIN` from `std.os.linux.RISCV_HWPROBE.IMA_EXT_0`. Defined as `1 << 53`.
      pub const EXT_ZVFBFMIN = 1 << 53;

      /// Use `std.os.linux.RISCV_HWPROBE.IMA_EXT_0.EXT_ZVFBFWMA` from `std.os.linux.RISCV_HWPROBE.IMA_EXT_0`. Defined as `1 << 54`.
      pub const EXT_ZVFBFWMA = 1 << 54;

      /// Use `std.os.linux.RISCV_HWPROBE.IMA_EXT_0.EXT_ZICBOM` from `std.os.linux.RISCV_HWPROBE.IMA_EXT_0`. Defined as `1 << 55`.
      pub const EXT_ZICBOM = 1 << 55;

      /// Use `std.os.linux.RISCV_HWPROBE.IMA_EXT_0.EXT_ZAAMO` from `std.os.linux.RISCV_HWPROBE.IMA_EXT_0`. Defined as `1 << 56`.
      pub const EXT_ZAAMO = 1 << 56;

      /// Use `std.os.linux.RISCV_HWPROBE.IMA_EXT_0.EXT_ZALRSC` from `std.os.linux.RISCV_HWPROBE.IMA_EXT_0`. Defined as `1 << 57`.
      pub const EXT_ZALRSC = 1 << 57;

      /// Use `std.os.linux.RISCV_HWPROBE.IMA_EXT_0.EXT_ZABHA` from `std.os.linux.RISCV_HWPROBE.IMA_EXT_0`. Defined as `1 << 58`.
      pub const EXT_ZABHA = 1 << 58;

      /// Use `std.os.linux.RISCV_HWPROBE.IMA_EXT_0.EXT_ZALASR` from `std.os.linux.RISCV_HWPROBE.IMA_EXT_0`. Defined as `1 << 59`.
      pub const EXT_ZALASR = 1 << 59;

      /// Use `std.os.linux.RISCV_HWPROBE.IMA_EXT_0.EXT_ZICBOP` from `std.os.linux.RISCV_HWPROBE.IMA_EXT_0`. Defined as `1 << 60`.
      pub const EXT_ZICBOP = 1 << 60;

      /// Use `std.os.linux.RISCV_HWPROBE.IMA_EXT_0.EXT_ZILSD` from `std.os.linux.RISCV_HWPROBE.IMA_EXT_0`. Defined as `1 << 61`.
      pub const EXT_ZILSD = 1 << 61;

      /// Use `std.os.linux.RISCV_HWPROBE.IMA_EXT_0.EXT_ZCLSD` from `std.os.linux.RISCV_HWPROBE.IMA_EXT_0`. Defined as `1 << 62`.
      pub const EXT_ZCLSD = 1 << 62;

      /// Use `std.os.linux.RISCV_HWPROBE.IMA_EXT_0.EXT_ZICFILP` from `std.os.linux.RISCV_HWPROBE.IMA_EXT_0`. Defined as `1 << 63`.
      pub const EXT_ZICFILP = 1 << 63;
    };

    /// Use `std.os.linux.RISCV_HWPROBE.IMA_EXT_1_EXT_ZICFISS` from `std.os.linux.RISCV_HWPROBE`. Defined as `1 << 0`.
    pub const IMA_EXT_1_EXT_ZICFISS = 1 << 0;

    /// The `std.os.linux.RISCV_HWPROBE.MISALIGNED_SCALAR` struct in `std.os.linux.RISCV_HWPROBE`.
    pub const MISALIGNED_SCALAR = struct {

      /// Use `std.os.linux.RISCV_HWPROBE.MISALIGNED_SCALAR.UNKNOWN` from `std.os.linux.RISCV_HWPROBE.MISALIGNED_SCALAR`. Defined as `0`.
      pub const UNKNOWN = 0;

      /// Use `std.os.linux.RISCV_HWPROBE.MISALIGNED_SCALAR.EMULATED` from `std.os.linux.RISCV_HWPROBE.MISALIGNED_SCALAR`. Defined as `1`.
      pub const EMULATED = 1;

      /// Use `std.os.linux.RISCV_HWPROBE.MISALIGNED_SCALAR.SLOW` from `std.os.linux.RISCV_HWPROBE.MISALIGNED_SCALAR`. Defined as `2`.
      pub const SLOW = 2;

      /// Use `std.os.linux.RISCV_HWPROBE.MISALIGNED_SCALAR.FAST` from `std.os.linux.RISCV_HWPROBE.MISALIGNED_SCALAR`. Defined as `3`.
      pub const FAST = 3;

      /// Use `std.os.linux.RISCV_HWPROBE.MISALIGNED_SCALAR.UNSUPPORTED` from `std.os.linux.RISCV_HWPROBE.MISALIGNED_SCALAR`. Defined as `4`.
      pub const UNSUPPORTED = 4;
    };

    /// The `std.os.linux.RISCV_HWPROBE.MISALIGNED_VECTOR` struct in `std.os.linux.RISCV_HWPROBE`.
    pub const MISALIGNED_VECTOR = struct {

      /// Use `std.os.linux.RISCV_HWPROBE.MISALIGNED_VECTOR.UNKNOWN` from `std.os.linux.RISCV_HWPROBE.MISALIGNED_VECTOR`. Defined as `0`.
      pub const UNKNOWN = 0;

      /// Use `std.os.linux.RISCV_HWPROBE.MISALIGNED_VECTOR.SLOW` from `std.os.linux.RISCV_HWPROBE.MISALIGNED_VECTOR`. Defined as `2`.
      pub const SLOW = 2;

      /// Use `std.os.linux.RISCV_HWPROBE.MISALIGNED_VECTOR.FAST` from `std.os.linux.RISCV_HWPROBE.MISALIGNED_VECTOR`. Defined as `3`.
      pub const FAST = 3;

      /// Use `std.os.linux.RISCV_HWPROBE.MISALIGNED_VECTOR.UNSUPPORTED` from `std.os.linux.RISCV_HWPROBE.MISALIGNED_VECTOR`. Defined as `4`.
      pub const UNSUPPORTED = 4;
    };

    /// Use `std.os.linux.RISCV_HWPROBE.MIPS_VENDOR_EXT_XMIPSEXECTL` from `std.os.linux.RISCV_HWPROBE`. Defined as `1 << 0`.
    pub const MIPS_VENDOR_EXT_XMIPSEXECTL = 1 << 0;

    /// The `std.os.linux.RISCV_HWPROBE.SIFIVE_VENDOR_EXT` struct in `std.os.linux.RISCV_HWPROBE`.
    pub const SIFIVE_VENDOR_EXT = struct {

      /// Use `std.os.linux.RISCV_HWPROBE.SIFIVE_VENDOR_EXT.XSFVQMACCDOD` from `std.os.linux.RISCV_HWPROBE.SIFIVE_VENDOR_EXT`. Defined as `1 << 0`.
      pub const XSFVQMACCDOD = 1 << 0;

      /// Use `std.os.linux.RISCV_HWPROBE.SIFIVE_VENDOR_EXT.XSFVQMACCQOQ` from `std.os.linux.RISCV_HWPROBE.SIFIVE_VENDOR_EXT`. Defined as `1 << 1`.
      pub const XSFVQMACCQOQ = 1 << 1;

      /// Use `std.os.linux.RISCV_HWPROBE.SIFIVE_VENDOR_EXT.XSFVFNRCLIPXFQF` from `std.os.linux.RISCV_HWPROBE.SIFIVE_VENDOR_EXT`. Defined as `1 << 2`.
      pub const XSFVFNRCLIPXFQF = 1 << 2;

      /// Use `std.os.linux.RISCV_HWPROBE.SIFIVE_VENDOR_EXT.XSFVFWMACCQQQ` from `std.os.linux.RISCV_HWPROBE.SIFIVE_VENDOR_EXT`. Defined as `1 << 3`.
      pub const XSFVFWMACCQQQ = 1 << 3;
    };
  };
};

const std = @import("std");

/// A cross-platform interface that abstracts all I/O operations and
/// concurrency. It includes:
/// * file system
/// * networking
/// * processes
/// * time and sleeping
/// * randomness
/// * async, await, concurrent, and cancel
/// * concurrent queues
/// * wait groups and select
/// * mutexes, futexes, events, and conditions
/// * memory mapped files
/// This interface allows programmers to write optimal, reusable code while
/// participating in these operations.
pub const Io = struct {

  /// Use `std.Io.Evented` from `std.Io`. See `Io.zig` for the target-specific definition.
  pub const Evented = undefined;

  /// The `std.Io.VTable` struct in `std.Io`.
  pub const VTable = struct {

    /// Field of `std.Io.VTable` with type `*const fn (?*anyopaque) void`.
    crashHandler: *const fn (?*anyopaque) void,

    /// Field of `std.Io.VTable` with type `*const fn (?*anyopaque, *Group, token: *anyopaque) Cancelable!void`.
    groupAwait: *const fn (?*anyopaque, *Group, token: *anyopaque) Cancelable!void,

    /// Field of `std.Io.VTable` with type `*const fn (?*anyopaque, *Group, token: *anyopaque) void`.
    groupCancel: *const fn (?*anyopaque, *Group, token: *anyopaque) void,

    /// Field of `std.Io.VTable` with type `*const fn (?*anyopaque) void`.
    recancel: *const fn (?*anyopaque) void,

    /// Field of `std.Io.VTable` with type `*const fn (?*anyopaque, new: CancelProtection) CancelProtection`.
    swapCancelProtection: *const fn (?*anyopaque, new: CancelProtection) CancelProtection,

    /// Field of `std.Io.VTable` with type `*const fn (?*anyopaque) Cancelable!void`.
    checkCancel: *const fn (?*anyopaque) Cancelable!void,

    /// Field of `std.Io.VTable` with type `*const fn (?*anyopaque, ptr: *const u32, expected: u32, Timeout) Cancelable!void`.
    futexWait: *const fn (?*anyopaque, ptr: *const u32, expected: u32, Timeout) Cancelable!void,

    /// Field of `std.Io.VTable` with type `*const fn (?*anyopaque, ptr: *const u32, expected: u32) void`.
    futexWaitUncancelable: *const fn (?*anyopaque, ptr: *const u32, expected: u32) void,

    /// Field of `std.Io.VTable` with type `*const fn (?*anyopaque, ptr: *const u32, max_waiters: u32) void`.
    futexWake: *const fn (?*anyopaque, ptr: *const u32, max_waiters: u32) void,

    /// Field of `std.Io.VTable` with type `*const fn (?*anyopaque, Operation) Cancelable!Operation.Result`.
    operate: *const fn (?*anyopaque, Operation) Cancelable!Operation.Result,

    /// Field of `std.Io.VTable` with type `*const fn (?*anyopaque, *Batch) Cancelable!void`.
    batchAwaitAsync: *const fn (?*anyopaque, *Batch) Cancelable!void,

    /// Field of `std.Io.VTable` with type `*const fn (?*anyopaque, *Batch, Timeout) Batch.AwaitConcurrentError!void`.
    batchAwaitConcurrent: *const fn (?*anyopaque, *Batch, Timeout) Batch.AwaitConcurrentError!void,

    /// Field of `std.Io.VTable` with type `*const fn (?*anyopaque, *Batch) void`.
    batchCancel: *const fn (?*anyopaque, *Batch) void,

    /// Field of `std.Io.VTable` with type `*const fn (?*anyopaque, Dir, []const u8, Dir.Permissions) Dir.CreateDirError!void`.
    dirCreateDir: *const fn (?*anyopaque, Dir, []const u8, Dir.Permissions) Dir.CreateDirError!void,

    /// Field of `std.Io.VTable` with type `*const fn (?*anyopaque, Dir, []const u8, Dir.Permissions) Dir.CreateDirPathError!Dir.CreatePathStatus`.
    dirCreateDirPath: *const fn (?*anyopaque, Dir, []const u8, Dir.Permissions) Dir.CreateDirPathError!Dir.CreatePathStatus,

    /// Field of `std.Io.VTable` with type `*const fn (?*anyopaque, Dir, []const u8, Dir.Permissions, Dir.OpenOptions) Dir.CreateDirPathOpenError!Dir`.
    dirCreateDirPathOpen: *const fn (?*anyopaque, Dir, []const u8, Dir.Permissions, Dir.OpenOptions) Dir.CreateDirPathOpenError!Dir,

    /// Field of `std.Io.VTable` with type `*const fn (?*anyopaque, Dir, []const u8, Dir.OpenOptions) Dir.OpenError!Dir`.
    dirOpenDir: *const fn (?*anyopaque, Dir, []const u8, Dir.OpenOptions) Dir.OpenError!Dir,

    /// Field of `std.Io.VTable` with type `*const fn (?*anyopaque, Dir) Dir.StatError!Dir.Stat`.
    dirStat: *const fn (?*anyopaque, Dir) Dir.StatError!Dir.Stat,

    /// Field of `std.Io.VTable` with type `*const fn (?*anyopaque, Dir, []const u8, Dir.StatFileOptions) Dir.StatFileError!File.Stat`.
    dirStatFile: *const fn (?*anyopaque, Dir, []const u8, Dir.StatFileOptions) Dir.StatFileError!File.Stat,

    /// Field of `std.Io.VTable` with type `*const fn (?*anyopaque, Dir, []const u8, Dir.AccessOptions) Dir.AccessError!void`.
    dirAccess: *const fn (?*anyopaque, Dir, []const u8, Dir.AccessOptions) Dir.AccessError!void,

    /// Field of `std.Io.VTable` with type `*const fn (?*anyopaque, Dir, []const u8, Dir.CreateFileOptions) File.OpenError!File`.
    dirCreateFile: *const fn (?*anyopaque, Dir, []const u8, Dir.CreateFileOptions) File.OpenError!File,

    /// Field of `std.Io.VTable` with type `*const fn (?*anyopaque, Dir, []const u8, Dir.CreateFileAtomicOptions) Dir.CreateFileAtomicError!File.Atomic`.
    dirCreateFileAtomic: *const fn (?*anyopaque, Dir, []const u8, Dir.CreateFileAtomicOptions) Dir.CreateFileAtomicError!File.Atomic,

    /// Field of `std.Io.VTable` with type `*const fn (?*anyopaque, Dir, []const u8, Dir.OpenFileOptions) File.OpenError!File`.
    dirOpenFile: *const fn (?*anyopaque, Dir, []const u8, Dir.OpenFileOptions) File.OpenError!File,

    /// Field of `std.Io.VTable` with type `*const fn (?*anyopaque, []const Dir) void`.
    dirClose: *const fn (?*anyopaque, []const Dir) void,

    /// Field of `std.Io.VTable` with type `*const fn (?*anyopaque, *Dir.Reader, []Dir.Entry) Dir.Reader.Error!usize`.
    dirRead: *const fn (?*anyopaque, *Dir.Reader, []Dir.Entry) Dir.Reader.Error!usize,

    /// Field of `std.Io.VTable` with type `*const fn (?*anyopaque, Dir, out_buffer: []u8) Dir.RealPathError!usize`.
    dirRealPath: *const fn (?*anyopaque, Dir, out_buffer: []u8) Dir.RealPathError!usize,

    /// Field of `std.Io.VTable` with type `*const fn (?*anyopaque, Dir, path_name: []const u8, out_buffer: []u8) Dir.RealPathFileError!usize`.
    dirRealPathFile: *const fn (?*anyopaque, Dir, path_name: []const u8, out_buffer: []u8) Dir.RealPathFileError!usize,

    /// Field of `std.Io.VTable` with type `*const fn (?*anyopaque, Dir, []const u8) Dir.DeleteFileError!void`.
    dirDeleteFile: *const fn (?*anyopaque, Dir, []const u8) Dir.DeleteFileError!void,

    /// Field of `std.Io.VTable` with type `*const fn (?*anyopaque, Dir, []const u8) Dir.DeleteDirError!void`.
    dirDeleteDir: *const fn (?*anyopaque, Dir, []const u8) Dir.DeleteDirError!void,

    /// Field of `std.Io.VTable` with type `*const fn (?*anyopaque, old_dir: Dir, old_sub_path: []const u8, new_dir: Dir, new_sub_path: []const u8) Dir.RenameError!void`.
    dirRename: *const fn (?*anyopaque, old_dir: Dir, old_sub_path: []const u8, new_dir: Dir, new_sub_path: []const u8) Dir.RenameError!void,

    /// Field of `std.Io.VTable` with type `*const fn (?*anyopaque, old_dir: Dir, old_sub_path: []const u8, new_dir: Dir, new_sub_path: []const u8) Dir.RenamePreserveError!void`.
    dirRenamePreserve: *const fn (?*anyopaque, old_dir: Dir, old_sub_path: []const u8, new_dir: Dir, new_sub_path: []const u8) Dir.RenamePreserveError!void,

    /// Field of `std.Io.VTable` with type `*const fn (?*anyopaque, Dir, target_path: []const u8, sym_link_path: []const u8, Dir.SymLinkFlags) Dir.SymLinkError!void`.
    dirSymLink: *const fn (?*anyopaque, Dir, target_path: []const u8, sym_link_path: []const u8, Dir.SymLinkFlags) Dir.SymLinkError!void,

    /// Field of `std.Io.VTable` with type `*const fn (?*anyopaque, Dir, sub_path: []const u8, buffer: []u8) Dir.ReadLinkError!usize`.
    dirReadLink: *const fn (?*anyopaque, Dir, sub_path: []const u8, buffer: []u8) Dir.ReadLinkError!usize,

    /// Field of `std.Io.VTable` with type `*const fn (?*anyopaque, Dir, ?File.Uid, ?File.Gid) Dir.SetOwnerError!void`.
    dirSetOwner: *const fn (?*anyopaque, Dir, ?File.Uid, ?File.Gid) Dir.SetOwnerError!void,

    /// Field of `std.Io.VTable` with type `*const fn (?*anyopaque, Dir, []const u8, ?File.Uid, ?File.Gid, Dir.SetFileOwnerOptions) Dir.SetFileOwnerError!void`.
    dirSetFileOwner: *const fn (?*anyopaque, Dir, []const u8, ?File.Uid, ?File.Gid, Dir.SetFileOwnerOptions) Dir.SetFileOwnerError!void,

    /// Field of `std.Io.VTable` with type `*const fn (?*anyopaque, Dir, Dir.Permissions) Dir.SetPermissionsError!void`.
    dirSetPermissions: *const fn (?*anyopaque, Dir, Dir.Permissions) Dir.SetPermissionsError!void,

    /// Field of `std.Io.VTable` with type `*const fn (?*anyopaque, Dir, []const u8, File.Permissions, Dir.SetFilePermissionsOptions) Dir.SetFilePermissionsError!void`.
    dirSetFilePermissions: *const fn (?*anyopaque, Dir, []const u8, File.Permissions, Dir.SetFilePermissionsOptions) Dir.SetFilePermissionsError!void,

    /// Field of `std.Io.VTable` with type `*const fn (?*anyopaque, Dir, []const u8, Dir.SetTimestampsOptions) Dir.SetTimestampsError!void`.
    dirSetTimestamps: *const fn (?*anyopaque, Dir, []const u8, Dir.SetTimestampsOptions) Dir.SetTimestampsError!void,

    /// Field of `std.Io.VTable` with type `*const fn (?*anyopaque, old_dir: Dir, old_sub_path: []const u8, new_dir: Dir, new_sub_path: []const u8, Dir.HardLinkOptions) Dir.HardLinkError!void`.
    dirHardLink: *const fn (?*anyopaque, old_dir: Dir, old_sub_path: []const u8, new_dir: Dir, new_sub_path: []const u8, Dir.HardLinkOptions) Dir.HardLinkError!void,

    /// Field of `std.Io.VTable` with type `*const fn (?*anyopaque, File) File.StatError!File.Stat`.
    fileStat: *const fn (?*anyopaque, File) File.StatError!File.Stat,

    /// Field of `std.Io.VTable` with type `*const fn (?*anyopaque, File) File.LengthError!u64`.
    fileLength: *const fn (?*anyopaque, File) File.LengthError!u64,

    /// Field of `std.Io.VTable` with type `*const fn (?*anyopaque, []const File) void`.
    fileClose: *const fn (?*anyopaque, []const File) void,

    /// Field of `std.Io.VTable` with type `*const fn (?*anyopaque, File, header: []const u8, data: []const []const u8, splat: usize, offset: u64) File.WritePositionalError!usize`.
    fileWritePositional: *const fn (?*anyopaque, File, header: []const u8, data: []const []const u8, splat: usize, offset: u64) File.WritePositionalError!usize,

    /// Field of `std.Io.VTable` with type `*const fn (?*anyopaque, File, header: []const u8, *Io.File.Reader, Io.Limit) File.Writer.WriteFileError!usize`.
    fileWriteFileStreaming: *const fn (?*anyopaque, File, header: []const u8, *Io.File.Reader, Io.Limit) File.Writer.WriteFileError!usize,

    /// Field of `std.Io.VTable` with type `*const fn (?*anyopaque, File, header: []const u8, *Io.File.Reader, Io.Limit, offset: u64) File.WriteFilePositionalError!usize`.
    fileWriteFilePositional: *const fn (?*anyopaque, File, header: []const u8, *Io.File.Reader, Io.Limit, offset: u64) File.WriteFilePositionalError!usize,

    /// Returns 0 if reading at or past the end.
    fileReadPositional: *const fn (?*anyopaque, File, data: []const []u8, offset: u64) File.ReadPositionalError!usize,

    /// Field of `std.Io.VTable` with type `*const fn (?*anyopaque, File, relative_offset: i64) File.SeekError!void`.
    fileSeekBy: *const fn (?*anyopaque, File, relative_offset: i64) File.SeekError!void,

    /// Field of `std.Io.VTable` with type `*const fn (?*anyopaque, File, absolute_offset: u64) File.SeekError!void`.
    fileSeekTo: *const fn (?*anyopaque, File, absolute_offset: u64) File.SeekError!void,

    /// Field of `std.Io.VTable` with type `*const fn (?*anyopaque, File) File.SyncError!void`.
    fileSync: *const fn (?*anyopaque, File) File.SyncError!void,

    /// Field of `std.Io.VTable` with type `*const fn (?*anyopaque, File) Cancelable!bool`.
    fileIsTty: *const fn (?*anyopaque, File) Cancelable!bool,

    /// Field of `std.Io.VTable` with type `*const fn (?*anyopaque, File) File.EnableAnsiEscapeCodesError!void`.
    fileEnableAnsiEscapeCodes: *const fn (?*anyopaque, File) File.EnableAnsiEscapeCodesError!void,

    /// Field of `std.Io.VTable` with type `*const fn (?*anyopaque, File) Cancelable!bool`.
    fileSupportsAnsiEscapeCodes: *const fn (?*anyopaque, File) Cancelable!bool,

    /// Field of `std.Io.VTable` with type `*const fn (?*anyopaque, File, u64) File.SetLengthError!void`.
    fileSetLength: *const fn (?*anyopaque, File, u64) File.SetLengthError!void,

    /// Field of `std.Io.VTable` with type `*const fn (?*anyopaque, File, ?File.Uid, ?File.Gid) File.SetOwnerError!void`.
    fileSetOwner: *const fn (?*anyopaque, File, ?File.Uid, ?File.Gid) File.SetOwnerError!void,

    /// Field of `std.Io.VTable` with type `*const fn (?*anyopaque, File, File.Permissions) File.SetPermissionsError!void`.
    fileSetPermissions: *const fn (?*anyopaque, File, File.Permissions) File.SetPermissionsError!void,

    /// Field of `std.Io.VTable` with type `*const fn (?*anyopaque, File, File.SetTimestampsOptions) File.SetTimestampsError!void`.
    fileSetTimestamps: *const fn (?*anyopaque, File, File.SetTimestampsOptions) File.SetTimestampsError!void,

    /// Field of `std.Io.VTable` with type `*const fn (?*anyopaque, File, File.Lock) File.LockError!void`.
    fileLock: *const fn (?*anyopaque, File, File.Lock) File.LockError!void,

    /// Field of `std.Io.VTable` with type `*const fn (?*anyopaque, File, File.Lock) File.LockError!bool`.
    fileTryLock: *const fn (?*anyopaque, File, File.Lock) File.LockError!bool,

    /// Field of `std.Io.VTable` with type `*const fn (?*anyopaque, File) void`.
    fileUnlock: *const fn (?*anyopaque, File) void,

    /// Field of `std.Io.VTable` with type `*const fn (?*anyopaque, File) File.DowngradeLockError!void`.
    fileDowngradeLock: *const fn (?*anyopaque, File) File.DowngradeLockError!void,

    /// Field of `std.Io.VTable` with type `*const fn (?*anyopaque, File, out_buffer: []u8) File.RealPathError!usize`.
    fileRealPath: *const fn (?*anyopaque, File, out_buffer: []u8) File.RealPathError!usize,

    /// Field of `std.Io.VTable` with type `*const fn (?*anyopaque, File, Dir, []const u8, File.HardLinkOptions) File.HardLinkError!void`.
    fileHardLink: *const fn (?*anyopaque, File, Dir, []const u8, File.HardLinkOptions) File.HardLinkError!void,

    /// Field of `std.Io.VTable` with type `*const fn (?*anyopaque, File, File.MemoryMap.CreateOptions) File.MemoryMap.CreateError!File.MemoryMap`.
    fileMemoryMapCreate: *const fn (?*anyopaque, File, File.MemoryMap.CreateOptions) File.MemoryMap.CreateError!File.MemoryMap,

    /// Field of `std.Io.VTable` with type `*const fn (?*anyopaque, *File.MemoryMap) void`.
    fileMemoryMapDestroy: *const fn (?*anyopaque, *File.MemoryMap) void,

    /// Field of `std.Io.VTable` with type `*const fn (?*anyopaque, *File.MemoryMap, usize) File.MemoryMap.SetLengthError!void`.
    fileMemoryMapSetLength: *const fn (?*anyopaque, *File.MemoryMap, usize) File.MemoryMap.SetLengthError!void,

    /// Field of `std.Io.VTable` with type `*const fn (?*anyopaque, *File.MemoryMap) File.ReadPositionalError!void`.
    fileMemoryMapRead: *const fn (?*anyopaque, *File.MemoryMap) File.ReadPositionalError!void,

    /// Field of `std.Io.VTable` with type `*const fn (?*anyopaque, *File.MemoryMap) File.WritePositionalError!void`.
    fileMemoryMapWrite: *const fn (?*anyopaque, *File.MemoryMap) File.WritePositionalError!void,

    /// Field of `std.Io.VTable` with type `*const fn (?*anyopaque, Dir.OpenFileOptions) std.process.OpenExecutableError!File`.
    processExecutableOpen: *const fn (?*anyopaque, Dir.OpenFileOptions) std.process.OpenExecutableError!File,

    /// Field of `std.Io.VTable` with type `*const fn (?*anyopaque, buffer: []u8) std.process.ExecutablePathError!usize`.
    processExecutablePath: *const fn (?*anyopaque, buffer: []u8) std.process.ExecutablePathError!usize,

    /// Field of `std.Io.VTable` with type `*const fn (?*anyopaque, ?Terminal.Mode) Cancelable!LockedStderr`.
    lockStderr: *const fn (?*anyopaque, ?Terminal.Mode) Cancelable!LockedStderr,

    /// Field of `std.Io.VTable` with type `*const fn (?*anyopaque, ?Terminal.Mode) Cancelable!?LockedStderr`.
    tryLockStderr: *const fn (?*anyopaque, ?Terminal.Mode) Cancelable!?LockedStderr,

    /// Field of `std.Io.VTable` with type `*const fn (?*anyopaque) void`.
    unlockStderr: *const fn (?*anyopaque) void,

    /// Field of `std.Io.VTable` with type `*const fn (?*anyopaque, buffer: []u8) std.process.CurrentPathError!usize`.
    processCurrentPath: *const fn (?*anyopaque, buffer: []u8) std.process.CurrentPathError!usize,

    /// Field of `std.Io.VTable` with type `*const fn (?*anyopaque, Dir) std.process.SetCurrentDirError!void`.
    processSetCurrentDir: *const fn (?*anyopaque, Dir) std.process.SetCurrentDirError!void,

    /// Field of `std.Io.VTable` with type `*const fn (?*anyopaque, []const u8) std.process.SetCurrentPathError!void`.
    processSetCurrentPath: *const fn (?*anyopaque, []const u8) std.process.SetCurrentPathError!void,

    /// Field of `std.Io.VTable` with type `*const fn (?*anyopaque, std.process.ReplaceOptions) std.process.ReplaceError`.
    processReplace: *const fn (?*anyopaque, std.process.ReplaceOptions) std.process.ReplaceError,

    /// Field of `std.Io.VTable` with type `*const fn (?*anyopaque, std.process.SpawnOptions) std.process.SpawnError!std.process.Child`.
    processSpawn: *const fn (?*anyopaque, std.process.SpawnOptions) std.process.SpawnError!std.process.Child,

    /// Field of `std.Io.VTable` with type `*const fn (?*anyopaque, *std.process.Child) std.process.Child.WaitError!std.process.Child.Term`.
    childWait: *const fn (?*anyopaque, *std.process.Child) std.process.Child.WaitError!std.process.Child.Term,

    /// Field of `std.Io.VTable` with type `*const fn (?*anyopaque, *std.process.Child) void`.
    childKill: *const fn (?*anyopaque, *std.process.Child) void,

    /// Field of `std.Io.VTable` with type `*const fn (?*anyopaque) std.Progress.ParentFileError!File`.
    progressParentFile: *const fn (?*anyopaque) std.Progress.ParentFileError!File,

    /// Field of `std.Io.VTable` with type `*const fn (?*anyopaque, handle: Dir.Handle) InheritParentHandleError!Dir`.
    inheritParentDir: *const fn (?*anyopaque, handle: Dir.Handle) InheritParentHandleError!Dir,

    /// Field of `std.Io.VTable` with type `*const fn (?*anyopaque, handle: File.Handle, flags: File.Flags) InheritParentHandleError!File`.
    inheritParentFile: *const fn (?*anyopaque, handle: File.Handle, flags: File.Flags) InheritParentHandleError!File,

    /// Field of `std.Io.VTable` with type `*const fn (?*anyopaque, Clock) Timestamp`.
    now: *const fn (?*anyopaque, Clock) Timestamp,

    /// Field of `std.Io.VTable` with type `*const fn (?*anyopaque, Clock) Clock.ResolutionError!Duration`.
    clockResolution: *const fn (?*anyopaque, Clock) Clock.ResolutionError!Duration,

    /// Field of `std.Io.VTable` with type `*const fn (?*anyopaque, Timeout) Cancelable!void`.
    sleep: *const fn (?*anyopaque, Timeout) Cancelable!void,

    /// Field of `std.Io.VTable` with type `*const fn (?*anyopaque, buffer: []u8) void`.
    random: *const fn (?*anyopaque, buffer: []u8) void,

    /// Field of `std.Io.VTable` with type `*const fn (?*anyopaque, buffer: []u8) RandomSecureError!void`.
    randomSecure: *const fn (?*anyopaque, buffer: []u8) RandomSecureError!void,

    /// Field of `std.Io.VTable` with type `*const fn (?*anyopaque, address: *const net.IpAddress, net.IpAddress.ListenOptions) net.IpAddress.ListenError!net.Socket`.
    netListenIp: *const fn (?*anyopaque, address: *const net.IpAddress, net.IpAddress.ListenOptions) net.IpAddress.ListenError!net.Socket,

    /// Field of `std.Io.VTable` with type `*const fn (?*anyopaque, server: net.Socket.Handle, options: net.Server.AcceptOptions) net.Server.AcceptError!net.Socket`.
    netAccept: *const fn (?*anyopaque, server: net.Socket.Handle, options: net.Server.AcceptOptions) net.Server.AcceptError!net.Socket,

    /// Field of `std.Io.VTable` with type `*const fn (?*anyopaque, address: *const net.IpAddress, options: net.IpAddress.BindOptions) net.IpAddress.BindError!net.Socket`.
    netBindIp: *const fn (?*anyopaque, address: *const net.IpAddress, options: net.IpAddress.BindOptions) net.IpAddress.BindError!net.Socket,

    /// Field of `std.Io.VTable` with type `*const fn (?*anyopaque, address: *const net.IpAddress, options: net.IpAddress.ConnectOptions) net.IpAddress.ConnectError!net.Socket`.
    netConnectIp: *const fn (?*anyopaque, address: *const net.IpAddress, options: net.IpAddress.ConnectOptions) net.IpAddress.ConnectError!net.Socket,

    /// Field of `std.Io.VTable` with type `*const fn (?*anyopaque, *const net.UnixAddress, net.UnixAddress.ListenOptions) net.UnixAddress.ListenError!net.Socket.Handle`.
    netListenUnix: *const fn (?*anyopaque, *const net.UnixAddress, net.UnixAddress.ListenOptions) net.UnixAddress.ListenError!net.Socket.Handle,

    /// Field of `std.Io.VTable` with type `*const fn (?*anyopaque, *const net.UnixAddress) net.UnixAddress.ConnectError!net.Socket.Handle`.
    netConnectUnix: *const fn (?*anyopaque, *const net.UnixAddress) net.UnixAddress.ConnectError!net.Socket.Handle,

    /// Field of `std.Io.VTable` with type `*const fn (?*anyopaque, net.Socket.CreatePairOptions) net.Socket.CreatePairError![2]net.Socket`.
    netSocketCreatePair: *const fn (?*anyopaque, net.Socket.CreatePairOptions) net.Socket.CreatePairError![2]net.Socket,

    /// Field of `std.Io.VTable` with type `*const fn (?*anyopaque, net.Socket.Handle, header: []const u8, *Io.File.Reader, Io.Limit) net.Stream.Writer.WriteFileError!usize`.
    netWriteFile: *const fn (?*anyopaque, net.Socket.Handle, header: []const u8, *Io.File.Reader, Io.Limit) net.Stream.Writer.WriteFileError!usize,

    /// Field of `std.Io.VTable` with type `*const fn (?*anyopaque, sockets: []const net.Socket) void`.
    netClose: *const fn (?*anyopaque, sockets: []const net.Socket) void,

    /// Field of `std.Io.VTable` with type `*const fn (?*anyopaque, handle: net.Socket.Handle, how: net.ShutdownHow) net.ShutdownError!void`.
    netShutdown: *const fn (?*anyopaque, handle: net.Socket.Handle, how: net.ShutdownHow) net.ShutdownError!void,

    /// Field of `std.Io.VTable` with type `*const fn (?*anyopaque, *const net.Interface.Name) net.Interface.Name.ResolveError!net.Interface`.
    netInterfaceNameResolve: *const fn (?*anyopaque, *const net.Interface.Name) net.Interface.Name.ResolveError!net.Interface,

    /// Field of `std.Io.VTable` with type `*const fn (?*anyopaque, net.Interface) net.Interface.NameError!net.Interface.Name`.
    netInterfaceName: *const fn (?*anyopaque, net.Interface) net.Interface.NameError!net.Interface.Name,

    /// Field of `std.Io.VTable` with type `*const fn (?*anyopaque, net.HostName, *Queue(net.HostName.LookupResult), net.HostName.LookupOptions) net.HostName.LookupError!void`.
    netLookup: *const fn (?*anyopaque, net.HostName, *Queue(net.HostName.LookupResult), net.HostName.LookupOptions) net.HostName.LookupError!void,
  };

  /// The `std.Io.Operation` union in `std.Io`.
  pub const Operation = union {

    /// Use `.file_read_streaming` when a `std.Io.Operation` value is expected.
    file_read_streaming,

    /// Use `.file_write_streaming` when a `std.Io.Operation` value is expected.
    file_write_streaming,

    /// On Windows this is NtDeviceIoControlFile. On POSIX this is ioctl. On
    /// other systems this tag is unreachable.
    device_io_control,

    /// Use `.net_receive` when a `std.Io.Operation` value is expected.
    net_receive,

    /// Use `.net_send` when a `std.Io.Operation` value is expected.
    net_send,

    /// Use `.net_read` when a `std.Io.Operation` value is expected.
    net_read,

    /// Use `.net_write` when a `std.Io.Operation` value is expected.
    net_write,

    /// Use `std.Io.Operation.Tag` from `std.Io.Operation`. Defined as `@typeInfo(Operation).@"union".tag_type.?`.
    pub const Tag = @typeInfo(Operation).@"union".tag_type.?;

    /// May return 0 reads which is different than `error.EndOfStream`.
    pub const FileReadStreaming = struct {

      /// Field of `std.Io.Operation.FileReadStreaming` with type `File`.
      file: File,

      /// Field of `std.Io.Operation.FileReadStreaming` with type `[]const []u8`.
      data: []const []u8,

      /// Use `std.Io.Operation.FileReadStreaming.Error` from `std.Io.Operation.FileReadStreaming`. Defined as `UnendingError || error{EndOfStream}`.
      pub const Error = UnendingError || error{EndOfStream};

      /// Use `std.Io.Operation.FileReadStreaming.UnendingError` from `std.Io.Operation.FileReadStreaming`. See `Io.zig` for the target-specific definition.
      pub const UnendingError = undefined;

      /// Use `std.Io.Operation.FileReadStreaming.Result` from `std.Io.Operation.FileReadStreaming`. Defined as `Error!usize`.
      pub const Result = Error!usize;
    };

    /// The `std.Io.Operation.FileWriteStreaming` struct in `std.Io.Operation`.
    pub const FileWriteStreaming = struct {

      /// Field of `std.Io.Operation.FileWriteStreaming` with type `File`.
      file: File,

      /// Field of `std.Io.Operation.FileWriteStreaming` with type `[]const u8`. Defaults to `&.{}`.
      header: []const u8,

      /// Field of `std.Io.Operation.FileWriteStreaming` with type `[]const []const u8`.
      data: []const []const u8,

      /// Field of `std.Io.Operation.FileWriteStreaming` with type `usize`. Defaults to `1`.
      splat: usize,

      /// Use `std.Io.Operation.FileWriteStreaming.Error` from `std.Io.Operation.FileWriteStreaming`. See `Io.zig` for the target-specific definition.
      pub const Error = undefined;

      /// Use `std.Io.Operation.FileWriteStreaming.Result` from `std.Io.Operation.FileWriteStreaming`. Defined as `Error!usize`.
      pub const Result = Error!usize;
    };

    /// Use `std.Io.Operation.DeviceIoControl` from `std.Io.Operation`. See `Io.zig` for the target-specific definition.
    pub const DeviceIoControl = undefined;

    /// The `std.Io.Operation.NetReceive` struct in `std.Io.Operation`.
    pub const NetReceive = struct {

      /// Field of `std.Io.Operation.NetReceive` with type `net.Socket.Handle`.
      socket_handle: net.Socket.Handle,

      /// Field of `std.Io.Operation.NetReceive` with type `[]net.IncomingMessage`.
      message_buffer: []net.IncomingMessage,

      /// Field of `std.Io.Operation.NetReceive` with type `[]u8`.
      data_buffer: []u8,

      /// Field of `std.Io.Operation.NetReceive` with type `net.ReceiveFlags`.
      flags: net.ReceiveFlags,

      /// Use `std.Io.Operation.NetReceive.Error` from `std.Io.Operation.NetReceive`. See `Io.zig` for the target-specific definition.
      pub const Error = undefined;

      /// Use `std.Io.Operation.NetReceive.Result` from `std.Io.Operation.NetReceive`. Defined as `struct { ?net.Socket.ReceiveError, usize }`.
      pub const Result = struct { ?net.Socket.ReceiveError, usize };
    };

    /// The `std.Io.Operation.NetSend` struct in `std.Io.Operation`.
    pub const NetSend = struct {

      /// Field of `std.Io.Operation.NetSend` with type `net.Socket.Handle`.
      socket_handle: net.Socket.Handle,

      /// Field of `std.Io.Operation.NetSend` with type `[]net.OutgoingMessage`.
      messages: []net.OutgoingMessage,

      /// Field of `std.Io.Operation.NetSend` with type `net.SendFlags`.
      flags: net.SendFlags,

      /// Use `std.Io.Operation.NetSend.Error` from `std.Io.Operation.NetSend`. See `Io.zig` for the target-specific definition.
      pub const Error = undefined;

      /// Use `std.Io.Operation.NetSend.Result` from `std.Io.Operation.NetSend`. Defined as `struct { ?net.Socket.SendError, usize }`.
      pub const Result = struct { ?net.Socket.SendError, usize };
    };

    /// The `std.Io.Operation.NetRead` struct in `std.Io.Operation`.
    pub const NetRead = struct {

      /// Field of `std.Io.Operation.NetRead` with type `net.Socket.Handle`.
      socket_handle: net.Socket.Handle,

      /// Field of `std.Io.Operation.NetRead` with type `[][]u8`.
      data: [][]u8,

      /// Field of `std.Io.Operation.NetRead` with type `[]u8`. Defaults to `&.{}`.
      control: []u8,

      /// Use `std.Io.Operation.NetRead.Error` from `std.Io.Operation.NetRead`. See `Io.zig` for the target-specific definition.
      pub const Error = undefined;

      /// Use `std.Io.Operation.NetRead.Result` from `std.Io.Operation.NetRead`. Defined as `Error!net.Stream.ReadResult`.
      pub const Result = Error!net.Stream.ReadResult;
    };

    /// The `std.Io.Operation.NetWrite` struct in `std.Io.Operation`.
    pub const NetWrite = struct {

      /// Field of `std.Io.Operation.NetWrite` with type `net.Socket.Handle`.
      socket_handle: net.Socket.Handle,

      /// Field of `std.Io.Operation.NetWrite` with type `[]const u8`. Defaults to `&.{}`.
      header: []const u8,

      /// Field of `std.Io.Operation.NetWrite` with type `[]const []const u8`.
      data: []const []const u8,

      /// Field of `std.Io.Operation.NetWrite` with type `usize`. Defaults to `1`.
      splat: usize,

      /// Field of `std.Io.Operation.NetWrite` with type `[]const u8`. Defaults to `&.{}`.
      control: []const u8,

      /// Use `std.Io.Operation.NetWrite.Error` from `std.Io.Operation.NetWrite`. See `Io.zig` for the target-specific definition.
      pub const Error = undefined;

      /// Use `std.Io.Operation.NetWrite.Result` from `std.Io.Operation.NetWrite`. Defined as `Error!usize`.
      pub const Result = Error!usize;
    };

    /// Use `std.Io.Operation.Result` from `std.Io.Operation`. See `Io.zig` for the target-specific definition.
    pub const Result = undefined;

    /// The `std.Io.Operation.Storage` union in `std.Io.Operation`.
    pub const Storage = union {

      /// Use `.unused` when a `std.Io.Operation.Storage` value is expected.
      unused,

      /// Use `.submission` when a `std.Io.Operation.Storage` value is expected.
      submission,

      /// Use `.pending` when a `std.Io.Operation.Storage` value is expected.
      pending,

      /// Use `.completion` when a `std.Io.Operation.Storage` value is expected.
      completion,

      /// The `std.Io.Operation.Storage.Submission` struct in `std.Io.Operation.Storage`.
      pub const Submission = struct {

        /// Field of `std.Io.Operation.Storage.Submission` with type `List.SingleNode`.
        node: List.SingleNode,

        /// Field of `std.Io.Operation.Storage.Submission` with type `Operation`.
        operation: Operation,
      };

      /// The `std.Io.Operation.Storage.Pending` struct in `std.Io.Operation.Storage`.
      pub const Pending = struct {

        /// Field of `std.Io.Operation.Storage.Pending` with type `List.DoubleNode`.
        node: List.DoubleNode,

        /// Field of `std.Io.Operation.Storage.Pending` with type `Tag`.
        tag: Tag,

        /// Field of `std.Io.Operation.Storage.Pending` with type `Userdata align(@max(@alignOf(usize), 4))`.
        userdata: Userdata align(@max(@alignOf(usize), 4)),

        /// Use `std.Io.Operation.Storage.Pending.Userdata` from `std.Io.Operation.Storage.Pending`. Defined as `[7]usize`.
        pub const Userdata = [7]usize;
      };

      /// The `std.Io.Operation.Storage.Completion` struct in `std.Io.Operation.Storage`.
      pub const Completion = struct {

        /// Field of `std.Io.Operation.Storage.Completion` with type `List.SingleNode`.
        node: List.SingleNode,

        /// Field of `std.Io.Operation.Storage.Completion` with type `Result`.
        result: Result,
      };
    };

    /// The `std.Io.Operation.OptionalIndex` enum in `std.Io.Operation`.
    pub const OptionalIndex = enum {

      /// Use `.none` when a `std.Io.Operation.OptionalIndex` value is expected.
      none,

      /// Call `std.Io.Operation.OptionalIndex.fromIndex(i: usize)`. The result type is `OptionalIndex`.
      pub fn fromIndex(i: usize) OptionalIndex { unreachable; }

      /// Call `std.Io.Operation.OptionalIndex.toIndex(oi: OptionalIndex)`. The result type is `u32`.
      pub fn toIndex(oi: OptionalIndex) u32 { unreachable; }
    };

    /// The `std.Io.Operation.List` struct in `std.Io.Operation`.
    pub const List = struct {

      /// Field of `std.Io.Operation.List` with type `OptionalIndex`.
      head: OptionalIndex,

      /// Field of `std.Io.Operation.List` with type `OptionalIndex`.
      tail: OptionalIndex,

      /// Use `std.Io.Operation.List.empty` from `std.Io.Operation.List`. Defined as `.{ .head = .none, .tail = .none }`.
      pub const empty: List = .{ .head = .none, .tail = .none };

      /// Use `std.Io.Operation.List.SingleNode` from `std.Io.Operation.List`. Defined as `struct { next: OptionalIndex }`.
      pub const SingleNode = struct { next: OptionalIndex };

      /// Use `std.Io.Operation.List.DoubleNode` from `std.Io.Operation.List`. Defined as `struct { prev: OptionalIndex, next: OptionalIndex }`.
      pub const DoubleNode = struct { prev: OptionalIndex, next: OptionalIndex };
    };
  };

  /// Performs one `Operation`.
  pub fn operate(io: Io, operation: Operation) Cancelable!Operation.Result { unreachable; }

  /// Use `std.Io.OperateTimeoutError` from `std.Io`. Defined as `Cancelable || Timeout.Error || ConcurrentError`.
  pub const OperateTimeoutError = Cancelable || Timeout.Error || ConcurrentError;

  /// Performs one `Operation` with provided `timeout`.
  pub fn operateTimeout(io: Io, operation: Operation, timeout: Timeout) OperateTimeoutError!Operation.Result { unreachable; }

  /// Submits many operations together without waiting for all of them to
  /// complete.
  ///
  /// This is a low-level abstraction based on `Operation`. For a higher
  /// level API that operates on `Future`, see `Select` and `Group`.
  pub const Batch = struct {

    /// Field of `std.Io.Batch` with type `[]Operation.Storage`.
    storage: []Operation.Storage,

    /// Field of `std.Io.Batch` with type `Operation.List`.
    unused: Operation.List,

    /// Field of `std.Io.Batch` with type `Operation.List`.
    submitted: Operation.List,

    /// Field of `std.Io.Batch` with type `Operation.List`.
    pending: Operation.List,

    /// Field of `std.Io.Batch` with type `Operation.List`.
    completed: Operation.List,

    /// Field of `std.Io.Batch` with type `?*anyopaque align(@max(@alignOf(?*anyopaque), 4))`.
    userdata: ?*anyopaque align(@max(@alignOf(?*anyopaque), 4)),

    /// After calling this, it is safe to unconditionally defer a call to
    /// `cancel`. `storage` is a pre-allocated buffer of undefined memory that
    /// determines the maximum number of active operations that can be
    /// submitted via `add` and `addAt`.
    pub fn init(storage: []Operation.Storage) Batch { unreachable; }

    /// Adds an operation to be performed at the next await call.
    /// Returns the index that will be returned by `next` after the operation completes.
    /// Asserts that no more than `storage.len` operations are active at a time.
    pub fn add(batch: *Batch, operation: Operation) u32 { unreachable; }

    /// Adds an operation to be performed at the next await call.
    /// After the operation completes, `next` will return `index`.
    /// Asserts that the operation at `index` is not active.
    pub fn addAt(batch: *Batch, index: u32, operation: Operation) void { unreachable; }

    /// The `std.Io.Batch.Completion` struct in `std.Io.Batch`.
    pub const Completion = struct {

      /// The element within the provided operation storage that completed.
      /// `addAt` can be used to re-arm the `Batch` using this `index`.
      index: u32,

      /// The return value of the operation.
      result: Operation.Result,
    };

    /// After calling `awaitAsync`, `awaitConcurrent`, or `cancel`, this
    /// function iterates over the completed operations.
    ///
    /// Each completion returned from this function dequeues from the `Batch`.
    /// It is not required to dequeue all completions before awaiting again.
    pub fn next(batch: *Batch) ?Completion { unreachable; }

    /// Waits for at least one of the submitted operations to complete. After
    /// this function returns the completed operations can be iterated with
    /// `next`.
    ///
    /// This function provides opportunity for the implementation to introduce
    /// concurrency into the batched operations, but unlike `awaitConcurrent`,
    /// does not require it, and therefore cannot fail with
    /// `error.ConcurrencyUnavailable`.
    pub fn awaitAsync(batch: *Batch, io: Io) Cancelable!void { unreachable; }

    /// Use `std.Io.Batch.AwaitConcurrentError` from `std.Io.Batch`. Defined as `ConcurrentError || Cancelable || Timeout.Error`.
    pub const AwaitConcurrentError = ConcurrentError || Cancelable || Timeout.Error;

    /// Waits for at least one of the submitted operations to complete. After
    /// this function returns the completed operations can be iterated with
    /// `next`.
    ///
    /// Unlike `awaitAsync`, this function requires the implementation to
    /// perform the operations concurrently and therefore can fail with
    /// `error.ConcurrencyUnavailable`.
    pub fn awaitConcurrent(batch: *Batch, io: Io, timeout: Timeout) AwaitConcurrentError!void { unreachable; }

    /// Requests all pending operations to be interrupted, then waits for all
    /// pending operations to complete. After this returns, the `Batch` is in a
    /// well-defined state, ready to be iterated with `next`. Successfully
    /// canceled operations will be absent from the iteration. Some operations
    /// may have successfully completed regardless of the cancel request and
    /// will appear in the iteration.
    pub fn cancel(batch: *Batch, io: Io) void { unreachable; }
  };

  /// The `std.Io.Limit` enum in `std.Io`.
  pub const Limit = enum {

    /// Use `.nothing` when a `std.Io.Limit` value is expected.
    nothing,

    /// Use `.unlimited` when a `std.Io.Limit` value is expected.
    unlimited,

    /// `math.maxInt(usize)` is interpreted to mean `.unlimited`.
    pub fn limited(n: usize) Limit { unreachable; }

    /// Any value grater than `math.maxInt(usize)` is interpreted to mean
    /// `.unlimited`.
    pub fn limited64(n: u64) Limit { unreachable; }

    /// Call `std.Io.Limit.countVec(data: []const []const u8)`. The result type is `Limit`.
    pub fn countVec(data: []const []const u8) Limit { unreachable; }

    /// Call `std.Io.Limit.min(a: Limit, b: Limit)`. The result type is `Limit`.
    pub fn min(a: Limit, b: Limit) Limit { unreachable; }

    /// Call `std.Io.Limit.max(a: Limit, b: Limit)`. The result type is `Limit`.
    pub fn max(a: Limit, b: Limit) Limit { unreachable; }

    /// Call `std.Io.Limit.minInt(l: Limit, n: usize)`. The result type is `usize`.
    pub fn minInt(l: Limit, n: usize) usize { unreachable; }

    /// Call `std.Io.Limit.minInt64(l: Limit, n: u64)`. The result type is `usize`.
    pub fn minInt64(l: Limit, n: u64) usize { unreachable; }

    /// Call `std.Io.Limit.slice(l: Limit, s: []u8)`. The result type is `[]u8`.
    pub fn slice(l: Limit, s: []u8) []u8 { unreachable; }

    /// Call `std.Io.Limit.sliceConst(l: Limit, s: []const u8)`. The result type is `[]const u8`.
    pub fn sliceConst(l: Limit, s: []const u8) []const u8 { unreachable; }

    /// Call `std.Io.Limit.toInt(l: Limit)`. The result type is `?usize`.
    pub fn toInt(l: Limit) ?usize { unreachable; }

    /// Call `std.Io.Limit.toInt64(l: Limit)`. The result type is `?u64`.
    pub fn toInt64(l: Limit) ?u64 { unreachable; }

    /// Reduces a slice to account for the limit, leaving room for one extra
    /// byte above the limit, allowing for the use case of differentiating
    /// between end-of-stream and reaching the limit.
    pub fn slice1(l: Limit, non_empty_buffer: []u8) []u8 { unreachable; }

    /// Call `std.Io.Limit.nonzero(l: Limit)`. The result type is `bool`.
    pub fn nonzero(l: Limit) bool { unreachable; }

    /// Return a new limit reduced by `amount` or return `null` indicating
    /// limit would be exceeded.
    pub fn subtract(l: Limit, amount: usize) ?Limit { unreachable; }
  };

  /// Use `std.Io.Cancelable` from `std.Io`. See `Io.zig` for the target-specific definition.
  pub const Cancelable = undefined;

  /// Use `std.Io.UnexpectedError` from `std.Io`. See `Io.zig` for the target-specific definition.
  pub const UnexpectedError = undefined;

  /// Use `std.Io.InheritParentHandleError` from `std.Io`. See `Io.zig` for the target-specific definition.
  pub const InheritParentHandleError = undefined;

  /// The `std.Io.Clock` enum in `std.Io`.
  pub const Clock = enum {

    /// A settable system-wide clock that measures real (i.e. wall-clock)
    /// time. This clock is affected by discontinuous jumps in the system
    /// time (e.g., if the system administrator manually changes the
    /// clock), and by frequency adjustments performed by NTP and similar
    /// applications.
    ///
    /// This clock normally counts the number of seconds since 1970-01-01
    /// 00:00:00 Coordinated Universal Time (UTC) except that it ignores
    /// leap seconds; near a leap second it is typically adjusted by NTP to
    /// stay roughly in sync with UTC.
    ///
    /// Timestamps returned by implementations of this clock represent time
    /// elapsed since 1970-01-01T00:00:00Z, the POSIX/Unix epoch, ignoring
    /// leap seconds. This is colloquially known as "Unix time". If the
    /// underlying OS uses a different epoch for native timestamps (e.g.,
    /// Windows, which uses 1601-01-01) they are translated accordingly.
    real,

    /// A nonsettable system-wide clock that represents time since some
    /// unspecified point in the past.
    ///
    /// Monotonic: Guarantees that the time returned by consecutive calls
    /// will not go backwards, but successive calls may return identical
    /// (not-increased) time values.
    ///
    /// Not affected by discontinuous jumps in the system time (e.g., if
    /// the system administrator manually changes the clock), but may be
    /// affected by frequency adjustments.
    ///
    /// This clock expresses intent to **exclude time that the system is
    /// suspended**. However, implementations may be unable to satisify
    /// this, and may include that time.
    ///
    /// * On Linux, corresponds `CLOCK_MONOTONIC`.
    /// * On macOS, corresponds to `CLOCK_UPTIME_RAW`.
    awake,

    /// Identical to `awake` except it expresses intent to **include time
    /// that the system is suspended**, however, due to limitations it may
    /// behave identically to `awake`.
    ///
    /// * On Linux, corresponds `CLOCK_BOOTTIME`.
    /// * On macOS, corresponds to `CLOCK_MONOTONIC_RAW`.
    boot,

    /// Tracks the amount of CPU time in user or kernel mode used by the calling
    /// process.
    cpu_process,

    /// Tracks the amount of CPU time in user or kernel mode used by the calling
    /// thread.
    cpu_thread,

    /// This function is not cancelable because it does not block.
    ///
    /// Resolution is determined by `resolution` which may be 0 if the
    /// clock is unsupported.
    ///
    /// See also:
    /// * `Clock.Timestamp.now`
    pub fn now(clock: Clock, io: Io) Io.Timestamp { unreachable; }

    /// Use `std.Io.Clock.ResolutionError` from `std.Io.Clock`. See `Io.zig` for the target-specific definition.
    pub const ResolutionError = undefined;

    /// Reveals the granularity of `clock`. May be zero, indicating
    /// unsupported clock.
    pub fn resolution(clock: Clock, io: Io) ResolutionError!Io.Duration { unreachable; }

    /// The `std.Io.Clock.Timestamp` struct in `std.Io.Clock`.
    pub const Timestamp = struct {

      /// Field of `std.Io.Clock.Timestamp` with type `Io.Timestamp`.
      raw: Io.Timestamp,

      /// Field of `std.Io.Clock.Timestamp` with type `Clock`.
      clock: Clock,

      /// This function is not cancelable because it does not block.
      ///
      /// Resolution is determined by `resolution` which may be 0 if
      /// the clock is unsupported.
      ///
      /// See also:
      /// * `Clock.now`
      pub fn now(io: Io, clock: Clock) Clock.Timestamp { unreachable; }

      /// Sleeps until the timestamp arrives.
      ///
      /// See also:
      /// * `Io.sleep`
      /// * `Clock.Duration.sleep`
      /// * `Timeout.sleep`
      pub fn wait(t: Clock.Timestamp, io: Io) Cancelable!void { unreachable; }

      /// Call `std.Io.Clock.Timestamp.durationTo(from: Clock.Timestamp, to: Clock.Timestamp)`. The result type is `Clock.Duration`.
      pub fn durationTo(from: Clock.Timestamp, to: Clock.Timestamp) Clock.Duration { unreachable; }

      /// Call `std.Io.Clock.Timestamp.addDuration(from: Clock.Timestamp, duration: Clock.Duration)`. The result type is `Clock.Timestamp`.
      pub fn addDuration(from: Clock.Timestamp, duration: Clock.Duration) Clock.Timestamp { unreachable; }

      /// Call `std.Io.Clock.Timestamp.subDuration(from: Clock.Timestamp, duration: Clock.Duration)`. The result type is `Clock.Timestamp`.
      pub fn subDuration(from: Clock.Timestamp, duration: Clock.Duration) Clock.Timestamp { unreachable; }

      /// Resolution is determined by `resolution` which may be 0 if
      /// the clock is unsupported.
      pub fn fromNow(io: Io, duration: Clock.Duration) Clock.Timestamp { unreachable; }

      /// Resolution is determined by `resolution` which may be 0 if
      /// the clock is unsupported.
      pub fn untilNow(timestamp: Clock.Timestamp, io: Io) Clock.Duration { unreachable; }

      /// Resolution is determined by `resolution` which may be 0 if
      /// the clock is unsupported.
      pub fn durationFromNow(timestamp: Clock.Timestamp, io: Io) Clock.Duration { unreachable; }

      /// Resolution is determined by `resolution` which may be 0 if
      /// the clock is unsupported.
      pub fn toClock(t: Clock.Timestamp, io: Io, clock: Clock) Clock.Timestamp { unreachable; }

      /// Call `std.Io.Clock.Timestamp.compare(lhs: Clock.Timestamp, op: math.CompareOperator, rhs: Clock.Timestamp)`. The result type is `bool`.
      pub fn compare(lhs: Clock.Timestamp, op: math.CompareOperator, rhs: Clock.Timestamp) bool { unreachable; }
    };

    /// The `std.Io.Clock.Duration` struct in `std.Io.Clock`.
    pub const Duration = struct {

      /// Field of `std.Io.Clock.Duration` with type `Io.Duration`.
      raw: Io.Duration,

      /// Field of `std.Io.Clock.Duration` with type `Clock`.
      clock: Clock,

      /// Waits until a specified amount of time has passed on `clock`.
      ///
      /// See also:
      /// * `Io.sleep`
      /// * `Clock.Timestamp.wait`
      /// * `Timeout.sleep`
      pub fn sleep(duration: Clock.Duration, io: Io) Cancelable!void { unreachable; }
    };
  };

  /// The `std.Io.Timestamp` struct in `std.Io`.
  pub const Timestamp = struct {

    /// Field of `std.Io.Timestamp` with type `i96`.
    nanoseconds: i96,

    /// Call `std.Io.Timestamp.now(io: Io, clock: Clock)`. The result type is `Io.Timestamp`.
    pub fn now(io: Io, clock: Clock) Io.Timestamp { unreachable; }

    /// Use `std.Io.Timestamp.zero` from `std.Io.Timestamp`. Defined as `.{ .nanoseconds = 0 }`.
    pub const zero: Timestamp = .{ .nanoseconds = 0 };

    /// Call `std.Io.Timestamp.durationTo(from: Timestamp, to: Timestamp)`. The result type is `Duration`.
    pub fn durationTo(from: Timestamp, to: Timestamp) Duration { unreachable; }

    /// Call `std.Io.Timestamp.addDuration(from: Timestamp, duration: Duration)`. The result type is `Timestamp`.
    pub fn addDuration(from: Timestamp, duration: Duration) Timestamp { unreachable; }

    /// Call `std.Io.Timestamp.subDuration(from: Timestamp, duration: Duration)`. The result type is `Timestamp`.
    pub fn subDuration(from: Timestamp, duration: Duration) Timestamp { unreachable; }

    /// Call `std.Io.Timestamp.withClock(t: Timestamp, clock: Clock)`. The result type is `Clock.Timestamp`.
    pub fn withClock(t: Timestamp, clock: Clock) Clock.Timestamp { unreachable; }

    /// Call `std.Io.Timestamp.fromNanoseconds(x: i96)`. The result type is `Timestamp`.
    pub fn fromNanoseconds(x: i96) Timestamp { unreachable; }

    /// Call `std.Io.Timestamp.toMicroseconds(t: Timestamp)`. The result type is `i64`.
    pub fn toMicroseconds(t: Timestamp) i64 { unreachable; }

    /// Call `std.Io.Timestamp.toMilliseconds(t: Timestamp)`. The result type is `i64`.
    pub fn toMilliseconds(t: Timestamp) i64 { unreachable; }

    /// Call `std.Io.Timestamp.toSeconds(t: Timestamp)`. The result type is `i64`.
    pub fn toSeconds(t: Timestamp) i64 { unreachable; }

    /// Call `std.Io.Timestamp.toNanoseconds(t: Timestamp)`. The result type is `i96`.
    pub fn toNanoseconds(t: Timestamp) i96 { unreachable; }

    /// Call `std.Io.Timestamp.formatNumber(t: Timestamp, w: *std.Io.Writer, n: std.fmt.Number)`. The result type is `std.Io.Writer.Error!void`.
    pub fn formatNumber(t: Timestamp, w: *std.Io.Writer, n: std.fmt.Number) std.Io.Writer.Error!void { unreachable; }

    /// Resolution is determined by `Clock.resolution` which may be 0 if
    /// the clock is unsupported.
    pub fn untilNow(t: Timestamp, io: Io, clock: Clock) Duration { unreachable; }

    /// Call `std.Io.Timestamp.compare(lhs: Timestamp, op: math.CompareOperator, rhs: Timestamp)`. The result type is `bool`.
    pub fn compare(lhs: Timestamp, op: math.CompareOperator, rhs: Timestamp) bool { unreachable; }
  };

  /// The `std.Io.Duration` struct in `std.Io`.
  pub const Duration = struct {

    /// Field of `std.Io.Duration` with type `i96`.
    nanoseconds: i96,

    /// Use `std.Io.Duration.zero` from `std.Io.Duration`. Defined as `.{ .nanoseconds = 0 }`.
    pub const zero: Duration = .{ .nanoseconds = 0 };

    /// Use `std.Io.Duration.max` from `std.Io.Duration`. Defined as `.{ .nanoseconds = math.maxInt(i96) }`.
    pub const max: Duration = .{ .nanoseconds = math.maxInt(i96) };

    /// Call `std.Io.Duration.fromNanoseconds(x: i96)`. The result type is `Duration`.
    pub fn fromNanoseconds(x: i96) Duration { unreachable; }

    /// Call `std.Io.Duration.fromMicroseconds(x: i64)`. The result type is `Duration`.
    pub fn fromMicroseconds(x: i64) Duration { unreachable; }

    /// Call `std.Io.Duration.fromMilliseconds(x: i64)`. The result type is `Duration`.
    pub fn fromMilliseconds(x: i64) Duration { unreachable; }

    /// Call `std.Io.Duration.fromSeconds(x: i64)`. The result type is `Duration`.
    pub fn fromSeconds(x: i64) Duration { unreachable; }

    /// Call `std.Io.Duration.toMicroseconds(d: Duration)`. The result type is `i64`.
    pub fn toMicroseconds(d: Duration) i64 { unreachable; }

    /// Call `std.Io.Duration.toMilliseconds(d: Duration)`. The result type is `i64`.
    pub fn toMilliseconds(d: Duration) i64 { unreachable; }

    /// Call `std.Io.Duration.toSeconds(d: Duration)`. The result type is `i64`.
    pub fn toSeconds(d: Duration) i64 { unreachable; }

    /// Call `std.Io.Duration.toNanoseconds(d: Duration)`. The result type is `i96`.
    pub fn toNanoseconds(d: Duration) i96 { unreachable; }

    /// Write number of nanoseconds according to its signed magnitude:
    /// `[#y][#w][#d][#h][#m]#[.###][n|u|m]s`
    pub fn format(duration: Duration, w: *Writer) Writer.Error!void { unreachable; }
  };

  /// Declares under what conditions an operation should return `error.Timeout`.
  pub const Timeout = union {

    /// `.none` will wait forever
    none,

    /// Use `.duration` when a `std.Io.Timeout` value is expected.
    duration,

    /// Use `.deadline` when a `std.Io.Timeout` value is expected.
    deadline,

    /// Use `std.Io.Timeout.Error` from `std.Io.Timeout`. Defined as `error{Timeout}`.
    pub const Error = error{Timeout};

    /// Call `std.Io.Timeout.toTimestamp(t: Timeout, io: Io)`. The result type is `?Clock.Timestamp`.
    pub fn toTimestamp(t: Timeout, io: Io) ?Clock.Timestamp { unreachable; }

    /// Call `std.Io.Timeout.toDeadline(t: Timeout, io: Io)`. The result type is `Timeout`.
    pub fn toDeadline(t: Timeout, io: Io) Timeout { unreachable; }

    /// Call `std.Io.Timeout.toDurationFromNow(t: Timeout, io: Io)`. The result type is `?Clock.Duration`.
    pub fn toDurationFromNow(t: Timeout, io: Io) ?Clock.Duration { unreachable; }

    /// Waits until the timeout has passed.
    ///
    /// See also:
    /// * `Io.sleep`
    /// * `Clock.Duration.sleep`
    /// * `Clock.Timestamp.wait`
    pub fn sleep(timeout: Timeout, io: Io) Cancelable!void { unreachable; }
  };

  /// Use `std.Io.AnyFuture` from `std.Io`. Defined as `opaque {}`.
  pub const AnyFuture = opaque {};

  /// Call `std.Io.Future(Result: type)`. The result type is `type`.
  pub fn Future(Result: type) type { unreachable; }

  /// An unordered set of tasks which can only be awaited or canceled as a whole.
  /// Tasks are spawned in the group with `Group.async` and `Group.concurrent`.
  ///
  /// The resources associated with each task are *guaranteed* to be released when
  /// the individual task returns, as opposed to when the whole group completes or
  /// is awaited. For this reason, it is not a resource leak to have a long-lived
  /// group which concurrent tasks are repeatedly added to. However, asynchronous
  /// tasks are not guaranteed to run until `Group.await` or `Group.cancel` is
  /// called, so adding async tasks to a group without ever awaiting it may leak
  /// resources.
  pub const Group = struct {

    /// This value indicates whether or not a group has pending tasks. `null`
    /// means there are no pending tasks, and no resources associated with the
    /// group, so `await` and `cancel` return immediately without calling the
    /// implementation. This means that `token` must be accessed atomically to
    /// avoid racing with the check in `await` and `cancel`.
    token: std.atomic.Value(?*anyopaque),

    /// This value is available for the implementation to use as it wishes.
    state: usize,

    /// Use `std.Io.Group.init` from `std.Io.Group`. Defined as `.{ .token = .init(null), .state = 0 }`.
    pub const init: Group = .{ .token = .init(null), .state = 0 };

    /// Equivalent to `Io.async`, except the task is spawned in this `Group`
    /// instead of becoming associated with a `Future`.
    ///
    /// The return type of `function` must be coercible to `Cancelable!void`.
    /// `function` returning `error.Canceled` does nothing because it is an
    /// cancelation propagation boundary.
    ///
    /// Once this function is called, there are resources associated with the
    /// group. To release those resources, `await` or `cancel` must eventually
    /// be called.
    ///
    /// `function` is not guaranteed to have been called until `await` or
    /// `cancel` is called.
    pub fn async(g: *Group, io: Io, function: anytype, args: std.meta.ArgsTuple(@TypeOf(function))) void { unreachable; }

    /// Equivalent to `Io.concurrent`, except the task is spawned in this
    /// `Group` instead of becoming associated with a `Future`.
    ///
    /// The return type of `function` must be coercible to `Cancelable!void`.
    /// `function` returning `error.Canceled` does nothing because it is an
    /// cancelation propagation boundary.
    ///
    /// Once this function is called, there are resources associated with the
    /// group. To release those resources, `Group.await` or `Group.cancel` must
    /// eventually be called.
    pub fn concurrent(g: *Group, io: Io, function: anytype, args: std.meta.ArgsTuple(@TypeOf(function))) ConcurrentError!void { unreachable; }

    /// Blocks until all tasks of the group finish. During this time,
    /// cancelation requests propagate to all members of the group, and
    /// will also cause `error.Canceled` to be returned when the group
    /// does ultimately finish.
    ///
    /// After this function returns, all tasks of the `Group` created with
    /// `async` or `concurrent` are guaranteed to have run.
    ///
    /// Idempotent. Not threadsafe.
    ///
    /// It is safe to call this function concurrently with `Group.async` or
    /// `Group.concurrent`, provided that the group does not complete until
    /// the call to `Group.async` or `Group.concurrent` returns.
    pub fn await(g: *Group, io: Io) Cancelable!void { unreachable; }

    /// Equivalent to `await` but immediately requests cancelation on all
    /// members of the group.
    ///
    /// After this function returns, all tasks of the `Group` created with
    /// `async` or `concurrent` are guaranteed to have run.
    ///
    /// For a description of cancelation and cancelation points, see `Future.cancel`.
    ///
    /// Idempotent. Not threadsafe.
    ///
    /// It is safe to call this function concurrently with `Group.async` or
    /// `Group.concurrent`, provided that the group does not complete until
    /// the call to `Group.async` or `Group.concurrent` returns.
    pub fn cancel(g: *Group, io: Io) void { unreachable; }
  };

  /// Asserts that `error.Canceled` was returned from a prior cancelation point, and "re-arms" the
  /// cancelation request, so that `error.Canceled` will be returned again from the next cancelation
  /// point.
  ///
  /// For a description of cancelation and cancelation points, see `Future.cancel`.
  pub fn recancel(io: Io) void { unreachable; }

  /// In rare cases, it is desirable to completely block cancelation notification, so that a region
  /// of code can run uninterrupted before `error.Canceled` is potentially observed. Therefore, every
  /// task has a "cancel protection" state which indicates whether or not `Io` functions can introduce
  /// cancelation points.
  ///
  /// To modify a task's cancel protection state, see `swapCancelProtection`.
  ///
  /// For a description of cancelation and cancelation points, see `Future.cancel`.
  pub const CancelProtection = enum {

    /// Any call to an `Io` function with `error.Canceled` in its error set is a cancelation point.
    ///
    /// This is the default state, which all tasks are created in.
    unblocked,

    /// No `Io` function introduces a cancelation point (`error.Canceled` will never be returned).
    blocked,
  };

  /// Updates the current task's cancel protection state (see `CancelProtection`).
  ///
  /// The typical usage for this function is to protect a block of code from cancelation:
  /// ```
  /// const old_cancel_protect = io.swapCancelProtection(.blocked);
  /// defer _ = io.swapCancelProtection(old_cancel_protect);
  /// doSomeWork() catch |err| switch (err) {
  ///     error.Canceled => unreachable,
  /// };
  /// ```
  ///
  /// For a description of cancelation and cancelation points, see `Future.cancel`.
  pub fn swapCancelProtection(io: Io, new: CancelProtection) CancelProtection { unreachable; }

  /// This function acts as a pure cancelation point (subject to protection; see `CancelProtection`)
  /// and does nothing else. In other words, it returns `error.Canceled` if there is an outstanding
  /// non-blocked cancelation request, but otherwise is a no-op.
  ///
  /// It is rarely necessary to call this function. The primary use case is in long-running CPU-bound
  /// tasks which may need to respond to cancelation before completing. Short tasks, or those which
  /// perform other `Io` operations (and hence have other cancelation points), will typically already
  /// respond quickly to cancelation requests.
  ///
  /// For a description of cancelation and cancelation points, see `Future.cancel`.
  pub fn checkCancel(io: Io) Cancelable!void { unreachable; }

  /// Executes tasks together, providing a mechanism to wait until one or more
  /// tasks complete. Similar to `Batch` but operates at the higher level task
  /// abstraction layer rather than lower level `Operation` abstraction layer.
  ///
  /// The provided tagged union will be used as the return type of the await
  /// function. When calling async or concurrent, one specifies which union field
  /// the called function's result will be placed into upon completion.
  pub fn Select(comptime U: type) type { unreachable; }

  /// Atomically checks if the value at `ptr` equals `expected`, and if so, blocks until either:
  ///
  /// * a matching (same `ptr` argument) `futexWake` call occurs, or
  /// * a spurious ("random") wakeup occurs.
  ///
  /// Typically, `futexWake` should be called immediately after updating the value at `ptr.*`, to
  /// unblock tasks using `futexWait` to wait for the value to change from what it previously was.
  ///
  /// The caller is responsible for identifying spurious wakeups if necessary, typically by checking
  /// the value at `ptr.*`.
  ///
  /// Asserts that `T` is 4 bytes in length and has a well-defined layout with no padding bits.
  pub fn futexWait(io: Io, comptime T: type, ptr: *align(@alignOf(u32)) const T, expected: T) Cancelable!void { unreachable; }

  /// Same as `futexWait`, except also unblocks if `timeout` expires. As with `futexWait`, spurious
  /// wakeups are possible. It remains the caller's responsibility to differentiate between these
  /// three possible wake-up reasons if necessary.
  pub fn futexWaitTimeout(io: Io, comptime T: type, ptr: *align(@alignOf(u32)) const T, expected: T, timeout: Timeout) Cancelable!void { unreachable; }

  /// Same as `futexWait`, except does not introduce a cancelation point.
  ///
  /// For a description of cancelation and cancelation points, see `Future.cancel`.
  pub fn futexWaitUncancelable(io: Io, comptime T: type, ptr: *align(@alignOf(u32)) const T, expected: T) void { unreachable; }

  /// Unblocks pending futex waits on `ptr`, up to a limit of `max_waiters` calls.
  pub fn futexWake(io: Io, comptime T: type, ptr: *align(@alignOf(u32)) const T, max_waiters: u32) void { unreachable; }

  /// Mutex is a synchronization primitive which enforces atomic access to a
  /// shared region of code known as the "critical section".
  ///
  /// Mutex is an extern struct so that it may be used as a field inside another
  /// extern struct.
  pub const Mutex = struct {

    /// Field of `std.Io.Mutex` with type `std.atomic.Value(State)`.
    state: std.atomic.Value(State),

    /// Use `std.Io.Mutex.init` from `std.Io.Mutex`. Defined as `.{ .state = .init(.unlocked) }`.
    pub const init: Mutex = .{ .state = .init(.unlocked) };

    /// The `std.Io.Mutex.State` enum in `std.Io.Mutex`.
    pub const State = enum {

      /// Use `.unlocked` when a `std.Io.Mutex.State` value is expected.
      unlocked,

      /// Use `.locked_once` when a `std.Io.Mutex.State` value is expected.
      locked_once,

      /// Use `.contended` when a `std.Io.Mutex.State` value is expected.
      contended,
    };

    /// Call `std.Io.Mutex.tryLock(m: *Mutex)`. The result type is `bool`.
    pub fn tryLock(m: *Mutex) bool { unreachable; }

    /// Call `std.Io.Mutex.lock(m: *Mutex, io: Io)`. The result type is `Cancelable!void`.
    pub fn lock(m: *Mutex, io: Io) Cancelable!void { unreachable; }

    /// Same as `lock`, except does not introduce a cancelation point.
    ///
    /// For a description of cancelation and cancelation points, see `Future.cancel`.
    pub fn lockUncancelable(m: *Mutex, io: Io) void { unreachable; }

    /// Call `std.Io.Mutex.unlock(m: *Mutex, io: Io)`. The result type is `void`.
    pub fn unlock(m: *Mutex, io: Io) void { unreachable; }
  };

  /// The `std.Io.Condition` struct in `std.Io`.
  pub const Condition = struct {

    /// Field of `std.Io.Condition` with type `std.atomic.Value(State)`.
    state: std.atomic.Value(State),

    /// Incremented whenever the condition is signaled
    epoch: std.atomic.Value(u32),

    /// Use `std.Io.Condition.init` from `std.Io.Condition`. See `Io.zig` for the target-specific definition.
    pub const init: Condition = undefined;

    /// Blocks until the condition is signaled or canceled.
    ///
    /// See also:
    /// * `waitUncancelable`
    /// * `waitTimeout`
    pub fn wait(cond: *Condition, io: Io, mutex: *Mutex) Cancelable!void { unreachable; }

    /// Use `std.Io.Condition.WaitTimeoutError` from `std.Io.Condition`. Defined as `Cancelable || Timeout.Error`.
    pub const WaitTimeoutError = Cancelable || Timeout.Error;

    /// Blocks until the condition is signaled, canceled, or the provided
    /// timeout expires.
    ///
    /// See also:
    /// * `wait`
    /// * `waitUncancelable`
    pub fn waitTimeout(cond: *Condition, io: Io, mutex: *Mutex, timeout: Timeout) WaitTimeoutError!void { unreachable; }

    /// Same as `wait`, except does not introduce a cancelation point.
    ///
    /// See `Future.cancel` for a description of cancelation points.
    pub fn waitUncancelable(cond: *Condition, io: Io, mutex: *Mutex) void { unreachable; }

    /// Call `std.Io.Condition.signal(cond: *Condition, io: Io)`. The result type is `void`.
    pub fn signal(cond: *Condition, io: Io) void { unreachable; }

    /// Call `std.Io.Condition.broadcast(cond: *Condition, io: Io)`. The result type is `void`.
    pub fn broadcast(cond: *Condition, io: Io) void { unreachable; }
  };

  /// Logical boolean flag which can be set and unset and supports a "wait until set" operation.
  pub const Event = enum {

    /// Use `.unset` when a `std.Io.Event` value is expected.
    unset,

    /// Use `.waiting` when a `std.Io.Event` value is expected.
    waiting,

    /// Use `.is_set` when a `std.Io.Event` value is expected.
    is_set,

    /// Returns whether the logical boolean is `true`.
    pub fn isSet(event: *const Event) bool { unreachable; }

    /// Blocks until the logical boolean is `true`.
    pub fn wait(event: *Event, io: Io) Cancelable!void { unreachable; }

    /// Same as `wait`, except does not introduce a cancelation point.
    ///
    /// For a description of cancelation and cancelation points, see `Future.cancel`.
    pub fn waitUncancelable(event: *Event, io: Io) void { unreachable; }

    /// Use `std.Io.Event.WaitTimeoutError` from `std.Io.Event`. Defined as `error{Timeout} || Cancelable`.
    pub const WaitTimeoutError = error{Timeout} || Cancelable;

    /// Blocks the calling thread until either the logical boolean is set or the timeout expires.
    pub fn waitTimeout(event: *Event, io: Io, timeout: Timeout) WaitTimeoutError!void { unreachable; }

    /// Sets the logical boolean to true, and hence unblocks any pending calls to `wait`. The
    /// logical boolean remains true until `reset` is called, so future calls to `set` have no
    /// semantic effect.
    ///
    /// Any memory accesses prior to a `set` call are "released", so that if this `set` call causes
    /// `isSet` to return `true` or a wait to finish, those tasks will be able to observe those
    /// memory accesses.
    pub fn set(e: *Event, io: Io) void { unreachable; }

    /// Sets the logical boolean to false.
    ///
    /// Assumes that there is no pending call to `wait` or `waitUncancelable`.
    ///
    /// However, concurrent calls to `isSet`, `set`, and `reset` are allowed.
    pub fn reset(e: *Event) void { unreachable; }
  };

  /// Use `std.Io.QueueClosedError` from `std.Io`. Defined as `error{Closed}`.
  pub const QueueClosedError = error{Closed};

  /// The `std.Io.TypeErasedQueue` struct in `std.Io`.
  pub const TypeErasedQueue = struct {

    /// Field of `std.Io.TypeErasedQueue` with type `Mutex`.
    mutex: Mutex,

    /// Field of `std.Io.TypeErasedQueue` with type `bool`.
    closed: bool,

    /// Ring buffer. This data is logically *after* queued getters.
    buffer: []u8,

    /// Field of `std.Io.TypeErasedQueue` with type `usize`.
    start: usize,

    /// Field of `std.Io.TypeErasedQueue` with type `usize`.
    len: usize,

    /// Field of `std.Io.TypeErasedQueue` with type `std.DoublyLinkedList`.
    putters: std.DoublyLinkedList,

    /// Field of `std.Io.TypeErasedQueue` with type `std.DoublyLinkedList`.
    getters: std.DoublyLinkedList,

    /// Call `std.Io.TypeErasedQueue.init(buffer: []u8)`. The result type is `TypeErasedQueue`.
    pub fn init(buffer: []u8) TypeErasedQueue { unreachable; }

    /// After this is called, the queue enters a "closed" state. A closed
    /// queue always returns `error.Closed` for put attempts even when
    /// there is space in the buffer. However, existing elements of the
    /// queue are retrieved before `error.Closed` is returned.
    ///
    /// Idempotent. Threadsafe.
    pub fn close(q: *TypeErasedQueue, io: Io) void { unreachable; }

    /// Call `std.Io.TypeErasedQueue.put(q: *TypeErasedQueue, io: Io, elements: []const u8, min: usize)`. The result type is `(QueueClosedError || Cancelable)!usize`.
    pub fn put(q: *TypeErasedQueue, io: Io, elements: []const u8, min: usize) (QueueClosedError || Cancelable)!usize { unreachable; }

    /// Same as `put`, except does not introduce a cancelation point.
    ///
    /// For a description of cancelation and cancelation points, see `Future.cancel`.
    pub fn putUncancelable(q: *TypeErasedQueue, io: Io, elements: []const u8, min: usize) QueueClosedError!usize { unreachable; }

    /// Call `std.Io.TypeErasedQueue.get(q: *TypeErasedQueue, io: Io, buffer: []u8, min: usize)`. The result type is `(QueueClosedError || Cancelable)!usize`.
    pub fn get(q: *TypeErasedQueue, io: Io, buffer: []u8, min: usize) (QueueClosedError || Cancelable)!usize { unreachable; }

    /// Same as `get`, except does not introduce a cancelation point.
    ///
    /// For a description of cancelation and cancelation points, see `Future.cancel`.
    pub fn getUncancelable(q: *TypeErasedQueue, io: Io, buffer: []u8, min: usize) QueueClosedError!usize { unreachable; }
  };

  /// Many producer, many consumer, thread-safe, runtime configurable buffer size.
  /// When buffer is empty, consumers suspend and are resumed by producers.
  /// When buffer is full, producers suspend and are resumed by consumers.
  pub fn Queue(Elem: type) type { unreachable; }

  /// Calls `function` with `args`, such that the return value of the function is
  /// not guaranteed to be available until `await` is called.
  ///
  /// `function` *may* be called immediately, before `async` returns. This has
  /// weaker guarantees than `concurrent`, making more portable and reusable.
  ///
  /// When this function returns, it is guaranteed that `function` has already
  /// been called and completed, or it has successfully been assigned a unit of
  /// concurrency.
  ///
  /// See also:
  /// * `Group`
  pub fn async(io: Io, function: anytype, args: std.meta.ArgsTuple(@TypeOf(function))) Future(@typeInfo(@TypeOf(function)).@"fn".return_type.?) { unreachable; }

  /// Use `std.Io.ConcurrentError` from `std.Io`. See `Io.zig` for the target-specific definition.
  pub const ConcurrentError = undefined;

  /// Calls `function` with `args`, such that the return value of the function is
  /// not guaranteed to be available until `await` is called, allowing the caller
  /// to progress while waiting for any `Io` operations.
  ///
  /// This has stronger guarantee than `async`, placing restrictions on what kind
  /// of `Io` implementations are supported. By calling `async` instead, one
  /// allows, for example, stackful single-threaded blocking I/O.
  pub fn concurrent(io: Io, function: anytype, args: std.meta.ArgsTuple(@TypeOf(function))) ConcurrentError!Future(@typeInfo(@TypeOf(function)).@"fn".return_type.?) { unreachable; }

  /// Waits until a specified amount of time has passed on `clock`.
  ///
  /// See also:
  /// * `Clock.Duration.sleep`
  /// * `Clock.Timestamp.wait`
  /// * `Timeout.sleep`
  pub fn sleep(io: Io, duration: Duration, clock: Clock) Cancelable!void { unreachable; }

  /// The `std.Io.LockedStderr` struct in `std.Io`.
  pub const LockedStderr = struct {

    /// Field of `std.Io.LockedStderr` with type `*File.Writer`.
    file_writer: *File.Writer,

    /// Field of `std.Io.LockedStderr` with type `Terminal.Mode`.
    terminal_mode: Terminal.Mode,

    /// Call `std.Io.LockedStderr.terminal(ls: LockedStderr)`. The result type is `Terminal`.
    pub fn terminal(ls: LockedStderr) Terminal { unreachable; }

    /// Call `std.Io.LockedStderr.clear(ls: LockedStderr, buffer: []u8)`. The result type is `Cancelable!void`.
    pub fn clear(ls: LockedStderr, buffer: []u8) Cancelable!void { unreachable; }
  };

  /// For doing application-level writes to the standard error stream.
  /// Coordinates also with debug-level writes that are ignorant of Io interface
  /// and implementations.
  ///
  /// See also:
  /// * `tryLockStderr`
  pub fn lockStderr(io: Io, buffer: []u8, terminal_mode: ?Terminal.Mode) Cancelable!LockedStderr { unreachable; }

  /// Same as `lockStderr` but non-blocking.
  pub fn tryLockStderr(io: Io, buffer: []u8, terminal_mode: ?Terminal.Mode) Cancelable!?LockedStderr { unreachable; }

  /// Call `std.Io.unlockStderr(io: Io)`. The result type is `void`.
  pub fn unlockStderr(io: Io) void { unreachable; }

  /// Obtains entropy from a cryptographically secure pseudo-random number
  /// generator.
  ///
  /// The implementation *may* store RNG state in process memory and use it to
  /// fill `buffer`.
  ///
  /// The randomness is seeded by `randomSecure`, or a less secure mechanism upon
  /// failure.
  ///
  /// Threadsafe.
  ///
  /// See also `randomSecure`.
  pub fn random(io: Io, buffer: []u8) void { unreachable; }

  /// Use `std.Io.RandomSecureError` from `std.Io`. Defined as `error{EntropyUnavailable} || Cancelable`.
  pub const RandomSecureError = error{EntropyUnavailable} || Cancelable;

  /// Obtains cryptographically secure entropy from outside the process.
  ///
  /// Always makes a syscall, or otherwise avoids dependency on process memory,
  /// in order to obtain fresh randomness. Does not rely on stored RNG state.
  ///
  /// Does not have any fallback mechanisms; returns `error.EntropyUnavailable`
  /// if any problems occur.
  ///
  /// Threadsafe.
  ///
  /// See also `random`.
  pub fn randomSecure(io: Io, buffer: []u8) RandomSecureError!void { unreachable; }

  /// An implementation of `Io` which simulates a system supporting no `Io` operations.
  ///
  /// This system has the following properties:
  /// * Concurrency is unavailable.
  /// * The stdio handles are pipes whose remote ends are already closed.
  /// * The filesystem is entirely empty, including that the cwd is no longer present.
  /// * The filesystem is full, so attempting to create entries always returns `error.NoSpaceLeft`.
  /// * No entropy source is supported, so `randomSecure` always returns `error.EntropyUnavailable`, and `random` always returns (fills the buffer) with 0.
  /// * No clocks are supported, so `now` and `sleep` always return `error.UnsupportedClock`.
  /// * No network is connected, so network operations always return `error.NetworkDown`.
  pub const failing: std.Io = undefined;

  /// Call `std.Io.noCrashHandler(userdata: ?*anyopaque)`. The result type is `void`.
  pub fn noCrashHandler(userdata: ?*anyopaque) void { unreachable; }

  /// Call `std.Io.noAsync(userdata: ?*anyopaque, result: []u8, result_alignment: std.mem.Alignment, context: []const u8, context_alignment: std.mem.Alignment, start: *const fn (context: *const anyopaque, result: *anyopaque) void)`. The result type is `?*AnyFuture`.
  pub fn noAsync(userdata: ?*anyopaque, result: []u8, result_alignment: std.mem.Alignment, context: []const u8, context_alignment: std.mem.Alignment, start: *const fn (context: *const anyopaque, result: *anyopaque) void) ?*AnyFuture { unreachable; }

  /// Call `std.Io.failingConcurrent(userdata: ?*anyopaque, result_len: usize, result_alignment: std.mem.Alignment, context: []const u8, context_alignment: std.mem.Alignment, start: *const fn (context: *const anyopaque, result: *anyopaque) void)`. The result type is `ConcurrentError!*AnyFuture`.
  pub fn failingConcurrent(userdata: ?*anyopaque, result_len: usize, result_alignment: std.mem.Alignment, context: []const u8, context_alignment: std.mem.Alignment, start: *const fn (context: *const anyopaque, result: *anyopaque) void) ConcurrentError!*AnyFuture { unreachable; }

  /// Call `std.Io.unreachableAwait(userdata: ?*anyopaque, any_future: *AnyFuture, result: []u8, result_alignment: std.mem.Alignment)`. The result type is `void`.
  pub fn unreachableAwait(userdata: ?*anyopaque, any_future: *AnyFuture, result: []u8, result_alignment: std.mem.Alignment) void { unreachable; }

  /// Call `std.Io.unreachableCancel(userdata: ?*anyopaque, any_future: *AnyFuture, result: []u8, result_alignment: std.mem.Alignment)`. The result type is `void`.
  pub fn unreachableCancel(userdata: ?*anyopaque, any_future: *AnyFuture, result: []u8, result_alignment: std.mem.Alignment) void { unreachable; }

  /// Call `std.Io.noGroupAsync(userdata: ?*anyopaque, group: *Group, context: []const u8, context_alignment: std.mem.Alignment, start: *const fn (context: *const anyopaque) void)`. The result type is `void`.
  pub fn noGroupAsync(userdata: ?*anyopaque, group: *Group, context: []const u8, context_alignment: std.mem.Alignment, start: *const fn (context: *const anyopaque) void) void { unreachable; }

  /// Call `std.Io.failingGroupConcurrent(userdata: ?*anyopaque, group: *Group, context: []const u8, context_alignment: std.mem.Alignment, start: *const fn (context: *const anyopaque) void)`. The result type is `ConcurrentError!void`.
  pub fn failingGroupConcurrent(userdata: ?*anyopaque, group: *Group, context: []const u8, context_alignment: std.mem.Alignment, start: *const fn (context: *const anyopaque) void) ConcurrentError!void { unreachable; }

  /// Call `std.Io.unreachableGroupAwait(userdata: ?*anyopaque, group: *Group, token: *anyopaque)`. The result type is `Cancelable!void`.
  pub fn unreachableGroupAwait(userdata: ?*anyopaque, group: *Group, token: *anyopaque) Cancelable!void { unreachable; }

  /// Call `std.Io.unreachableGroupCancel(userdata: ?*anyopaque, group: *Group, token: *anyopaque)`. The result type is `void`.
  pub fn unreachableGroupCancel(userdata: ?*anyopaque, group: *Group, token: *anyopaque) void { unreachable; }

  /// Call `std.Io.unreachableRecancel(userdata: ?*anyopaque)`. The result type is `void`.
  pub fn unreachableRecancel(userdata: ?*anyopaque) void { unreachable; }

  /// Call `std.Io.unreachableSwapCancelProtection(userdata: ?*anyopaque, new: CancelProtection)`. The result type is `CancelProtection`.
  pub fn unreachableSwapCancelProtection(userdata: ?*anyopaque, new: CancelProtection) CancelProtection { unreachable; }

  /// Call `std.Io.unreachableCheckCancel(userdata: ?*anyopaque)`. The result type is `Cancelable!void`.
  pub fn unreachableCheckCancel(userdata: ?*anyopaque) Cancelable!void { unreachable; }

  /// Call `std.Io.noFutexWait(userdata: ?*anyopaque, ptr: *const u32, expected: u32, timeout: Timeout)`. The result type is `Cancelable!void`.
  pub fn noFutexWait(userdata: ?*anyopaque, ptr: *const u32, expected: u32, timeout: Timeout) Cancelable!void { unreachable; }

  /// Call `std.Io.noFutexWaitUncancelable(userdata: ?*anyopaque, ptr: *const u32, expected: u32)`. The result type is `void`.
  pub fn noFutexWaitUncancelable(userdata: ?*anyopaque, ptr: *const u32, expected: u32) void { unreachable; }

  /// Call `std.Io.noFutexWake(userdata: ?*anyopaque, ptr: *const u32, max_waiters: u32)`. The result type is `void`.
  pub fn noFutexWake(userdata: ?*anyopaque, ptr: *const u32, max_waiters: u32) void { unreachable; }

  /// Call `std.Io.failingOperate(userdata: ?*anyopaque, operation: Operation)`. The result type is `Cancelable!Operation.Result`.
  pub fn failingOperate(userdata: ?*anyopaque, operation: Operation) Cancelable!Operation.Result { unreachable; }

  /// Call `std.Io.unreachableBatchAwaitAsync(userdata: ?*anyopaque, b: *Batch)`. The result type is `Cancelable!void`.
  pub fn unreachableBatchAwaitAsync(userdata: ?*anyopaque, b: *Batch) Cancelable!void { unreachable; }

  /// Call `std.Io.unreachableBatchAwaitConcurrent(userdata: ?*anyopaque, b: *Batch, timeout: Timeout)`. The result type is `Batch.AwaitConcurrentError!void`.
  pub fn unreachableBatchAwaitConcurrent(userdata: ?*anyopaque, b: *Batch, timeout: Timeout) Batch.AwaitConcurrentError!void { unreachable; }

  /// Call `std.Io.unreachableBatchCancel(userdata: ?*anyopaque, b: *Batch)`. The result type is `void`.
  pub fn unreachableBatchCancel(userdata: ?*anyopaque, b: *Batch) void { unreachable; }

  /// Call `std.Io.failingDirCreateDir(userdata: ?*anyopaque, dir: Dir, sub_path: []const u8, permissions: Dir.Permissions)`. The result type is `Dir.CreateDirError!void`.
  pub fn failingDirCreateDir(userdata: ?*anyopaque, dir: Dir, sub_path: []const u8, permissions: Dir.Permissions) Dir.CreateDirError!void { unreachable; }

  /// Call `std.Io.failingDirCreateDirPath(userdata: ?*anyopaque, dir: Dir, sub_path: []const u8, permissions: Dir.Permissions)`. The result type is `Dir.CreateDirPathError!Dir.CreatePathStatus`.
  pub fn failingDirCreateDirPath(userdata: ?*anyopaque, dir: Dir, sub_path: []const u8, permissions: Dir.Permissions) Dir.CreateDirPathError!Dir.CreatePathStatus { unreachable; }

  /// Call `std.Io.failingDirCreateDirPathOpen(userdata: ?*anyopaque, dir: Dir, sub_path: []const u8, permissions: Dir.Permissions, options: Dir.OpenOptions)`. The result type is `Dir.CreateDirPathOpenError!Dir`.
  pub fn failingDirCreateDirPathOpen(userdata: ?*anyopaque, dir: Dir, sub_path: []const u8, permissions: Dir.Permissions, options: Dir.OpenOptions) Dir.CreateDirPathOpenError!Dir { unreachable; }

  /// Call `std.Io.failingDirOpenDir(userdata: ?*anyopaque, dir: Dir, sub_path: []const u8, options: Dir.OpenOptions)`. The result type is `Dir.OpenError!Dir`.
  pub fn failingDirOpenDir(userdata: ?*anyopaque, dir: Dir, sub_path: []const u8, options: Dir.OpenOptions) Dir.OpenError!Dir { unreachable; }

  /// Call `std.Io.failingDirStat(userdata: ?*anyopaque, dir: Dir)`. The result type is `Dir.StatError!Dir.Stat`.
  pub fn failingDirStat(userdata: ?*anyopaque, dir: Dir) Dir.StatError!Dir.Stat { unreachable; }

  /// Call `std.Io.failingDirStatFile(userdata: ?*anyopaque, dir: Dir, sub_path: []const u8, options: Dir.StatFileOptions)`. The result type is `Dir.StatFileError!File.Stat`.
  pub fn failingDirStatFile(userdata: ?*anyopaque, dir: Dir, sub_path: []const u8, options: Dir.StatFileOptions) Dir.StatFileError!File.Stat { unreachable; }

  /// Call `std.Io.failingDirAccess(userdata: ?*anyopaque, dir: Dir, sub_path: []const u8, options: Dir.AccessOptions)`. The result type is `Dir.AccessError!void`.
  pub fn failingDirAccess(userdata: ?*anyopaque, dir: Dir, sub_path: []const u8, options: Dir.AccessOptions) Dir.AccessError!void { unreachable; }

  /// Call `std.Io.failingDirCreateFile(userdata: ?*anyopaque, dir: Dir, sub_path: []const u8, options: Dir.CreateFileOptions)`. The result type is `File.OpenError!File`.
  pub fn failingDirCreateFile(userdata: ?*anyopaque, dir: Dir, sub_path: []const u8, options: Dir.CreateFileOptions) File.OpenError!File { unreachable; }

  /// Call `std.Io.failingDirCreateFileAtomic(userdata: ?*anyopaque, dir: Dir, sub_path: []const u8, options: Dir.CreateFileAtomicOptions)`. The result type is `Dir.CreateFileAtomicError!File.Atomic`.
  pub fn failingDirCreateFileAtomic(userdata: ?*anyopaque, dir: Dir, sub_path: []const u8, options: Dir.CreateFileAtomicOptions) Dir.CreateFileAtomicError!File.Atomic { unreachable; }

  /// Call `std.Io.failingDirOpenFile(userdata: ?*anyopaque, dir: Dir, sub_path: []const u8, flags: Dir.OpenFileOptions)`. The result type is `File.OpenError!File`.
  pub fn failingDirOpenFile(userdata: ?*anyopaque, dir: Dir, sub_path: []const u8, flags: Dir.OpenFileOptions) File.OpenError!File { unreachable; }

  /// Call `std.Io.unreachableDirClose(userdata: ?*anyopaque, dirs: []const Dir)`. The result type is `void`.
  pub fn unreachableDirClose(userdata: ?*anyopaque, dirs: []const Dir) void { unreachable; }

  /// Call `std.Io.noDirRead(userdata: ?*anyopaque, dir_reader: *Dir.Reader, buffer: []Dir.Entry)`. The result type is `Dir.Reader.Error!usize`.
  pub fn noDirRead(userdata: ?*anyopaque, dir_reader: *Dir.Reader, buffer: []Dir.Entry) Dir.Reader.Error!usize { unreachable; }

  /// Call `std.Io.failingDirRealPath(userdata: ?*anyopaque, dir: Dir, out_buffer: []u8)`. The result type is `Dir.RealPathError!usize`.
  pub fn failingDirRealPath(userdata: ?*anyopaque, dir: Dir, out_buffer: []u8) Dir.RealPathError!usize { unreachable; }

  /// Call `std.Io.failingDirRealPathFile(userdata: ?*anyopaque, dir: Dir, path_name: []const u8, out_buffer: []u8)`. The result type is `Dir.RealPathFileError!usize`.
  pub fn failingDirRealPathFile(userdata: ?*anyopaque, dir: Dir, path_name: []const u8, out_buffer: []u8) Dir.RealPathFileError!usize { unreachable; }

  /// Call `std.Io.failingDirDeleteFile(userdata: ?*anyopaque, dir: Dir, sub_path: []const u8)`. The result type is `Dir.DeleteFileError!void`.
  pub fn failingDirDeleteFile(userdata: ?*anyopaque, dir: Dir, sub_path: []const u8) Dir.DeleteFileError!void { unreachable; }

  /// Call `std.Io.failingDirDeleteDir(userdata: ?*anyopaque, dir: Dir, sub_path: []const u8)`. The result type is `Dir.DeleteDirError!void`.
  pub fn failingDirDeleteDir(userdata: ?*anyopaque, dir: Dir, sub_path: []const u8) Dir.DeleteDirError!void { unreachable; }

  /// Call `std.Io.failingDirRename(userdata: ?*anyopaque, old_dir: Dir, old_sub_path: []const u8, new_dir: Dir, new_sub_path: []const u8)`. The result type is `Dir.RenameError!void`.
  pub fn failingDirRename(userdata: ?*anyopaque, old_dir: Dir, old_sub_path: []const u8, new_dir: Dir, new_sub_path: []const u8) Dir.RenameError!void { unreachable; }

  /// Call `std.Io.failingDirRenamePreserve(userdata: ?*anyopaque, old_dir: Dir, old_sub_path: []const u8, new_dir: Dir, new_sub_path: []const u8)`. The result type is `Dir.RenamePreserveError!void`.
  pub fn failingDirRenamePreserve(userdata: ?*anyopaque, old_dir: Dir, old_sub_path: []const u8, new_dir: Dir, new_sub_path: []const u8) Dir.RenamePreserveError!void { unreachable; }

  /// Call `std.Io.failingDirSymLink(userdata: ?*anyopaque, dir: Dir, target_path: []const u8, sym_link_path: []const u8, flags: Dir.SymLinkFlags)`. The result type is `Dir.SymLinkError!void`.
  pub fn failingDirSymLink(userdata: ?*anyopaque, dir: Dir, target_path: []const u8, sym_link_path: []const u8, flags: Dir.SymLinkFlags) Dir.SymLinkError!void { unreachable; }

  /// Call `std.Io.failingDirReadLink(userdata: ?*anyopaque, dir: Dir, sub_path: []const u8, buffer: []u8)`. The result type is `Dir.ReadLinkError!usize`.
  pub fn failingDirReadLink(userdata: ?*anyopaque, dir: Dir, sub_path: []const u8, buffer: []u8) Dir.ReadLinkError!usize { unreachable; }

  /// Call `std.Io.failingDirSetOwner(userdata: ?*anyopaque, dir: Dir, owner: ?File.Uid, group: ?File.Gid)`. The result type is `Dir.SetOwnerError!void`.
  pub fn failingDirSetOwner(userdata: ?*anyopaque, dir: Dir, owner: ?File.Uid, group: ?File.Gid) Dir.SetOwnerError!void { unreachable; }

  /// Call `std.Io.failingDirSetFileOwner(userdata: ?*anyopaque, dir: std.Io.Dir, sub_path: []const u8, owner: ?File.Uid, group: ?File.Gid, options: Dir.SetFileOwnerOptions)`. The result type is `Dir.SetFileOwnerError!void`.
  pub fn failingDirSetFileOwner(userdata: ?*anyopaque, dir: std.Io.Dir, sub_path: []const u8, owner: ?File.Uid, group: ?File.Gid, options: Dir.SetFileOwnerOptions) Dir.SetFileOwnerError!void { unreachable; }

  /// Call `std.Io.failingDirSetPermissions(userdata: ?*anyopaque, dir: Dir, permissions: Dir.Permissions)`. The result type is `Dir.SetPermissionsError!void`.
  pub fn failingDirSetPermissions(userdata: ?*anyopaque, dir: Dir, permissions: Dir.Permissions) Dir.SetPermissionsError!void { unreachable; }

  /// Call `std.Io.failingDirSetFilePermissions(userdata: ?*anyopaque, dir: Dir, sub_path: []const u8, permissions: File.Permissions, options: Dir.SetFilePermissionsOptions)`. The result type is `Dir.SetFilePermissionsError!void`.
  pub fn failingDirSetFilePermissions(userdata: ?*anyopaque, dir: Dir, sub_path: []const u8, permissions: File.Permissions, options: Dir.SetFilePermissionsOptions) Dir.SetFilePermissionsError!void { unreachable; }

  /// Call `std.Io.noDirSetTimestamps(userdata: ?*anyopaque, dir: Dir, sub_path: []const u8, options: Dir.SetTimestampsOptions)`. The result type is `Dir.SetTimestampsError!void`.
  pub fn noDirSetTimestamps(userdata: ?*anyopaque, dir: Dir, sub_path: []const u8, options: Dir.SetTimestampsOptions) Dir.SetTimestampsError!void { unreachable; }

  /// Call `std.Io.failingDirHardLink(userdata: ?*anyopaque, old_dir: Dir, old_sub_path: []const u8, new_dir: Dir, new_sub_path: []const u8, options: Dir.HardLinkOptions)`. The result type is `Dir.HardLinkError!void`.
  pub fn failingDirHardLink(userdata: ?*anyopaque, old_dir: Dir, old_sub_path: []const u8, new_dir: Dir, new_sub_path: []const u8, options: Dir.HardLinkOptions) Dir.HardLinkError!void { unreachable; }

  /// Call `std.Io.failingFileStat(userdata: ?*anyopaque, file: File)`. The result type is `File.StatError!File.Stat`.
  pub fn failingFileStat(userdata: ?*anyopaque, file: File) File.StatError!File.Stat { unreachable; }

  /// Call `std.Io.failingFileLength(userdata: ?*anyopaque, file: File)`. The result type is `File.LengthError!u64`.
  pub fn failingFileLength(userdata: ?*anyopaque, file: File) File.LengthError!u64 { unreachable; }

  /// Call `std.Io.unreachableFileClose(userdata: ?*anyopaque, files: []const File)`. The result type is `void`.
  pub fn unreachableFileClose(userdata: ?*anyopaque, files: []const File) void { unreachable; }

  /// Call `std.Io.failingFileWritePositional(userdata: ?*anyopaque, file: File, header: []const u8, data: []const []const u8, splat: usize, offset: u64)`. The result type is `File.WritePositionalError!usize`.
  pub fn failingFileWritePositional(userdata: ?*anyopaque, file: File, header: []const u8, data: []const []const u8, splat: usize, offset: u64) File.WritePositionalError!usize { unreachable; }

  /// Call `std.Io.noFileWriteFileStreaming(userdata: ?*anyopaque, file: File, header: []const u8, file_reader: *Io.File.Reader, limit: Io.Limit)`. The result type is `File.Writer.WriteFileError!usize`.
  pub fn noFileWriteFileStreaming(userdata: ?*anyopaque, file: File, header: []const u8, file_reader: *Io.File.Reader, limit: Io.Limit) File.Writer.WriteFileError!usize { unreachable; }

  /// Call `std.Io.noFileWriteFilePositional(userdata: ?*anyopaque, file: File, header: []const u8, file_reader: *Io.File.Reader, limit: Io.Limit, offset: u64)`. The result type is `File.WriteFilePositionalError!usize`.
  pub fn noFileWriteFilePositional(userdata: ?*anyopaque, file: File, header: []const u8, file_reader: *Io.File.Reader, limit: Io.Limit, offset: u64) File.WriteFilePositionalError!usize { unreachable; }

  /// Call `std.Io.failingFileReadPositional(userdata: ?*anyopaque, file: File, data: []const []u8, offset: u64)`. The result type is `File.ReadPositionalError!usize`.
  pub fn failingFileReadPositional(userdata: ?*anyopaque, file: File, data: []const []u8, offset: u64) File.ReadPositionalError!usize { unreachable; }

  /// Call `std.Io.failingFileSeekBy(userdata: ?*anyopaque, file: File, relative_offset: i64)`. The result type is `File.SeekError!void`.
  pub fn failingFileSeekBy(userdata: ?*anyopaque, file: File, relative_offset: i64) File.SeekError!void { unreachable; }

  /// Call `std.Io.failingFileSeekTo(userdata: ?*anyopaque, file: File, absolute_offset: u64)`. The result type is `File.SeekError!void`.
  pub fn failingFileSeekTo(userdata: ?*anyopaque, file: File, absolute_offset: u64) File.SeekError!void { unreachable; }

  /// Call `std.Io.failingFileSync(userdata: ?*anyopaque, file: File)`. The result type is `File.SyncError!void`.
  pub fn failingFileSync(userdata: ?*anyopaque, file: File) File.SyncError!void { unreachable; }

  /// Call `std.Io.unreachableFileIsTty(userdata: ?*anyopaque, file: File)`. The result type is `Cancelable!bool`.
  pub fn unreachableFileIsTty(userdata: ?*anyopaque, file: File) Cancelable!bool { unreachable; }

  /// Call `std.Io.unreachableFileEnableAnsiEscapeCodes(userdata: ?*anyopaque, file: File)`. The result type is `File.EnableAnsiEscapeCodesError!void`.
  pub fn unreachableFileEnableAnsiEscapeCodes(userdata: ?*anyopaque, file: File) File.EnableAnsiEscapeCodesError!void { unreachable; }

  /// Call `std.Io.unreachableFileSupportsAnsiEscapeCodes(userdata: ?*anyopaque, file: File)`. The result type is `Cancelable!bool`.
  pub fn unreachableFileSupportsAnsiEscapeCodes(userdata: ?*anyopaque, file: File) Cancelable!bool { unreachable; }

  /// Call `std.Io.failingFileSetLength(userdata: ?*anyopaque, file: File, length: u64)`. The result type is `File.SetLengthError!void`.
  pub fn failingFileSetLength(userdata: ?*anyopaque, file: File, length: u64) File.SetLengthError!void { unreachable; }

  /// Call `std.Io.failingFileSetOwner(userdata: ?*anyopaque, file: File, owner: ?File.Uid, group: ?File.Gid)`. The result type is `File.SetOwnerError!void`.
  pub fn failingFileSetOwner(userdata: ?*anyopaque, file: File, owner: ?File.Uid, group: ?File.Gid) File.SetOwnerError!void { unreachable; }

  /// Call `std.Io.failingFileSetPermissions(userdata: ?*anyopaque, file: File, permissions: File.Permissions)`. The result type is `File.SetPermissionsError!void`.
  pub fn failingFileSetPermissions(userdata: ?*anyopaque, file: File, permissions: File.Permissions) File.SetPermissionsError!void { unreachable; }

  /// Call `std.Io.noFileSetTimestamps(userdata: ?*anyopaque, file: File, options: File.SetTimestampsOptions)`. The result type is `File.SetTimestampsError!void`.
  pub fn noFileSetTimestamps(userdata: ?*anyopaque, file: File, options: File.SetTimestampsOptions) File.SetTimestampsError!void { unreachable; }

  /// Call `std.Io.failingFileLock(userdata: ?*anyopaque, file: File, lock: File.Lock)`. The result type is `File.LockError!void`.
  pub fn failingFileLock(userdata: ?*anyopaque, file: File, lock: File.Lock) File.LockError!void { unreachable; }

  /// Call `std.Io.failingFileTryLock(userdata: ?*anyopaque, file: File, lock: File.Lock)`. The result type is `File.LockError!bool`.
  pub fn failingFileTryLock(userdata: ?*anyopaque, file: File, lock: File.Lock) File.LockError!bool { unreachable; }

  /// Call `std.Io.unreachableFileUnlock(userdata: ?*anyopaque, file: File)`. The result type is `void`.
  pub fn unreachableFileUnlock(userdata: ?*anyopaque, file: File) void { unreachable; }

  /// Call `std.Io.failingFileDowngradeLock(userdata: ?*anyopaque, file: File)`. The result type is `File.DowngradeLockError!void`.
  pub fn failingFileDowngradeLock(userdata: ?*anyopaque, file: File) File.DowngradeLockError!void { unreachable; }

  /// Call `std.Io.failingFileRealPath(userdata: ?*anyopaque, file: File, out_buffer: []u8)`. The result type is `File.RealPathError!usize`.
  pub fn failingFileRealPath(userdata: ?*anyopaque, file: File, out_buffer: []u8) File.RealPathError!usize { unreachable; }

  /// Call `std.Io.failingFileHardLink(userdata: ?*anyopaque, file: File, new_dir: Dir, new_sub_path: []const u8, options: File.HardLinkOptions)`. The result type is `File.HardLinkError!void`.
  pub fn failingFileHardLink(userdata: ?*anyopaque, file: File, new_dir: Dir, new_sub_path: []const u8, options: File.HardLinkOptions) File.HardLinkError!void { unreachable; }

  /// Call `std.Io.failingFileMemoryMapCreate(userdata: ?*anyopaque, file: File, options: File.MemoryMap.CreateOptions)`. The result type is `File.MemoryMap.CreateError!File.MemoryMap`.
  pub fn failingFileMemoryMapCreate(userdata: ?*anyopaque, file: File, options: File.MemoryMap.CreateOptions) File.MemoryMap.CreateError!File.MemoryMap { unreachable; }

  /// Call `std.Io.unreachableFileMemoryMapDestroy(userdata: ?*anyopaque, mm: *File.MemoryMap)`. The result type is `void`.
  pub fn unreachableFileMemoryMapDestroy(userdata: ?*anyopaque, mm: *File.MemoryMap) void { unreachable; }

  /// Call `std.Io.unreachableFileMemoryMapSetLength(userdata: ?*anyopaque, mm: *File.MemoryMap, new_len: usize)`. The result type is `File.MemoryMap.SetLengthError!void`.
  pub fn unreachableFileMemoryMapSetLength(userdata: ?*anyopaque, mm: *File.MemoryMap, new_len: usize) File.MemoryMap.SetLengthError!void { unreachable; }

  /// Call `std.Io.unreachableFileMemoryMapRead(userdata: ?*anyopaque, mm: *File.MemoryMap)`. The result type is `File.ReadPositionalError!void`.
  pub fn unreachableFileMemoryMapRead(userdata: ?*anyopaque, mm: *File.MemoryMap) File.ReadPositionalError!void { unreachable; }

  /// Call `std.Io.unreachableFileMemoryMapWrite(userdata: ?*anyopaque, mm: *File.MemoryMap)`. The result type is `File.WritePositionalError!void`.
  pub fn unreachableFileMemoryMapWrite(userdata: ?*anyopaque, mm: *File.MemoryMap) File.WritePositionalError!void { unreachable; }

  /// Call `std.Io.failingProcessExecutableOpen(userdata: ?*anyopaque, flags: Dir.OpenFileOptions)`. The result type is `std.process.OpenExecutableError!File`.
  pub fn failingProcessExecutableOpen(userdata: ?*anyopaque, flags: Dir.OpenFileOptions) std.process.OpenExecutableError!File { unreachable; }

  /// Call `std.Io.failingProcessExecutablePath(userdata: ?*anyopaque, buffer: []u8)`. The result type is `std.process.ExecutablePathError!usize`.
  pub fn failingProcessExecutablePath(userdata: ?*anyopaque, buffer: []u8) std.process.ExecutablePathError!usize { unreachable; }

  /// Call `std.Io.unreachableLockStderr(userdata: ?*anyopaque, terminal_mode: ?Terminal.Mode)`. The result type is `Cancelable!LockedStderr`.
  pub fn unreachableLockStderr(userdata: ?*anyopaque, terminal_mode: ?Terminal.Mode) Cancelable!LockedStderr { unreachable; }

  /// Call `std.Io.noTryLockStderr(userdata: ?*anyopaque, terminal_mode: ?Terminal.Mode)`. The result type is `Cancelable!?LockedStderr`.
  pub fn noTryLockStderr(userdata: ?*anyopaque, terminal_mode: ?Terminal.Mode) Cancelable!?LockedStderr { unreachable; }

  /// Call `std.Io.unreachableUnlockStderr(userdata: ?*anyopaque)`. The result type is `void`.
  pub fn unreachableUnlockStderr(userdata: ?*anyopaque) void { unreachable; }

  /// Call `std.Io.failingProcessCurrentPath(userdata: ?*anyopaque, buffer: []u8)`. The result type is `std.process.CurrentPathError!usize`.
  pub fn failingProcessCurrentPath(userdata: ?*anyopaque, buffer: []u8) std.process.CurrentPathError!usize { unreachable; }

  /// Call `std.Io.failingProcessSetCurrentDir(userdata: ?*anyopaque, dir: Dir)`. The result type is `std.process.SetCurrentDirError!void`.
  pub fn failingProcessSetCurrentDir(userdata: ?*anyopaque, dir: Dir) std.process.SetCurrentDirError!void { unreachable; }

  /// Call `std.Io.failingProcessSetCurrentPath(userdata: ?*anyopaque, path: []const u8)`. The result type is `std.process.SetCurrentPathError!void`.
  pub fn failingProcessSetCurrentPath(userdata: ?*anyopaque, path: []const u8) std.process.SetCurrentPathError!void { unreachable; }

  /// Call `std.Io.failingProcessReplace(userdata: ?*anyopaque, options: std.process.ReplaceOptions)`. The result type is `std.process.ReplaceError`.
  pub fn failingProcessReplace(userdata: ?*anyopaque, options: std.process.ReplaceOptions) std.process.ReplaceError { unreachable; }

  /// Call `std.Io.failingProcessSpawn(userdata: ?*anyopaque, options: std.process.SpawnOptions)`. The result type is `std.process.SpawnError!std.process.Child`.
  pub fn failingProcessSpawn(userdata: ?*anyopaque, options: std.process.SpawnOptions) std.process.SpawnError!std.process.Child { unreachable; }

  /// Call `std.Io.unreachableChildWait(userdata: ?*anyopaque, child: *std.process.Child)`. The result type is `std.process.Child.WaitError!std.process.Child.Term`.
  pub fn unreachableChildWait(userdata: ?*anyopaque, child: *std.process.Child) std.process.Child.WaitError!std.process.Child.Term { unreachable; }

  /// Call `std.Io.unreachableChildKill(userdata: ?*anyopaque, child: *std.process.Child)`. The result type is `void`.
  pub fn unreachableChildKill(userdata: ?*anyopaque, child: *std.process.Child) void { unreachable; }

  /// Call `std.Io.failingProgressParentFile(userdata: ?*anyopaque)`. The result type is `std.Progress.ParentFileError!File`.
  pub fn failingProgressParentFile(userdata: ?*anyopaque) std.Progress.ParentFileError!File { unreachable; }

  /// Call `std.Io.failingInheritParentDir(userdata: ?*anyopaque, handle: Dir.Handle)`. The result type is `InheritParentHandleError!Dir`.
  pub fn failingInheritParentDir(userdata: ?*anyopaque, handle: Dir.Handle) InheritParentHandleError!Dir { unreachable; }

  /// Call `std.Io.failingInheritParentFile(userdata: ?*anyopaque, handle: File.Handle, flags: File.Flags)`. The result type is `InheritParentHandleError!File`.
  pub fn failingInheritParentFile(userdata: ?*anyopaque, handle: File.Handle, flags: File.Flags) InheritParentHandleError!File { unreachable; }

  /// Call `std.Io.noRandom(userdata: ?*anyopaque, buffer: []u8)`. The result type is `void`.
  pub fn noRandom(userdata: ?*anyopaque, buffer: []u8) void { unreachable; }

  /// Call `std.Io.failingRandomSecure(userdata: ?*anyopaque, buffer: []u8)`. The result type is `RandomSecureError!void`.
  pub fn failingRandomSecure(userdata: ?*anyopaque, buffer: []u8) RandomSecureError!void { unreachable; }

  /// Call `std.Io.noNow(userdata: ?*anyopaque, clock: Clock)`. The result type is `Timestamp`.
  pub fn noNow(userdata: ?*anyopaque, clock: Clock) Timestamp { unreachable; }

  /// Call `std.Io.failingClockResolution(userdata: ?*anyopaque, clock: Clock)`. The result type is `Clock.ResolutionError!Duration`.
  pub fn failingClockResolution(userdata: ?*anyopaque, clock: Clock) Clock.ResolutionError!Duration { unreachable; }

  /// Call `std.Io.noSleep(userdata: ?*anyopaque, clock: Timeout)`. The result type is `Cancelable!void`.
  pub fn noSleep(userdata: ?*anyopaque, clock: Timeout) Cancelable!void { unreachable; }

  /// Call `std.Io.failingNetListenIp(userdata: ?*anyopaque, address: *const net.IpAddress, options: net.IpAddress.ListenOptions)`. The result type is `net.IpAddress.ListenError!net.Socket`.
  pub fn failingNetListenIp(userdata: ?*anyopaque, address: *const net.IpAddress, options: net.IpAddress.ListenOptions) net.IpAddress.ListenError!net.Socket { unreachable; }

  /// Call `std.Io.failingNetAccept(userdata: ?*anyopaque, listen_fd: net.Socket.Handle, options: net.Server.AcceptOptions)`. The result type is `net.Server.AcceptError!net.Socket`.
  pub fn failingNetAccept(userdata: ?*anyopaque, listen_fd: net.Socket.Handle, options: net.Server.AcceptOptions) net.Server.AcceptError!net.Socket { unreachable; }

  /// Call `std.Io.failingNetBindIp(userdata: ?*anyopaque, address: *const net.IpAddress, options: net.IpAddress.BindOptions)`. The result type is `net.IpAddress.BindError!net.Socket`.
  pub fn failingNetBindIp(userdata: ?*anyopaque, address: *const net.IpAddress, options: net.IpAddress.BindOptions) net.IpAddress.BindError!net.Socket { unreachable; }

  /// Call `std.Io.failingNetConnectIp(userdata: ?*anyopaque, address: *const net.IpAddress, options: net.IpAddress.ConnectOptions)`. The result type is `net.IpAddress.ConnectError!net.Socket`.
  pub fn failingNetConnectIp(userdata: ?*anyopaque, address: *const net.IpAddress, options: net.IpAddress.ConnectOptions) net.IpAddress.ConnectError!net.Socket { unreachable; }

  /// Call `std.Io.failingNetListenUnix(userdata: ?*anyopaque, address: *const net.UnixAddress, options: net.UnixAddress.ListenOptions)`. The result type is `net.UnixAddress.ListenError!net.Socket.Handle`.
  pub fn failingNetListenUnix(userdata: ?*anyopaque, address: *const net.UnixAddress, options: net.UnixAddress.ListenOptions) net.UnixAddress.ListenError!net.Socket.Handle { unreachable; }

  /// Call `std.Io.failingNetConnectUnix(userdata: ?*anyopaque, address: *const net.UnixAddress)`. The result type is `net.UnixAddress.ConnectError!net.Socket.Handle`.
  pub fn failingNetConnectUnix(userdata: ?*anyopaque, address: *const net.UnixAddress) net.UnixAddress.ConnectError!net.Socket.Handle { unreachable; }

  /// Call `std.Io.failingNetSocketCreatePair(userdata: ?*anyopaque, options: net.Socket.CreatePairOptions)`. The result type is `net.Socket.CreatePairError![2]net.Socket`.
  pub fn failingNetSocketCreatePair(userdata: ?*anyopaque, options: net.Socket.CreatePairOptions) net.Socket.CreatePairError![2]net.Socket { unreachable; }

  /// Call `std.Io.failingNetWriteFile(userdata: ?*anyopaque, handle: net.Socket.Handle, header: []const u8, file_reader: *Io.File.Reader, limit: Io.Limit)`. The result type is `net.Stream.Writer.WriteFileError!usize`.
  pub fn failingNetWriteFile(userdata: ?*anyopaque, handle: net.Socket.Handle, header: []const u8, file_reader: *Io.File.Reader, limit: Io.Limit) net.Stream.Writer.WriteFileError!usize { unreachable; }

  /// Call `std.Io.unreachableNetClose(userdata: ?*anyopaque, sockets: []const net.Socket)`. The result type is `void`.
  pub fn unreachableNetClose(userdata: ?*anyopaque, sockets: []const net.Socket) void { unreachable; }

  /// Call `std.Io.failingNetShutdown(userdata: ?*anyopaque, handle: net.Socket.Handle, how: net.ShutdownHow)`. The result type is `net.ShutdownError!void`.
  pub fn failingNetShutdown(userdata: ?*anyopaque, handle: net.Socket.Handle, how: net.ShutdownHow) net.ShutdownError!void { unreachable; }

  /// Call `std.Io.failingNetInterfaceNameResolve(userdata: ?*anyopaque, name: *const net.Interface.Name)`. The result type is `net.Interface.Name.ResolveError!net.Interface`.
  pub fn failingNetInterfaceNameResolve(userdata: ?*anyopaque, name: *const net.Interface.Name) net.Interface.Name.ResolveError!net.Interface { unreachable; }

  /// Call `std.Io.unreachableNetInterfaceName(userdata: ?*anyopaque, interface: net.Interface)`. The result type is `net.Interface.NameError!net.Interface.Name`.
  pub fn unreachableNetInterfaceName(userdata: ?*anyopaque, interface: net.Interface) net.Interface.NameError!net.Interface.Name { unreachable; }

  /// Call `std.Io.failingNetLookup(userdata: ?*anyopaque, host_name: net.HostName, resolved: *Queue(net.HostName.LookupResult), options: net.HostName.LookupOptions)`. The result type is `net.HostName.LookupError!void`.
  pub fn failingNetLookup(userdata: ?*anyopaque, host_name: net.HostName, resolved: *Queue(net.HostName.LookupResult), options: net.HostName.LookupOptions) net.HostName.LookupError!void { unreachable; }
};

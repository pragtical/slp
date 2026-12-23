const std = @import("std");

/// Access `std.Io.Dir` after `const std = @import("std");`.
pub const Dir = struct {

  /// Use `std.Io.Dir.Handle` from `std.Io.Dir`. Defined as `std.posix.fd_t`.
  pub const Handle = std.posix.fd_t;

  /// Use `std.Io.Dir.path` from `std.Io.Dir`. Defined as `std.fs.path`.
  pub const path = std.fs.path;

  /// The maximum length of a file path that the operating system will accept.
  ///
  /// Paths, including those returned from file system operations, may be longer
  /// than this length, but such paths cannot be successfully passed back in
  /// other file system operations. However, all path components returned by file
  /// system operations are assumed to fit into a `u8` array of this length.
  ///
  /// The byte count includes room for a null sentinel byte.
  ///
  /// * On Windows, `[]u8` file paths are encoded as
  ///   [WTF-8](https://wtf-8.codeberg.page/).
  /// * On WASI, `[]u8` file paths are encoded as valid UTF-8.
  /// * On other platforms, `[]u8` file paths are opaque sequences of bytes with
  ///   no particular encoding.
  pub const max_path_bytes = undefined;

  /// This represents the maximum size of a `[]u8` file name component that
  /// the platform's common file systems support. File name components returned by file system
  /// operations are likely to fit into a `u8` array of this length, but
  /// (depending on the platform) this assumption may not hold for every configuration.
  /// The byte count does not include a null sentinel byte.
  /// On Windows, `[]u8` file name components are encoded as [WTF-8](https://wtf-8.codeberg.page/).
  /// On WASI, file name components are encoded as valid UTF-8.
  /// On other platforms, `[]u8` components are an opaque sequence of bytes with no particular encoding.
  pub const max_name_bytes = undefined;

  /// The `std.Io.Dir.Entry` struct in `std.Io.Dir`.
  pub const Entry = struct {

    /// Field of `std.Io.Dir.Entry` with type `[]const u8`.
    name: []const u8,

    /// Field of `std.Io.Dir.Entry` with type `File.Kind`.
    kind: File.Kind,

    /// Field of `std.Io.Dir.Entry` with type `File.INode`.
    inode: File.INode,
  };

  /// Returns a handle to the current working directory.
  ///
  /// It is not opened with iteration capability. Iterating over the result is
  /// illegal behavior.
  ///
  /// Closing the returned `Dir` is checked illegal behavior.
  ///
  /// On POSIX targets, this function is comptime-callable.
  ///
  /// This function is overridable via `std.Options.cwd`.
  pub fn cwd() Dir { unreachable; }

  /// The `std.Io.Dir.Reader` struct in `std.Io.Dir`.
  pub const Reader = struct {

    /// Field of `std.Io.Dir.Reader` with type `Dir`.
    dir: Dir,

    /// Field of `std.Io.Dir.Reader` with type `State`.
    state: State,

    /// Stores I/O implementation specific data.
    buffer: []align(@alignOf(usize)) u8,

    /// Index of next entry in `buffer`.
    index: usize,

    /// Fill position of `buffer`.
    end: usize,

    /// A length for `buffer` that allows all implementations to function.
    pub const min_buffer_len = undefined;

    /// The `std.Io.Dir.Reader.State` enum in `std.Io.Dir.Reader`.
    pub const State = enum {

      /// Indicates the next call to `read` should rewind and start over the
      /// directory listing.
      reset,

      /// Use `.reading` when a `std.Io.Dir.Reader.State` value is expected.
      reading,

      /// Use `.finished` when a `std.Io.Dir.Reader.State` value is expected.
      finished,
    };

    /// Use `std.Io.Dir.Reader.Error` from `std.Io.Dir.Reader`. See `Dir.zig` for the target-specific definition.
    pub const Error = undefined;

    /// Asserts that `buffer` has length at least `min_buffer_len`.
    pub fn init(dir: Dir, buffer: []align(@alignOf(usize)) u8) Reader { unreachable; }

    /// All `Entry.name` are invalidated with the next call to `read` or
    /// `next`.
    pub fn read(r: *Reader, io: Io, buffer: []Entry) Error!usize { unreachable; }

    /// `Entry.name` is invalidated with the next call to `read` or `next`.
    pub fn next(r: *Reader, io: Io) Error!?Entry { unreachable; }

    /// Call `std.Io.Dir.Reader.reset(r: *Reader)`. The result type is `void`.
    pub fn reset(r: *Reader) void { unreachable; }
  };

  /// This API is designed for convenience rather than performance:
  /// * It chooses a buffer size rather than allowing the user to provide one.
  /// * It is movable by only requesting one `Entry` at a time from the `Io`
  ///   implementation rather than doing batch operations.
  ///
  /// Still, it will do a decent job of minimizing syscall overhead. For a
  /// lower level abstraction, see `Reader`. For a higher level abstraction,
  /// see `Walker`.
  pub const Iterator = struct {

    /// Field of `std.Io.Dir.Iterator` with type `Reader`.
    reader: Reader,

    /// Field of `std.Io.Dir.Iterator` with type `[reader_buffer_len]u8 align(@alignOf(usize))`.
    reader_buffer: [reader_buffer_len]u8 align(@alignOf(usize)),

    /// Use `std.Io.Dir.Iterator.reader_buffer_len` from `std.Io.Dir.Iterator`. Defined as `2048`.
    pub const reader_buffer_len = 2048;

    /// Use `std.Io.Dir.Iterator.Error` from `std.Io.Dir.Iterator`. Defined as `Reader.Error`.
    pub const Error = Reader.Error;

    /// Call `std.Io.Dir.Iterator.init(dir: Dir, reader_state: Reader.State)`. The result type is `Iterator`.
    pub fn init(dir: Dir, reader_state: Reader.State) Iterator { unreachable; }

    /// Call `std.Io.Dir.Iterator.next(it: *Iterator, io: Io)`. The result type is `Error!?Entry`.
    pub fn next(it: *Iterator, io: Io) Error!?Entry { unreachable; }
  };

  /// Call `std.Io.Dir.iterate(dir: Dir)`. The result type is `Iterator`.
  pub fn iterate(dir: Dir) Iterator { unreachable; }

  /// Like `iterate`, but will not reset the directory cursor before the first
  /// iteration. This should only be used in cases where it is known that the
  /// `Dir` has not had its cursor modified yet (e.g. it was just opened).
  pub fn iterateAssumeFirstIteration(dir: Dir) Iterator { unreachable; }

  /// The `std.Io.Dir.SelectiveWalker` struct in `std.Io.Dir`.
  pub const SelectiveWalker = struct {

    /// Field of `std.Io.Dir.SelectiveWalker` with type `std.ArrayList(StackItem)`.
    stack: std.ArrayList(StackItem),

    /// Field of `std.Io.Dir.SelectiveWalker` with type `std.ArrayList(u8)`.
    name_buffer: std.ArrayList(u8),

    /// Field of `std.Io.Dir.SelectiveWalker` with type `Allocator`.
    allocator: Allocator,

    /// Use `std.Io.Dir.SelectiveWalker.Error` from `std.Io.Dir.SelectiveWalker`. Defined as `Iterator.Error || Allocator.Error`.
    pub const Error = Iterator.Error || Allocator.Error;

    /// After each call to this function, and on deinit(), the memory returned
    /// from this function becomes invalid. A copy must be made in order to keep
    /// a reference to the path.
    pub fn next(self: *SelectiveWalker, io: Io) Error!?Walker.Entry { unreachable; }

    /// Traverses into the directory, continuing walking one level down.
    pub fn enter(self: *SelectiveWalker, io: Io, entry: Walker.Entry) !void { unreachable; }

    /// Call `std.Io.Dir.SelectiveWalker.deinit(self: *SelectiveWalker)`. The result type is `void`.
    pub fn deinit(self: *SelectiveWalker) void { unreachable; }

    /// Leaves the current directory, continuing walking one level up.
    /// If the current entry is a directory entry, then the "current directory"
    /// will pertain to that entry if `enter` is called before `leave`.
    pub fn leave(self: *SelectiveWalker, io: Io) void { unreachable; }
  };

  /// Recursively iterates over a directory, but requires the user to
  /// opt-in to recursing into each directory entry.
  ///
  /// `dir` must have been opened with `OpenOptions.iterate` set to `true`.
  ///
  /// `Walker.deinit` releases allocated memory and directory handles.
  ///
  /// The order of returned file system entries is undefined.
  ///
  /// `dir` will not be closed after walking it.
  ///
  /// See also `walk`.
  pub fn walkSelectively(dir: Dir, allocator: Allocator) !SelectiveWalker { unreachable; }

  /// The `std.Io.Dir.Walker` struct in `std.Io.Dir`.
  pub const Walker = struct {

    /// Field of `std.Io.Dir.Walker` with type `SelectiveWalker`.
    inner: SelectiveWalker,

    /// The `std.Io.Dir.Walker.Entry` struct in `std.Io.Dir.Walker`.
    pub const Entry = struct {

      /// The containing directory. This can be used to operate directly on `basename`
      /// rather than `path`, avoiding `error.NameTooLong` for deeply nested paths.
      /// The directory remains open until `next` or `deinit` is called.
      dir: Dir,

      /// Field of `std.Io.Dir.Walker.Entry` with type `[:0]const u8`.
      basename: [:0]const u8,

      /// Field of `std.Io.Dir.Walker.Entry` with type `[:0]const u8`.
      path: [:0]const u8,

      /// Field of `std.Io.Dir.Walker.Entry` with type `File.Kind`.
      kind: File.Kind,

      /// Returns the depth of the entry relative to the initial directory.
      /// Returns 1 for a direct child of the initial directory, 2 for an entry
      /// within a direct child of the initial directory, etc.
      pub fn depth(self: Walker.Entry) usize { unreachable; }
    };

    /// After each call to this function, and on deinit(), the memory returned
    /// from this function becomes invalid. A copy must be made in order to keep
    /// a reference to the path.
    pub fn next(self: *Walker, io: Io) !?Walker.Entry { unreachable; }

    /// Call `std.Io.Dir.Walker.deinit(self: *Walker)`. The result type is `void`.
    pub fn deinit(self: *Walker) void { unreachable; }

    /// Leaves the current directory, continuing walking one level up.
    /// If the current entry is a directory entry, then the "current directory"
    /// is the directory pertaining to the current entry.
    pub fn leave(self: *Walker, io: Io) void { unreachable; }
  };

  /// Recursively iterates over a directory.
  ///
  /// `dir` must have been opened with `OpenOptions.iterate` set to `true`.
  ///
  /// `Walker.deinit` releases allocated memory and directory handles.
  ///
  /// The order of returned file system entries is undefined.
  ///
  /// `dir` will not be closed after walking it.
  ///
  /// See also:
  /// * `walkSelectively`
  pub fn walk(dir: Dir, allocator: Allocator) Allocator.Error!Walker { unreachable; }

  /// Use `std.Io.Dir.PathNameError` from `std.Io.Dir`. See `Dir.zig` for the target-specific definition.
  pub const PathNameError = undefined;

  /// Use `std.Io.Dir.AccessError` from `std.Io.Dir`. See `Dir.zig` for the target-specific definition.
  pub const AccessError = undefined;

  /// The `std.Io.Dir.AccessOptions` struct in `std.Io.Dir`.
  pub const AccessOptions = struct {

    /// Field of `std.Io.Dir.AccessOptions` with type `bool`. Defaults to `true`.
    follow_symlinks: bool,

    /// Field of `std.Io.Dir.AccessOptions` with type `bool`. Defaults to `false`.
    read: bool,

    /// Field of `std.Io.Dir.AccessOptions` with type `bool`. Defaults to `false`.
    write: bool,

    /// Field of `std.Io.Dir.AccessOptions` with type `bool`. Defaults to `false`.
    execute: bool,
  };

  /// Test accessing `sub_path`.
  ///
  /// On Windows, `sub_path` should be encoded as [WTF-8](https://wtf-8.codeberg.page/).
  /// On WASI, `sub_path` should be encoded as valid UTF-8.
  /// On other platforms, `sub_path` is an opaque sequence of bytes with no particular encoding.
  ///
  /// Be careful of Time-Of-Check-Time-Of-Use race conditions when using this
  /// function. For example, instead of testing if a file exists and then opening
  /// it, just open it and handle the error for file not found.
  pub fn access(dir: Dir, io: Io, sub_path: []const u8, options: AccessOptions) AccessError!void { unreachable; }

  /// Call `std.Io.Dir.accessAbsolute(io: Io, absolute_path: []const u8, options: AccessOptions)`. The result type is `AccessError!void`.
  pub fn accessAbsolute(io: Io, absolute_path: []const u8, options: AccessOptions) AccessError!void { unreachable; }

  /// Use `std.Io.Dir.OpenError` from `std.Io.Dir`. See `Dir.zig` for the target-specific definition.
  pub const OpenError = undefined;

  /// The `std.Io.Dir.OpenOptions` struct in `std.Io.Dir`.
  pub const OpenOptions = struct {

    /// `true` means the opened directory can be used as the `Dir` parameter
    /// for functions which operate based on an open directory handle. When `false`,
    /// such operations are Illegal Behavior.
    access_sub_paths: bool,

    /// `true` means the opened directory can be scanned for the files and sub-directories
    /// of the result. It means the `iterate` function can be called.
    iterate: bool,

    /// `false` means it won't dereference the symlinks.
    follow_symlinks: bool,
  };

  /// Opens a directory at the given path. The directory is a system resource that remains
  /// open until `close` is called on the result.
  ///
  /// The directory cannot be iterated unless the `iterate` option is set to `true`.
  ///
  /// On Windows, `sub_path` should be encoded as [WTF-8](https://wtf-8.codeberg.page/).
  /// On WASI, `sub_path` should be encoded as valid UTF-8.
  /// On other platforms, `sub_path` is an opaque sequence of bytes with no particular encoding.
  pub fn openDir(dir: Dir, io: Io, sub_path: []const u8, options: OpenOptions) OpenError!Dir { unreachable; }

  /// Call `std.Io.Dir.openDirAbsolute(io: Io, absolute_path: []const u8, options: OpenOptions)`. The result type is `OpenError!Dir`.
  pub fn openDirAbsolute(io: Io, absolute_path: []const u8, options: OpenOptions) OpenError!Dir { unreachable; }

  /// Call `std.Io.Dir.close(dir: Dir, io: Io)`. The result type is `void`.
  pub fn close(dir: Dir, io: Io) void { unreachable; }

  /// Call `std.Io.Dir.closeMany(io: Io, dirs: []const Dir)`. The result type is `void`.
  pub fn closeMany(io: Io, dirs: []const Dir) void { unreachable; }

  /// The `std.Io.Dir.OpenFileOptions` struct in `std.Io.Dir`.
  pub const OpenFileOptions = struct {

    /// Field of `std.Io.Dir.OpenFileOptions` with type `Mode`. Defaults to `.read_only`.
    mode: Mode,

    /// Determines the behavior when opening a path that refers to a directory.
    ///
    /// If set to true, directories may be opened, but `error.IsDir` is still
    /// possible in certain scenarios, e.g. attempting to open a directory with
    /// write permissions.
    ///
    /// If set to false, `error.IsDir` will always be returned when opening a directory.
    ///
    /// When set to false:
    /// * On Windows, the behavior is implemented without any extra syscalls.
    /// * On other operating systems, the behavior is implemented with an additional
    ///   `fstat` syscall.
    allow_directory: bool,

    /// Indicates intent for only some operations to be performed on this
    /// opened file:
    /// * `close`
    /// * `stat`
    /// On Linux and FreeBSD, this corresponds to `std.posix.O.PATH`.
    path_only: bool,

    /// Open the file with an advisory lock to coordinate with other processes
    /// accessing it at the same time. An exclusive lock will prevent other
    /// processes from acquiring a lock. A shared lock will prevent other
    /// processes from acquiring a exclusive lock, but does not prevent
    /// other process from getting their own shared locks.
    ///
    /// The lock is advisory, except on Linux in very specific circumstances[1].
    /// This means that a process that does not respect the locking API can still get access
    /// to the file, despite the lock.
    ///
    /// On these operating systems, the lock is acquired atomically with
    /// opening the file:
    /// * Darwin
    /// * DragonFlyBSD
    /// * FreeBSD
    /// * Haiku
    /// * NetBSD
    /// * OpenBSD
    /// On these operating systems, the lock is acquired via a separate syscall
    /// after opening the file:
    /// * Linux
    /// * Windows
    ///
    /// [1]: https://www.kernel.org/doc/Documentation/filesystems/mandatory-locking.txt
    lock: File.Lock,

    /// Sets whether or not to wait until the file is locked to return. If set to true,
    /// `error.WouldBlock` will be returned. Otherwise, the file will wait until the file
    /// is available to proceed.
    lock_nonblocking: bool,

    /// Set this to allow the opened file to automatically become the
    /// controlling TTY for the current process.
    allow_ctty: bool,

    /// Field of `std.Io.Dir.OpenFileOptions` with type `bool`. Defaults to `true`.
    follow_symlinks: bool,

    /// If supported by the operating system, attempted path resolution that
    /// would escape the directory instead returns `error.AccessDenied`. If
    /// unsupported, this option is ignored.
    resolve_beneath: bool,

    /// Use `std.Io.Dir.OpenFileOptions.Mode` from `std.Io.Dir.OpenFileOptions`. Defined as `enum { read_only, write_only, read_write }`.
    pub const Mode = enum { read_only, write_only, read_write };

    /// Call `std.Io.Dir.OpenFileOptions.isRead(self: OpenFileOptions)`. The result type is `bool`.
    pub fn isRead(self: OpenFileOptions) bool { unreachable; }

    /// Call `std.Io.Dir.OpenFileOptions.isWrite(self: OpenFileOptions)`. The result type is `bool`.
    pub fn isWrite(self: OpenFileOptions) bool { unreachable; }
  };

  /// Opens a file for reading or writing, without attempting to create a new file.
  ///
  /// To create a new file, see `createFile`.
  ///
  /// Allocates a resource to be released with `File.close`.
  ///
  /// On Windows, `sub_path` should be encoded as [WTF-8](https://wtf-8.codeberg.page/).
  /// On WASI, `sub_path` should be encoded as valid UTF-8.
  /// On other platforms, `sub_path` is an opaque sequence of bytes with no particular encoding.
  pub fn openFile(dir: Dir, io: Io, sub_path: []const u8, options: OpenFileOptions) File.OpenError!File { unreachable; }

  /// Call `std.Io.Dir.openFileAbsolute(io: Io, absolute_path: []const u8, options: OpenFileOptions)`. The result type is `File.OpenError!File`.
  pub fn openFileAbsolute(io: Io, absolute_path: []const u8, options: OpenFileOptions) File.OpenError!File { unreachable; }

  /// The `std.Io.Dir.CreateFileOptions` struct in `std.Io.Dir`.
  pub const CreateFileOptions = struct {

    /// Whether the file will be created with read access.
    read: bool,

    /// If the file already exists, and is a regular file, and the access
    /// mode allows writing, it will be truncated to length 0.
    truncate: bool,

    /// Ensures that this open call creates the file, otherwise causes
    /// `error.PathAlreadyExists` to be returned.
    exclusive: bool,

    /// Open the file with an advisory lock to coordinate with other processes
    /// accessing it at the same time. An exclusive lock will prevent other
    /// processes from acquiring a lock. A shared lock will prevent other
    /// processes from acquiring a exclusive lock, but does not prevent
    /// other process from getting their own shared locks.
    ///
    /// The lock is advisory, except on Linux in very specific circumstances[1].
    /// This means that a process that does not respect the locking API can still get access
    /// to the file, despite the lock.
    ///
    /// On these operating systems, the lock is acquired atomically with
    /// opening the file:
    /// * Darwin
    /// * DragonFlyBSD
    /// * FreeBSD
    /// * Haiku
    /// * NetBSD
    /// * OpenBSD
    /// On these operating systems, the lock is acquired via a separate syscall
    /// after opening the file:
    /// * Linux
    /// * Windows
    ///
    /// [1]: https://www.kernel.org/doc/Documentation/filesystems/mandatory-locking.txt
    lock: File.Lock,

    /// Sets whether or not to wait until the file is locked to return. If set to true,
    /// `error.WouldBlock` will be returned. Otherwise, the file will wait until the file
    /// is available to proceed.
    lock_nonblocking: bool,

    /// Field of `std.Io.Dir.CreateFileOptions` with type `Permissions`. Defaults to `.default_file`.
    permissions: Permissions,

    /// If supported by the operating system, attempted path resolution that
    /// would escape the directory instead returns `error.AccessDenied`. If
    /// unsupported, this option is ignored.
    resolve_beneath: bool,
  };

  /// Creates, opens, or overwrites a file with write access.
  ///
  /// Allocates a resource to be dellocated with `File.close`.
  ///
  /// On Windows, `sub_path` should be encoded as [WTF-8](https://wtf-8.codeberg.page/).
  /// On WASI, `sub_path` should be encoded as valid UTF-8.
  /// On other platforms, `sub_path` is an opaque sequence of bytes with no particular encoding.
  pub fn createFile(dir: Dir, io: Io, sub_path: []const u8, flags: CreateFileOptions) File.OpenError!File { unreachable; }

  /// Call `std.Io.Dir.createFileAbsolute(io: Io, absolute_path: []const u8, flags: CreateFileOptions)`. The result type is `File.OpenError!File`.
  pub fn createFileAbsolute(io: Io, absolute_path: []const u8, flags: CreateFileOptions) File.OpenError!File { unreachable; }

  /// The `std.Io.Dir.WriteFileOptions` struct in `std.Io.Dir`.
  pub const WriteFileOptions = struct {

    /// On Windows, `sub_path` should be encoded as [WTF-8](https://wtf-8.codeberg.page/).
    /// On WASI, `sub_path` should be encoded as valid UTF-8.
    /// On other platforms, `sub_path` is an opaque sequence of bytes with no particular encoding.
    sub_path: []const u8,

    /// Field of `std.Io.Dir.WriteFileOptions` with type `[]const u8`.
    data: []const u8,

    /// Field of `std.Io.Dir.WriteFileOptions` with type `CreateFileOptions`. Defaults to `.{}`.
    flags: CreateFileOptions,
  };

  /// Use `std.Io.Dir.WriteFileError` from `std.Io.Dir`. Defined as `File.Writer.Error || File.OpenError`.
  pub const WriteFileError = File.Writer.Error || File.OpenError;

  /// Writes content to the file system, using the file creation flags provided.
  pub fn writeFile(dir: Dir, io: Io, options: WriteFileOptions) WriteFileError!void { unreachable; }

  /// The `std.Io.Dir.PrevStatus` enum in `std.Io.Dir`.
  pub const PrevStatus = enum {

    /// Use `.stale` when a `std.Io.Dir.PrevStatus` value is expected.
    stale,

    /// Use `.fresh` when a `std.Io.Dir.PrevStatus` value is expected.
    fresh,
  };

  /// Use `std.Io.Dir.UpdateFileError` from `std.Io.Dir`. Defined as `File.OpenError`.
  pub const UpdateFileError = File.OpenError;

  /// Check the file size, mtime, and permissions of `source_path` and `dest_path`. If
  /// they are equal, does nothing. Otherwise, atomically copies `source_path` to
  /// `dest_path`, creating the parent directory hierarchy as needed. The
  /// destination file gains the mtime, atime, and permissions of the source file so
  /// that the next call to `updateFile` will not need a copy.
  ///
  /// Returns the previous status of the file before updating.
  ///
  /// * On Windows, both paths should be encoded as [WTF-8](https://wtf-8.codeberg.page/).
  /// * On WASI, both paths should be encoded as valid UTF-8.
  /// * On other platforms, both paths are an opaque sequence of bytes with no particular encoding.
  pub fn updateFile(source_dir: Dir, io: Io, source_path: []const u8, dest_dir: Dir, dest_path: []const u8, options: CopyFileOptions) !PrevStatus { unreachable; }

  /// Use `std.Io.Dir.ReadFileError` from `std.Io.Dir`. Defined as `File.OpenError || File.Reader.Error`.
  pub const ReadFileError = File.OpenError || File.Reader.Error;

  /// Read all of file contents using a preallocated buffer.
  ///
  /// The returned slice has the same pointer as `buffer`. If the length matches `buffer.len`
  /// the situation is ambiguous. It could either mean that the entire file was read, and
  /// it exactly fits the buffer, or it could mean the buffer was not big enough for the
  /// entire file.
  ///
  /// * On Windows, `file_path` should be encoded as [WTF-8](https://simonsapin.github.io/wtf-8/).
  /// * On WASI, `file_path` should be encoded as valid UTF-8.
  /// * On other platforms, `file_path` is an opaque sequence of bytes with no particular encoding.
  pub fn readFile(dir: Dir, io: Io, file_path: []const u8, buffer: []u8) ReadFileError![]u8 { unreachable; }

  /// Use `std.Io.Dir.CreateDirError` from `std.Io.Dir`. See `Dir.zig` for the target-specific definition.
  pub const CreateDirError = undefined;

  /// Creates a single directory with a relative or absolute path.
  ///
  /// * On Windows, `sub_path` should be encoded as [WTF-8](https://simonsapin.github.io/wtf-8/).
  /// * On WASI, `sub_path` should be encoded as valid UTF-8.
  /// * On other platforms, `sub_path` is an opaque sequence of bytes with no particular encoding.
  ///
  /// Related:
  /// * `createDirPath`
  /// * `createDirAbsolute`
  pub fn createDir(dir: Dir, io: Io, sub_path: []const u8, permissions: Permissions) CreateDirError!void { unreachable; }

  /// Create a new directory, based on an absolute path.
  ///
  /// Asserts that the path is absolute. See `createDir` for a function that
  /// operates on both absolute and relative paths.
  ///
  /// On Windows, `absolute_path` should be encoded as [WTF-8](https://wtf-8.codeberg.page/).
  /// On WASI, `absolute_path` should be encoded as valid UTF-8.
  /// On other platforms, `absolute_path` is an opaque sequence of bytes with no particular encoding.
  pub fn createDirAbsolute(io: Io, absolute_path: []const u8, permissions: Permissions) CreateDirError!void { unreachable; }

  /// Use `std.Io.Dir.CreateDirPathError` from `std.Io.Dir`. Defined as `CreateDirError || StatFileError`.
  pub const CreateDirPathError = CreateDirError || StatFileError;

  /// Creates parent directories with default permissions as necessary to ensure
  /// `sub_path` exists as a directory.
  ///
  /// Returns success if the path already exists and is a directory.
  ///
  /// This function may not be atomic. If it returns an error, the file system
  /// may have been modified.
  ///
  /// Fails on an empty path with `error.BadPathName` as that is not a path that
  /// can be created.
  ///
  /// On Windows, `sub_path` should be encoded as [WTF-8](https://simonsapin.github.io/wtf-8/).
  /// On WASI, `sub_path` should be encoded as valid UTF-8.
  /// On other platforms, `sub_path` is an opaque sequence of bytes with no particular encoding.
  ///
  /// Paths containing `..` components are handled differently depending on the platform:
  /// - On Windows, `..` are resolved before the path is passed to NtCreateFile, meaning
  ///   a `sub_path` like "first/../second" will resolve to "second" and only a
  ///   `./second` directory will be created.
  /// - On other platforms, `..` are not resolved before the path is passed to `mkdirat`,
  ///   meaning a `sub_path` like "first/../second" will create both a `./first`
  ///   and a `./second` directory.
  ///
  /// See also:
  /// * `createDirPathStatus`
  pub fn createDirPath(dir: Dir, io: Io, sub_path: []const u8) CreateDirPathError!void { unreachable; }

  /// Use `std.Io.Dir.CreatePathStatus` from `std.Io.Dir`. Defined as `enum { existed, created }`.
  pub const CreatePathStatus = enum { existed, created };

  /// Same as `createDirPath` except returns whether the path already existed or was
  /// successfully created.
  pub fn createDirPathStatus(dir: Dir, io: Io, sub_path: []const u8, permissions: Permissions) CreateDirPathError!CreatePathStatus { unreachable; }

  /// Use `std.Io.Dir.CreateDirPathOpenError` from `std.Io.Dir`. Defined as `CreateDirError || OpenError || StatFileError`.
  pub const CreateDirPathOpenError = CreateDirError || OpenError || StatFileError;

  /// The `std.Io.Dir.CreateDirPathOpenOptions` struct in `std.Io.Dir`.
  pub const CreateDirPathOpenOptions = struct {

    /// Field of `std.Io.Dir.CreateDirPathOpenOptions` with type `OpenOptions`. Defaults to `.{}`.
    open_options: OpenOptions,

    /// Field of `std.Io.Dir.CreateDirPathOpenOptions` with type `Permissions`. Defaults to `.default_dir`.
    permissions: Permissions,
  };

  /// Performs the equivalent of `createDirPath` followed by `openDir`, atomically if possible.
  ///
  /// When this operation is canceled, it may leave the file system in a
  /// partially modified state.
  ///
  /// On Windows, `sub_path` should be encoded as [WTF-8](https://wtf-8.codeberg.page/).
  /// On WASI, `sub_path` should be encoded as valid UTF-8.
  /// On other platforms, `sub_path` is an opaque sequence of bytes with no particular encoding.
  pub fn createDirPathOpen(dir: Dir, io: Io, sub_path: []const u8, options: CreateDirPathOpenOptions) CreateDirPathOpenError!Dir { unreachable; }

  /// Use `std.Io.Dir.Stat` from `std.Io.Dir`. Defined as `File.Stat`.
  pub const Stat = File.Stat;

  /// Use `std.Io.Dir.StatError` from `std.Io.Dir`. Defined as `File.StatError`.
  pub const StatError = File.StatError;

  /// Call `std.Io.Dir.stat(dir: Dir, io: Io)`. The result type is `StatError!Stat`.
  pub fn stat(dir: Dir, io: Io) StatError!Stat { unreachable; }

  /// Use `std.Io.Dir.StatFileError` from `std.Io.Dir`. Defined as `File.OpenError || File.StatError`.
  pub const StatFileError = File.OpenError || File.StatError;

  /// The `std.Io.Dir.StatFileOptions` struct in `std.Io.Dir`.
  pub const StatFileOptions = struct {

    /// Field of `std.Io.Dir.StatFileOptions` with type `bool`. Defaults to `true`.
    follow_symlinks: bool,
  };

  /// Returns metadata for a file inside the directory.
  ///
  /// On Windows, this requires three syscalls. On other operating systems, it
  /// only takes one.
  ///
  /// Symlinks are followed.
  ///
  /// `sub_path` may be absolute, in which case `self` is ignored.
  ///
  /// * On Windows, `sub_path` should be encoded as [WTF-8](https://simonsapin.github.io/wtf-8/).
  /// * On WASI, `sub_path` should be encoded as valid UTF-8.
  /// * On other platforms, `sub_path` is an opaque sequence of bytes with no particular encoding.
  pub fn statFile(dir: Dir, io: Io, sub_path: []const u8, options: StatFileOptions) StatFileError!Stat { unreachable; }

  /// Use `std.Io.Dir.RealPathError` from `std.Io.Dir`. Defined as `File.RealPathError`.
  pub const RealPathError = File.RealPathError;

  /// Obtains the canonicalized absolute path name of `dir`.
  ///
  /// This function has limited platform support, and using it can lead to
  /// unnecessary failures and race conditions. It is generally advisable to
  /// avoid this function entirely.
  pub fn realPath(dir: Dir, io: Io, out_buffer: []u8) RealPathError!usize { unreachable; }

  /// Use `std.Io.Dir.RealPathFileError` from `std.Io.Dir`. Defined as `RealPathError || PathNameError`.
  pub const RealPathFileError = RealPathError || PathNameError;

  /// Obtains the canonicalized absolute path name of `sub_path` relative to this
  /// `Dir`. If `sub_path` is absolute, ignores this `Dir` handle and obtains the
  /// canonicalized absolute pathname of `sub_path` argument.
  ///
  /// This function has limited platform support, and using it can lead to
  /// unnecessary failures and race conditions. It is generally advisable to
  /// avoid this function entirely.
  ///
  /// See also:
  /// * `realPathFileAlloc`.
  /// * `realPathFileAbsolute`.
  pub fn realPathFile(dir: Dir, io: Io, sub_path: []const u8, out_buffer: []u8) RealPathFileError!usize { unreachable; }

  /// Use `std.Io.Dir.RealPathFileAllocError` from `std.Io.Dir`. Defined as `RealPathFileError || Allocator.Error`.
  pub const RealPathFileAllocError = RealPathFileError || Allocator.Error;

  /// Same as `realPathFile` except allocates result.
  ///
  /// This function has limited platform support, and using it can lead to
  /// unnecessary failures and race conditions. It is generally advisable to
  /// avoid this function entirely.
  ///
  /// See also:
  /// * `realPathFile`.
  /// * `realPathFileAbsolute`.
  pub fn realPathFileAlloc(dir: Dir, io: Io, sub_path: []const u8, allocator: Allocator) RealPathFileAllocError![:0]u8 { unreachable; }

  /// Same as `realPathFile` except `absolute_path` is asserted to be an absolute
  /// path.
  ///
  /// This function has limited platform support, and using it can lead to
  /// unnecessary failures and race conditions. It is generally advisable to
  /// avoid this function entirely.
  ///
  /// See also:
  /// * `realPathFile`.
  /// * `realPathFileAlloc`.
  pub fn realPathFileAbsolute(io: Io, absolute_path: []const u8, out_buffer: []u8) RealPathFileError!usize { unreachable; }

  /// Same as `realPathFileAbsolute` except allocates result.
  ///
  /// This function has limited platform support, and using it can lead to
  /// unnecessary failures and race conditions. It is generally advisable to
  /// avoid this function entirely.
  ///
  /// See also:
  /// * `realPathFileAbsolute`.
  /// * `realPathFile`.
  pub fn realPathFileAbsoluteAlloc(io: Io, absolute_path: []const u8, allocator: Allocator) RealPathFileAllocError![:0]u8 { unreachable; }

  /// Use `std.Io.Dir.DeleteFileError` from `std.Io.Dir`. See `Dir.zig` for the target-specific definition.
  pub const DeleteFileError = undefined;

  /// Delete a file name and possibly the file it refers to, based on an open directory handle.
  ///
  /// On Windows, `sub_path` should be encoded as [WTF-8](https://wtf-8.codeberg.page/).
  /// On WASI, `sub_path` should be encoded as valid UTF-8.
  /// On other platforms, `sub_path` is an opaque sequence of bytes with no particular encoding.
  ///
  /// Asserts that the path parameter has no null bytes.
  pub fn deleteFile(dir: Dir, io: Io, sub_path: []const u8) DeleteFileError!void { unreachable; }

  /// Call `std.Io.Dir.deleteFileAbsolute(io: Io, absolute_path: []const u8)`. The result type is `DeleteFileError!void`.
  pub fn deleteFileAbsolute(io: Io, absolute_path: []const u8) DeleteFileError!void { unreachable; }

  /// Use `std.Io.Dir.DeleteDirError` from `std.Io.Dir`. See `Dir.zig` for the target-specific definition.
  pub const DeleteDirError = undefined;

  /// Returns `error.DirNotEmpty` if the directory is not empty.
  ///
  /// To delete a directory recursively, see `deleteTree`.
  ///
  /// On Windows, `sub_path` should be encoded as [WTF-8](https://wtf-8.codeberg.page/).
  /// On WASI, `sub_path` should be encoded as valid UTF-8.
  /// On other platforms, `sub_path` is an opaque sequence of bytes with no particular encoding.
  pub fn deleteDir(dir: Dir, io: Io, sub_path: []const u8) DeleteDirError!void { unreachable; }

  /// Same as `deleteDir` except the path is absolute.
  ///
  /// On Windows, `dir_path` should be encoded as [WTF-8](https://wtf-8.codeberg.page/).
  /// On WASI, `dir_path` should be encoded as valid UTF-8.
  /// On other platforms, `dir_path` is an opaque sequence of bytes with no particular encoding.
  pub fn deleteDirAbsolute(io: Io, absolute_path: []const u8) DeleteDirError!void { unreachable; }

  /// Use `std.Io.Dir.RenameError` from `std.Io.Dir`. See `Dir.zig` for the target-specific definition.
  pub const RenameError = undefined;

  /// Change the name or location of a file or directory.
  ///
  /// If `new_sub_path` already exists, it will be replaced.
  ///
  /// Renaming a file over an existing directory or a directory over an existing
  /// file will fail with `error.IsDir` or `error.NotDir`
  ///
  /// * On Windows, both paths should be encoded as [WTF-8](https://wtf-8.codeberg.page/).
  /// * On WASI, both paths should be encoded as valid UTF-8.
  /// * On other platforms, both paths are an opaque sequence of bytes with no particular encoding.
  pub fn rename(old_dir: Dir, old_sub_path: []const u8, new_dir: Dir, new_sub_path: []const u8, io: Io) RenameError!void { unreachable; }

  /// Call `std.Io.Dir.renameAbsolute(old_path: []const u8, new_path: []const u8, io: Io)`. The result type is `RenameError!void`.
  pub fn renameAbsolute(old_path: []const u8, new_path: []const u8, io: Io) RenameError!void { unreachable; }

  /// Use `std.Io.Dir.RenamePreserveError` from `std.Io.Dir`. See `Dir.zig` for the target-specific definition.
  pub const RenamePreserveError = undefined;

  /// Change the name or location of a file or directory.
  ///
  /// If `new_sub_path` already exists, `error.PathAlreadyExists` will be returned.
  ///
  /// If the operating system supports it, the entire operation will be done atomically. If unsupported, will
  /// fall back to hard link followed by unlink, which is atomic with respect to `new_sub_path` but leaves a
  /// window where the cleanup of `old_sub_path may fail. Although the operation is fairly portable, technically
  /// this fallback, too, may be unsupported in some environments, in which case `error.OperationUnsupported` is
  /// returned.
  ///
  /// * On Windows, both paths should be encoded as [WTF-8](https://wtf-8.codeberg.page/).
  /// * On WASI, both paths should be encoded as valid UTF-8.
  /// * On other platforms, both paths are an opaque sequence of bytes with no particular encoding.
  pub fn renamePreserve(old_dir: Dir, old_sub_path: []const u8, new_dir: Dir, new_sub_path: []const u8, io: Io) RenamePreserveError!void { unreachable; }

  /// Use `std.Io.Dir.HardLinkOptions` from `std.Io.Dir`. Defined as `File.HardLinkOptions`.
  pub const HardLinkOptions = File.HardLinkOptions;

  /// Use `std.Io.Dir.HardLinkError` from `std.Io.Dir`. Defined as `File.HardLinkError`.
  pub const HardLinkError = File.HardLinkError;

  /// Call `std.Io.Dir.hardLink(old_dir: Dir, old_sub_path: []const u8, new_dir: Dir, new_sub_path: []const u8, io: Io, options: HardLinkOptions)`. The result type is `HardLinkError!void`.
  pub fn hardLink(old_dir: Dir, old_sub_path: []const u8, new_dir: Dir, new_sub_path: []const u8, io: Io, options: HardLinkOptions) HardLinkError!void { unreachable; }

  /// Use with `symLink`, `symLinkAtomic`, and `symLinkAbsolute` to
  /// specify whether the symlink will point to a file or a directory. This value
  /// is ignored on all hosts except Windows where creating symlinks to different
  /// resource types, requires different flags. By default, `symLinkAbsolute` is
  /// assumed to point to a file.
  pub const SymLinkFlags = struct {

    /// Field of `std.Io.Dir.SymLinkFlags` with type `bool`. Defaults to `false`.
    is_directory: bool,
  };

  /// Use `std.Io.Dir.SymLinkError` from `std.Io.Dir`. See `Dir.zig` for the target-specific definition.
  pub const SymLinkError = undefined;

  /// Creates a symbolic link named `sym_link_path` which contains the string `target_path`.
  ///
  /// A symbolic link (also known as a soft link) may point to an existing file or to a nonexistent
  /// one; the latter case is known as a dangling link.
  ///
  /// If `sym_link_path` exists, it will not be overwritten.
  ///
  /// On Windows, both paths should be encoded as [WTF-8](https://wtf-8.codeberg.page/).
  /// On WASI, both paths should be encoded as valid UTF-8.
  /// On other platforms, both paths are an opaque sequence of bytes with no particular encoding.
  pub fn symLink(dir: Dir, io: Io, target_path: []const u8, sym_link_path: []const u8, flags: SymLinkFlags) SymLinkError!void { unreachable; }

  /// Call `std.Io.Dir.symLinkAbsolute(io: Io, target_path: []const u8, sym_link_path: []const u8, flags: SymLinkFlags)`. The result type is `SymLinkError!void`.
  pub fn symLinkAbsolute(io: Io, target_path: []const u8, sym_link_path: []const u8, flags: SymLinkFlags) SymLinkError!void { unreachable; }

  /// Same as `symLink`, except tries to create the symbolic link until it
  /// succeeds or encounters an error other than `error.PathAlreadyExists`.
  ///
  /// * On Windows, both paths should be encoded as [WTF-8](https://wtf-8.codeberg.page/).
  /// * On WASI, both paths should be encoded as valid UTF-8.
  /// * On other platforms, both paths are an opaque sequence of bytes with no particular encoding.
  pub fn symLinkAtomic(dir: Dir, io: Io, target_path: []const u8, sym_link_path: []const u8, flags: SymLinkFlags) !void { unreachable; }

  /// Use `std.Io.Dir.ReadLinkError` from `std.Io.Dir`. See `Dir.zig` for the target-specific definition.
  pub const ReadLinkError = undefined;

  /// Obtain target of a symbolic link.
  ///
  /// Returns how many bytes of `buffer` are populated.
  ///
  /// Asserts that the path parameter has no null bytes.
  ///
  /// On Windows, `sub_path` should be encoded as [WTF-8](https://wtf-8.codeberg.page/).
  /// On WASI, `sub_path` should be encoded as valid UTF-8.
  /// On other platforms, `sub_path` is an opaque sequence of bytes with no particular encoding.
  pub fn readLink(dir: Dir, io: Io, sub_path: []const u8, buffer: []u8) ReadLinkError!usize { unreachable; }

  /// Same as `readLink`, except it asserts the path is absolute.
  ///
  /// On Windows, `path` should be encoded as [WTF-8](https://wtf-8.codeberg.page/).
  /// On WASI, `path` should be encoded as valid UTF-8.
  /// On other platforms, `path` is an opaque sequence of bytes with no particular encoding.
  pub fn readLinkAbsolute(io: Io, absolute_path: []const u8, buffer: []u8) ReadLinkError!usize { unreachable; }

  /// Use `std.Io.Dir.ReadFileAllocError` from `std.Io.Dir`. See `Dir.zig` for the target-specific definition.
  pub const ReadFileAllocError = undefined;

  /// Reads all the bytes from the named file. On success, caller owns returned
  /// buffer.
  ///
  /// If the file size is already known, a better alternative is to initialize a
  /// `File.Reader`.
  ///
  /// If the file size cannot be obtained, an error is returned. If
  /// this is a realistic possibility, a better alternative is to initialize a
  /// `File.Reader` which handles this seamlessly.
  pub fn readFileAlloc(dir: Dir, io: Io, sub_path: []const u8, gpa: Allocator, limit: Io.Limit) ReadFileAllocError![]u8 { unreachable; }

  /// Reads all the bytes from the named file. On success, caller owns returned
  /// buffer.
  ///
  /// If the file size is already known, a better alternative is to initialize a
  /// `File.Reader`.
  pub fn readFileAllocOptions(dir: Dir, io: Io, sub_path: []const u8, gpa: Allocator, limit: Io.Limit, comptime alignment: std.mem.Alignment, comptime sentinel: ?u8) ReadFileAllocError!(if (sentinel) |s| [:s]align(alignment.toByteUnits()) u8 else []align(alignment.toByteUnits()) u8) { unreachable; }

  /// Use `std.Io.Dir.DeleteTreeError` from `std.Io.Dir`. See `Dir.zig` for the target-specific definition.
  pub const DeleteTreeError = undefined;

  /// Whether `sub_path` describes a symlink, file, or directory, this function
  /// removes it. If it cannot be removed because it is a non-empty directory,
  /// this function recursively removes its entries and then tries again.
  ///
  /// This operation is not atomic on most file systems.
  ///
  /// On Windows, `sub_path` should be encoded as [WTF-8](https://wtf-8.codeberg.page/).
  /// On WASI, `sub_path` should be encoded as valid UTF-8.
  /// On other platforms, `sub_path` is an opaque sequence of bytes with no particular encoding.
  pub fn deleteTree(dir: Dir, io: Io, sub_path: []const u8) DeleteTreeError!void { unreachable; }

  /// Like `deleteTree`, but only keeps one `Iterator` active at a time to minimize the function's stack size.
  /// This is slower than `deleteTree` but uses less stack space.
  /// On Windows, `sub_path` should be encoded as [WTF-8](https://wtf-8.codeberg.page/).
  /// On WASI, `sub_path` should be encoded as valid UTF-8.
  /// On other platforms, `sub_path` is an opaque sequence of bytes with no particular encoding.
  pub fn deleteTreeMinStackSize(dir: Dir, io: Io, sub_path: []const u8) DeleteTreeError!void { unreachable; }

  /// The `std.Io.Dir.CopyFileOptions` struct in `std.Io.Dir`.
  pub const CopyFileOptions = struct {

    /// When this is `null` the permissions are copied from the source file.
    permissions: ?File.Permissions,

    /// Field of `std.Io.Dir.CopyFileOptions` with type `bool`. Defaults to `false`.
    make_path: bool,

    /// Field of `std.Io.Dir.CopyFileOptions` with type `bool`. Defaults to `true`.
    replace: bool,
  };

  /// Use `std.Io.Dir.CopyFileError` from `std.Io.Dir`. See `Dir.zig` for the target-specific definition.
  pub const CopyFileError = undefined;

  /// Atomically creates a new file at `dest_path` within `dest_dir` with the
  /// same contents as `source_path` within `source_dir`.
  ///
  /// Whether to overwrite the existing file is determined by `options`.
  ///
  /// On Linux, until https://patchwork.kernel.org/patch/9636735/ is merged and
  /// readily available, there is a possibility of power loss or application
  /// termination leaving temporary files present in the same directory as
  /// dest_path.
  ///
  /// On Windows, both paths should be encoded as
  /// [WTF-8](https://wtf-8.codeberg.page/). On WASI, both paths should be
  /// encoded as valid UTF-8. On other platforms, both paths are an opaque
  /// sequence of bytes with no particular encoding.
  pub fn copyFile(source_dir: Dir, source_path: []const u8, dest_dir: Dir, dest_path: []const u8, io: Io, options: CopyFileOptions) CopyFileError!void { unreachable; }

  /// Same as `copyFile`, except asserts that both `source_path` and `dest_path`
  /// are absolute.
  ///
  /// On Windows, both paths should be encoded as [WTF-8](https://wtf-8.codeberg.page/).
  /// On WASI, both paths should be encoded as valid UTF-8.
  /// On other platforms, both paths are an opaque sequence of bytes with no particular encoding.
  pub fn copyFileAbsolute(source_path: []const u8, dest_path: []const u8, io: Io, options: CopyFileOptions) !void { unreachable; }

  /// The `std.Io.Dir.CreateFileAtomicOptions` struct in `std.Io.Dir`.
  pub const CreateFileAtomicOptions = struct {

    /// Field of `std.Io.Dir.CreateFileAtomicOptions` with type `File.Permissions`. Defaults to `.default_file`.
    permissions: File.Permissions,

    /// Field of `std.Io.Dir.CreateFileAtomicOptions` with type `bool`. Defaults to `false`.
    make_path: bool,

    /// Tells whether the unnamed file will be ultimately created with
    /// `File.Atomic.link` or `File.Atomic.replace`.
    ///
    /// If this value is incorrect it will cause an assertion failure in
    /// `File.Atomic.replace`.
    replace: bool,
  };

  /// Use `std.Io.Dir.CreateFileAtomicError` from `std.Io.Dir`. See `Dir.zig` for the target-specific definition.
  pub const CreateFileAtomicError = undefined;

  /// Create an unnamed ephemeral file that can eventually be atomically
  /// materialized into `sub_path`. `sub_path` must be valid until the atomic
  /// file is materialized.
  ///
  /// The returned `File.Atomic` provides API to emulate the behavior in case it
  /// is not directly supported by the underlying operating system.
  ///
  /// * On Windows, `sub_path` should be encoded as [WTF-8](https://wtf-8.codeberg.page/).
  /// * On WASI, `sub_path` should be encoded as valid UTF-8.
  /// * On other platforms, `sub_path` is an opaque sequence of bytes with no particular encoding.
  pub fn createFileAtomic(dir: Dir, io: Io, sub_path: []const u8, options: CreateFileAtomicOptions) CreateFileAtomicError!File.Atomic { unreachable; }

  /// Use `std.Io.Dir.SetPermissionsError` from `std.Io.Dir`. Defined as `File.SetPermissionsError`.
  pub const SetPermissionsError = File.SetPermissionsError;

  /// Use `std.Io.Dir.Permissions` from `std.Io.Dir`. Defined as `File.Permissions`.
  pub const Permissions = File.Permissions;

  /// Also known as "chmod".
  ///
  /// The process must have the correct privileges in order to do this
  /// successfully, or must have the effective user ID matching the owner
  /// of the directory. Additionally, the directory must have been opened
  /// with `OpenOptions.iterate` set to `true`.
  pub fn setPermissions(dir: Dir, io: Io, new_permissions: File.Permissions) SetPermissionsError!void { unreachable; }

  /// Use `std.Io.Dir.SetFilePermissionsError` from `std.Io.Dir`. See `Dir.zig` for the target-specific definition.
  pub const SetFilePermissionsError = undefined;

  /// The `std.Io.Dir.SetFilePermissionsOptions` struct in `std.Io.Dir`.
  pub const SetFilePermissionsOptions = struct {

    /// Field of `std.Io.Dir.SetFilePermissionsOptions` with type `bool`. Defaults to `true`.
    follow_symlinks: bool,
  };

  /// Also known as "fchmodat".
  pub fn setFilePermissions(dir: Dir, io: Io, sub_path: []const u8, new_permissions: File.Permissions, options: SetFilePermissionsOptions) SetFilePermissionsError!void { unreachable; }

  /// Use `std.Io.Dir.SetOwnerError` from `std.Io.Dir`. Defined as `File.SetOwnerError`.
  pub const SetOwnerError = File.SetOwnerError;

  /// Also known as "chown".
  ///
  /// The process must have the correct privileges in order to do this
  /// successfully. The group may be changed by the owner of the directory to
  /// any group of which the owner is a member. Additionally, the directory
  /// must have been opened with `OpenOptions.iterate` set to `true`. If the
  /// owner or group is specified as `null`, the ID is not changed.
  pub fn setOwner(dir: Dir, io: Io, owner: ?File.Uid, group: ?File.Gid) SetOwnerError!void { unreachable; }

  /// Use `std.Io.Dir.SetFileOwnerError` from `std.Io.Dir`. Defined as `PathNameError || SetOwnerError`.
  pub const SetFileOwnerError = PathNameError || SetOwnerError;

  /// The `std.Io.Dir.SetFileOwnerOptions` struct in `std.Io.Dir`.
  pub const SetFileOwnerOptions = struct {

    /// Field of `std.Io.Dir.SetFileOwnerOptions` with type `bool`. Defaults to `true`.
    follow_symlinks: bool,
  };

  /// Also known as "fchownat".
  pub fn setFileOwner(dir: Dir, io: Io, sub_path: []const u8, owner: ?File.Uid, group: ?File.Gid, options: SetFileOwnerOptions) SetFileOwnerError!void { unreachable; }

  /// Use `std.Io.Dir.SetTimestampsError` from `std.Io.Dir`. Defined as `File.SetTimestampsError || PathNameError`.
  pub const SetTimestampsError = File.SetTimestampsError || PathNameError;

  /// The `std.Io.Dir.SetTimestampsOptions` struct in `std.Io.Dir`.
  pub const SetTimestampsOptions = struct {

    /// Field of `std.Io.Dir.SetTimestampsOptions` with type `bool`. Defaults to `true`.
    follow_symlinks: bool,

    /// Field of `std.Io.Dir.SetTimestampsOptions` with type `File.SetTimestamp`. Defaults to `.unchanged`.
    access_timestamp: File.SetTimestamp,

    /// Field of `std.Io.Dir.SetTimestampsOptions` with type `File.SetTimestamp`. Defaults to `.unchanged`.
    modify_timestamp: File.SetTimestamp,
  };

  /// The granularity that ultimately is stored depends on the combination of
  /// operating system and file system. When a value as provided that exceeds
  /// this range, the value is clamped to the maximum.
  pub fn setTimestamps(dir: Dir, io: Io, sub_path: []const u8, options: SetTimestampsOptions) SetTimestampsError!void { unreachable; }

  /// The `std.Io.Dir.SetTimestampsNowOptions` struct in `std.Io.Dir`.
  pub const SetTimestampsNowOptions = struct {

    /// Field of `std.Io.Dir.SetTimestampsNowOptions` with type `bool`. Defaults to `true`.
    follow_symlinks: bool,
  };

  /// Sets the accessed and modification timestamps of the provided path to the
  /// current wall clock time.
  ///
  /// The granularity that ultimately is stored depends on the combination of
  /// operating system and file system.
  pub fn setTimestampsNow(dir: Dir, io: Io, sub_path: []const u8, options: SetTimestampsNowOptions) SetTimestampsError!void { unreachable; }
};

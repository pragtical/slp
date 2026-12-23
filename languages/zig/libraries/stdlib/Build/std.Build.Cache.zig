const std = @import("std");

/// Tracks metadata of file inputs associated with Zig compiler and build
/// system artifacts in order to determine whether those artifacts must be
/// produced again, or may be retrieved from the cache directory on the
/// filesystem.
pub const Cache = struct {

  /// Call `std.Build.Cache.addPrefix(cache: *Cache, directory: Directory)`. The result type is `void`.
  pub fn addPrefix(cache: *Cache, directory: Directory) void { unreachable; }

  /// Be sure to call `Manifest.deinit` after successful initialization.
  pub fn obtain(cache: *Cache) Manifest { unreachable; }

  /// Call `std.Build.Cache.prefixes(cache: *const Cache)`. The result type is `[]const Directory`.
  pub fn prefixes(cache: *const Cache) []const Directory { unreachable; }

  /// This is 128 bits - Even with 2^54 cache entries, the probably of a collision would be under 10^-6
  pub const bin_digest_len = 16;

  /// Use `std.Build.Cache.hex_digest_len` from `std.Build.Cache`. Defined as `bin_digest_len * 2`.
  pub const hex_digest_len = bin_digest_len * 2;

  /// Use `std.Build.Cache.BinDigest` from `std.Build.Cache`. Defined as `[bin_digest_len]u8`.
  pub const BinDigest = [bin_digest_len]u8;

  /// Use `std.Build.Cache.HexDigest` from `std.Build.Cache`. Defined as `[hex_digest_len]u8`.
  pub const HexDigest = [hex_digest_len]u8;

  /// The type used for hashing file contents. Currently, this is SipHash128(1, 3), because it
  /// provides enough collision resistance for the Manifest use cases, while being one of our
  /// fastest options right now.
  pub const Hasher = crypto.auth.siphash.SipHash128(1, 3);

  /// Initial state with random bytes, that can be copied.
  /// Refresh this with new random bytes when the manifest
  /// format is modified in a non-backwards-compatible way.
  pub const hasher_init: Hasher = undefined;

  /// The `std.Build.Cache.HashHelper` struct in `std.Build.Cache`.
  pub const HashHelper = struct {

    /// Field of `std.Build.Cache.HashHelper` with type `Hasher`. Defaults to `hasher_init`.
    hasher: Hasher,

    /// Call `std.Build.Cache.HashHelper.addBytes(hh: *HashHelper, bytes: []const u8)`. The result type is `void`.
    pub fn addBytes(hh: *HashHelper, bytes: []const u8) void { unreachable; }

    /// Call `std.Build.Cache.HashHelper.addBytesZ(hh: *HashHelper, bytes: [:0]const u8)`. The result type is `void`.
    pub fn addBytesZ(hh: *HashHelper, bytes: [:0]const u8) void { unreachable; }

    /// Call `std.Build.Cache.HashHelper.addOptionalBytes(hh: *HashHelper, optional_bytes: ?[]const u8)`. The result type is `void`.
    pub fn addOptionalBytes(hh: *HashHelper, optional_bytes: ?[]const u8) void { unreachable; }

    /// Call `std.Build.Cache.HashHelper.addListOfBytes(hh: *HashHelper, list_of_bytes: []const []const u8)`. The result type is `void`.
    pub fn addListOfBytes(hh: *HashHelper, list_of_bytes: []const []const u8) void { unreachable; }

    /// Call `std.Build.Cache.HashHelper.addOptionalListOfBytes(hh: *HashHelper, optional_list_of_bytes: ?[]const []const u8)`. The result type is `void`.
    pub fn addOptionalListOfBytes(hh: *HashHelper, optional_list_of_bytes: ?[]const []const u8) void { unreachable; }

    /// Convert the input value into bytes and record it as a dependency of the process being cached.
    pub fn add(hh: *HashHelper, x: anytype) void { unreachable; }

    /// Call `std.Build.Cache.HashHelper.addOptional(hh: *HashHelper, optional: anytype)`. The result type is `void`.
    pub fn addOptional(hh: *HashHelper, optional: anytype) void { unreachable; }

    /// Returns a hex encoded hash of the inputs, without modifying state.
    pub fn peek(hh: HashHelper) [hex_digest_len]u8 { unreachable; }

    /// Call `std.Build.Cache.HashHelper.peekBin(hh: HashHelper)`. The result type is `BinDigest`.
    pub fn peekBin(hh: HashHelper) BinDigest { unreachable; }

    /// Returns a hex encoded hash of the inputs, mutating the state of the hasher.
    pub fn final(hh: *HashHelper) HexDigest { unreachable; }

    /// Call `std.Build.Cache.HashHelper.oneShot(bytes: []const u8)`. The result type is `[hex_digest_len]u8`.
    pub fn oneShot(bytes: []const u8) [hex_digest_len]u8 { unreachable; }
  };

  /// Call `std.Build.Cache.binToHex(bin_digest: BinDigest)`. The result type is `HexDigest`.
  pub fn binToHex(bin_digest: BinDigest) HexDigest { unreachable; }

  /// The `std.Build.Cache.Lock` struct in `std.Build.Cache`.
  pub const Lock = struct {

    /// Field of `std.Build.Cache.Lock` with type `Io.File`.
    manifest_file: Io.File,

    /// Call `std.Build.Cache.Lock.release(lock: *Lock, io: Io)`. The result type is `void`.
    pub fn release(lock: *Lock, io: Io) void { unreachable; }
  };

  /// Format: a series of consecutive `Manifest.File`, followed by a final
  /// terminating zero byte to distinguish empty manifest file from manifest with
  /// zero files.
  pub const Manifest = struct {

    /// Field of `std.Build.Cache.Manifest` with type `*Cache`.
    cache: *Cache,

    /// Current state for incremental hashing.
    hash: HashHelper,

    /// When this is null, `Manifest` is in "pre-check" phase. Otherwise it is in "post-check" phase.
    manifest_file: ?Io.File,

    /// Field of `std.Build.Cache.Manifest` with type `State`.
    state: State,

    /// Set this flag to true before calling `check` in order to indicate that upon a cache hit, the code
    /// using the cache will not modify the files within the cache directory. This allows multiple processes
    /// to utilize the same cache directory at the same time.
    want_shared_lock: bool,

    /// Field of `std.Build.Cache.Manifest` with type `bool`. Defaults to `false`.
    have_exclusive_lock: bool,

    /// Field of `std.Build.Cache.Manifest` with type `bool`. Defaults to `true`.
    want_refresh_timestamp: bool,

    /// Uses `Cache.gpa`.
    files: Files,

    /// Indexes line up with `files`, but only up until `hit` is called. Uses
    /// `Cache.gpa`.
    input_paths: std.ArrayList(InputPath),

    /// Keeps track of the last time we performed a file system write to observe
    /// what time the file system thinks it is, according to its own granularity.
    recent_problematic_timestamp: Io.Timestamp,

    /// The entire manifest file contents, except for the final terminating
    /// zero byte. However maintains always at least 1 unused capacity so the
    /// final terminating byte can be added without allocation. Uses
    /// `Cache.gpa`.
    contents: std.ArrayList(u8),

    /// All contents from all `input_paths` whose contents were requested,
    /// concatenated. Total byte size will be less than `max_input_content_len`
    /// otherwise an error is returned.
    ///
    /// Data is invalidated when `addDiscoveredPath` is called.
    all_input_content: std.ArrayList(u8),

    /// Field of `std.Build.Cache.Manifest` with type `usize`. Defaults to `std.math.maxInt(u32)`.
    max_input_content_len: usize,

    /// Use `std.Build.Cache.Manifest.Files` from `std.Build.Cache.Manifest`. Defined as `std.array_hash_map.Custom(File.Offset, void, File.HashContext, false)`.
    pub const Files = std.array_hash_map.Custom(File.Offset, void, File.HashContext, false);

    /// The `std.Build.Cache.Manifest.State` enum in `std.Build.Cache.Manifest`.
    pub const State = enum {

      /// Call `addInputPath`, `addInputPathOptional`, and methods of `Manifest.hash`. Once all input files and state
      /// have been added, call `check`.
      input,

      /// `check` has already been called and a hit occurred. Call `hitDigest` to find cache artifact directory.
      hit,

      /// `hitDigest` has already been called. No further operations are allowed.
      hit_digested,

      /// `check` has already been called and a miss occurred. `missDigest` has not been called yet. Miss diagnostic
      /// data may still be accessed. Call `addDiscoveredPath` to add discovered files and directories.
      miss,

      /// A miss occurred, `missDigest` has not been called yet. Call `addDiscoveredPath` to add more discovered files
      /// and directories. Miss diagnostic data may no longer be accessed.
      miss_discovered,

      /// `missDigest` has been called, but `finalize` has not been called yet.
      miss_digested,

      /// The cache manifest has been written to disk such that the next check for the same inputs will yield a hit.
      /// No further operations are allowed.
      miss_finalized,
    };

    /// Source files and directories whose prefix and relative path are
    /// included when computing the cache manifest digest. It's the information
    /// needed to lazily hash the input files only when a cache miss occurs.
    ///
    /// `File.prefix`, `File.path`, and `File.mode` will be always populated,
    /// but the other fields of `File` will be populated depending on the
    /// fields of `InputPath`.
    pub const InputPath = struct {

      /// Determines whether `check` will keep the handle open or close it.
      request_handle: bool,

      /// Determines whether `handle` is populated.
      have_handle: bool,

      /// Determines whether `File.size`, `File.inode`, and `File.mtime` are populated.
      have_stat: bool,

      /// Determines whether `File.digest` is populated.
      have_digest: bool,

      /// The `std.Build.Cache.Manifest.InputPath.Handle` union in `std.Build.Cache.Manifest.InputPath`.
      pub const Handle = union {

        /// Use `.none` when a `std.Build.Cache.Manifest.InputPath.Handle` value is expected.
        none,

        /// Use `.file` when a `std.Build.Cache.Manifest.InputPath.Handle` value is expected.
        file,

        /// Use `.dir` when a `std.Build.Cache.Manifest.InputPath.Handle` value is expected.
        dir,
      };

      /// Index into `Manifest.input_paths`.
      pub const Index = enum {

        /// Call `std.Build.Cache.Manifest.InputPath.Index.get(i: @This(), manifest: *const Manifest)`. The result type is `InputPath`.
        pub fn get(i: @This(), manifest: *const Manifest) InputPath { unreachable; }

        /// Call `std.Build.Cache.Manifest.InputPath.Index.offset(i: @This(), manifest: *const Manifest)`. The result type is `File.Offset`.
        pub fn offset(i: @This(), manifest: *const Manifest) File.Offset { unreachable; }

        /// Call `std.Build.Cache.Manifest.InputPath.Index.contents(i: @This(), manifest: *const Manifest)`. The result type is `[]const u8`.
        pub fn contents(i: @This(), manifest: *const Manifest) []const u8 { unreachable; }
      };

      /// Call `std.Build.Cache.Manifest.InputPath.getHandle(this: @This(), file: *const File)`. The result type is `Handle`.
      pub fn getHandle(this: @This(), file: *const File) Handle { unreachable; }
    };

    /// The data per tracked input file that is stored in the manifest file.
    pub const File = struct {

      /// Field of `std.Build.Cache.Manifest.File` with type `u64 align(1)`.
      size: u64 align(1),

      /// Field of `std.Build.Cache.Manifest.File` with type `Io.File.INode align(1)`.
      inode: Io.File.INode align(1),

      /// Nanoseconds.
      mtime: i64 align(1),

      /// To simplify the hashing logic, this value is computed from size, inode, and mtime
      /// in `hashFromMetadata` in the case that `Flags.metadata_only` is `true`.
      digest: BinDigest align(1),

      /// Starting with this field and continuing into the path, excluding the null byte,
      /// is the string that is hashed for the manifest digest.
      flags: Flags align(1),

      /// Terminated by zero byte, then followed by padding until 8-byte aligned.
      path_start: [0]u8 align(1),

      /// The `std.Build.Cache.Manifest.File.Flags` struct in `std.Build.Cache.Manifest.File`.
      pub const Flags = struct {

        /// Field of `std.Build.Cache.Manifest.File.Flags` with type `bool`.
        is_directory: bool,

        /// Field of `std.Build.Cache.Manifest.File.Flags` with type `bool`.
        metadata_only: bool,

        /// Field of `std.Build.Cache.Manifest.File.Flags` with type `PrefixIndex`.
        prefix: PrefixIndex,
      };

      /// Prefixes path names in encoded directory contents. Starts numbering
      /// at `1` so that null byte can be used unambiguously as entry
      /// separator.
      pub const Kind = enum {

        /// Use `.file` when a `std.Build.Cache.Manifest.File.Kind` value is expected.
        file,

        /// Use `.directory` when a `std.Build.Cache.Manifest.File.Kind` value is expected.
        directory,

        /// Use `.other` when a `std.Build.Cache.Manifest.File.Kind` value is expected.
        other,

        /// Call `std.Build.Cache.Manifest.File.Kind.fromStat(kind: Io.File.Kind)`. The result type is `@This()`.
        pub fn fromStat(kind: Io.File.Kind) @This() { unreachable; }
      };

      /// Byte index within `Manifest.contents` where the entry starts.
      pub const Offset = enum {

        /// Call `std.Build.Cache.Manifest.File.Offset.get(offset: Offset, contents: []u8)`. The result type is `*File`.
        pub fn get(offset: Offset, contents: []u8) *File { unreachable; }

        /// Call `std.Build.Cache.Manifest.File.Offset.getConst(offset: Offset, contents: []const u8)`. The result type is `*const File`.
        pub fn getConst(offset: Offset, contents: []const u8) *const File { unreachable; }

        /// Call `std.Build.Cache.Manifest.File.Offset.getFallible(offset: Offset, contents: []u8)`. The result type is `error{InvalidFormat}!*File`.
        pub fn getFallible(offset: Offset, contents: []u8) error{InvalidFormat}!*File { unreachable; }

        /// Call `std.Build.Cache.Manifest.File.Offset.getFallibleConst(offset: Offset, contents: []const u8)`. The result type is `error{InvalidFormat}!*const File`.
        pub fn getFallibleConst(offset: Offset, contents: []const u8) error{InvalidFormat}!*const File { unreachable; }

        /// Call `std.Build.Cache.Manifest.File.Offset.flagsAndPath(off: File.Offset, contents: []const u8)`. The result type is `[:0]const u8`.
        pub fn flagsAndPath(off: File.Offset, contents: []const u8) [:0]const u8 { unreachable; }

        /// Call `std.Build.Cache.Manifest.File.Offset.pathFallible(off: File.Offset, contents: []const u8)`. The result type is `error{InvalidFormat}![:0]const u8`.
        pub fn pathFallible(off: File.Offset, contents: []const u8) error{InvalidFormat}![:0]const u8 { unreachable; }

        /// Call `std.Build.Cache.Manifest.File.Offset.path(off: File.Offset, contents: []const u8)`. The result type is `[:0]const u8`.
        pub fn path(off: File.Offset, contents: []const u8) [:0]const u8 { unreachable; }

        /// Call `std.Build.Cache.Manifest.File.Offset.pathOrDot(off: File.Offset, contents: []const u8)`. The result type is `[:0]const u8`.
        pub fn pathOrDot(off: File.Offset, contents: []const u8) [:0]const u8 { unreachable; }
      };

      /// Intentionally matches if the files are different only by flags other than prefix.
      pub const HashContext = struct {

        /// Field of `std.Build.Cache.Manifest.File.HashContext` with type `[]const u8`.
        contents: []const u8,

        /// Call `std.Build.Cache.Manifest.File.HashContext.hash(this: @This(), off: Offset)`. The result type is `u32`.
        pub fn hash(this: @This(), off: Offset) u32 { unreachable; }

        /// Call `std.Build.Cache.Manifest.File.HashContext.eql(this: @This(), a_off: Offset, b_off: Offset, b_index: usize)`. The result type is `bool`.
        pub fn eql(this: @This(), a_off: Offset, b_off: Offset, b_index: usize) bool { unreachable; }
      };

      /// `path_len` does not include the null byte.
      pub fn sizeOf(path_len: usize) usize { unreachable; }
    };

    /// The `std.Build.Cache.Manifest.CheckDiagnostic` union in `std.Build.Cache.Manifest`.
    pub const CheckDiagnostic = union {

      /// Use `.manifest_create` when a `std.Build.Cache.Manifest.CheckDiagnostic` value is expected.
      manifest_create,

      /// Use `.manifest_stat` when a `std.Build.Cache.Manifest.CheckDiagnostic` value is expected.
      manifest_stat,

      /// Use `.manifest_oversize` when a `std.Build.Cache.Manifest.CheckDiagnostic` value is expected.
      manifest_oversize,

      /// Use `.manifest_read` when a `std.Build.Cache.Manifest.CheckDiagnostic` value is expected.
      manifest_read,

      /// Use `.manifest_lock` when a `std.Build.Cache.Manifest.CheckDiagnostic` value is expected.
      manifest_lock,

      /// Use `.file_open` when a `std.Build.Cache.Manifest.CheckDiagnostic` value is expected.
      file_open,

      /// Use `.file_stat` when a `std.Build.Cache.Manifest.CheckDiagnostic` value is expected.
      file_stat,

      /// Use `.file_read` when a `std.Build.Cache.Manifest.CheckDiagnostic` value is expected.
      file_read,

      /// Use `.file_hash` when a `std.Build.Cache.Manifest.CheckDiagnostic` value is expected.
      file_hash,

      /// The `std.Build.Cache.Manifest.CheckDiagnostic.FileOp` struct in `std.Build.Cache.Manifest.CheckDiagnostic`.
      pub const FileOp = struct {

        /// Field of `std.Build.Cache.Manifest.CheckDiagnostic.FileOp` with type `File.Offset`.
        file_offset: File.Offset,

        /// Field of `std.Build.Cache.Manifest.CheckDiagnostic.FileOp` with type `anyerror`.
        err: anyerror,

        /// Returned `Path` references `Manifest.contents`.
        pub fn path(fo: FileOp, manifest: *const Manifest) Path { unreachable; }
      };

      /// The `std.Build.Cache.Manifest.CheckDiagnostic.Format` struct in `std.Build.Cache.Manifest.CheckDiagnostic`.
      pub const Format = struct {

        /// Field of `std.Build.Cache.Manifest.CheckDiagnostic.Format` with type `CheckDiagnostic`.
        diagnostic: CheckDiagnostic,

        /// Field of `std.Build.Cache.Manifest.CheckDiagnostic.Format` with type `*const Manifest`.
        manifest: *const Manifest,

        /// Call `std.Build.Cache.Manifest.CheckDiagnostic.Format.format(this: @This(), w: *Io.Writer)`. The result type is `Io.Writer.Error!void`.
        pub fn format(this: @This(), w: *Io.Writer) Io.Writer.Error!void { unreachable; }
      };

      /// Call `std.Build.Cache.Manifest.CheckDiagnostic.fmt(diagnostic: CheckDiagnostic, manifest: *const Manifest)`. The result type is `Format`.
      pub fn fmt(diagnostic: CheckDiagnostic, manifest: *const Manifest) Format { unreachable; }
    };

    /// The `std.Build.Cache.Manifest.Stat` struct in `std.Build.Cache.Manifest`.
    pub const Stat = struct {

      /// Field of `std.Build.Cache.Manifest.Stat` with type `u64`.
      size: u64,

      /// Field of `std.Build.Cache.Manifest.Stat` with type `Io.File.INode`.
      inode: Io.File.INode,

      /// Field of `std.Build.Cache.Manifest.Stat` with type `Io.Timestamp`.
      mtime: Io.Timestamp,

      /// Call `std.Build.Cache.Manifest.Stat.init(other: Io.File.Stat)`. The result type is `Stat`.
      pub fn init(other: Io.File.Stat) Stat { unreachable; }
    };

    /// The `std.Build.Cache.Manifest.PathHandle` union in `std.Build.Cache.Manifest`.
    pub const PathHandle = union {

      /// Use `.file` when a `std.Build.Cache.Manifest.PathHandle` value is expected.
      file,

      /// If provided, this handle must be opened with iteration capability.
      dir,

      /// Call `std.Build.Cache.Manifest.PathHandle.isDirectory(this: @This())`. The result type is `bool`.
      pub fn isDirectory(this: @This()) bool { unreachable; }

      /// Call `std.Build.Cache.Manifest.PathHandle.have(this: @This())`. The result type is `bool`.
      pub fn have(this: @This()) bool { unreachable; }
    };

    /// The `std.Build.Cache.Manifest.AddInputPathOptions` struct in `std.Build.Cache.Manifest`.
    pub const AddInputPathOptions = struct {

      /// If provided, will be closed when `check` is called, unless `request_handle` is also set.
      handle: PathHandle,

      /// Field of `std.Build.Cache.Manifest.AddInputPathOptions` with type `?Stat`. Defaults to `null`.
      stat: ?Stat,

      /// If set, file handle will remain open after `check` is called.
      request_handle: bool,

      /// Can request file or directory contents depending on `handle`.
      request_contents: bool,

      /// Content hashing skipped; any difference in metadata implies cache
      /// miss.
      metadata_only: bool,
    };

    /// Add a file or directory path as a dependency of process being cached.
    /// When `hit` is called, the contents will be checked to ensure
    /// that it matches the contents from previous times.
    ///
    /// The contents of the input file may be requested and subsequently
    /// obtained via methods of the returned `InputPath.Index` after calling
    /// `hit`.
    ///
    /// Contents of a directory are considered to be the sorted list of file
    /// names of direct entries, separated by null byte. Each file name is
    /// prefixed by `Io.File.Kind` byte, +1 so that the zero tag is not aliased
    /// by the entry separator.
    ///
    /// See also:
    /// * `addDiscoveredPath`
    pub fn addInputPath(m: *Manifest, path: Path, options: AddInputPathOptions) Allocator.Error!InputPath.Index { unreachable; }

    /// Call `std.Build.Cache.Manifest.addInputPathOptional(m: *Manifest, opt_path: ?Path, options: AddInputPathOptions)`. The result type is `Allocator.Error!void`.
    pub fn addInputPathOptional(m: *Manifest, opt_path: ?Path, options: AddInputPathOptions) Allocator.Error!void { unreachable; }

    /// Use `std.Build.Cache.Manifest.AddInputDepFileError` from `std.Build.Cache.Manifest`. See `Cache.zig` for the target-specific definition.
    pub const AddInputDepFileError = undefined;

    /// Call `std.Build.Cache.Manifest.addInputDepFile(m: *Manifest, path: Path, diagnostic: ?*DepTokenizer.Token)`. The result type is `AddInputDepFileError!void`.
    pub fn addInputDepFile(m: *Manifest, path: Path, diagnostic: ?*DepTokenizer.Token) AddInputDepFileError!void { unreachable; }

    /// The `std.Build.Cache.Manifest.CheckResult` union in `std.Build.Cache.Manifest`.
    pub const CheckResult = union {

      /// Use `.hit` when a `std.Build.Cache.Manifest.CheckResult` value is expected.
      hit,

      /// Use `.incomplete_manifest` when a `std.Build.Cache.Manifest.CheckResult` value is expected.
      incomplete_manifest,

      /// Use `.invalid_manifest` when a `std.Build.Cache.Manifest.CheckResult` value is expected.
      invalid_manifest,

      /// Use `.path_deleted` when a `std.Build.Cache.Manifest.CheckResult` value is expected.
      path_deleted,

      /// Use `.directory_status_changed` when a `std.Build.Cache.Manifest.CheckResult` value is expected.
      directory_status_changed,

      /// Use `.metadata_changed` when a `std.Build.Cache.Manifest.CheckResult` value is expected.
      metadata_changed,

      /// Use `.contents_changed` when a `std.Build.Cache.Manifest.CheckResult` value is expected.
      contents_changed,

      /// The `std.Build.Cache.Manifest.CheckResult.Format` struct in `std.Build.Cache.Manifest.CheckResult`.
      pub const Format = struct {

        /// Field of `std.Build.Cache.Manifest.CheckResult.Format` with type `CheckResult`.
        check_result: CheckResult,

        /// Field of `std.Build.Cache.Manifest.CheckResult.Format` with type `*const Manifest`.
        manifest: *const Manifest,

        /// Call `std.Build.Cache.Manifest.CheckResult.Format.format(this: @This(), w: *Io.Writer)`. The result type is `Io.Writer.Error!void`.
        pub fn format(this: @This(), w: *Io.Writer) Io.Writer.Error!void { unreachable; }
      };

      /// Call `std.Build.Cache.Manifest.CheckResult.fmt(check_result: CheckResult, manifest: *const Manifest)`. The result type is `Format`.
      pub fn fmt(check_result: CheckResult, manifest: *const Manifest) Format { unreachable; }
    };

    /// Use `std.Build.Cache.Manifest.CheckError` from `std.Build.Cache.Manifest`. See `Cache.zig` for the target-specific definition.
    pub const CheckError = undefined;

    /// Check the cache to see if the input exists in it.
    /// A hex encoding of its hash is available by calling `final`.
    ///
    /// This function will also acquire an exclusive lock to the manifest file. This means
    /// that a process holding a Manifest will block any other process attempting to
    /// acquire the lock. If `want_shared_lock` is `true`, a cache hit guarantees the
    /// manifest file to be locked in shared mode, and a cache miss guarantees the manifest
    /// file to be locked in exclusive mode.
    ///
    /// The lock on the manifest file is released when `deinit` is called. As another
    /// option, one may call `toOwnedLock` to obtain a smaller object which can represent
    /// the lock. `deinit` is safe to call whether or not `toOwnedLock` has been called.
    pub fn check(man: *Manifest, diag: *CheckDiagnostic, parent_progress_node: std.Progress.Node) CheckError!CheckResult { unreachable; }

    /// Call `std.Build.Cache.Manifest.checkProgressless(man: *Manifest, diag: *CheckDiagnostic)`. The result type is `CheckError!CheckResult`.
    pub fn checkProgressless(man: *Manifest, diag: *CheckDiagnostic) CheckError!CheckResult { unreachable; }

    /// The `std.Build.Cache.Manifest.AddDiscoveredPathOptions` struct in `std.Build.Cache.Manifest`.
    pub const AddDiscoveredPathOptions = struct {

      /// Field of `std.Build.Cache.Manifest.AddDiscoveredPathOptions` with type `DiscoveredPath`.
      discovered_path: DiscoveredPath,

      /// Field of `std.Build.Cache.Manifest.AddDiscoveredPathOptions` with type `PathHandle`. Defaults to `.{ .file = null }`.
      handle: PathHandle,

      /// Field of `std.Build.Cache.Manifest.AddDiscoveredPathOptions` with type `?Stat`. Defaults to `null`.
      stat: ?Stat,

      /// If it is a directory, there is a special encoding required for contents, which
      /// is null-separated sorted entries, each one prefixed with `File.Kind`.
      contents: ?[]const u8,

      /// Field of `std.Build.Cache.Manifest.AddDiscoveredPathOptions` with type `bool`. Defaults to `false`.
      metadata_only: bool,

      /// Populated if and only if `error.FileSystemFailure` is returned from `addDiscoveredPath`.
      diagnostic: ?*AddDiscoveredPathDiagnostic,
    };

    /// The `std.Build.Cache.Manifest.DiscoveredPath` union in `std.Build.Cache.Manifest`.
    pub const DiscoveredPath = union {

      /// Use `.unresolved` when a `std.Build.Cache.Manifest.DiscoveredPath` value is expected.
      unresolved,

      /// Use `.prefixed` when a `std.Build.Cache.Manifest.DiscoveredPath` value is expected.
      prefixed,
    };

    /// The `std.Build.Cache.Manifest.AddDiscoveredPathDiagnostic` union in `std.Build.Cache.Manifest`.
    pub const AddDiscoveredPathDiagnostic = union {

      /// Use `.none` when a `std.Build.Cache.Manifest.AddDiscoveredPathDiagnostic` value is expected.
      none,

      /// Use `.open_file` when a `std.Build.Cache.Manifest.AddDiscoveredPathDiagnostic` value is expected.
      open_file,

      /// Use `.open_dir` when a `std.Build.Cache.Manifest.AddDiscoveredPathDiagnostic` value is expected.
      open_dir,

      /// Use `.stat_file` when a `std.Build.Cache.Manifest.AddDiscoveredPathDiagnostic` value is expected.
      stat_file,

      /// Use `.stat_dir` when a `std.Build.Cache.Manifest.AddDiscoveredPathDiagnostic` value is expected.
      stat_dir,

      /// Use `.read_file` when a `std.Build.Cache.Manifest.AddDiscoveredPathDiagnostic` value is expected.
      read_file,

      /// Use `.read_dir` when a `std.Build.Cache.Manifest.AddDiscoveredPathDiagnostic` value is expected.
      read_dir,

      /// Call `std.Build.Cache.Manifest.AddDiscoveredPathDiagnostic.format(this: @This(), w: *Io.Writer)`. The result type is `Io.Writer.Error!void`.
      pub fn format(this: @This(), w: *Io.Writer) Io.Writer.Error!void { unreachable; }
    };

    /// Use `std.Build.Cache.Manifest.AddDiscoveredPathError` from `std.Build.Cache.Manifest`. See `Cache.zig` for the target-specific definition.
    pub const AddDiscoveredPathError = undefined;

    /// Add a file or directory as a dependency of process being cached, after cache miss occurs.
    ///
    /// See also:
    /// * `addInputPath`
    /// * `addDiscoveredDepFile`
    /// * `addDiscoveredManifest`
    pub fn addDiscoveredPath(m: *Manifest, options: AddDiscoveredPathOptions) AddDiscoveredPathError!void { unreachable; }

    /// Use `std.Build.Cache.Manifest.AddDiscoveredDepFileError` from `std.Build.Cache.Manifest`. See `Cache.zig` for the target-specific definition.
    pub const AddDiscoveredDepFileError = undefined;

    /// The `std.Build.Cache.Manifest.AddDiscoveredDepFileDiagnostic` union in `std.Build.Cache.Manifest`.
    pub const AddDiscoveredDepFileDiagnostic = union {

      /// Use `.add_discovered_path` when a `std.Build.Cache.Manifest.AddDiscoveredDepFileDiagnostic` value is expected.
      add_discovered_path,

      /// Use `.dep_tokenizer` when a `std.Build.Cache.Manifest.AddDiscoveredDepFileDiagnostic` value is expected.
      dep_tokenizer,
    };

    /// Add a GNU make style dep file as a dependency of process being cached, after cache miss occurs.
    ///
    /// See also:
    /// * `addDiscoveredPath
    /// * `addDiscoveredManifest`
    pub fn addDiscoveredDepFile(m: *Manifest, path: Path, diagnostic: ?*AddDiscoveredDepFileDiagnostic) AddDiscoveredDepFileError!void { unreachable; }

    /// See also `hitDigestHex`.
    pub fn hitDigest(m: *Manifest) BinDigest { unreachable; }

    /// Call `std.Build.Cache.Manifest.hitDigestHex(m: *Manifest)`. The result type is `HexDigest`.
    pub fn hitDigestHex(m: *Manifest) HexDigest { unreachable; }

    /// See also `missDigestHex`.
    pub fn missDigest(m: *Manifest) BinDigest { unreachable; }

    /// Call `std.Build.Cache.Manifest.missDigestHex(m: *Manifest)`. The result type is `HexDigest`.
    pub fn missDigestHex(m: *Manifest) HexDigest { unreachable; }

    /// If `want_shared_lock` is true, this function automatically downgrades the
    /// lock from exclusive to shared.
    pub fn finalize(m: *Manifest) !void { unreachable; }

    /// Obtain only the data needed to maintain a lock on the manifest file.
    /// The `Manifest` remains safe to deinit.
    ///
    /// Don't forget to call `finalize` before this!
    pub fn toOwnedLock(self: *Manifest) Lock { unreachable; }

    /// The `std.Build.Cache.Manifest.SelfContainedFiles` struct in `std.Build.Cache.Manifest`.
    pub const SelfContainedFiles = struct {

      /// References memory inside `contents`.
      files: Files,

      /// Field of `std.Build.Cache.Manifest.SelfContainedFiles` with type `std.ArrayList(u8)`.
      contents: std.ArrayList(u8),

      /// Use `std.Build.Cache.Manifest.SelfContainedFiles.empty` from `std.Build.Cache.Manifest.SelfContainedFiles`. See `Cache.zig` for the target-specific definition.
      pub const empty: @This() = undefined;

      /// Call `std.Build.Cache.Manifest.SelfContainedFiles.deinit(scf: *SelfContainedFiles, gpa: Allocator)`. The result type is `void`.
      pub fn deinit(scf: *SelfContainedFiles, gpa: Allocator) void { unreachable; }

      /// Call `std.Build.Cache.Manifest.SelfContainedFiles.path(scf: *const SelfContainedFiles, file_offset: File.Offset)`. The result type is `[:0]const u8`.
      pub fn path(scf: *const SelfContainedFiles, file_offset: File.Offset) [:0]const u8 { unreachable; }
    };

    /// Call `std.Build.Cache.Manifest.takeFiles(m: *Manifest)`. The result type is `SelfContainedFiles`.
    pub fn takeFiles(m: *Manifest) SelfContainedFiles { unreachable; }

    /// Call `std.Build.Cache.Manifest.borrowFiles(m: *const Manifest)`. The result type is `SelfContainedFiles`.
    pub fn borrowFiles(m: *const Manifest) SelfContainedFiles { unreachable; }

    /// Releases the manifest file and frees any memory the Manifest was using.
    /// `Manifest.hit` must be called first.
    ///
    /// Don't forget to call `finalize` before this!
    pub fn deinit(m: *Manifest) void { unreachable; }

    /// Call `std.Build.Cache.Manifest.populateFileSystemInputs(man: *const Manifest, buf: *std.ArrayList(u8))`. The result type is `Allocator.Error!void`.
    pub fn populateFileSystemInputs(man: *const Manifest, buf: *std.ArrayList(u8)) Allocator.Error!void { unreachable; }

    /// Add the full set of paths from another `Manifest` as a dependency of process being cached, after cache miss
    /// occurs.
    ///
    /// See also:
    /// * `addDiscoveredPath
    /// * `addDiscoveredDepFile`
    pub fn addDiscoveredManifest(m: *Manifest, discovered: *const Manifest, prefix_map: [5]u8) Allocator.Error!void { unreachable; }
  };
};

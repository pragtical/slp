const std = @import("std");

/// Deprecated, use `std.Io.Dir.path`.
pub const path = struct {

  /// Use `std.fs.path.sep_windows` from `std.fs.path`. Defined as `'\\'`.
  pub const sep_windows: u8 = '\\';

  /// Use `std.fs.path.sep_posix` from `std.fs.path`. Defined as `'/'`.
  pub const sep_posix: u8 = '/';

  /// Use `std.fs.path.sep` from `std.fs.path`. See `path.zig` for the target-specific definition.
  pub const sep = undefined;

  /// Use `std.fs.path.sep_str_windows` from `std.fs.path`. Defined as `"\\"`.
  pub const sep_str_windows = "\\";

  /// Use `std.fs.path.sep_str_posix` from `std.fs.path`. Defined as `"/"`.
  pub const sep_str_posix = "/";

  /// Use `std.fs.path.sep_str` from `std.fs.path`. See `path.zig` for the target-specific definition.
  pub const sep_str = undefined;

  /// Use `std.fs.path.delimiter_windows` from `std.fs.path`. Defined as `';'`.
  pub const delimiter_windows: u8 = ';';

  /// Use `std.fs.path.delimiter_posix` from `std.fs.path`. Defined as `':'`.
  pub const delimiter_posix: u8 = ':';

  /// Use `std.fs.path.delimiter` from `std.fs.path`. Defined as `if (native_os == .windows) delimiter_windows else delimiter_posix`.
  pub const delimiter = if (native_os == .windows) delimiter_windows else delimiter_posix;

  /// Returns if the given byte is a valid path separator
  pub fn isSep(byte: u8) bool { unreachable; }

  /// The `std.fs.path.PathType` enum in `std.fs.path`.
  pub const PathType = enum {

    /// Use `.windows` when a `std.fs.path.PathType` value is expected.
    windows,

    /// Use `.uefi` when a `std.fs.path.PathType` value is expected.
    uefi,

    /// Use `.posix` when a `std.fs.path.PathType` value is expected.
    posix,

    /// Returns true if `c` is a valid path separator for the `path_type`.
    /// If `T` is `u16`, `c` is assumed to be little-endian.
    pub fn isSep(comptime path_type: PathType, comptime T: type, c: T) bool { unreachable; }
  };

  /// Naively combines a series of paths with the native path separator.
  /// Allocates memory for the result, which must be freed by the caller.
  pub fn join(allocator: Allocator, paths: []const []const u8) ![]u8 { unreachable; }

  /// Naively combines a series of paths with the native path separator and null terminator.
  /// Allocates memory for the result, which must be freed by the caller.
  pub fn joinZ(allocator: Allocator, paths: []const []const u8) ![:0]u8 { unreachable; }

  /// Call `std.fs.path.fmtJoin(paths: []const []const u8)`. The result type is `std.fmt.Alt([]const []const u8, formatJoin)`.
  pub fn fmtJoin(paths: []const []const u8) std.fmt.Alt([]const []const u8, formatJoin) { unreachable; }

  /// Call `std.fs.path.isAbsoluteZ(path_c: [*:0]const u8)`. The result type is `bool`.
  pub fn isAbsoluteZ(path_c: [*:0]const u8) bool { unreachable; }

  /// Call `std.fs.path.isAbsolute(path: []const u8)`. The result type is `bool`.
  pub fn isAbsolute(path: []const u8) bool { unreachable; }

  /// Call `std.fs.path.isAbsoluteWindows(path: []const u8)`. The result type is `bool`.
  pub fn isAbsoluteWindows(path: []const u8) bool { unreachable; }

  /// Call `std.fs.path.isAbsoluteWindowsW(path_w: [*:0]const u16)`. The result type is `bool`.
  pub fn isAbsoluteWindowsW(path_w: [*:0]const u16) bool { unreachable; }

  /// Call `std.fs.path.isAbsoluteWindowsWtf16(path: []const u16)`. The result type is `bool`.
  pub fn isAbsoluteWindowsWtf16(path: []const u16) bool { unreachable; }

  /// Call `std.fs.path.isAbsoluteWindowsZ(path_c: [*:0]const u8)`. The result type is `bool`.
  pub fn isAbsoluteWindowsZ(path_c: [*:0]const u8) bool { unreachable; }

  /// Call `std.fs.path.isAbsolutePosix(path: []const u8)`. The result type is `bool`.
  pub fn isAbsolutePosix(path: []const u8) bool { unreachable; }

  /// Call `std.fs.path.isAbsolutePosixZ(path_c: [*:0]const u8)`. The result type is `bool`.
  pub fn isAbsolutePosixZ(path_c: [*:0]const u8) bool { unreachable; }

  /// Deprecated; see `WindowsPath2`
  pub const WindowsPath = struct {

    /// Field of `std.fs.path.WindowsPath` with type `bool`.
    is_abs: bool,

    /// Field of `std.fs.path.WindowsPath` with type `Kind`.
    kind: Kind,

    /// Field of `std.fs.path.WindowsPath` with type `[]const u8`.
    disk_designator: []const u8,

    /// The `std.fs.path.WindowsPath.Kind` enum in `std.fs.path.WindowsPath`.
    pub const Kind = enum {

      /// Use `.None` when a `std.fs.path.WindowsPath.Kind` value is expected.
      None,

      /// Use `.Drive` when a `std.fs.path.WindowsPath.Kind` value is expected.
      Drive,

      /// Use `.NetworkShare` when a `std.fs.path.WindowsPath.Kind` value is expected.
      NetworkShare,
    };
  };

  /// Deprecated; see `parsePathWindows`
  pub fn windowsParsePath(path: []const u8) WindowsPath { unreachable; }

  /// On Windows, this calls `parsePathWindows` and on POSIX it calls `parsePathPosix`.
  ///
  /// Returns a platform-specific struct with two fields: `root` and `kind`.
  /// The `root` will be a slice of `path` (`/` for POSIX absolute paths, and things
  /// like `C:\`, `\\server\share\`, etc for Windows paths).
  /// If the path is of kind `.relative`, then `root` will be zero-length.
  pub fn parsePath(path: []const u8) switch (native_os) { unreachable; }

  /// Call `std.fs.path.parsePathPosix(path: []const u8)`. The result type is `PosixPath`.
  pub fn parsePathPosix(path: []const u8) PosixPath { unreachable; }

  /// Call `std.fs.path.WindowsPath2(comptime T: type)`. The result type is `type`.
  pub fn WindowsPath2(comptime T: type) type { unreachable; }

  /// Call `std.fs.path.parsePathWindows(comptime T: type, path: []const T)`. The result type is `WindowsPath2(T)`.
  pub fn parsePathWindows(comptime T: type, path: []const T) WindowsPath2(T) { unreachable; }

  /// Deprecated; use `parsePath`
  pub fn diskDesignator(path: []const u8) []const u8 { unreachable; }

  /// Deprecated; use `parsePathWindows`
  pub fn diskDesignatorWindows(path: []const u8) []const u8 { unreachable; }

  /// Deprecated in favor of `resolveAlloc`.
  pub const resolve = resolveAlloc;

  /// Deprecated in favor of `resolveAllocWindows`.
  pub const resolveWindows = resolveAllocWindows;

  /// Deprecated in favor of `resolveAllocPosix`.
  pub const resolvePosix = resolveAllocPosix;

  /// Deprecated in favor of `relativeAlloc`.
  pub const relative = relativeAlloc;

  /// Deprecated in favor of `relativeAllocPosix`.
  pub const relativePosix = relativeAllocPosix;

  /// Deprecated in favor of `relativeAllocWindows`.
  pub const relativeWindows = relativeAllocWindows;

  /// On Windows, calls `resolveAllocWindows`; otherwise calls `resolveAllocPosix`.
  ///
  /// See also:
  /// `resolveAppend`
  pub fn resolveAlloc(gpa: Allocator, paths: []const []const u8) Allocator.Error![]u8 { unreachable; }

  /// On Windows, calls `resolveAppendWindows`; otherwise calls `resolveAppendPosix`.
  ///
  /// See also:
  /// `resolveAlloc`
  pub fn resolveAppend(gpa: Allocator, al: *std.ArrayList(u8), paths: []const []const u8) Allocator.Error!void { unreachable; }

  /// Simulates a series of relative directory changes on a virtual filesystem that has no symlinks, returning the result
  /// as an allocated slice.
  ///
  /// Path separators are canonicalized to '\\' and drives are canonicalized to capital letters.
  ///
  /// "." and ".." are resolved but will not convert relative paths to an absolute path. ".." components may persist in
  /// the resolved path if the resolved path is relative or drive-relative.
  ///
  /// The result will not have a trailing path separator, except for the following scenarios:
  /// - The resolved path is drive-absolute with no components (e.g. `C:\`).
  /// - The resolved path is a UNC path with only a server name, and the input path contained a trailing separator
  ///   (e.g. `\\server\`).
  /// - The resolved path is a UNC path with no components after the share name, and the input path contained a
  ///   trailing separator (e.g. `\\server\share\`).
  ///
  /// Each drive has its own current working directory, which is only resolved via the paths provided. In the scenario
  /// that the resolved path contains a drive-relative path that can't be resolved using the paths alone, the result will
  /// be a drive-relative path. Similarly, in the scenario that the resolved path contains a rooted path that can't be
  /// resolved using the paths alone, the result will be a rooted path.
  ///
  /// This function does not perform any syscalls. Executing this series of path lookups on an actual filesystem may
  /// produce different results due to symlinks.
  ///
  /// See also:
  /// * `resolveAlloc`
  /// * `resolveAppendWindows`
  pub fn resolveAllocWindows(gpa: Allocator, paths: []const []const u8) Allocator.Error![]u8 { unreachable; }

  /// Simulates a series of relative directory changes on a virtual filesystem that has no symlinks, appending the result
  /// to the provided array list.
  ///
  /// Path separators are canonicalized to '\\' and drives are canonicalized to capital letters.
  ///
  /// "." and ".." are resolved but will not convert relative paths to an absolute path. ".." components may persist in
  /// the resolved path if the resolved path is relative or drive-relative.
  ///
  /// The result will not have a trailing path separator, except for the following scenarios:
  /// - The resolved path is drive-absolute with no components (e.g. `C:\`).
  /// - The resolved path is a UNC path with only a server name, and the input path contained a trailing separator
  ///   (e.g. `\\server\`).
  /// - The resolved path is a UNC path with no components after the share name, and the input path contained a
  ///   trailing separator (e.g. `\\server\share\`).
  ///
  /// Each drive has its own current working directory, which is only resolved via the paths provided. In the scenario
  /// that the resolved path contains a drive-relative path that can't be resolved using the paths alone, the result will
  /// be a drive-relative path. Similarly, in the scenario that the resolved path contains a rooted path that can't be
  /// resolved using the paths alone, the result will be a rooted path.
  ///
  /// This function does not perform any syscalls. Executing this series of path lookups on an actual filesystem may
  /// produce different results due to symlinks.
  ///
  /// See also:
  /// * `resolveAppend`
  /// * `resolveAllocWindows`
  pub fn resolveAppendWindows(gpa: Allocator, al: *std.ArrayList(u8), paths: []const []const u8) Allocator.Error!void { unreachable; }

  /// Simulates a series of relative directory changes on a virtual filesystem that has no symlinks, returning the result
  /// as an allocated slice.
  ///
  /// "." and ".." are resolved but will not make relative paths absolute. ".." components remain in the resolved path
  /// when the resolved path is relative and there are not previous components to cancel out.
  ///
  /// The result does not have a trailing path separator.
  ///
  /// This function does not perform any syscalls. Executing this series of path lookups on an actual filesystem may
  /// produce different results due to symlinks.
  ///
  /// See also:
  /// * `resolveAlloc`
  /// * `resolveAppendPosix`
  pub fn resolveAllocPosix(gpa: Allocator, paths: []const []const u8) Allocator.Error![]u8 { unreachable; }

  /// Simulates a series of relative directory changes on a virtual filesystem that has no symlinks, appending the result
  /// to the provided array list.
  ///
  /// "." and ".." are resolved but will not make relative paths absolute. ".." components remain in the resolved path
  /// when the resolved path is relative and there are not previous components to cancel out.
  ///
  /// The result does not have a trailing path separator.
  ///
  /// This function does not perform any syscalls. Executing this series of path lookups on an actual filesystem may
  /// produce different results due to symlinks.
  ///
  /// See also:
  /// * `resolveAppend`
  /// * `resolveAllocPosix`
  pub fn resolveAppendPosix(gpa: Allocator, al: *std.ArrayList(u8), paths: []const []const u8) Allocator.Error!void { unreachable; }

  /// Strip the last component from a file path.
  ///
  /// If the path is a file in the current directory (no directory component)
  /// then returns null.
  ///
  /// If the path is the root directory, returns null.
  pub fn dirname(path: []const u8) ?[]const u8 { unreachable; }

  /// Call `std.fs.path.dirnameWindows(path: []const u8)`. The result type is `?[]const u8`.
  pub fn dirnameWindows(path: []const u8) ?[]const u8 { unreachable; }

  /// Call `std.fs.path.dirnamePosix(path: []const u8)`. The result type is `?[]const u8`.
  pub fn dirnamePosix(path: []const u8) ?[]const u8 { unreachable; }

  /// Call `std.fs.path.basename(path: []const u8)`. The result type is `[]const u8`.
  pub fn basename(path: []const u8) []const u8 { unreachable; }

  /// Call `std.fs.path.basenamePosix(path: []const u8)`. The result type is `[]const u8`.
  pub fn basenamePosix(path: []const u8) []const u8 { unreachable; }

  /// Call `std.fs.path.basenameWindows(path: []const u8)`. The result type is `[]const u8`.
  pub fn basenameWindows(path: []const u8) []const u8 { unreachable; }

  /// Returns the non-absolute path from `from` to `to` as an allocated slice.
  ///
  /// Other than memory allocation, this is a pure function; the result solely depends on the input parameters.
  ///
  /// If `from` and `to` each resolve to the same path (after calling `resolve` on each), a zero-length string is
  /// returned.
  ///
  /// See `relativePosix` and `relativeWindows` for operating system specific details and for how `environ_map` is used.
  ///
  /// See also:
  /// * `relativeAppend`
  pub fn relativeAlloc(gpa: Allocator, cwd: []const u8, environ_map: ?*const std.process.Environ.Map, from: []const u8, to: []const u8) Allocator.Error![]u8 { unreachable; }

  /// Appends the non-absolute path from `from` to `to` to the provided array list.
  ///
  /// Other than modifying the provided array list, this is a pure function; the result solely depends on the input
  /// parameters and no file system operations are performed.
  ///
  /// If `from` and `to` each resolve to the same path (after calling `resolveAppend` on each), a zero-length string is
  /// returned.
  ///
  /// See `relativeAppendPosix` and `relativeAppendWindows` for operating system specific details and for how
  /// `environ_map` is used.
  ///
  /// See also:
  /// * `relativeAlloc`
  pub fn relativeAppend(gpa: Allocator, al: *std.ArrayList(u8), cwd: []const u8, environ_map: ?*const std.process.Environ.Map, from: []const u8, to: []const u8) Allocator.Error!void { unreachable; }

  /// Returns the non-absolute path from `from` to `to` according to Windows rules as an allocated slice.
  ///
  /// Other than memory allocation, this is a pure function; the result solely depends on the input parameters.
  ///
  /// If `from` and `to` each resolve to the same path (after calling `resolve` on each), a zero-length string is
  /// returned.
  ///
  /// The result is not guaranteed to be relative, as the paths may be on different volumes. In that case, the result will
  /// be the canonicalized absolute path of `to`.
  ///
  /// Per-drive CWDs are stored in special semi-hidden environment variables of the format `=<drive-letter>:`, e.g. `=C:`.
  /// This type of CWD is purely a shell concept, so there's no guarantee that it'll be set or that it'll even be
  /// accurate. This is the only reason for the `environ_map` parameter. `null` is treated equivalent to the environment
  /// variable missing.
  ///
  /// See also:
  /// `relativeAlloc`
  /// `relativeAppendWindows`
  pub fn relativeAllocWindows(gpa: Allocator, cwd: []const u8, environ_map: ?*const std.process.Environ.Map, from: []const u8, to: []const u8) Allocator.Error![]u8 { unreachable; }

  /// Appends the non-absolute path from `from` to `to` according to Windows rules to the provided array list.
  ///
  /// Other than memory allocation, this is a pure function; the result solely depends on the input parameters.
  ///
  /// If `from` and `to` each resolve to the same path (after calling `resolve` on each), a zero-length string is
  /// returned.
  ///
  /// The result is not guaranteed to be relative, as the paths may be on different volumes. In that case, the result will
  /// be the canonicalized absolute path of `to`.
  ///
  /// Per-drive CWDs are stored in special semi-hidden environment variables of the format `=<drive-letter>:`, e.g. `=C:`.
  /// This type of CWD is purely a shell concept, so there's no guarantee that it'll be set or that it'll even be
  /// accurate. This is the only reason for the `environ_map` parameter. `null` is treated equivalent to the environment
  /// variable missing.
  ///
  /// See also:
  /// `relativeAppend`
  /// `relativeAllocWindows`
  pub fn relativeAppendWindows(gpa: Allocator, al: *std.ArrayList(u8), cwd: []const u8, environ_map: ?*const std.process.Environ.Map, from: []const u8, to: []const u8) Allocator.Error!void { unreachable; }

  /// Returns the non-absolute path from `from` to `to` according to POSIX rules as an allocated slice.
  ///
  /// Other than memory allocation, this is a pure function; the result solely depends on the input parameters.
  ///
  /// If `from` and `to` each resolve to the same path (after calling `resolve` on each), a zero-length string is
  /// returned.
  ///
  /// See also:
  /// * `relativeAlloc`
  /// * `relativeAppendPosix`
  pub fn relativeAllocPosix(gpa: Allocator, cwd: []const u8, from: []const u8, to: []const u8) Allocator.Error![]u8 { unreachable; }

  /// Appends the non-absolute path from `from` to `to` according to POSIX rules to the provided array list.
  ///
  /// Other than modifying the provided array list, this is a pure function; the result solely depends on the input
  /// parameters and it does no file system operations.
  ///
  /// If `from` and `to` each resolve to the same path (after calling `resolveAppend` on each), nothing is appended to the
  /// array list.
  ///
  /// See also:
  /// * `relativeAppend`
  /// * `relativeAllocPosix`
  pub fn relativeAppendPosix(gpa: Allocator, al: *std.ArrayList(u8), cwd: []const u8, from: []const u8, to: []const u8) Allocator.Error!void { unreachable; }

  /// Searches for a file extension separated by a `.` and returns the string after that `.`.
  /// Files that start with `.` and have no other `.` in their name
  /// are considered to have no extension, in which case this returns "".
  /// Examples:
  /// - `"main.zig"`      ⇒ `".zig"`
  /// - `"src/main.zig"`  ⇒ `".zig"`
  /// - `".gitignore"`    ⇒ `""`
  /// - `".image.png"`    ⇒ `".png"`
  /// - `"keep."`         ⇒ `"."`
  /// - `"src.keep.me"`   ⇒ `".me"`
  /// - `"/src/keep.me"`  ⇒ `".me"`
  /// - `"/src/keep.me/"` ⇒ `".me"`
  /// The returned slice is guaranteed to have its pointer within the start and end
  /// pointer address range of `path`, even if it is length zero.
  pub fn extension(path: []const u8) []const u8 { unreachable; }

  /// Returns the last component of this path without its extension (if any):
  /// - "hello/world/lib.tar.gz" ⇒ "lib.tar"
  /// - "hello/world/lib.tar"    ⇒ "lib"
  /// - "hello/world/lib"        ⇒ "lib"
  pub fn stem(path: []const u8) []const u8 { unreachable; }

  /// A path component iterator that can move forwards and backwards.
  /// The 'root' of the path (`/` for POSIX, things like `C:\`, `\\server\share\`, etc
  /// for Windows) is treated specially and will never be returned by any of the
  /// `first`, `last`, `next`, or `previous` functions.
  /// Multiple consecutive path separators are skipped (treated as a single separator)
  /// when iterating.
  /// All returned component names/paths are slices of the original path.
  /// There is no normalization of paths performed while iterating.
  pub fn ComponentIterator(comptime path_type: PathType, comptime T: type) type { unreachable; }

  /// Use `std.fs.path.NativeComponentIterator` from `std.fs.path`. See `path.zig` for the target-specific definition.
  pub const NativeComponentIterator = undefined;

  /// Call `std.fs.path.componentIterator(path: []const u8)`. The result type is `NativeComponentIterator`.
  pub fn componentIterator(path: []const u8) NativeComponentIterator { unreachable; }

  /// Format a path encoded as bytes for display as UTF-8.
  /// Returns a Formatter for the given path. The path will be converted to valid UTF-8
  /// during formatting. This is a lossy conversion if the path contains any ill-formed UTF-8.
  /// Ill-formed UTF-8 byte sequences are replaced by the replacement character (U+FFFD)
  /// according to "U+FFFD Substitution of Maximal Subparts" from Chapter 3 of
  /// the Unicode standard, and as specified by https://encoding.spec.whatwg.org/#utf-8-decoder
  pub const fmtAsUtf8Lossy = std.unicode.fmtUtf8;

  /// Format a path encoded as WTF-16 LE for display as UTF-8.
  /// Return a Formatter for a (potentially ill-formed) UTF-16 LE path.
  /// The path will be converted to valid UTF-8 during formatting. This is
  /// a lossy conversion if the path contains any unpaired surrogates.
  /// Unpaired surrogates are replaced by the replacement character (U+FFFD).
  pub const fmtWtf16LeAsUtf8Lossy = std.unicode.fmtUtf16Le;

  /// Similar to `RTL_PATH_TYPE`, but without the `UNKNOWN` path type.
  pub const Win32PathType = enum {

    /// `\\server\share\foo`
    unc_absolute,

    /// `C:\foo`
    drive_absolute,

    /// `C:foo`
    drive_relative,

    /// `\foo`
    rooted,

    /// `foo`
    relative,

    /// `\\.\foo`, `\\?\foo`
    local_device,

    /// `\\.`, `\\?`
    root_local_device,
  };

  /// Get the path type of a Win32 namespace path.
  /// Similar to `RtlDetermineDosPathNameType_U`.
  /// If `T` is `u16`, then `path` should be encoded as WTF-16LE.
  pub fn getWin32PathType(comptime T: type, path: []const T) Win32PathType { unreachable; }
};

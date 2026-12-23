const std = @import("std");

/// Access `std.process.Environ` after `const std = @import("std");`.
pub const Environ = struct {

  /// Use `std.process.Environ.empty` from `std.process.Environ`. Defined as `.{ .block = .empty }`.
  pub const empty: Environ = .{ .block = .empty };

  /// On WASI without libc, this is `void` because the environment has to be
  /// queried and heap-allocated at runtime.
  ///
  /// On Windows, the memory pointed at by the PEB changes when the environment
  /// is modified, so a long-lived pointer cannot be used. Therefore, on this
  /// operating system `void` is also used.
  pub const Block = undefined;

  /// The `std.process.Environ.GlobalBlock` struct in `std.process.Environ`.
  pub const GlobalBlock = struct {

    /// Field of `std.process.Environ.GlobalBlock` with type `bool`.
    use_global: bool,

    /// Use `std.process.Environ.GlobalBlock.empty` from `std.process.Environ.GlobalBlock`. Defined as `.{ .use_global = false }`.
    pub const empty: GlobalBlock = .{ .use_global = false };

    /// Use `std.process.Environ.GlobalBlock.global` from `std.process.Environ.GlobalBlock`. Defined as `.{ .use_global = true }`.
    pub const global: GlobalBlock = .{ .use_global = true };

    /// Call `std.process.Environ.GlobalBlock.deinit(_: GlobalBlock, _: Allocator)`. The result type is `void {} pub fn isEmpty(block: GlobalBlock) bool`.
    pub fn deinit(_: GlobalBlock, _: Allocator) void {} pub fn isEmpty(block: GlobalBlock) bool { unreachable; }

    /// Call `std.process.Environ.GlobalBlock.isEmpty(block: GlobalBlock)`. The result type is `bool`.
    pub fn isEmpty(block: GlobalBlock) bool { unreachable; }
  };

  /// The `std.process.Environ.PosixBlock` struct in `std.process.Environ`.
  pub const PosixBlock = struct {

    /// Field of `std.process.Environ.PosixBlock` with type `[:null]const ?[*:0]const u8`.
    slice: [:null]const ?[*:0]const u8,

    /// Use `std.process.Environ.PosixBlock.empty` from `std.process.Environ.PosixBlock`. Defined as `.{ .slice = &.{} }`.
    pub const empty: PosixBlock = .{ .slice = &.{} };

    /// Call `std.process.Environ.PosixBlock.deinit(block: PosixBlock, gpa: Allocator)`. The result type is `void`.
    pub fn deinit(block: PosixBlock, gpa: Allocator) void { unreachable; }

    /// Call `std.process.Environ.PosixBlock.isEmpty(block: PosixBlock)`. The result type is `bool`.
    pub fn isEmpty(block: PosixBlock) bool { unreachable; }

    /// The `std.process.Environ.PosixBlock.View` struct in `std.process.Environ.PosixBlock`.
    pub const View = struct {

      /// Field of `std.process.Environ.PosixBlock.View` with type `[]const [*:0]const u8`.
      slice: []const [*:0]const u8,

      /// Call `std.process.Environ.PosixBlock.View.isEmpty(v: View)`. The result type is `bool`.
      pub fn isEmpty(v: View) bool { unreachable; }
    };

    /// Call `std.process.Environ.PosixBlock.view(block: PosixBlock)`. The result type is `View`.
    pub fn view(block: PosixBlock) View { unreachable; }
  };

  /// The `std.process.Environ.WindowsBlock` struct in `std.process.Environ`.
  pub const WindowsBlock = struct {

    /// Field of `std.process.Environ.WindowsBlock` with type `[:0]const u16`.
    slice: [:0]const u16,

    /// Use `std.process.Environ.WindowsBlock.empty` from `std.process.Environ.WindowsBlock`. Defined as `.{ .slice = &.{0} }`.
    pub const empty: WindowsBlock = .{ .slice = &.{0} };

    /// Call `std.process.Environ.WindowsBlock.deinit(block: WindowsBlock, gpa: Allocator)`. The result type is `void`.
    pub fn deinit(block: WindowsBlock, gpa: Allocator) void { unreachable; }

    /// Call `std.process.Environ.WindowsBlock.isEmpty(block: WindowsBlock)`. The result type is `bool`.
    pub fn isEmpty(block: WindowsBlock) bool { unreachable; }

    /// The `std.process.Environ.WindowsBlock.View` struct in `std.process.Environ.WindowsBlock`.
    pub const View = struct {

      /// Field of `std.process.Environ.WindowsBlock.View` with type `[*:0]const u16`.
      ptr: [*:0]const u16,

      /// Call `std.process.Environ.WindowsBlock.View.isEmpty(v: View)`. The result type is `bool`.
      pub fn isEmpty(v: View) bool { unreachable; }
    };

    /// Call `std.process.Environ.WindowsBlock.view(block: WindowsBlock)`. The result type is `View`.
    pub fn view(block: WindowsBlock) View { unreachable; }
  };

  /// Each key and each value are allocated independently and owned by this data structure.
  pub const Map = struct {

    /// Field of `std.process.Environ.Map` with type `ArrayHashMap`.
    array_hash_map: ArrayHashMap,

    /// Field of `std.process.Environ.Map` with type `Allocator`.
    allocator: Allocator,

    /// Use `std.process.Environ.Map.Size` from `std.process.Environ.Map`. Defined as `usize`.
    pub const Size = usize;

    /// The `std.process.Environ.Map.EnvNameHashContext` struct in `std.process.Environ.Map`.
    pub const EnvNameHashContext = struct {

      /// Call `std.process.Environ.Map.EnvNameHashContext.hash(self: @This(), s: []const u8)`. The result type is `u32`.
      pub fn hash(self: @This(), s: []const u8) u32 { unreachable; }

      /// Call `std.process.Environ.Map.EnvNameHashContext.eql(self: @This(), a: []const u8, b: []const u8, b_index: usize)`. The result type is `bool`.
      pub fn eql(self: @This(), a: []const u8, b: []const u8, b_index: usize) bool { unreachable; }
    };

    /// Call `std.process.Environ.Map.validateKeyForPut(key: []const u8)`. The result type is `bool`.
    pub fn validateKeyForPut(key: []const u8) bool { unreachable; }

    /// Call `std.process.Environ.Map.validateKeyForFetch(key: []const u8)`. The result type is `bool`.
    pub fn validateKeyForFetch(key: []const u8) bool { unreachable; }

    /// Create a Map backed by a specific allocator.
    /// That allocator will be used for both backing allocations
    /// and string deduplication.
    pub fn init(allocator: Allocator) Map { unreachable; }

    /// Free the backing storage of the map, as well as all
    /// of the stored keys and values.
    pub fn deinit(self: *Map) void { unreachable; }

    /// Call `std.process.Environ.Map.keys(map: *const Map)`. The result type is `[][]const u8`.
    pub fn keys(map: *const Map) [][]const u8 { unreachable; }

    /// Call `std.process.Environ.Map.values(map: *const Map)`. The result type is `[][]const u8`.
    pub fn values(map: *const Map) [][]const u8 { unreachable; }

    /// Call `std.process.Environ.Map.putPosixBlock(map: *Map, view: PosixBlock.View)`. The result type is `Allocator.Error!void`.
    pub fn putPosixBlock(map: *Map, view: PosixBlock.View) Allocator.Error!void { unreachable; }

    /// Call `std.process.Environ.Map.putWindowsBlock(map: *Map, view: WindowsBlock.View)`. The result type is `Allocator.Error!void`.
    pub fn putWindowsBlock(map: *Map, view: WindowsBlock.View) Allocator.Error!void { unreachable; }

    /// Same as `put` but the key and value become owned by the Map rather
    /// than being copied.
    /// If `putMove` fails, the ownership of key and value does not transfer.
    ///
    /// Asserts that `key` is valid:
    /// - It cannot contain a NUL (`'\x00') byte.
    /// - It must have a length > 0.
    /// - It cannot contain `=`, except on Windows where only the first code point is allowed to be `=`.
    /// - On Windows, it must be valid [WTF-8](https://wtf-8.codeberg.page/).
    pub fn putMove(self: *Map, key: []u8, value: []u8) Allocator.Error!void { unreachable; }

    /// `key` and `value` are copied into the Map.
    ///
    /// Asserts that `key` is valid:
    /// - It cannot contain a NUL (`'\x00') byte.
    /// - It must have a length > 0.
    /// - It cannot contain `=`, except on Windows where only the first code point is allowed to be `=`.
    /// - On Windows, it must be valid [WTF-8](https://wtf-8.codeberg.page/).
    pub fn put(self: *Map, key: []const u8, value: []const u8) Allocator.Error!void { unreachable; }

    /// Find the address of the value associated with a key.
    /// The returned pointer is invalidated if the map resizes.
    /// On Windows, asserts that `key` is valid [WTF-8](https://wtf-8.codeberg.page/).
    pub fn getPtr(self: Map, key: []const u8) ?*[]const u8 { unreachable; }

    /// Return the map's copy of the value associated with
    /// a key.  The returned string is invalidated if this
    /// key is removed from the map.
    /// On Windows, asserts that `key` is valid [WTF-8](https://wtf-8.codeberg.page/).
    pub fn get(self: Map, key: []const u8) ?[]const u8 { unreachable; }

    /// On Windows, asserts that `key` is valid [WTF-8](https://wtf-8.codeberg.page/).
    pub fn contains(m: *const Map, key: []const u8) bool { unreachable; }

    /// If there is an entry with a matching key, it is deleted from the hash
    /// map. The entry is removed from the underlying array by swapping it with
    /// the last element.
    ///
    /// Returns true if an entry was removed, false otherwise.
    ///
    /// This invalidates the value returned by get() for this key.
    /// On Windows, asserts that `key` is valid [WTF-8](https://wtf-8.codeberg.page/).
    pub fn swapRemove(self: *Map, key: []const u8) bool { unreachable; }

    /// If there is an entry with a matching key, it is deleted from the map.
    /// The entry is removed from the underlying array by shifting all elements
    /// forward, thereby maintaining the current ordering.
    ///
    /// Returns true if an entry was removed, false otherwise.
    ///
    /// This invalidates the value returned by get() for this key.
    /// On Windows, asserts that `key` is valid [WTF-8](https://wtf-8.codeberg.page/).
    pub fn orderedRemove(self: *Map, key: []const u8) bool { unreachable; }

    /// Returns the number of KV pairs stored in the map.
    pub fn count(self: Map) Size { unreachable; }

    /// Returns an iterator over entries in the map.
    pub fn iterator(self: *const Map) ArrayHashMap.Iterator { unreachable; }

    /// Returns a full copy of `em` allocated with `gpa`, which is not necessarily
    /// the same allocator used to allocate `em`.
    pub fn clone(m: *const Map, gpa: Allocator) Allocator.Error!Map { unreachable; }

    /// Adds all the key-value pairs from `other` into this `m`.
    pub fn putAll(m: *Map, other: *const Map) Allocator.Error!void { unreachable; }

    /// Set the length to zero, freeing all key and value memory, not freeing
    /// the allocation for the entries.
    pub fn clearRetainingCapacity(m: *Map) void { unreachable; }

    /// Creates a null-delimited environment variable block in the format
    /// expected by POSIX, from a hash map plus options.
    pub fn createPosixBlock(map: *const Map, gpa: Allocator, options: CreatePosixBlockOptions) Allocator.Error!PosixBlock { unreachable; }

    /// Caller owns result.
    pub fn createWindowsBlock(map: *const Map, gpa: Allocator, options: CreateWindowsBlockOptions) error{ OutOfMemory, InvalidWtf8 }!WindowsBlock { unreachable; }
  };

  /// Use `std.process.Environ.CreateMapError` from `std.process.Environ`. See `Environ.zig` for the target-specific definition.
  pub const CreateMapError = undefined;

  /// Allocates a `Map` and copies environment block into it.
  pub fn createMap(env: Environ, allocator: Allocator) CreateMapError!Map { unreachable; }

  /// Use `std.process.Environ.ContainsError` from `std.process.Environ`. See `Environ.zig` for the target-specific definition.
  pub const ContainsError = undefined;

  /// On Windows, if `key` is not valid [WTF-8](https://wtf-8.codeberg.page/),
  /// then `error.InvalidWtf8` is returned.
  ///
  /// See also:
  /// * `createMap`
  /// * `containsConstant`
  /// * `containsUnempty`
  pub fn contains(environ: Environ, gpa: Allocator, key: []const u8) ContainsError!bool { unreachable; }

  /// On Windows, if `key` is not valid [WTF-8](https://wtf-8.codeberg.page/),
  /// then `error.InvalidWtf8` is returned.
  ///
  /// See also:
  /// * `createMap`
  /// * `containsUnemptyConstant`
  /// * `contains`
  pub fn containsUnempty(environ: Environ, gpa: Allocator, key: []const u8) ContainsError!bool { unreachable; }

  /// This function is unavailable on WASI without libc due to the memory
  /// allocation requirement.
  ///
  /// On Windows, `key` must be valid [WTF-8](https://wtf-8.codeberg.page/),
  ///
  /// See also:
  /// * `contains`
  /// * `containsUnemptyConstant`
  /// * `createMap`
  pub fn containsConstant(environ: Environ, comptime key: []const u8) bool { unreachable; }

  /// This function is unavailable on WASI without libc due to the memory
  /// allocation requirement.
  ///
  /// On Windows, `key` must be valid [WTF-8](https://wtf-8.codeberg.page/),
  ///
  /// See also:
  /// * `containsUnempty`
  /// * `containsConstant`
  /// * `createMap`
  pub fn containsUnemptyConstant(environ: Environ, comptime key: []const u8) bool { unreachable; }

  /// This function is unavailable on WASI without libc due to the memory
  /// allocation requirement.
  ///
  /// See also:
  /// * `getWindows`
  /// * `createMap`
  pub fn getPosix(environ: Environ, key: []const u8) ?[:0]const u8 { unreachable; }

  /// Windows-only. Get an environment variable with a null-terminated, WTF-16
  /// encoded name.
  ///
  /// This function performs a Unicode-aware case-insensitive lookup using
  /// RtlEqualUnicodeString.
  ///
  /// See also:
  /// * `createMap`
  /// * `containsConstant`
  /// * `contains`
  pub fn getWindows(environ: Environ, key: [*:0]const u16) ?[:0]const u16 { unreachable; }

  /// Use `std.process.Environ.GetAllocError` from `std.process.Environ`. See `Environ.zig` for the target-specific definition.
  pub const GetAllocError = undefined;

  /// Caller owns returned memory.
  ///
  /// On Windows:
  /// * If `key` is not valid [WTF-8](https://wtf-8.codeberg.page/), then
  ///   `error.InvalidWtf8` is returned.
  /// * The returned value is encoded as [WTF-8](https://wtf-8.codeberg.page/).
  ///
  /// On other platforms, the value is an opaque sequence of bytes with no
  /// particular encoding.
  ///
  /// See also:
  /// * `createMap`
  pub fn getAlloc(environ: Environ, gpa: Allocator, key: []const u8) GetAllocError![]u8 { unreachable; }

  /// The `std.process.Environ.CreatePosixBlockOptions` struct in `std.process.Environ`.
  pub const CreatePosixBlockOptions = struct {

    /// `null` means to leave the `ZIG_PROGRESS` environment variable unmodified.
    /// If non-null, negative means to remove the environment variable, and >= 0
    /// means to provide it with the given integer.
    zig_progress_fd: ?i32,
  };

  /// Creates a null-delimited environment variable block in the format expected
  /// by POSIX, from a different one.
  pub fn createPosixBlock(existing: Environ, gpa: Allocator, options: CreatePosixBlockOptions) Allocator.Error!PosixBlock { unreachable; }

  /// The `std.process.Environ.CreateWindowsBlockOptions` struct in `std.process.Environ`.
  pub const CreateWindowsBlockOptions = struct {

    /// `null` means to leave the `ZIG_PROGRESS` environment variable unmodified.
    /// If non-null, `std.os.windows.INVALID_HANDLE_VALUE` means to remove the
    /// environment variable, otherwise provide it with the given handle as an integer.
    zig_progress_handle: ?std.os.windows.HANDLE,
  };

  /// Creates a null-delimited environment variable block in the format expected
  /// by POSIX, from a different one.
  pub fn createWindowsBlock(existing: Environ, gpa: Allocator, options: CreateWindowsBlockOptions) Allocator.Error!WindowsBlock { unreachable; }
};

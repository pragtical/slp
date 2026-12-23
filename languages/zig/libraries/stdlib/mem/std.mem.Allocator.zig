const std = @import("std");

/// The standard memory allocation interface.
pub const Allocator = struct {

  /// Use `std.mem.Allocator.Error` from `std.mem.Allocator`. Defined as `error{OutOfMemory}`.
  pub const Error = error{OutOfMemory};

  /// Use `std.mem.Allocator.Log2Align` from `std.mem.Allocator`. Defined as `math.Log2Int(usize)`.
  pub const Log2Align = math.Log2Int(usize);

  /// The `std.mem.Allocator.VTable` struct in `std.mem.Allocator`.
  pub const VTable = struct {

    /// Return a pointer to `len` bytes with specified `alignment`, or return
    /// `null` indicating the allocation failed.
    ///
    /// `new_len` must be greater than zero.
    ///
    /// `ret_addr` is optionally provided as the first return address of the
    /// allocation call stack. If the value is `0` it means no return address
    /// has been provided.
    alloc: *const fn (*anyopaque, len: usize, alignment: Alignment, ret_addr: usize) ?[*]u8,

    /// Attempt to expand or shrink memory in place.
    ///
    /// `memory.len` must equal the length requested from the most recent
    /// successful call to `alloc`, `resize`, or `remap`. `alignment` must
    /// equal the same value that was passed as the `alignment` parameter to
    /// the original `alloc` call.
    ///
    /// A result of `true` indicates the resize was successful and the
    /// allocation now has the same address but a size of `new_len`. `false`
    /// indicates the resize could not be completed without moving the
    /// allocation to a different address.
    ///
    /// `new_len` must be greater than zero.
    ///
    /// `ret_addr` is optionally provided as the first return address of the
    /// allocation call stack. If the value is `0` it means no return address
    /// has been provided.
    resize: *const fn (*anyopaque, memory: []u8, alignment: Alignment, new_len: usize, ret_addr: usize) bool,

    /// Attempt to expand or shrink memory, allowing relocation.
    ///
    /// `memory.len` must equal the length requested from the most recent
    /// successful call to `alloc`, `resize`, or `remap`. `alignment` must
    /// equal the same value that was passed as the `alignment` parameter to
    /// the original `alloc` call.
    ///
    /// A non-`null` return value indicates the resize was successful. The
    /// allocation may have same address, or may have been relocated. In either
    /// case, the allocation now has size of `new_len`. A `null` return value
    /// indicates that the resize would be equivalent to allocating new memory,
    /// copying the bytes from the old memory, and then freeing the old memory.
    /// In such case, it is more efficient for the caller to perform the copy.
    ///
    /// `new_len` must be greater than zero.
    ///
    /// `ret_addr` is optionally provided as the first return address of the
    /// allocation call stack. If the value is `0` it means no return address
    /// has been provided.
    remap: *const fn (*anyopaque, memory: []u8, alignment: Alignment, new_len: usize, ret_addr: usize) ?[*]u8,

    /// Free and invalidate a region of memory.
    ///
    /// `memory.len` must equal the length requested from the most recent
    /// successful call to `alloc`, `resize`, or `remap`. `alignment` must
    /// equal the same value that was passed as the `alignment` parameter to
    /// the original `alloc` call.
    ///
    /// `ret_addr` is optionally provided as the first return address of the
    /// allocation call stack. If the value is `0` it means no return address
    /// has been provided.
    free: *const fn (*anyopaque, memory: []u8, alignment: Alignment, ret_addr: usize) void,
  };

  /// Call `std.mem.Allocator.noAlloc(self: *anyopaque, len: usize, alignment: Alignment, ret_addr: usize)`. The result type is `?[*]u8`.
  pub fn noAlloc(self: *anyopaque, len: usize, alignment: Alignment, ret_addr: usize) ?[*]u8 { unreachable; }

  /// Call `std.mem.Allocator.noResize(self: *anyopaque, memory: []u8, alignment: Alignment, new_len: usize, ret_addr: usize)`. The result type is `bool`.
  pub fn noResize(self: *anyopaque, memory: []u8, alignment: Alignment, new_len: usize, ret_addr: usize) bool { unreachable; }

  /// Call `std.mem.Allocator.noRemap(self: *anyopaque, memory: []u8, alignment: Alignment, new_len: usize, ret_addr: usize)`. The result type is `?[*]u8`.
  pub fn noRemap(self: *anyopaque, memory: []u8, alignment: Alignment, new_len: usize, ret_addr: usize) ?[*]u8 { unreachable; }

  /// Call `std.mem.Allocator.noFree(self: *anyopaque, memory: []u8, alignment: Alignment, ret_addr: usize)`. The result type is `void`.
  pub fn noFree(self: *anyopaque, memory: []u8, alignment: Alignment, ret_addr: usize) void { unreachable; }

  /// This function is not intended to be called except from within the
  /// implementation of an `Allocator`.
  pub fn rawAlloc(a: Allocator, len: usize, alignment: Alignment, ret_addr: usize) ?[*]u8 { unreachable; }

  /// This function is not intended to be called except from within the
  /// implementation of an `Allocator`.
  pub fn rawResize(a: Allocator, memory: []u8, alignment: Alignment, new_len: usize, ret_addr: usize) bool { unreachable; }

  /// This function is not intended to be called except from within the
  /// implementation of an `Allocator`.
  pub fn rawRemap(a: Allocator, memory: []u8, alignment: Alignment, new_len: usize, ret_addr: usize) ?[*]u8 { unreachable; }

  /// This function is not intended to be called except from within the
  /// implementation of an `Allocator`.
  pub fn rawFree(a: Allocator, memory: []u8, alignment: Alignment, ret_addr: usize) void { unreachable; }

  /// Returns a pointer to undefined memory.
  /// Call `destroy` with the result to free the memory.
  pub fn create(a: Allocator, comptime T: type) Error!*T { unreachable; }

  /// Call `std.mem.Allocator.alignedCreate(self: Allocator, comptime T: type, comptime alignment: ?Alignment)`. The result type is `Error!*align(if (alignment) |a| a.toByteUnits() else @alignOf(T)) T`.
  pub fn alignedCreate(self: Allocator, comptime T: type, comptime alignment: ?Alignment) Error!*align(if (alignment) |a| a.toByteUnits() else @alignOf(T)) T { unreachable; }

  /// Call `std.mem.Allocator.createAdvancedWithRetAddr(self: Allocator, comptime T: type, comptime alignment: ?Alignment, return_address: usize)`. The result type is `Error!*align(if (alignment) |a| a.toByteUnits() else @alignOf(T)) T`.
  pub fn createAdvancedWithRetAddr(self: Allocator, comptime T: type, comptime alignment: ?Alignment, return_address: usize) Error!*align(if (alignment) |a| a.toByteUnits() else @alignOf(T)) T { unreachable; }

  /// `ptr` should be the return value of `create`, or otherwise
  /// have the same address and alignment property.
  pub fn destroy(self: Allocator, ptr: anytype) void { unreachable; }

  /// Allocates an array of `n` items of type `T` and sets all the
  /// items to `undefined`. Depending on the Allocator
  /// implementation, it may be required to call `free` once the
  /// memory is no longer needed, to avoid a resource leak. If the
  /// `Allocator` implementation is unknown, then correct code will
  /// call `free` when done.
  ///
  /// For allocating a single item, see `create`.
  pub fn alloc(self: Allocator, comptime T: type, n: usize) Error![]T { unreachable; }

  /// Call `std.mem.Allocator.allocWithOptions(self: Allocator, comptime Elem: type, n: usize, comptime optional_alignment: ?Alignment, comptime optional_sentinel: ?Elem)`. The result type is `Error!AllocWithOptionsPayload(Elem, optional_alignment, optional_sentinel)`.
  pub fn allocWithOptions(self: Allocator, comptime Elem: type, n: usize, comptime optional_alignment: ?Alignment, comptime optional_sentinel: ?Elem) Error!AllocWithOptionsPayload(Elem, optional_alignment, optional_sentinel) { unreachable; }

  /// Call `std.mem.Allocator.allocWithOptionsRetAddr(self: Allocator, comptime Elem: type, n: usize, comptime optional_alignment: ?Alignment, comptime optional_sentinel: ?Elem, return_address: usize)`. The result type is `Error!AllocWithOptionsPayload(Elem, optional_alignment, optional_sentinel)`.
  pub fn allocWithOptionsRetAddr(self: Allocator, comptime Elem: type, n: usize, comptime optional_alignment: ?Alignment, comptime optional_sentinel: ?Elem, return_address: usize) Error!AllocWithOptionsPayload(Elem, optional_alignment, optional_sentinel) { unreachable; }

  /// Allocates an array of `n + 1` items of type `T` and sets the first `n`
  /// items to `undefined` and the last item to `sentinel`. Depending on the
  /// Allocator implementation, it may be required to call `free` once the
  /// memory is no longer needed, to avoid a resource leak. If the
  /// `Allocator` implementation is unknown, then correct code will
  /// call `free` when done.
  ///
  /// For allocating a single item, see `create`.
  pub fn allocSentinel(self: Allocator, comptime Elem: type, n: usize, comptime sentinel: Elem) Error![:sentinel]Elem { unreachable; }

  /// Call `std.mem.Allocator.alignedAlloc(self: Allocator, comptime T: type, comptime alignment: ?Alignment, n: usize)`. The result type is `Error![]align(if (alignment) |a| a.toByteUnits() else @alignOf(T)) T`.
  pub fn alignedAlloc(self: Allocator, comptime T: type, comptime alignment: ?Alignment, n: usize) Error![]align(if (alignment) |a| a.toByteUnits() else @alignOf(T)) T { unreachable; }

  /// Call `std.mem.Allocator.allocAdvancedWithRetAddr(self: Allocator, comptime T: type, comptime alignment: ?Alignment, n: usize, return_address: usize)`. The result type is `Error![]align(if (alignment) |a| a.toByteUnits() else @alignOf(T)) T`.
  pub fn allocAdvancedWithRetAddr(self: Allocator, comptime T: type, comptime alignment: ?Alignment, n: usize, return_address: usize) Error![]align(if (alignment) |a| a.toByteUnits() else @alignOf(T)) T { unreachable; }

  /// Call `std.mem.Allocator.allocBytesAligned(self: Allocator, comptime alignment: Alignment, byte_count: usize, return_address: usize)`. The result type is `Error![*]align(alignment.toByteUnits()) u8`.
  pub fn allocBytesAligned(self: Allocator, comptime alignment: Alignment, byte_count: usize, return_address: usize) Error![*]align(alignment.toByteUnits()) u8 { unreachable; }

  /// Request to modify the size of an allocation.
  ///
  /// It is guaranteed to not move the pointer, however the allocator
  /// implementation may refuse the resize request by returning `false`.
  ///
  /// `allocation` may be an empty slice, in which case `false` is returned,
  /// unless `new_len` is also 0, in which case `true` is returned.
  ///
  /// `new_len` may be zero, in which case the allocation is freed.
  pub fn resize(self: Allocator, allocation: anytype, new_len: usize) bool { unreachable; }

  /// Request to modify the size of an allocation, allowing relocation.
  ///
  /// A non-`null` return value indicates the resize was successful. The
  /// allocation may have same address, or may have been relocated. In either
  /// case, the allocation now has size of `new_len`. A `null` return value
  /// indicates that the resize would be equivalent to allocating new memory,
  /// copying the bytes from the old memory, and then freeing the old memory.
  /// In such case, it is more efficient for the caller to perform those
  /// operations.
  ///
  /// `allocation` may be an empty slice, in which case `null` is returned,
  /// unless `new_len` is also 0, in which case `allocation` is returned.
  ///
  /// `new_len` may be zero, in which case the allocation is freed.
  ///
  /// If the allocation's elements' type is zero bytes sized, `allocation.len` is set to `new_len`.
  pub fn remap(self: Allocator, allocation: anytype, new_len: usize) ?Slice(AbsorbSentinel(@TypeOf(allocation))) { unreachable; }

  /// This function requests a new size for an existing allocation, which
  /// can be larger, smaller, or the same size as the old memory allocation.
  /// The result is an array of `new_n` items of the same type as the existing
  /// allocation.
  ///
  /// If `new_n` is 0, this is the same as `free` and it always succeeds.
  ///
  /// `old_mem` may have length zero, which makes a new allocation.
  ///
  /// This function only fails on out-of-memory conditions, unlike:
  /// * `remap` which returns `null` when the `Allocator` implementation cannot
  ///   do the realloc more efficiently than the caller
  /// * `resize` which returns `false` when the `Allocator` implementation cannot
  ///   change the size without relocating the allocation.
  pub fn realloc(self: Allocator, old_mem: anytype, new_n: usize) Error!Slice(AbsorbSentinel(@TypeOf(old_mem))) { unreachable; }

  /// Call `std.mem.Allocator.reallocAdvanced(self: Allocator, old_mem: anytype, new_n: usize, return_address: usize)`. The result type is `Error!Slice(AbsorbSentinel(@TypeOf(old_mem)))`.
  pub fn reallocAdvanced(self: Allocator, old_mem: anytype, new_n: usize, return_address: usize) Error!Slice(AbsorbSentinel(@TypeOf(old_mem))) { unreachable; }

  /// Free an array allocated with `alloc`.
  /// If memory has length 0, free is a no-op.
  /// To free a single item, see `destroy`.
  pub fn free(self: Allocator, memory: anytype) void { unreachable; }

  /// Copies `m` to newly allocated memory. Caller owns the memory.
  pub fn dupe(allocator: Allocator, comptime T: type, m: []const T) Error![]T { unreachable; }

  /// Copies `m` to newly allocated memory, with a sentinel-terminated element. Caller owns the memory.
  pub fn dupeSentinel(allocator: Allocator, comptime T: type, m: []const T, comptime sentinel: T) Error![:sentinel]T { unreachable; }

  /// Allocates a formatted string which is returned on success.
  ///
  /// Returned slice can be deallocated with `free`. If an arena-style allocator
  /// is used instead, such as `std.heap.ArenaAllocator`, then no call to `free`
  /// is necessary.
  ///
  /// See `std.Io.Writer.print`.
  pub fn print(a: Allocator, comptime format: []const u8, args: anytype) Error![]u8 { unreachable; }

  /// Like `print` but returned slice has the provided sentinel.
  ///
  /// Returned slice can be deallocated with `free`. If an arena-style allocator
  /// is used instead, such as `std.heap.ArenaAllocator`, then no call to `free`
  /// is necessary. Illegal behavior occurs if the returned slice is type-coerced
  /// to a slice without the sentinel and then passed to `free`.
  pub fn printSentinel(a: Allocator, comptime format: []const u8, args: anytype, comptime sentinel: u8) Allocator.Error![:sentinel]u8 { unreachable; }

  /// An allocator that always fails to allocate.
  pub const failing: Allocator = undefined;
};

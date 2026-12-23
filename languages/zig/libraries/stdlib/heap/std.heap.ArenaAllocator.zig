const std = @import("std");

/// This allocator takes an existing allocator, wraps it, and provides an interface where
/// you can allocate and then free it all together. Calls to free an individual item only
/// free the item if it was the most recent allocation, otherwise calls to free do
/// nothing.
///
/// The `Allocator` implementation provided is threadsafe, given that `child_allocator`
/// is threadsafe as well.
pub const ArenaAllocator = struct {

  /// Inner state of ArenaAllocator. Can be stored rather than the entire ArenaAllocator
  /// as a memory-saving optimization.
  ///
  /// Default initialization of this struct is deprecated; use `init` instead.
  pub const State = struct {

    /// Field of `std.heap.ArenaAllocator.State` with type `?*Node`. Defaults to `null`.
    used_list: ?*Node,

    /// Field of `std.heap.ArenaAllocator.State` with type `?*Node`. Defaults to `null`.
    free_list: ?*Node,

    /// Use `std.heap.ArenaAllocator.State.init` from `std.heap.ArenaAllocator.State`. See `ArenaAllocator.zig` for the target-specific definition.
    pub const init: State = undefined;

    /// Call `std.heap.ArenaAllocator.State.promote(state: State, child_allocator: Allocator)`. The result type is `ArenaAllocator`.
    pub fn promote(state: State, child_allocator: Allocator) ArenaAllocator { unreachable; }
  };

  /// Call `std.heap.ArenaAllocator.allocator(arena: *ArenaAllocator)`. The result type is `Allocator`.
  pub fn allocator(arena: *ArenaAllocator) Allocator { unreachable; }

  /// Call `std.heap.ArenaAllocator.init(child_allocator: Allocator)`. The result type is `ArenaAllocator`.
  pub fn init(child_allocator: Allocator) ArenaAllocator { unreachable; }

  /// Not threadsafe.
  pub fn deinit(arena: ArenaAllocator) void { unreachable; }

  /// Queries the current memory use of this arena.
  /// This will **not** include the storage required for internal keeping.
  ///
  /// Not threadsafe.
  pub fn queryCapacity(arena: ArenaAllocator) usize { unreachable; }

  /// The `std.heap.ArenaAllocator.ResetMode` union in `std.heap.ArenaAllocator`.
  pub const ResetMode = union {

    /// Releases all allocated memory in the arena.
    free_all,

    /// This will pre-heat the arena for future allocations by allocating a
    /// large enough buffer for all previously done allocations.
    /// Preheating will speed up the allocation process by invoking the backing allocator
    /// less often than before. If `reset()` is used in a loop, this means that after the
    /// biggest operation, no memory allocations are performed anymore.
    retain_capacity,

    /// This is the same as `retain_capacity`, but the memory will be shrunk to
    /// this value if it exceeds the limit.
    retain_with_limit,
  };

  /// Resets the arena allocator and frees all allocated memory.
  ///
  /// `mode` defines how the currently allocated memory is handled.
  /// See the variant documentation for `ResetMode` for the effects of each mode.
  ///
  /// The function will return whether the reset operation was successful or not.
  /// If the reallocation  failed `false` is returned. The arena will still be fully
  /// functional in that case, all memory is released. Future allocations just might
  /// be slower.
  ///
  /// Not threadsafe.
  ///
  /// NOTE: If `mode` is `free_all`, the function will always return `true`.
  pub fn reset(arena: *ArenaAllocator, mode: ResetMode) bool { unreachable; }
};

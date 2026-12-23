const std = @import("std");

/// Provides the following guarantees:
/// * `deinit` reports all leaks and frees all backing memory.
/// * All allocation mismatches result in either a panic or segmentation fault.
/// * Allocations from other `SafeAllocator` instances cause a panic (if `Options.canary` differ).
/// * Double frees and operation (resize, remap, and free) races panic or segmentation fault.
///
/// Given the backing allocator does not reuse memory, this does not reuse memory either and
/// * Most writes after free will segmentation fault or are eventually detected and panic.
///
/// Thread-safe
pub const SafeAllocator = struct {

  /// The `std.heap.SafeAllocator.Options` struct in `std.heap.SafeAllocator`.
  pub const Options = struct {

    /// Field of `std.heap.SafeAllocator.Options` with type `usize`. Defaults to `if (is_debug and std.debug.sys_can_stack_trace) 7 else 0`.
    stack_trace_frames: usize,

    /// Field of `std.heap.SafeAllocator.Options` with type `bool`. Defaults to `is_debug`.
    check_write_after_free: bool,

    /// A unique value used to check that allocations created by other
    /// `SafeAllocator` instances are not passed to this one.
    canary: u32,

    /// Controls the block size and alignment of allocation buckets.
    ///
    /// Changing this is useful to save memory if the backing allocator offers better granuality,
    /// or if the backing allocator has a limit on active allocations, however decreasing this
    /// can harm performance.
    ///
    /// Asserted to be >= 8
    bucket_size_log2: u5,

    /// Controls the block size of internal metadata.
    ///
    /// Changing this is useful to save memory if the backing allocator offers better granuality,
    /// or if the backing allocator has a limit on active allocations, however decreasing this
    /// can harm performance.
    ///
    /// Asserted to be >= 8
    block_size_log2: u5,
  };

  /// Call `std.heap.SafeAllocator.init(backing: mem.Allocator, options: Options)`. The result type is `SafeAllocator`.
  pub fn init(backing: mem.Allocator, options: Options) SafeAllocator { unreachable; }

  /// Returns the number of leaks
  pub fn deinit(s: *SafeAllocator) usize { unreachable; }

  /// Same as `deinit`, expect if `log` is `false`, it will not log leaks.
  pub fn deinitLog(s: *SafeAllocator, log: bool) usize { unreachable; }

  /// Returned allocator is thread-safe
  pub fn allocator(s: *SafeAllocator) mem.Allocator { unreachable; }
};

const std = @import("std");

/// Allocator that fails after N allocations, useful for making sure out of
/// memory conditions are handled correctly.
pub const FailingAllocator = struct {

  /// The `std.testing.FailingAllocator.Config` struct in `std.testing.FailingAllocator`.
  pub const Config = struct {

    /// The number of successful allocations you can expect from this allocator.
    /// The next allocation will fail.
    fail_index: usize,

    /// Number of successful resizes to expect from this allocator. The next resize will fail.
    resize_fail_index: usize,
  };

  /// Call `std.testing.FailingAllocator.init(internal_allocator: mem.Allocator, config: Config)`. The result type is `FailingAllocator`.
  pub fn init(internal_allocator: mem.Allocator, config: Config) FailingAllocator { unreachable; }

  /// Call `std.testing.FailingAllocator.allocator(self: *FailingAllocator)`. The result type is `mem.Allocator`.
  pub fn allocator(self: *FailingAllocator) mem.Allocator { unreachable; }

  /// Only valid once `has_induced_failure == true`
  pub fn getStackTrace(self: *FailingAllocator) std.debug.StackTrace { unreachable; }
};

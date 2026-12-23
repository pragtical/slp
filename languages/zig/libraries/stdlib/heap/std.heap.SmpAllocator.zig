const std = @import("std");

/// An allocator that is designed for ReleaseFast optimization mode, with
/// multi-threading enabled.
///
/// This allocator is a singleton; it uses global state and only one should be
/// instantiated for the entire process.
///
/// ## Basic Design
///
/// Each thread gets a separate freelist, however, the data must be recoverable
/// when the thread exits. We do not directly learn when a thread exits, so
/// occasionally, one thread must attempt to reclaim another thread's
/// resources.
///
/// Above a certain size, those allocations are memory mapped directly, with no
/// storage of allocation metadata. This works because the implementation
/// refuses resizes that would move an allocation from small category to large
/// category or vice versa.
///
/// Each allocator operation checks the thread identifier from a threadlocal
/// variable to find out which metadata in the global state to access, and
/// attempts to grab its lock. This will usually succeed without contention,
/// unless another thread has been assigned the same id. In the case of such
/// contention, the thread moves on to the next thread metadata slot and
/// repeats the process of attempting to obtain the lock.
///
/// By limiting the thread-local metadata array to the same number as the CPU
/// count, ensures that as threads are created and destroyed, they cycle
/// through the full set of freelists.
pub const SmpAllocator = struct {

  /// Use `std.heap.SmpAllocator.vtable` from `std.heap.SmpAllocator`. See `SmpAllocator.zig` for the target-specific definition.
  pub const vtable: Allocator.VTable = undefined;
};

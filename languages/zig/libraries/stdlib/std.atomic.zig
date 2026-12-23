const std = @import("std");

/// Access `std.atomic` after `const std = @import("std");`.
pub const atomic = struct {

  /// This is a thin wrapper around a primitive value to prevent accidental data races.
  pub fn Value(comptime T: type) type { unreachable; }

  /// Signals to the processor that the caller is inside a busy-wait spin-loop.
  pub fn spinLoopHint() void { unreachable; }

  /// Call `std.atomic.cacheLineForCpu(cpu: std.Target.Cpu)`. The result type is `u16`.
  pub fn cacheLineForCpu(cpu: std.Target.Cpu) u16 { unreachable; }

  /// The estimated size of the CPU's cache line when atomically updating memory.
  /// Add this much padding or align to this boundary to avoid atomically-updated
  /// memory from forcing cache invalidations on near, but non-atomic, memory.
  ///
  /// https://en.wikipedia.org/wiki/False_sharing
  /// https://github.com/golang/go/search?q=CacheLinePadSize
  pub const cache_line: comptime_int = cacheLineForCpu(builtin.cpu);

  /// A lock-free single-owner resource.
  pub const Mutex = enum {

    /// Use `.unlocked` when a `std.atomic.Mutex` value is expected.
    unlocked,

    /// Use `.locked` when a `std.atomic.Mutex` value is expected.
    locked,

    /// Call `std.atomic.Mutex.tryLock(m: *Mutex)`. The result type is `bool`.
    pub fn tryLock(m: *Mutex) bool { unreachable; }

    /// Call `std.atomic.Mutex.unlock(m: *Mutex)`. The result type is `void`.
    pub fn unlock(m: *Mutex) void { unreachable; }
  };
};

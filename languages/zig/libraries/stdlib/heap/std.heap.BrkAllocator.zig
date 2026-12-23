const std = @import("std");

/// Supports single-threaded targets that have a sbrk-like primitive which includes
/// Linux and WebAssembly.
///
/// On Linux, assumes exclusive access to the brk syscall.
pub const BrkAllocator = struct {

  /// Use `std.heap.BrkAllocator.vtable` from `std.heap.BrkAllocator`. See `BrkAllocator.zig` for the target-specific definition.
  pub const vtable: Allocator.VTable = undefined;

  /// Use `std.heap.BrkAllocator.Error` from `std.heap.BrkAllocator`. Defined as `Allocator.Error`.
  pub const Error = Allocator.Error;
};

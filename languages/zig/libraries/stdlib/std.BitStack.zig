const std = @import("std");

/// Effectively a stack of u1 values implemented using ArrayList(u8).
pub const BitStack = struct {

  /// Call `std.BitStack.init(allocator: Allocator)`. The result type is `@This()`.
  pub fn init(allocator: Allocator) @This() { unreachable; }

  /// Call `std.BitStack.deinit(self: *@This())`. The result type is `void`.
  pub fn deinit(self: *@This()) void { unreachable; }

  /// Call `std.BitStack.ensureTotalCapacity(self: *@This(), bit_capacity: usize)`. The result type is `Allocator.Error!void`.
  pub fn ensureTotalCapacity(self: *@This(), bit_capacity: usize) Allocator.Error!void { unreachable; }

  /// Call `std.BitStack.push(self: *@This(), b: u1)`. The result type is `Allocator.Error!void`.
  pub fn push(self: *@This(), b: u1) Allocator.Error!void { unreachable; }

  /// Call `std.BitStack.peek(self: *const @This())`. The result type is `u1`.
  pub fn peek(self: *const @This()) u1 { unreachable; }

  /// Call `std.BitStack.pop(self: *@This())`. The result type is `u1`.
  pub fn pop(self: *@This()) u1 { unreachable; }

  /// Standalone function for working with a fixed-size buffer.
  pub fn pushWithStateAssumeCapacity(buf: []u8, bit_len: *usize, b: u1) void { unreachable; }

  /// Standalone function for working with a fixed-size buffer.
  pub fn peekWithState(buf: []const u8, bit_len: usize) u1 { unreachable; }

  /// Standalone function for working with a fixed-size buffer.
  pub fn popWithState(buf: []const u8, bit_len: *usize) u1 { unreachable; }
};

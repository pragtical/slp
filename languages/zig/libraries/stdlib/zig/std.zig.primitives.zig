const std = @import("std");

/// Access `std.zig.primitives` after `const std = @import("std");`.
pub const primitives = struct {

  /// Set of primitive type and value names.
  /// Does not include `_` or integer type names.
  pub const names = undefined;

  /// Returns true if a name matches a primitive type or value, excluding `_`.
  /// Integer type names like `u8` or `i32` are only matched for syntax,
  /// so this will still return true when they have an oversized bit count
  /// or leading zeroes.
  pub fn isPrimitive(name: []const u8) bool { unreachable; }
};

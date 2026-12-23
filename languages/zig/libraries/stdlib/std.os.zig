const std = @import("std");

/// Access `std.os` after `const std = @import("std");`.
pub const os = struct {

  /// Returns whether the Zig standard library requires libc in order to interface
  /// with the operating system on the given target.
  pub fn targetRequiresLibC(target: *const std.Target) bool { unreachable; }

  /// Returns whether the Zig standard library requires libc in order to interface
  /// with the operating system on the current target.
  pub fn requiresLibC() bool { unreachable; }
};

const std = @import("std");

/// Access `std.Io.fiber` after `const std = @import("std");`.
pub const fiber = struct {

  /// Use `std.Io.fiber.supported` from `std.Io.fiber`. See `fiber.zig` for the target-specific definition.
  pub const supported = undefined;

  /// Stores the cpu state of an inactive fiber.
  pub const Context = undefined;

  /// Use `std.Io.fiber.Switch` from `std.Io.fiber`. Defined as `extern struct { old: *Context, new: *Context }`.
  pub const Switch = extern struct { old: *Context, new: *Context };

  /// Fills `s.old` with the current cpu state, and restores the cpu state stored in `s.new`.
  pub fn contextSwitch(s: *const Switch) *const Switch { unreachable; }
};

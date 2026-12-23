const std = @import("std");

/// Access `std.lang.assembly` after `const std = @import("std");`.
pub const assembly = struct {

  /// Use `std.lang.assembly.Clobbers` from `std.lang.assembly`. See `assembly.zig` for the target-specific definition.
  pub const Clobbers = undefined;
};

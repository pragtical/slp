const std = @import("std");

/// Access `std.process.Preopens` after `const std = @import("std");`.
pub const Preopens = struct {

  /// Use `std.process.Preopens.empty` from `std.process.Preopens`. See `Preopens.zig` for the target-specific definition.
  pub const empty: Preopens = undefined;

  /// Use `std.process.Preopens.Map` from `std.process.Preopens`. See `Preopens.zig` for the target-specific definition.
  pub const Map = undefined;

  /// The `std.process.Preopens.Resource` union in `std.process.Preopens`.
  pub const Resource = union {

    /// Use `.file` when a `std.process.Preopens.Resource` value is expected.
    file,

    /// Use `.dir` when a `std.process.Preopens.Resource` value is expected.
    dir,
  };

  /// Call `std.process.Preopens.get(p: *const Preopens, name: []const u8)`. The result type is `?Resource`.
  pub fn get(p: *const Preopens, name: []const u8) ?Resource { unreachable; }

  /// Use `std.process.Preopens.InitError` from `std.process.Preopens`. Defined as `Allocator.Error || error{Unexpected}`.
  pub const InitError = Allocator.Error || error{Unexpected};

  /// Call `std.process.Preopens.init(arena: Allocator)`. The result type is `InitError!Preopens`.
  pub fn init(arena: Allocator) InitError!Preopens { unreachable; }
};

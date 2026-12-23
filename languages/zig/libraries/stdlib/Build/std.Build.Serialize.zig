const std = @import("std");

/// Logic that transforms `Build` into `Configuration`.
pub const Serialize = struct {

  /// Call `std.Build.Serialize.write(b: *std.Build, wc: *Configuration.Wip, writer: *std.Io.Writer)`. The result type is `!void`.
  pub fn write(b: *std.Build, wc: *Configuration.Wip, writer: *std.Io.Writer) !void { unreachable; }

  /// Call `std.Build.Serialize.systemIntegrationOptions(graph: *std.Build.Graph, wc: *Configuration.Wip)`. The result type is `Allocator.Error!void`.
  pub fn systemIntegrationOptions(graph: *std.Build.Graph, wc: *Configuration.Wip) Allocator.Error!void { unreachable; }

  /// Call `std.Build.Serialize.packageOptions(b: *std.Build, wc: *Configuration.Wip)`. The result type is `Allocator.Error!void`.
  pub fn packageOptions(b: *std.Build, wc: *Configuration.Wip) Allocator.Error!void { unreachable; }
};

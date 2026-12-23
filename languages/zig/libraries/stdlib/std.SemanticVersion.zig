const std = @import("std");

/// A software version formatted according to the Semantic Versioning 2.0.0 specification.
///
/// See: https://semver.org
pub const SemanticVersion = struct {

  /// The `std.SemanticVersion.Range` struct in `std.SemanticVersion`.
  pub const Range = struct {

    /// Field of `std.SemanticVersion.Range` with type `Version`.
    min: Version,

    /// Field of `std.SemanticVersion.Range` with type `Version`.
    max: Version,

    /// Call `std.SemanticVersion.Range.includesVersion(self: Range, ver: Version)`. The result type is `bool`.
    pub fn includesVersion(self: Range, ver: Version) bool { unreachable; }

    /// Checks if system is guaranteed to be at least `version` or older than `version`.
    /// Returns `null` if a runtime check is required.
    pub fn isAtLeast(self: Range, ver: Version) ?bool { unreachable; }
  };

  /// Call `std.SemanticVersion.order(lhs: Version, rhs: Version)`. The result type is `std.math.Order`.
  pub fn order(lhs: Version, rhs: Version) std.math.Order { unreachable; }

  /// Call `std.SemanticVersion.parse(text: []const u8)`. The result type is `!Version`.
  pub fn parse(text: []const u8) !Version { unreachable; }

  /// Call `std.SemanticVersion.format(self: Version, w: *std.Io.Writer)`. The result type is `std.Io.Writer.Error!void`.
  pub fn format(self: Version, w: *std.Io.Writer) std.Io.Writer.Error!void { unreachable; }
};

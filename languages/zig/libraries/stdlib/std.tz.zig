const std = @import("std");

/// The Time Zone Information Format (TZif)
/// https://datatracker.ietf.org/doc/html/rfc8536
pub const tz = struct {

  /// The `std.tz.Transition` struct in `std.tz`.
  pub const Transition = struct {

    /// Field of `std.tz.Transition` with type `i64`.
    ts: i64,

    /// Field of `std.tz.Transition` with type `*Timetype`.
    timetype: *Timetype,
  };

  /// The `std.tz.Timetype` struct in `std.tz`.
  pub const Timetype = struct {

    /// Field of `std.tz.Timetype` with type `i32`.
    offset: i32,

    /// Field of `std.tz.Timetype` with type `u8`.
    flags: u8,

    /// Field of `std.tz.Timetype` with type `[6:0]u8`.
    name_data: [6:0]u8,

    /// Call `std.tz.Timetype.name(self: *const Timetype)`. The result type is `[:0]const u8`.
    pub fn name(self: *const Timetype) [:0]const u8 { unreachable; }

    /// Call `std.tz.Timetype.isDst(self: Timetype)`. The result type is `bool`.
    pub fn isDst(self: Timetype) bool { unreachable; }

    /// Call `std.tz.Timetype.standardTimeIndicator(self: Timetype)`. The result type is `bool`.
    pub fn standardTimeIndicator(self: Timetype) bool { unreachable; }

    /// Call `std.tz.Timetype.utIndicator(self: Timetype)`. The result type is `bool`.
    pub fn utIndicator(self: Timetype) bool { unreachable; }
  };

  /// The `std.tz.Leapsecond` struct in `std.tz`.
  pub const Leapsecond = struct {

    /// Field of `std.tz.Leapsecond` with type `i48`.
    occurrence: i48,

    /// Field of `std.tz.Leapsecond` with type `i16`.
    correction: i16,
  };

  /// The `std.tz.Tz` struct in `std.tz`.
  pub const Tz = struct {

    /// Field of `std.tz.Tz` with type `Allocator`.
    allocator: Allocator,

    /// Field of `std.tz.Tz` with type `[]const Transition`.
    transitions: []const Transition,

    /// Field of `std.tz.Tz` with type `[]const Timetype`.
    timetypes: []const Timetype,

    /// Field of `std.tz.Tz` with type `[]const Leapsecond`.
    leapseconds: []const Leapsecond,

    /// Field of `std.tz.Tz` with type `?[]const u8`.
    footer: ?[]const u8,

    /// Call `std.tz.Tz.parse(allocator: Allocator, reader: *Reader)`. The result type is `!Tz`.
    pub fn parse(allocator: Allocator, reader: *Reader) !Tz { unreachable; }

    /// Call `std.tz.Tz.deinit(self: *Tz)`. The result type is `void`.
    pub fn deinit(self: *Tz) void { unreachable; }
  };
};

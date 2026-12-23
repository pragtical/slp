const std = @import("std");

/// Access `std.os.linux.IOCTL` after `const std = @import("std");`.
pub const IOCTL = struct {

  /// The `std.os.linux.IOCTL.Request` struct in `std.os.linux.IOCTL`.
  pub const Request = struct {

    /// Field of `std.os.linux.IOCTL.Request` with type `u8`.
    nr: u8,

    /// Field of `std.os.linux.IOCTL.Request` with type `u8`.
    io_type: u8,

    /// Field of `std.os.linux.IOCTL.Request` with type `@Int(.unsigned, bits.size)`.
    size: @Int(.unsigned, bits.size),

    /// Field of `std.os.linux.IOCTL.Request` with type `Direction`.
    dir: Direction,
  };

  /// Call `std.os.linux.IOCTL.IO(io_type: u8, nr: u8)`. The result type is `u32`.
  pub fn IO(io_type: u8, nr: u8) u32 { unreachable; }

  /// Call `std.os.linux.IOCTL.IOR(io_type: u8, nr: u8, comptime T: type)`. The result type is `u32`.
  pub fn IOR(io_type: u8, nr: u8, comptime T: type) u32 { unreachable; }

  /// Call `std.os.linux.IOCTL.IOW(io_type: u8, nr: u8, comptime T: type)`. The result type is `u32`.
  pub fn IOW(io_type: u8, nr: u8, comptime T: type) u32 { unreachable; }

  /// Call `std.os.linux.IOCTL.IOWR(io_type: u8, nr: u8, comptime T: type)`. The result type is `u32`.
  pub fn IOWR(io_type: u8, nr: u8, comptime T: type) u32 { unreachable; }
};

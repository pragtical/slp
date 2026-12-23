const std = @import("std");

/// Access `std.os.uefi.protocol.edid` after `const std = @import("std");`.
pub const edid = struct {

  /// EDID information for an active video output device
  pub const Active = struct {

    /// Field of `std.os.uefi.protocol.edid.Active` with type `u32`.
    size_of_edid: u32,

    /// Field of `std.os.uefi.protocol.edid.Active` with type `?[*]u8`.
    edid: ?[*]u8,

    /// Use `std.os.uefi.protocol.edid.Active.guid` from `std.os.uefi.protocol.edid.Active`. See `edid.zig` for the target-specific definition.
    pub const guid = undefined;
  };

  /// EDID information for a video output device
  pub const Discovered = struct {

    /// Field of `std.os.uefi.protocol.edid.Discovered` with type `u32`.
    size_of_edid: u32,

    /// Field of `std.os.uefi.protocol.edid.Discovered` with type `?[*]u8`.
    edid: ?[*]u8,

    /// Use `std.os.uefi.protocol.edid.Discovered.guid` from `std.os.uefi.protocol.edid.Discovered`. See `edid.zig` for the target-specific definition.
    pub const guid = undefined;
  };

  /// Override EDID information
  pub const Override = struct {

    /// Field of `std.os.uefi.protocol.edid.Override` with type `*const fn (*const Override, *const Handle, *Attributes, *usize, *?[*]u8) callconv(cc) Status`.
    _get_edid: *const fn (*const Override, *const Handle, *Attributes, *usize, *?[*]u8) callconv(cc) Status,

    /// Use `std.os.uefi.protocol.edid.Override.GetEdidError` from `std.os.uefi.protocol.edid.Override`. See `edid.zig` for the target-specific definition.
    pub const GetEdidError = undefined;

    /// Returns policy information and potentially a replacement EDID for the specified video output device.
    pub fn getEdid(self: *const Override, handle: Handle) GetEdidError!Edid { unreachable; }

    /// Use `std.os.uefi.protocol.edid.Override.guid` from `std.os.uefi.protocol.edid.Override`. See `edid.zig` for the target-specific definition.
    pub const guid = undefined;

    /// The `std.os.uefi.protocol.edid.Override.Edid` struct in `std.os.uefi.protocol.edid.Override`.
    pub const Edid = struct {

      /// Field of `std.os.uefi.protocol.edid.Override.Edid` with type `Attributes`.
      attributes: Attributes,

      /// Field of `std.os.uefi.protocol.edid.Override.Edid` with type `?[]u8`.
      edid: ?[]u8,
    };

    /// The `std.os.uefi.protocol.edid.Override.Attributes` struct in `std.os.uefi.protocol.edid.Override`.
    pub const Attributes = struct {

      /// Field of `std.os.uefi.protocol.edid.Override.Attributes` with type `bool`.
      dont_override: bool,

      /// Field of `std.os.uefi.protocol.edid.Override.Attributes` with type `bool`.
      enable_hot_plug: bool,

      /// Field of `std.os.uefi.protocol.edid.Override.Attributes` with type `u30`. Defaults to `0`.
      _pad: u30,
    };
  };
};

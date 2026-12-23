const std = @import("std");

/// A protocol is an interface identified by a GUID.
pub const protocol = struct {

  /// Use `std.os.uefi.protocol.ServiceBinding` from `std.os.uefi.protocol`. Defined as `@import("protocol/service_binding.zig").ServiceBinding`.
  pub const ServiceBinding = @import("protocol/service_binding.zig").ServiceBinding;

  /// Use `std.os.uefi.protocol.LoadedImage` from `std.os.uefi.protocol`. Defined as `@import("protocol/loaded_image.zig").LoadedImage`.
  pub const LoadedImage = @import("protocol/loaded_image.zig").LoadedImage;

  /// Use `std.os.uefi.protocol.DevicePath` from `std.os.uefi.protocol`. Defined as `@import("protocol/device_path.zig").DevicePath`.
  pub const DevicePath = @import("protocol/device_path.zig").DevicePath;

  /// Use `std.os.uefi.protocol.Rng` from `std.os.uefi.protocol`. Defined as `@import("protocol/rng.zig").Rng`.
  pub const Rng = @import("protocol/rng.zig").Rng;

  /// Use `std.os.uefi.protocol.ShellParameters` from `std.os.uefi.protocol`. Defined as `@import("protocol/shell_parameters.zig").ShellParameters`.
  pub const ShellParameters = @import("protocol/shell_parameters.zig").ShellParameters;

  /// Use `std.os.uefi.protocol.SimpleFileSystem` from `std.os.uefi.protocol`. Defined as `@import("protocol/simple_file_system.zig").SimpleFileSystem`.
  pub const SimpleFileSystem = @import("protocol/simple_file_system.zig").SimpleFileSystem;

  /// Use `std.os.uefi.protocol.File` from `std.os.uefi.protocol`. Defined as `@import("protocol/file.zig").File`.
  pub const File = @import("protocol/file.zig").File;

  /// Use `std.os.uefi.protocol.BlockIo` from `std.os.uefi.protocol`. Defined as `@import("protocol/block_io.zig").BlockIo`.
  pub const BlockIo = @import("protocol/block_io.zig").BlockIo;

  /// Use `std.os.uefi.protocol.SimpleTextInput` from `std.os.uefi.protocol`. Defined as `@import("protocol/simple_text_input.zig").SimpleTextInput`.
  pub const SimpleTextInput = @import("protocol/simple_text_input.zig").SimpleTextInput;

  /// Use `std.os.uefi.protocol.SimpleTextInputEx` from `std.os.uefi.protocol`. Defined as `@import("protocol/simple_text_input_ex.zig").SimpleTextInputEx`.
  pub const SimpleTextInputEx = @import("protocol/simple_text_input_ex.zig").SimpleTextInputEx;

  /// Use `std.os.uefi.protocol.SimpleTextOutput` from `std.os.uefi.protocol`. Defined as `@import("protocol/simple_text_output.zig").SimpleTextOutput`.
  pub const SimpleTextOutput = @import("protocol/simple_text_output.zig").SimpleTextOutput;

  /// Use `std.os.uefi.protocol.SimplePointer` from `std.os.uefi.protocol`. Defined as `@import("protocol/simple_pointer.zig").SimplePointer`.
  pub const SimplePointer = @import("protocol/simple_pointer.zig").SimplePointer;

  /// Use `std.os.uefi.protocol.AbsolutePointer` from `std.os.uefi.protocol`. Defined as `@import("protocol/absolute_pointer.zig").AbsolutePointer`.
  pub const AbsolutePointer = @import("protocol/absolute_pointer.zig").AbsolutePointer;

  /// Use `std.os.uefi.protocol.SerialIo` from `std.os.uefi.protocol`. Defined as `@import("protocol/serial_io.zig").SerialIo`.
  pub const SerialIo = @import("protocol/serial_io.zig").SerialIo;

  /// Use `std.os.uefi.protocol.GraphicsOutput` from `std.os.uefi.protocol`. Defined as `@import("protocol/graphics_output.zig").GraphicsOutput`.
  pub const GraphicsOutput = @import("protocol/graphics_output.zig").GraphicsOutput;

  /// Use `std.os.uefi.protocol.SimpleNetwork` from `std.os.uefi.protocol`. Defined as `@import("protocol/simple_network.zig").SimpleNetwork`.
  pub const SimpleNetwork = @import("protocol/simple_network.zig").SimpleNetwork;

  /// Use `std.os.uefi.protocol.ManagedNetwork` from `std.os.uefi.protocol`. Defined as `@import("protocol/managed_network.zig").ManagedNetwork`.
  pub const ManagedNetwork = @import("protocol/managed_network.zig").ManagedNetwork;

  /// Use `std.os.uefi.protocol.Ip6ServiceBinding` from `std.os.uefi.protocol`. See `protocol.zig` for the target-specific definition.
  pub const Ip6ServiceBinding = undefined;

  /// Use `std.os.uefi.protocol.Ip6` from `std.os.uefi.protocol`. Defined as `@import("protocol/ip6.zig").Ip6`.
  pub const Ip6 = @import("protocol/ip6.zig").Ip6;

  /// Use `std.os.uefi.protocol.Ip6Config` from `std.os.uefi.protocol`. Defined as `@import("protocol/ip6_config.zig").Ip6Config`.
  pub const Ip6Config = @import("protocol/ip6_config.zig").Ip6Config;

  /// Use `std.os.uefi.protocol.Udp6ServiceBinding` from `std.os.uefi.protocol`. See `protocol.zig` for the target-specific definition.
  pub const Udp6ServiceBinding = undefined;

  /// Use `std.os.uefi.protocol.Udp6` from `std.os.uefi.protocol`. Defined as `@import("protocol/udp6.zig").Udp6`.
  pub const Udp6 = @import("protocol/udp6.zig").Udp6;

  /// Use `std.os.uefi.protocol.HiiDatabase` from `std.os.uefi.protocol`. Defined as `@import("protocol/hii_database.zig").HiiDatabase`.
  pub const HiiDatabase = @import("protocol/hii_database.zig").HiiDatabase;

  /// Use `std.os.uefi.protocol.HiiPopup` from `std.os.uefi.protocol`. Defined as `@import("protocol/hii_popup.zig").HiiPopup`.
  pub const HiiPopup = @import("protocol/hii_popup.zig").HiiPopup;
};

const std = @import("std");

/// Access `std.zig.system.darwin` after `const std = @import("std");`.
pub const darwin = struct {

  /// Check if SDK is installed on Darwin without triggering CLT installation popup window.
  ///
  /// Simply invoking `xcrun` will inevitably trigger the CLT installation popup.
  /// Therefore, we resort to invoking `xcode-select --print-path` and checking
  /// if the status is nonzero.
  ///
  /// stderr from xcode-select is ignored.
  ///
  /// If error.OutOfMemory occurs in Allocator, this function returns null.
  pub fn isSdkInstalled(gpa: Allocator, io: Io) bool { unreachable; }

  /// Detect SDK on Darwin.
  /// Calls `xcrun --sdk <target_sdk> --show-sdk-path` which fetches the path to the SDK.
  /// Caller owns the memory.
  /// stderr from xcrun is ignored.
  /// If error.OutOfMemory occurs in Allocator, this function returns null.
  pub fn getSdk(gpa: Allocator, io: Io, target: *const Target) ?[]const u8 { unreachable; }
};

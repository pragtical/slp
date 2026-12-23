const std = @import("std");

/// Access `std.debug.cpu_context` after `const std = @import("std");`.
pub const cpu_context = struct {

  /// Register state for the native architecture, used by `std.debug` for stack unwinding.
  /// `noreturn` if there is no implementation for the native architecture.
  /// This can be overriden by exposing a declaration `root.debug.CpuContext`.
  pub const Native = undefined;

  /// Use `std.debug.cpu_context.DwarfRegisterError` from `std.debug.cpu_context`. See `cpu_context.zig` for the target-specific definition.
  pub const DwarfRegisterError = undefined;

  /// Call `std.debug.cpu_context.fromPosixSignalContext(ctx_ptr: ?*const anyopaque)`. The result type is `?Native`.
  pub fn fromPosixSignalContext(ctx_ptr: ?*const anyopaque) ?Native { unreachable; }

  /// Call `std.debug.cpu_context.fromWindowsContext(ctx: *const std.os.windows.CONTEXT)`. The result type is `Native`.
  pub fn fromWindowsContext(ctx: *const std.os.windows.CONTEXT) Native { unreachable; }
};

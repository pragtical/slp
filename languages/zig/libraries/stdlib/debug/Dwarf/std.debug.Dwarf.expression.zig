const std = @import("std");

/// Access `std.debug.Dwarf.expression` after `const std = @import("std");`.
pub const expression = struct {

  /// Expressions can be evaluated in different contexts, each requiring its own set of inputs.
  /// Callers should specify all the fields relevant to their context. If a field is required
  /// by the expression and it isn't in the context, error.IncompleteExpressionContext is returned.
  pub const Context = struct {

    /// The dwarf format of the section this expression is in
    format: std.dwarf.Format,

    /// The compilation unit this expression relates to, if any
    compile_unit: ?*const std.debug.Dwarf.CompileUnit,

    /// When evaluating a user-presented expression, this is the address of the object being evaluated
    object_address: ?*const anyopaque,

    /// .debug_addr section
    debug_addr: ?[]const u8,

    /// Field of `std.debug.Dwarf.expression.Context` with type `?*std.debug.cpu_context.Native`. Defaults to `null`.
    cpu_context: ?*std.debug.cpu_context.Native,

    /// Call frame address, if in a CFI context
    cfa: ?usize,

    /// This expression is a sub-expression from an OP.entry_value instruction
    entry_value_context: bool,
  };

  /// The `std.debug.Dwarf.expression.Options` struct in `std.debug.Dwarf.expression`.
  pub const Options = struct {

    /// The address size of the target architecture
    addr_size: u8,

    /// Endianness of the target architecture
    endian: std.builtin.Endian,

    /// Restrict the stack machine to a subset of opcodes used in call frame instructions
    call_frame_context: bool,
  };

  /// Use `std.debug.Dwarf.expression.Error` from `std.debug.Dwarf.expression`. See `expression.zig` for the target-specific definition.
  pub const Error = undefined;

  /// A stack machine that can decode and run DWARF expressions.
  /// Expressions can be decoded for non-native address size and endianness,
  /// but can only be executed if the current target matches the configuration.
  pub fn StackMachine(comptime options: Options) type { unreachable; }

  /// Call `std.debug.Dwarf.expression.Builder(comptime options: Options)`. The result type is `type`.
  pub fn Builder(comptime options: Options) type { unreachable; }
};

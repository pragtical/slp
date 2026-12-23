const std = @import("std");

/// Virtual machine that evaluates DWARF call frame instructions
pub const VirtualMachine = struct {

  /// See section 6.4.1 of the DWARF5 specification for details on each
  pub const RegisterRule = union {

    /// The spec says that the default rule for each column is the undefined rule.
    /// However, it also allows ABI / compiler authors to specify alternate defaults, so
    /// there is a distinction made here.
    default,

    /// Use `.undefined` when a `std.debug.Dwarf.Unwind.VirtualMachine.RegisterRule` value is expected.
    undefined,

    /// Use `.same_value` when a `std.debug.Dwarf.Unwind.VirtualMachine.RegisterRule` value is expected.
    same_value,

    /// offset(N)
    offset,

    /// val_offset(N)
    val_offset,

    /// register(R)
    register,

    /// expression(E)
    expression,

    /// val_expression(E)
    val_expression,
  };

  /// The `std.debug.Dwarf.Unwind.VirtualMachine.CfaRule` union in `std.debug.Dwarf.Unwind.VirtualMachine`.
  pub const CfaRule = union {

    /// Use `.none` when a `std.debug.Dwarf.Unwind.VirtualMachine.CfaRule` value is expected.
    none,

    /// Use `.expression` when a `std.debug.Dwarf.Unwind.VirtualMachine.CfaRule` value is expected.
    expression,
  };

  /// Each row contains unwinding rules for a set of registers.
  pub const Row = struct {

    /// Offset from `FrameDescriptionEntry.pc_begin`
    offset: u64,

    /// Field of `std.debug.Dwarf.Unwind.VirtualMachine.Row` with type `CfaRule`. Defaults to `.none`.
    cfa: CfaRule,

    /// The register fields in these columns define the register the rule applies to.
    columns: ColumnRange,
  };

  /// The `std.debug.Dwarf.Unwind.VirtualMachine.Column` struct in `std.debug.Dwarf.Unwind.VirtualMachine`.
  pub const Column = struct {

    /// Field of `std.debug.Dwarf.Unwind.VirtualMachine.Column` with type `u8`.
    register: u8,

    /// Field of `std.debug.Dwarf.Unwind.VirtualMachine.Column` with type `RegisterRule`.
    rule: RegisterRule,
  };

  /// Call `std.debug.Dwarf.Unwind.VirtualMachine.deinit(self: *VirtualMachine, gpa: Allocator)`. The result type is `void`.
  pub fn deinit(self: *VirtualMachine, gpa: Allocator) void { unreachable; }

  /// Call `std.debug.Dwarf.Unwind.VirtualMachine.reset(self: *VirtualMachine)`. The result type is `void`.
  pub fn reset(self: *VirtualMachine) void { unreachable; }

  /// Return a slice backed by the row's non-CFA columns
  pub fn rowColumns(self: *const VirtualMachine, row: *const Row) []Column { unreachable; }

  /// Call `std.debug.Dwarf.Unwind.VirtualMachine.populateCieLastRow(gpa: Allocator, cie: *Unwind.CommonInformationEntry, addr_size_bytes: u8, endian: std.builtin.Endian)`. The result type is `!void`.
  pub fn populateCieLastRow(gpa: Allocator, cie: *Unwind.CommonInformationEntry, addr_size_bytes: u8, endian: std.builtin.Endian) !void { unreachable; }

  /// Runs the CIE instructions, then the FDE instructions. Execution halts
  /// once the row that corresponds to `pc` is known, and the row is returned.
  pub fn runTo(vm: *VirtualMachine, gpa: Allocator, pc: u64, cie: *const Unwind.CommonInformationEntry, fde: *const Unwind.FrameDescriptionEntry, addr_size_bytes: u8, endian: std.builtin.Endian) !Row { unreachable; }

  /// The `std.debug.Dwarf.Unwind.VirtualMachine.Instruction` union in `std.debug.Dwarf.Unwind.VirtualMachine`.
  pub const Instruction = union {

    /// Use `.nop` when a `std.debug.Dwarf.Unwind.VirtualMachine.Instruction` value is expected.
    nop,

    /// Use `.remember_state` when a `std.debug.Dwarf.Unwind.VirtualMachine.Instruction` value is expected.
    remember_state,

    /// Use `.restore_state` when a `std.debug.Dwarf.Unwind.VirtualMachine.Instruction` value is expected.
    restore_state,

    /// Use `.advance_loc` when a `std.debug.Dwarf.Unwind.VirtualMachine.Instruction` value is expected.
    advance_loc,

    /// Use `.set_loc` when a `std.debug.Dwarf.Unwind.VirtualMachine.Instruction` value is expected.
    set_loc,

    /// Use `.def_cfa_reg` when a `std.debug.Dwarf.Unwind.VirtualMachine.Instruction` value is expected.
    def_cfa_reg,

    /// Use `.def_cfa_offset` when a `std.debug.Dwarf.Unwind.VirtualMachine.Instruction` value is expected.
    def_cfa_offset,

    /// Use `.def_cfa_offset_sf` when a `std.debug.Dwarf.Unwind.VirtualMachine.Instruction` value is expected.
    def_cfa_offset_sf,

    /// Value is the number of bytes in the DWARF expression, which the caller must read.
    def_cfa_expr,

    /// Call `std.debug.Dwarf.Unwind.VirtualMachine.Instruction.read(reader: *std.Io.Reader, addr_size_bytes: u8, endian: std.builtin.Endian)`. The result type is `!Instruction`.
    pub fn read(reader: *std.Io.Reader, addr_size_bytes: u8, endian: std.builtin.Endian) !Instruction { unreachable; }
  };
};

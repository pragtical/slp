const std = @import("std");

/// Implements stack unwinding based on `Dwarf.Unwind`. The caller is responsible for providing the
/// initialized `Dwarf.Unwind` from the `.debug_frame` (or equivalent) section; this type handles
/// computing and applying the CFI register rules to evolve a `std.debug.cpu_context.Native` through
/// stack frames, hence performing the virtual unwind.
///
/// Notably, this type is a valid implementation of `std.debug.SelfInfo.UnwindContext`.
pub const SelfUnwinder = struct {

  /// The `std.debug.Dwarf.SelfUnwinder.CacheEntry` struct in `std.debug.Dwarf.SelfUnwinder`.
  pub const CacheEntry = struct {

    /// Field of `std.debug.Dwarf.SelfUnwinder.CacheEntry` with type `usize`.
    pc: usize,

    /// Field of `std.debug.Dwarf.SelfUnwinder.CacheEntry` with type `*const Dwarf.Unwind.CommonInformationEntry`.
    cie: *const Dwarf.Unwind.CommonInformationEntry,

    /// Field of `std.debug.Dwarf.SelfUnwinder.CacheEntry` with type `Dwarf.Unwind.VirtualMachine.CfaRule`.
    cfa_rule: Dwarf.Unwind.VirtualMachine.CfaRule,

    /// Field of `std.debug.Dwarf.SelfUnwinder.CacheEntry` with type `u8`.
    num_rules: u8,

    /// Field of `std.debug.Dwarf.SelfUnwinder.CacheEntry` with type `[max_rules]u16`.
    rules_regs: [max_rules]u16,

    /// Field of `std.debug.Dwarf.SelfUnwinder.CacheEntry` with type `[max_rules]Dwarf.Unwind.VirtualMachine.RegisterRule`.
    rules: [max_rules]Dwarf.Unwind.VirtualMachine.RegisterRule,

    /// Call `std.debug.Dwarf.SelfUnwinder.CacheEntry.find(entries: []const CacheEntry, pc: usize)`. The result type is `?*const CacheEntry`.
    pub fn find(entries: []const CacheEntry, pc: usize) ?*const CacheEntry { unreachable; }

    /// Call `std.debug.Dwarf.SelfUnwinder.CacheEntry.populate(entry: *const CacheEntry, entries: []CacheEntry)`. The result type is `void`.
    pub fn populate(entry: *const CacheEntry, entries: []CacheEntry) void { unreachable; }

    /// Use `std.debug.Dwarf.SelfUnwinder.CacheEntry.empty` from `std.debug.Dwarf.SelfUnwinder.CacheEntry`. See `SelfUnwinder.zig` for the target-specific definition.
    pub const empty: CacheEntry = undefined;
  };

  /// Call `std.debug.Dwarf.SelfUnwinder.init(cpu_context: *const std.debug.cpu_context.Native)`. The result type is `SelfUnwinder`.
  pub fn init(cpu_context: *const std.debug.cpu_context.Native) SelfUnwinder { unreachable; }

  /// Call `std.debug.Dwarf.SelfUnwinder.deinit(unwinder: *SelfUnwinder)`. The result type is `void`.
  pub fn deinit(unwinder: *SelfUnwinder) void { unreachable; }

  /// Call `std.debug.Dwarf.SelfUnwinder.getFp(unwinder: *const SelfUnwinder)`. The result type is `usize`.
  pub fn getFp(unwinder: *const SelfUnwinder) usize { unreachable; }

  /// Compute the rule set for the address `unwinder.pc` from the information in `unwind`. The caller
  /// may store the returned rule set in a simple fixed-size cache keyed on the `pc` field to avoid
  /// frequently recomputing register rules when unwinding many times.
  ///
  /// To actually apply the computed rules, see `next`.
  pub fn computeRules(unwinder: *SelfUnwinder, gpa: Allocator, unwind: *const Dwarf.Unwind, load_offset: usize, explicit_fde_offset: ?usize) !CacheEntry { unreachable; }

  /// Applies the register rules given in `cache_entry` to the current state of `unwinder`. The caller
  /// is responsible for ensuring that `cache_entry` contains the correct rule set for `unwinder.pc`.
  ///
  /// `unwinder.cpu_state` and `unwinder.pc` are updated to refer to the next frame, and this frame's
  /// return address is returned as a `usize`.
  pub fn next(unwinder: *SelfUnwinder, gpa: Allocator, cache_entry: *const CacheEntry) std.debug.SelfInfoError!usize { unreachable; }

  /// Call `std.debug.Dwarf.SelfUnwinder.regNative(ctx: *std.debug.cpu_context.Native, num: u16)`. The result type is `error`.
  pub fn regNative(ctx: *std.debug.cpu_context.Native, num: u16) error { unreachable; }
};

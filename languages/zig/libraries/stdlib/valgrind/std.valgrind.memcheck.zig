const std = @import("std");

/// Access `std.valgrind.memcheck` after `const std = @import("std");`.
pub const memcheck = struct {

  /// The `std.valgrind.memcheck.ClientRequest` enum in `std.valgrind.memcheck`.
  pub const ClientRequest = enum {

    /// Use `.MakeMemNoAccess` when a `std.valgrind.memcheck.ClientRequest` value is expected.
    MakeMemNoAccess,

    /// Use `.MakeMemUndefined` when a `std.valgrind.memcheck.ClientRequest` value is expected.
    MakeMemUndefined,

    /// Use `.MakeMemDefined` when a `std.valgrind.memcheck.ClientRequest` value is expected.
    MakeMemDefined,

    /// Use `.Discard` when a `std.valgrind.memcheck.ClientRequest` value is expected.
    Discard,

    /// Use `.CheckMemIsAddressable` when a `std.valgrind.memcheck.ClientRequest` value is expected.
    CheckMemIsAddressable,

    /// Use `.CheckMemIsDefined` when a `std.valgrind.memcheck.ClientRequest` value is expected.
    CheckMemIsDefined,

    /// Use `.DoLeakCheck` when a `std.valgrind.memcheck.ClientRequest` value is expected.
    DoLeakCheck,

    /// Use `.CountLeaks` when a `std.valgrind.memcheck.ClientRequest` value is expected.
    CountLeaks,

    /// Use `.GetVbits` when a `std.valgrind.memcheck.ClientRequest` value is expected.
    GetVbits,

    /// Use `.SetVbits` when a `std.valgrind.memcheck.ClientRequest` value is expected.
    SetVbits,

    /// Use `.CreateBlock` when a `std.valgrind.memcheck.ClientRequest` value is expected.
    CreateBlock,

    /// Use `.MakeMemDefinedIfAddressable` when a `std.valgrind.memcheck.ClientRequest` value is expected.
    MakeMemDefinedIfAddressable,

    /// Use `.CountLeakBlocks` when a `std.valgrind.memcheck.ClientRequest` value is expected.
    CountLeakBlocks,

    /// Use `.EnableAddrErrorReportingInRange` when a `std.valgrind.memcheck.ClientRequest` value is expected.
    EnableAddrErrorReportingInRange,

    /// Use `.DisableAddrErrorReportingInRange` when a `std.valgrind.memcheck.ClientRequest` value is expected.
    DisableAddrErrorReportingInRange,
  };

  /// Mark memory at qzz.ptr as unaddressable for qzz.len bytes.
  pub fn makeMemNoAccess(qzz: []const u8) void { unreachable; }

  /// Mark memory at qzz.ptr as addressable but undefined for qzz.len bytes.
  pub fn makeMemUndefined(qzz: []const u8) void { unreachable; }

  /// Mark memory at qzz.ptr as addressable and defined or qzz.len bytes.
  pub fn makeMemDefined(qzz: []const u8) void { unreachable; }

  /// Similar to makeMemDefined except that addressability is
  /// not altered: bytes which are addressable are marked as defined,
  /// but those which are not addressable are left unchanged.
  pub fn makeMemDefinedIfAddressable(qzz: []const u8) void { unreachable; }

  /// Create a block-description handle.  The description is an ascii
  /// string which is included in any messages pertaining to addresses
  /// within the specified memory range.  Has no other effect on the
  /// properties of the memory range.
  pub fn createBlock(qzz: []const u8, desc: [*:0]const u8) usize { unreachable; }

  /// Discard a block-description-handle. Returns 1 for an
  /// invalid handle, 0 for a valid handle.
  pub fn discard(blkindex: usize) bool { unreachable; }

  /// Check that memory at qzz.ptr is addressable for qzz.len bytes.
  /// If suitable addressability is not established, Valgrind prints an
  /// error message and returns the address of the first offending byte.
  /// Otherwise it returns zero.
  pub fn checkMemIsAddressable(qzz: []const u8) usize { unreachable; }

  /// Check that memory at qzz.ptr is addressable and defined for
  /// qzz.len bytes.  If suitable addressability and definedness are not
  /// established, Valgrind prints an error message and returns the
  /// address of the first offending byte.  Otherwise it returns zero.
  pub fn checkMemIsDefined(qzz: []const u8) usize { unreachable; }

  /// Do a full memory leak check (like --leak-check=full) mid-execution.
  pub fn doLeakCheck() void { unreachable; }

  /// Same as doLeakCheck() but only showing the entries for
  /// which there was an increase in leaked bytes or leaked nr of blocks
  /// since the previous leak search.
  pub fn doAddedLeakCheck() void { unreachable; }

  /// Same as doAddedLeakCheck() but showing entries with
  /// increased or decreased leaked bytes/blocks since previous leak
  /// search.
  pub fn doChangedLeakCheck() void { unreachable; }

  /// Do a summary memory leak check (like --leak-check=summary) mid-execution.
  pub fn doQuickLeakCheck() void { unreachable; }

  /// Call `std.valgrind.memcheck.countLeaks()`. The result type is `CountResult`.
  pub fn countLeaks() CountResult { unreachable; }

  /// Call `std.valgrind.memcheck.countLeakBlocks()`. The result type is `CountResult`.
  pub fn countLeakBlocks() CountResult { unreachable; }

  /// Get the validity data for addresses zza and copy it
  /// into the provided zzvbits array.  Return values:
  ///    0   if not running on valgrind
  ///    1   success
  ///    2   [previously indicated unaligned arrays;  these are now allowed]
  ///    3   if any parts of zzsrc/zzvbits are not addressable.
  /// The metadata is not copied in cases 0, 2 or 3 so it should be
  /// impossible to segfault your system by using this call.
  pub fn getVbits(zza: []u8, zzvbits: []u8) u2 { unreachable; }

  /// Set the validity data for addresses zza, copying it
  /// from the provided zzvbits array.  Return values:
  ///    0   if not running on valgrind
  ///    1   success
  ///    2   [previously indicated unaligned arrays;  these are now allowed]
  ///    3   if any parts of zza/zzvbits are not addressable.
  /// The metadata is not copied in cases 0, 2 or 3 so it should be
  /// impossible to segfault your system by using this call.
  pub fn setVbits(zzvbits: []u8, zza: []u8) u2 { unreachable; }

  /// Disable and re-enable reporting of addressing errors in the
  /// specified address range.
  pub fn disableAddrErrorReportingInRange(qzz: []u8) usize { unreachable; }

  /// Call `std.valgrind.memcheck.enableAddrErrorReportingInRange(qzz: []u8)`. The result type is `usize`.
  pub fn enableAddrErrorReportingInRange(qzz: []u8) usize { unreachable; }
};

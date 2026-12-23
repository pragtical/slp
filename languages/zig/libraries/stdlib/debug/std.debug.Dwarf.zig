const std = @import("std");

/// Implements parsing, decoding, and caching of DWARF information.
///
/// This API makes no assumptions about the relationship between the host and
/// the target being debugged. In other words, any DWARF information can be used
/// from any host via this API. Note, however, that the limits of 32-bit
/// addressing can cause very large 64-bit binaries to be impossible to open on
/// 32-bit hosts.
///
/// For unopinionated types and bits, see `std.dwarf`.
pub const Dwarf = struct {

  /// The `std.debug.Dwarf.Range` struct in `std.debug.Dwarf`.
  pub const Range = struct {

    /// Field of `std.debug.Dwarf.Range` with type `u64`.
    start: u64,

    /// Field of `std.debug.Dwarf.Range` with type `u64`.
    end: u64,

    /// Index into `compile_unit_list`.
    compile_unit_index: usize,
  };

  /// The `std.debug.Dwarf.Section` struct in `std.debug.Dwarf`.
  pub const Section = struct {

    /// Field of `std.debug.Dwarf.Section` with type `[]const u8`.
    data: []const u8,

    /// If `data` is owned by this Dwarf.
    owned: bool,

    /// The `std.debug.Dwarf.Section.Id` enum in `std.debug.Dwarf.Section`.
    pub const Id = enum {

      /// Use `.debug_info` when a `std.debug.Dwarf.Section.Id` value is expected.
      debug_info,

      /// Use `.debug_abbrev` when a `std.debug.Dwarf.Section.Id` value is expected.
      debug_abbrev,

      /// Use `.debug_str` when a `std.debug.Dwarf.Section.Id` value is expected.
      debug_str,

      /// Use `.debug_str_offsets` when a `std.debug.Dwarf.Section.Id` value is expected.
      debug_str_offsets,

      /// Use `.debug_line` when a `std.debug.Dwarf.Section.Id` value is expected.
      debug_line,

      /// Use `.debug_line_str` when a `std.debug.Dwarf.Section.Id` value is expected.
      debug_line_str,

      /// Use `.debug_ranges` when a `std.debug.Dwarf.Section.Id` value is expected.
      debug_ranges,

      /// Use `.debug_loclists` when a `std.debug.Dwarf.Section.Id` value is expected.
      debug_loclists,

      /// Use `.debug_rnglists` when a `std.debug.Dwarf.Section.Id` value is expected.
      debug_rnglists,

      /// Use `.debug_addr` when a `std.debug.Dwarf.Section.Id` value is expected.
      debug_addr,

      /// Use `.debug_names` when a `std.debug.Dwarf.Section.Id` value is expected.
      debug_names,
    };
  };

  /// The `std.debug.Dwarf.Abbrev` struct in `std.debug.Dwarf`.
  pub const Abbrev = struct {

    /// Field of `std.debug.Dwarf.Abbrev` with type `u64`.
    code: u64,

    /// Field of `std.debug.Dwarf.Abbrev` with type `u64`.
    tag_id: u64,

    /// Field of `std.debug.Dwarf.Abbrev` with type `bool`.
    has_children: bool,

    /// Field of `std.debug.Dwarf.Abbrev` with type `[]Attr`.
    attrs: []Attr,
  };

  /// The `std.debug.Dwarf.CompileUnit` struct in `std.debug.Dwarf`.
  pub const CompileUnit = struct {

    /// Field of `std.debug.Dwarf.CompileUnit` with type `u64`.
    offset: u64,

    /// Field of `std.debug.Dwarf.CompileUnit` with type `u64`.
    size: u64,

    /// Field of `std.debug.Dwarf.CompileUnit` with type `u16`.
    version: u16,

    /// Field of `std.debug.Dwarf.CompileUnit` with type `Format`.
    format: Format,

    /// Field of `std.debug.Dwarf.CompileUnit` with type `u8`.
    addr_size_bytes: u8,

    /// Field of `std.debug.Dwarf.CompileUnit` with type `u64`.
    abbrev_offset: u64,

    /// Field of `std.debug.Dwarf.CompileUnit` with type `Die`.
    die: Die,

    /// Field of `std.debug.Dwarf.CompileUnit` with type `?PcRange`.
    pc_range: ?PcRange,

    /// Field of `std.debug.Dwarf.CompileUnit` with type `usize`.
    str_offsets_base: usize,

    /// Field of `std.debug.Dwarf.CompileUnit` with type `usize`.
    addr_base: usize,

    /// Field of `std.debug.Dwarf.CompileUnit` with type `usize`.
    rnglists_base: usize,

    /// Field of `std.debug.Dwarf.CompileUnit` with type `usize`.
    loclists_base: usize,

    /// Field of `std.debug.Dwarf.CompileUnit` with type `?*const FormValue`.
    frame_base: ?*const FormValue,

    /// Field of `std.debug.Dwarf.CompileUnit` with type `?SrcLocCache`.
    src_loc_cache: ?SrcLocCache,

    /// The `std.debug.Dwarf.CompileUnit.SrcLocCache` struct in `std.debug.Dwarf.CompileUnit`.
    pub const SrcLocCache = struct {

      /// Field of `std.debug.Dwarf.CompileUnit.SrcLocCache` with type `LineTable`.
      line_table: LineTable,

      /// Field of `std.debug.Dwarf.CompileUnit.SrcLocCache` with type `[]const FileEntry`.
      directories: []const FileEntry,

      /// Field of `std.debug.Dwarf.CompileUnit.SrcLocCache` with type `[]FileEntry`.
      files: []FileEntry,

      /// Field of `std.debug.Dwarf.CompileUnit.SrcLocCache` with type `u16`.
      version: u16,

      /// Use `std.debug.Dwarf.CompileUnit.SrcLocCache.LineTable` from `std.debug.Dwarf.CompileUnit.SrcLocCache`. Defined as `std.array_hash_map.Auto(u64, LineEntry)`.
      pub const LineTable = std.array_hash_map.Auto(u64, LineEntry);

      /// The `std.debug.Dwarf.CompileUnit.SrcLocCache.LineEntry` struct in `std.debug.Dwarf.CompileUnit.SrcLocCache`.
      pub const LineEntry = struct {

        /// Field of `std.debug.Dwarf.CompileUnit.SrcLocCache.LineEntry` with type `u32`.
        line: u32,

        /// Field of `std.debug.Dwarf.CompileUnit.SrcLocCache.LineEntry` with type `u32`.
        column: u32,

        /// Offset by 1 depending on whether Dwarf version is >= 5.
        file: u32,

        /// Use `std.debug.Dwarf.CompileUnit.SrcLocCache.LineEntry.invalid` from `std.debug.Dwarf.CompileUnit.SrcLocCache.LineEntry`. See `Dwarf.zig` for the target-specific definition.
        pub const invalid: LineEntry = undefined;

        /// Call `std.debug.Dwarf.CompileUnit.SrcLocCache.LineEntry.isInvalid(le: LineEntry)`. The result type is `bool`.
        pub fn isInvalid(le: LineEntry) bool { unreachable; }
      };

      /// Call `std.debug.Dwarf.CompileUnit.SrcLocCache.findSource(slc: *const SrcLocCache, address: u64)`. The result type is `!LineEntry`.
      pub fn findSource(slc: *const SrcLocCache, address: u64) !LineEntry { unreachable; }
    };
  };

  /// The `std.debug.Dwarf.FormValue` union in `std.debug.Dwarf`.
  pub const FormValue = union {

    /// Use `.addr` when a `std.debug.Dwarf.FormValue` value is expected.
    addr,

    /// Use `.addrx` when a `std.debug.Dwarf.FormValue` value is expected.
    addrx,

    /// Use `.block` when a `std.debug.Dwarf.FormValue` value is expected.
    block,

    /// Use `.udata` when a `std.debug.Dwarf.FormValue` value is expected.
    udata,

    /// Use `.data16` when a `std.debug.Dwarf.FormValue` value is expected.
    data16,

    /// Use `.sdata` when a `std.debug.Dwarf.FormValue` value is expected.
    sdata,

    /// Use `.exprloc` when a `std.debug.Dwarf.FormValue` value is expected.
    exprloc,

    /// Use `.flag` when a `std.debug.Dwarf.FormValue` value is expected.
    flag,

    /// Use `.sec_offset` when a `std.debug.Dwarf.FormValue` value is expected.
    sec_offset,

    /// Use `.ref` when a `std.debug.Dwarf.FormValue` value is expected.
    ref,

    /// Use `.ref_addr` when a `std.debug.Dwarf.FormValue` value is expected.
    ref_addr,

    /// Use `.string` when a `std.debug.Dwarf.FormValue` value is expected.
    string,

    /// Use `.strp` when a `std.debug.Dwarf.FormValue` value is expected.
    strp,

    /// Use `.strx` when a `std.debug.Dwarf.FormValue` value is expected.
    strx,

    /// Use `.line_strp` when a `std.debug.Dwarf.FormValue` value is expected.
    line_strp,

    /// Use `.loclistx` when a `std.debug.Dwarf.FormValue` value is expected.
    loclistx,

    /// Use `.rnglistx` when a `std.debug.Dwarf.FormValue` value is expected.
    rnglistx,
  };

  /// The `std.debug.Dwarf.Die` struct in `std.debug.Dwarf`.
  pub const Die = struct {

    /// Field of `std.debug.Dwarf.Die` with type `u64`.
    tag_id: u64,

    /// Field of `std.debug.Dwarf.Die` with type `bool`.
    has_children: bool,

    /// Field of `std.debug.Dwarf.Die` with type `[]Attr`.
    attrs: []Attr,

    /// Call `std.debug.Dwarf.Die.getAttrString(self: *const Die, di: *Dwarf, endian: Endian, id: u64, opt_str: ?[]const u8, compile_unit: *const CompileUnit)`. The result type is `error{ InvalidDebugInfo, MissingDebugInfo }![]const u8`.
    pub fn getAttrString(self: *const Die, di: *Dwarf, endian: Endian, id: u64, opt_str: ?[]const u8, compile_unit: *const CompileUnit) error{ InvalidDebugInfo, MissingDebugInfo }![]const u8 { unreachable; }
  };

  /// Use `std.debug.Dwarf.SectionArray` from `std.debug.Dwarf`. Defined as `[num_sections]?Section`.
  pub const SectionArray = [num_sections]?Section;

  /// Use `std.debug.Dwarf.OpenError` from `std.debug.Dwarf`. Defined as `ScanError`.
  pub const OpenError = ScanError;

  /// Initialize DWARF info. The caller has the responsibility to initialize most
  /// the `Dwarf` fields before calling. `binary_mem` is the raw bytes of the
  /// main binary file (not the secondary debug info file).
  pub fn open(d: *Dwarf, gpa: Allocator, endian: Endian) OpenError!void { unreachable; }

  /// Call `std.debug.Dwarf.section(di: Dwarf, dwarf_section: Section.Id)`. The result type is `?[]const u8`.
  pub fn section(di: Dwarf, dwarf_section: Section.Id) ?[]const u8 { unreachable; }

  /// Call `std.debug.Dwarf.deinit(di: *Dwarf, gpa: Allocator)`. The result type is `void`.
  pub fn deinit(di: *Dwarf, gpa: Allocator) void { unreachable; }

  /// Call `std.debug.Dwarf.getSymbolName(di: *const Dwarf, address: u64)`. The result type is `?[]const u8`.
  pub fn getSymbolName(di: *const Dwarf, address: u64) ?[]const u8 { unreachable; }

  /// Use `std.debug.Dwarf.ScanError` from `std.debug.Dwarf`. See `Dwarf.zig` for the target-specific definition.
  pub const ScanError = undefined;

  /// Call `std.debug.Dwarf.populateRanges(d: *Dwarf, gpa: Allocator, endian: Endian)`. The result type is `ScanError!void`.
  pub fn populateRanges(d: *Dwarf, gpa: Allocator, endian: Endian) ScanError!void { unreachable; }

  /// Call `std.debug.Dwarf.findCompileUnit(di: *const Dwarf, endian: Endian, target_address: u64)`. The result type is `!*CompileUnit`.
  pub fn findCompileUnit(di: *const Dwarf, endian: Endian, target_address: u64) !*CompileUnit { unreachable; }

  /// Call `std.debug.Dwarf.populateSrcLocCache(d: *Dwarf, gpa: Allocator, endian: Endian, cu: *CompileUnit)`. The result type is `ScanError!void`.
  pub fn populateSrcLocCache(d: *Dwarf, gpa: Allocator, endian: Endian, cu: *CompileUnit) ScanError!void { unreachable; }

  /// Call `std.debug.Dwarf.getLineNumberInfo(d: *Dwarf, gpa: Allocator, text_arena: Allocator, endian: Endian, compile_unit: *CompileUnit, target_address: u64)`. The result type is `!std.debug.SourceLocation`.
  pub fn getLineNumberInfo(d: *Dwarf, gpa: Allocator, text_arena: Allocator, endian: Endian, compile_unit: *CompileUnit, target_address: u64) !std.debug.SourceLocation { unreachable; }

  /// Call `std.debug.Dwarf.readUnitHeader(r: *Reader, endian: Endian)`. The result type is `ScanError!UnitHeader`.
  pub fn readUnitHeader(r: *Reader, endian: Endian) ScanError!UnitHeader { unreachable; }

  /// Returns the DWARF register number for an x86_64 register number found in compact unwind info
  pub fn compactUnwindToDwarfRegNumber(unwind_reg_number: u3) !u16 { unreachable; }

  /// Returns `null` for CPU architectures without an instruction pointer register.
  pub fn ipRegNum(arch: std.Target.Cpu.Arch) ?u16 { unreachable; }

  /// Call `std.debug.Dwarf.fpRegNum(arch: std.Target.Cpu.Arch)`. The result type is `u16`.
  pub fn fpRegNum(arch: std.Target.Cpu.Arch) u16 { unreachable; }

  /// Call `std.debug.Dwarf.spRegNum(arch: std.Target.Cpu.Arch)`. The result type is `u16`.
  pub fn spRegNum(arch: std.Target.Cpu.Arch) u16 { unreachable; }

  /// Tells whether unwinding for this target is supported by the Dwarf standard.
  ///
  /// See also `std.debug.SelfInfo.can_unwind` which tells whether the Zig standard
  /// library has a working implementation of unwinding for the current target.
  pub fn supportsUnwinding(target: *const std.Target) bool { unreachable; }

  /// This function is to make it handy to comment out the return and make it
  /// into a crash when working on this file.
  pub fn bad() error{InvalidDebugInfo} { unreachable; }

  /// Call `std.debug.Dwarf.invalidDebugInfoDetected()`. The result type is `void`.
  pub fn invalidDebugInfoDetected() void { unreachable; }

  /// Call `std.debug.Dwarf.missing()`. The result type is `error{MissingDebugInfo}`.
  pub fn missing() error{MissingDebugInfo} { unreachable; }

  /// Call `std.debug.Dwarf.getSymbols(di: *Dwarf, symbol_allocator: Allocator, text_arena: Allocator, endian: Endian, address: u64, resolve_inline_callers: bool, symbols: *std.ArrayList(std.debug.Symbol))`. The result type is `std.debug.SelfInfoError!void`.
  pub fn getSymbols(di: *Dwarf, symbol_allocator: Allocator, text_arena: Allocator, endian: Endian, address: u64, resolve_inline_callers: bool, symbols: *std.ArrayList(std.debug.Symbol)) std.debug.SelfInfoError!void { unreachable; }
};

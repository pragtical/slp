const std = @import("std");

/// Access `std.debug.Pdb` after `const std = @import("std");`.
pub const Pdb = struct {

  /// The `std.debug.Pdb.Module` struct in `std.debug.Pdb`.
  pub const Module = struct {

    /// Field of `std.debug.Pdb.Module` with type `pdb.ModInfo`.
    mod_info: pdb.ModInfo,

    /// Field of `std.debug.Pdb.Module` with type `[]u8`.
    module_name: []u8,

    /// Field of `std.debug.Pdb.Module` with type `[]u8`.
    obj_file_name: []u8,

    /// Field of `std.debug.Pdb.Module` with type `bool`.
    populated: bool,

    /// Field of `std.debug.Pdb.Module` with type `[]u8`.
    symbols: []u8,

    /// Field of `std.debug.Pdb.Module` with type `[]u8`.
    subsect_info: []u8,

    /// Field of `std.debug.Pdb.Module` with type `?usize`.
    checksum_offset: ?usize,

    /// The inlinee source lines, sorted by inlinee, then file, then line number.
    /// This saves us from repeatedly doing linear searches over all inlinees.
    /// We prefer binary search over a hashmap as LLVM somtimes outputs multiple entries
    /// for a single inlinee ID, see `getInlineeSourceLines` for more info.
    inlinee_source_lines: []*align(1) const pdb.InlineeSourceLine,

    /// Call `std.debug.Pdb.Module.deinit(self: *Module, allocator: Allocator)`. The result type is `void`.
    pub fn deinit(self: *Module, allocator: Allocator) void { unreachable; }
  };

  /// Call `std.debug.Pdb.init(gpa: Allocator, file_reader: *File.Reader)`. The result type is `!Pdb`.
  pub fn init(gpa: Allocator, file_reader: *File.Reader) !Pdb { unreachable; }

  /// Call `std.debug.Pdb.deinit(self: *Pdb)`. The result type is `void`.
  pub fn deinit(self: *Pdb) void { unreachable; }

  /// Call `std.debug.Pdb.parseDbiStream(self: *Pdb)`. The result type is `!void`.
  pub fn parseDbiStream(self: *Pdb) !void { unreachable; }

  /// Call `std.debug.Pdb.parseIpiStream(self: *Pdb)`. The result type is `!void`.
  pub fn parseIpiStream(self: *Pdb) !void { unreachable; }

  /// Call `std.debug.Pdb.parseInfoStream(self: *Pdb)`. The result type is `!void`.
  pub fn parseInfoStream(self: *Pdb) !void { unreachable; }

  /// Call `std.debug.Pdb.getProcSym(self: *Pdb, module: *Module, address: u64)`. The result type is `?*align(1) pdb.ProcSym`.
  pub fn getProcSym(self: *Pdb, module: *Module, address: u64) ?*align(1) pdb.ProcSym { unreachable; }

  /// The `std.debug.Pdb.InlineSiteSymIterator` struct in `std.debug.Pdb`.
  pub const InlineSiteSymIterator = struct {

    /// Field of `std.debug.Pdb.InlineSiteSymIterator` with type `usize`.
    module_index: usize,

    /// Field of `std.debug.Pdb.InlineSiteSymIterator` with type `usize`.
    offset: usize,

    /// Field of `std.debug.Pdb.InlineSiteSymIterator` with type `usize`.
    end: usize,

    /// Call `std.debug.Pdb.InlineSiteSymIterator.next(iter: *InlineSiteSymIterator, module: *Module)`. The result type is `?*align(1) pdb.InlineSiteSym`.
    pub fn next(iter: *InlineSiteSymIterator, module: *Module) ?*align(1) pdb.InlineSiteSym { unreachable; }
  };

  /// The `std.debug.Pdb.BinaryAnnotation` union in `std.debug.Pdb`.
  pub const BinaryAnnotation = union {

    /// Use `.code_offset` when a `std.debug.Pdb.BinaryAnnotation` value is expected.
    code_offset,

    /// Use `.change_code_offset_base` when a `std.debug.Pdb.BinaryAnnotation` value is expected.
    change_code_offset_base,

    /// Use `.change_code_offset` when a `std.debug.Pdb.BinaryAnnotation` value is expected.
    change_code_offset,

    /// Use `.change_code_length` when a `std.debug.Pdb.BinaryAnnotation` value is expected.
    change_code_length,

    /// Use `.change_file` when a `std.debug.Pdb.BinaryAnnotation` value is expected.
    change_file,

    /// Use `.change_line_offset` when a `std.debug.Pdb.BinaryAnnotation` value is expected.
    change_line_offset,

    /// Use `.change_line_end_delta` when a `std.debug.Pdb.BinaryAnnotation` value is expected.
    change_line_end_delta,

    /// Use `.change_range_kind` when a `std.debug.Pdb.BinaryAnnotation` value is expected.
    change_range_kind,

    /// Use `.change_column_start` when a `std.debug.Pdb.BinaryAnnotation` value is expected.
    change_column_start,

    /// Use `.change_column_end_delta` when a `std.debug.Pdb.BinaryAnnotation` value is expected.
    change_column_end_delta,

    /// Use `.change_code_offset_and_line_offset` when a `std.debug.Pdb.BinaryAnnotation` value is expected.
    change_code_offset_and_line_offset,

    /// Use `.change_code_length_and_code_offset` when a `std.debug.Pdb.BinaryAnnotation` value is expected.
    change_code_length_and_code_offset,

    /// Use `.change_column_end` when a `std.debug.Pdb.BinaryAnnotation` value is expected.
    change_column_end,

    /// Use `std.debug.Pdb.BinaryAnnotation.RangeKind` from `std.debug.Pdb.BinaryAnnotation`. Defined as `enum(u32) { expression = 0, statement = 1 }`.
    pub const RangeKind = enum(u32) { expression = 0, statement = 1 };

    /// A virtual machine that processed binary annotations.
    pub const RangeIterator = struct {

      /// Field of `std.debug.Pdb.BinaryAnnotation.RangeIterator` with type `Iterator`.
      annotations: Iterator,

      /// Field of `std.debug.Pdb.BinaryAnnotation.RangeIterator` with type `PartialRange`.
      curr: PartialRange,

      /// The previous range is tracked as the code length is sometimes implied by the subsequent
      /// range.
      prev: ?PartialRange,

      /// Call `std.debug.Pdb.BinaryAnnotation.RangeIterator.init(annotations: Iterator)`. The result type is `RangeIterator`.
      pub fn init(annotations: Iterator) RangeIterator { unreachable; }

      /// The `std.debug.Pdb.BinaryAnnotation.RangeIterator.Range` struct in `std.debug.Pdb.BinaryAnnotation.RangeIterator`.
      pub const Range = struct {

        /// Field of `std.debug.Pdb.BinaryAnnotation.RangeIterator.Range` with type `i32`.
        line_offset: i32,

        /// Field of `std.debug.Pdb.BinaryAnnotation.RangeIterator.Range` with type `?u32`.
        file_id: ?u32,

        /// Field of `std.debug.Pdb.BinaryAnnotation.RangeIterator.Range` with type `u32`.
        code_offset: u32,

        /// Field of `std.debug.Pdb.BinaryAnnotation.RangeIterator.Range` with type `u32`.
        code_length: u32,

        /// Call `std.debug.Pdb.BinaryAnnotation.RangeIterator.Range.contains(self: Range, offset_in_func: usize)`. The result type is `bool`.
        pub fn contains(self: Range, offset_in_func: usize) bool { unreachable; }
      };

      /// Call `std.debug.Pdb.BinaryAnnotation.RangeIterator.next(self: *RangeIterator)`. The result type is `error{InvalidDebugInfo}!?Range`.
      pub fn next(self: *RangeIterator) error{InvalidDebugInfo}!?Range { unreachable; }
    };

    /// The `std.debug.Pdb.BinaryAnnotation.Iterator` struct in `std.debug.Pdb.BinaryAnnotation`.
    pub const Iterator = struct {

      /// Field of `std.debug.Pdb.BinaryAnnotation.Iterator` with type `Io.Reader`.
      reader: Io.Reader,

      /// Use `std.debug.Pdb.BinaryAnnotation.Iterator.empty` from `std.debug.Pdb.BinaryAnnotation.Iterator`. Defined as `.{ .reader = .ending_instance }`.
      pub const empty: Iterator = .{ .reader = .ending_instance };

      /// Call `std.debug.Pdb.BinaryAnnotation.Iterator.next(self: *Iterator)`. The result type is `error{InvalidDebugInfo}!?BinaryAnnotation`.
      pub fn next(self: *Iterator) error{InvalidDebugInfo}!?BinaryAnnotation { unreachable; }
    };

    /// Call `std.debug.Pdb.BinaryAnnotation.take(reader: *Io.Reader)`. The result type is `Io.Reader.Error!BinaryAnnotation`.
    pub fn take(reader: *Io.Reader) Io.Reader.Error!BinaryAnnotation { unreachable; }

    /// Call `std.debug.Pdb.BinaryAnnotation.takePackedU32(reader: *Io.Reader)`. The result type is `Io.Reader.Error!u32`.
    pub fn takePackedU32(reader: *Io.Reader) Io.Reader.Error!u32 { unreachable; }

    /// Call `std.debug.Pdb.BinaryAnnotation.takePackedI32(reader: *Io.Reader)`. The result type is `Io.Reader.Error!i32`.
    pub fn takePackedI32(reader: *Io.Reader) Io.Reader.Error!i32 { unreachable; }

    /// Call `std.debug.Pdb.BinaryAnnotation.decodeI32(u: u32)`. The result type is `i32`.
    pub fn decodeI32(u: u32) i32 { unreachable; }
  };

  /// Call `std.debug.Pdb.findInlineeName(self: *const Pdb, inlinee: u32)`. The result type is `?[]const u8`.
  pub fn findInlineeName(self: *const Pdb, inlinee: u32) ?[]const u8 { unreachable; }

  /// Call `std.debug.Pdb.getInlinees(self: *Pdb, module: *Module, proc_sym: *align(1) const pdb.ProcSym)`. The result type is `InlineSiteSymIterator`.
  pub fn getInlinees(self: *Pdb, module: *Module, proc_sym: *align(1) const pdb.ProcSym) InlineSiteSymIterator { unreachable; }

  /// Call `std.debug.Pdb.getBinaryAnnotations(self: *Pdb, module: *Module, site: *align(1) const pdb.InlineSiteSym)`. The result type is `BinaryAnnotation.Iterator`.
  pub fn getBinaryAnnotations(self: *Pdb, module: *Module, site: *align(1) const pdb.InlineSiteSym) BinaryAnnotation.Iterator { unreachable; }

  /// Call `std.debug.Pdb.getInlineSiteSourceLocation(self: *Pdb, gpa: Allocator, mod: *Module, site: *align(1) const pdb.InlineSiteSym, inlinee_src_line: *align(1) const pdb.InlineeSourceLine, offset_in_func: usize)`. The result type is `!?std.debug.SourceLocation`.
  pub fn getInlineSiteSourceLocation(self: *Pdb, gpa: Allocator, mod: *Module, site: *align(1) const pdb.InlineSiteSym, inlinee_src_line: *align(1) const pdb.InlineeSourceLine, offset_in_func: usize) !?std.debug.SourceLocation { unreachable; }

  /// Call `std.debug.Pdb.getFileName(self: *Pdb, gpa: Allocator, mod: *Module, file_id: u32)`. The result type is `![]const u8`.
  pub fn getFileName(self: *Pdb, gpa: Allocator, mod: *Module, file_id: u32) ![]const u8 { unreachable; }

  /// Call `std.debug.Pdb.getSymbolName(self: *Pdb, proc_sym: *align(1) const pdb.ProcSym)`. The result type is `[]const u8`.
  pub fn getSymbolName(self: *Pdb, proc_sym: *align(1) const pdb.ProcSym) []const u8 { unreachable; }

  /// The `std.debug.Pdb.InlineeSourceLocationIterator` struct in `std.debug.Pdb`.
  pub const InlineeSourceLocationIterator = struct {

    /// The iterator assumes that all source lines in the slice are associated
    /// with the same inlinee, and that it is sorted by file, then line number.
    lines: []*align(1) const pdb.InlineeSourceLine,

    /// Use `std.debug.Pdb.InlineeSourceLocationIterator.empty` from `std.debug.Pdb.InlineeSourceLocationIterator`. Defined as `.{ .lines = &.{} }`.
    pub const empty: InlineeSourceLocationIterator = .{ .lines = &.{} };

    /// Call `std.debug.Pdb.InlineeSourceLocationIterator.next(iter: *InlineeSourceLocationIterator)`. The result type is `?*align(1) const pdb.InlineeSourceLine`.
    pub fn next(iter: *InlineeSourceLocationIterator) ?*align(1) const pdb.InlineeSourceLine { unreachable; }
  };

  /// Returns all `pdb.InlineeSourceLine`s for a given module with the given inlinee. Ideally
  /// there would only be one entry per inlinee, but LLVM appears to assign all functions that share
  /// a name the same inlinee ID. This is a bug: https://github.com/llvm/llvm-project/issues/191787
  /// The best the caller can do right now is print all the results.
  pub fn getInlineeSourceLines(self: *Pdb, mod: *Module, inlinee: u32) InlineeSourceLocationIterator { unreachable; }

  /// Call `std.debug.Pdb.getLineNumberInfo(self: *Pdb, gpa: Allocator, module: *Module, address: u64)`. The result type is `!std.debug.SourceLocation`.
  pub fn getLineNumberInfo(self: *Pdb, gpa: Allocator, module: *Module, address: u64) !std.debug.SourceLocation { unreachable; }

  /// Call `std.debug.Pdb.getModule(self: *Pdb, index: usize)`. The result type is `!?*Module`.
  pub fn getModule(self: *Pdb, index: usize) !?*Module { unreachable; }

  /// Call `std.debug.Pdb.getStreamById(self: *Pdb, id: u32)`. The result type is `?*MsfStream`.
  pub fn getStreamById(self: *Pdb, id: u32) ?*MsfStream { unreachable; }

  /// Call `std.debug.Pdb.getStream(self: *Pdb, stream: pdb.StreamType)`. The result type is `?*MsfStream`.
  pub fn getStream(self: *Pdb, stream: pdb.StreamType) ?*MsfStream { unreachable; }
};

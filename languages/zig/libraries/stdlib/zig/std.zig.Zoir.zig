const std = @import("std");

/// Zig Object Intermediate Representation.
/// Simplified AST for the ZON (Zig Object Notation) format.
/// `ZonGen` converts `Ast` to `Zoir`.
pub const Zoir = struct {

  /// The data stored at byte offset 0 when ZOIR is stored in a file.
  pub const Header = struct {

    /// Field of `std.zig.Zoir.Header` with type `u32`.
    nodes_len: u32,

    /// Field of `std.zig.Zoir.Header` with type `u32`.
    extra_len: u32,

    /// Field of `std.zig.Zoir.Header` with type `u32`.
    limbs_len: u32,

    /// Field of `std.zig.Zoir.Header` with type `u32`.
    string_bytes_len: u32,

    /// Field of `std.zig.Zoir.Header` with type `u32`.
    compile_errors_len: u32,

    /// Field of `std.zig.Zoir.Header` with type `u32`.
    error_notes_len: u32,

    /// We could leave this as padding, however it triggers a Valgrind warning because
    /// we read and write undefined bytes to the file system. This is harmless, but
    /// it's essentially free to have a zero field here and makes the warning go away,
    /// making it more likely that following Valgrind warnings will be taken seriously.
    unused: u64,

    /// Field of `std.zig.Zoir.Header` with type `Io.File.INode`.
    stat_inode: Io.File.INode,

    /// Field of `std.zig.Zoir.Header` with type `u64`.
    stat_size: u64,

    /// Field of `std.zig.Zoir.Header` with type `i128`.
    stat_mtime: i128,
  };

  /// Call `std.zig.Zoir.hasCompileErrors(zoir: *const Zoir)`. The result type is `bool`.
  pub fn hasCompileErrors(zoir: *const Zoir) bool { unreachable; }

  /// Call `std.zig.Zoir.deinit(zoir: *const Zoir, gpa: Allocator)`. The result type is `void`.
  pub fn deinit(zoir: *const Zoir, gpa: Allocator) void { unreachable; }

  /// The `std.zig.Zoir.Node` union in `std.zig.Zoir`.
  pub const Node = union {

    /// A literal `true` value.
    true,

    /// A literal `false` value.
    false,

    /// A literal `null` value.
    null,

    /// A literal `inf` value.
    pos_inf,

    /// A literal `-inf` value.
    neg_inf,

    /// A literal `nan` value.
    nan,

    /// A floating-point literal.
    float_literal,

    /// A Unicode codepoint literal.
    char_literal,

    /// An enum literal. The string is the literal, i.e. `foo` for `.foo`.
    enum_literal,

    /// A string literal.
    string_literal,

    /// An empty struct/array literal, i.e. `.{}`.
    empty_literal,

    /// An array literal. The `Range` gives the elements of the array literal.
    array_literal,

    /// The `std.zig.Zoir.Node.Index` enum in `std.zig.Zoir.Node`.
    pub const Index = enum {

      /// Use `.root` when a `std.zig.Zoir.Node.Index` value is expected.
      root,

      /// Call `std.zig.Zoir.Node.Index.get(idx: Index, zoir: *const Zoir)`. The result type is `Node`.
      pub fn get(idx: Index, zoir: *const Zoir) Node { unreachable; }

      /// Call `std.zig.Zoir.Node.Index.getAstNode(idx: Index, zoir: *const Zoir)`. The result type is `std.zig.Ast.Node.Index`.
      pub fn getAstNode(idx: Index, zoir: *const Zoir) std.zig.Ast.Node.Index { unreachable; }

      /// The `std.zig.Zoir.Node.Index.Range` struct in `std.zig.Zoir.Node.Index`.
      pub const Range = struct {

        /// Field of `std.zig.Zoir.Node.Index.Range` with type `Index`.
        start: Index,

        /// Field of `std.zig.Zoir.Node.Index.Range` with type `u32`.
        len: u32,

        /// Call `std.zig.Zoir.Node.Index.Range.at(r: Range, i: u32)`. The result type is `Index`.
        pub fn at(r: Range, i: u32) Index { unreachable; }
      };
    };

    /// The `std.zig.Zoir.Node.Repr` struct in `std.zig.Zoir.Node`.
    pub const Repr = struct {

      /// Field of `std.zig.Zoir.Node.Repr` with type `Tag`.
      tag: Tag,

      /// Field of `std.zig.Zoir.Node.Repr` with type `u32`.
      data: u32,

      /// Field of `std.zig.Zoir.Node.Repr` with type `std.zig.Ast.Node.Index`.
      ast_node: std.zig.Ast.Node.Index,

      /// The `std.zig.Zoir.Node.Repr.Tag` enum in `std.zig.Zoir.Node.Repr`.
      pub const Tag = enum {

        /// `data` is ignored.
        true,

        /// `data` is ignored.
        false,

        /// `data` is ignored.
        null,

        /// `data` is ignored.
        pos_inf,

        /// `data` is ignored.
        neg_inf,

        /// `data` is ignored.
        nan,

        /// `data` is the `i32` value.
        int_literal_small,

        /// `data` is index into `extra` of:
        /// * `limb_count: u32`
        /// * `limbs_idx: u32`
        int_literal_pos,

        /// Identical to `int_literal_pos`, except the value is negative.
        int_literal_neg,

        /// `data` is the `f32` value.
        float_literal_small,

        /// `data` is index into `extra` of 4 elements which are a bitcast `f128`.
        float_literal,

        /// `data` is the `u32` value.
        char_literal,

        /// `data` is a `NullTerminatedString`.
        enum_literal,

        /// `data` is index into `extra` of:
        /// * `start: u32`
        /// * `len: u32`
        string_literal,

        /// Null-terminated string literal,
        /// `data` is a `NullTerminatedString`.
        string_literal_null,

        /// An empty struct/array literal, `.{}`.
        /// `data` is ignored.
        empty_literal,

        /// `data` is index into `extra` of:
        /// * `elem_count: u32`
        /// * `first_elem: Node.Index`
        /// The nodes `first_elem .. first_elem + elem_count` are the children.
        array_literal,

        /// `data` is index into `extra` of:
        /// * `elem_count: u32`
        /// * `first_elem: Node.Index`
        /// * `field_name: NullTerminatedString` for each `elem_count`
        /// The nodes `first_elem .. first_elem + elem_count` are the children.
        struct_literal,
      };
    };
  };

  /// The `std.zig.Zoir.NullTerminatedString` enum in `std.zig.Zoir`.
  pub const NullTerminatedString = enum {

    /// Call `std.zig.Zoir.NullTerminatedString.get(nts: NullTerminatedString, zoir: *const Zoir)`. The result type is `[:0]const u8`.
    pub fn get(nts: NullTerminatedString, zoir: *const Zoir) [:0]const u8 { unreachable; }
  };

  /// The `std.zig.Zoir.CompileError` struct in `std.zig.Zoir`.
  pub const CompileError = struct {

    /// Field of `std.zig.Zoir.CompileError` with type `NullTerminatedString`.
    msg: NullTerminatedString,

    /// Field of `std.zig.Zoir.CompileError` with type `Ast.OptionalTokenIndex`.
    token: Ast.OptionalTokenIndex,

    /// If `token == .none`, this is an `Ast.Node.Index`.
    /// Otherwise, this is a byte offset into `token`.
    node_or_offset: u32,

    /// Ignored if `note_count == 0`.
    first_note: u32,

    /// Field of `std.zig.Zoir.CompileError` with type `u32`.
    note_count: u32,

    /// Call `std.zig.Zoir.CompileError.getNotes(err: CompileError, zoir: *const Zoir)`. The result type is `[]const Note`.
    pub fn getNotes(err: CompileError, zoir: *const Zoir) []const Note { unreachable; }

    /// The `std.zig.Zoir.CompileError.Note` struct in `std.zig.Zoir.CompileError`.
    pub const Note = struct {

      /// Field of `std.zig.Zoir.CompileError.Note` with type `NullTerminatedString`.
      msg: NullTerminatedString,

      /// Field of `std.zig.Zoir.CompileError.Note` with type `Ast.OptionalTokenIndex`.
      token: Ast.OptionalTokenIndex,

      /// If `token == .none`, this is an `Ast.Node.Index`.
      /// Otherwise, this is a byte offset into `token`.
      node_or_offset: u32,
    };
  };
};

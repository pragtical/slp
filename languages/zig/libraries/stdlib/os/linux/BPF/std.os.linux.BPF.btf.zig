const std = @import("std");

/// Access `std.os.linux.BPF.btf` after `const std = @import("std");`.
pub const btf = struct {

  /// Use `std.os.linux.BPF.btf.magic` from `std.os.linux.BPF.btf`. Defined as `0xeb9f`.
  pub const magic = 0xeb9f;

  /// Use `std.os.linux.BPF.btf.version` from `std.os.linux.BPF.btf`. Defined as `1`.
  pub const version = 1;

  /// All offsets are in bytes relative to the end of this header
  pub const Header = struct {

    /// Field of `std.os.linux.BPF.btf.Header` with type `u16`.
    magic: u16,

    /// Field of `std.os.linux.BPF.btf.Header` with type `u8`.
    version: u8,

    /// Field of `std.os.linux.BPF.btf.Header` with type `u8`.
    flags: u8,

    /// Field of `std.os.linux.BPF.btf.Header` with type `u32`.
    hdr_len: u32,

    /// offset of type section
    type_off: u32,

    /// length of type section
    type_len: u32,

    /// offset of string section
    str_off: u32,

    /// length of string section
    str_len: u32,
  };

  /// Max number of type identifiers
  pub const max_type = 0xfffff;

  /// Max offset into string section
  pub const max_name_offset = 0xffffff;

  /// Max number of struct/union/enum member of func args
  pub const max_vlen = 0xffff;

  /// The `std.os.linux.BPF.btf.Type` struct in `std.os.linux.BPF.btf`.
  pub const Type = struct {

    /// Field of `std.os.linux.BPF.btf.Type` with type `u32`.
    name_off: u32,

    /// size is used by Int, Enum, Struct, Union, and DataSec, it tells the size
    /// of the type it is describing
    ///
    /// type is used by Ptr, Typedef, Volatile, Const, Restrict, Func,
    /// FuncProto, and Var. It is a type_id referring to another type
    size_type: extern union { size: u32, typ: u32 },
  };

  /// For some kinds, Type is immediately followed by extra data
  pub const Kind = enum {

    /// Use `.unknown` when a `std.os.linux.BPF.btf.Kind` value is expected.
    unknown,

    /// Use `.int` when a `std.os.linux.BPF.btf.Kind` value is expected.
    int,

    /// Use `.ptr` when a `std.os.linux.BPF.btf.Kind` value is expected.
    ptr,

    /// Use `.array` when a `std.os.linux.BPF.btf.Kind` value is expected.
    array,

    /// Use `.fwd` when a `std.os.linux.BPF.btf.Kind` value is expected.
    fwd,

    /// Use `.typedef` when a `std.os.linux.BPF.btf.Kind` value is expected.
    typedef,

    /// Use `.restrict` when a `std.os.linux.BPF.btf.Kind` value is expected.
    restrict,

    /// Use `.func` when a `std.os.linux.BPF.btf.Kind` value is expected.
    func,

    /// Use `.func_proto` when a `std.os.linux.BPF.btf.Kind` value is expected.
    func_proto,

    /// Use `.datasec` when a `std.os.linux.BPF.btf.Kind` value is expected.
    datasec,

    /// Use `.float` when a `std.os.linux.BPF.btf.Kind` value is expected.
    float,

    /// Use `.decl_tag` when a `std.os.linux.BPF.btf.Kind` value is expected.
    decl_tag,

    /// Use `.type_tag` when a `std.os.linux.BPF.btf.Kind` value is expected.
    type_tag,

    /// Use `.enum64` when a `std.os.linux.BPF.btf.Kind` value is expected.
    enum64,
  };

  /// int kind is followed by this struct
  pub const IntInfo = struct {

    /// Field of `std.os.linux.BPF.btf.IntInfo` with type `u8`.
    bits: u8,

    /// Field of `std.os.linux.BPF.btf.IntInfo` with type `u8`.
    reserved_1: u8,

    /// Field of `std.os.linux.BPF.btf.IntInfo` with type `u8`.
    offset: u8,

    /// Field of `std.os.linux.BPF.btf.IntInfo` with type `u4`.
    reserved_2: u4,
  };

  /// enum kind is followed by this struct
  pub const Enum = struct {

    /// Field of `std.os.linux.BPF.btf.Enum` with type `u32`.
    name_off: u32,

    /// Field of `std.os.linux.BPF.btf.Enum` with type `i32`.
    val: i32,
  };

  /// enum64 kind is followed by this struct
  pub const Enum64 = struct {

    /// Field of `std.os.linux.BPF.btf.Enum64` with type `u32`.
    name_off: u32,

    /// Field of `std.os.linux.BPF.btf.Enum64` with type `i32`.
    val_lo32: i32,

    /// Field of `std.os.linux.BPF.btf.Enum64` with type `i32`.
    val_hi32: i32,
  };

  /// array kind is followed by this struct
  pub const Array = struct {

    /// Field of `std.os.linux.BPF.btf.Array` with type `u32`.
    typ: u32,

    /// Field of `std.os.linux.BPF.btf.Array` with type `u32`.
    index_type: u32,

    /// Field of `std.os.linux.BPF.btf.Array` with type `u32`.
    nelems: u32,
  };

  /// struct and union kinds are followed by multiple Member structs. The exact
  /// number is stored in vlen
  pub const Member = struct {

    /// Field of `std.os.linux.BPF.btf.Member` with type `u32`.
    name_off: u32,

    /// Field of `std.os.linux.BPF.btf.Member` with type `u32`.
    typ: u32,
  };

  /// func_proto is followed by multiple Params, the exact number is stored in vlen
  pub const Param = struct {

    /// Field of `std.os.linux.BPF.btf.Param` with type `u32`.
    name_off: u32,

    /// Field of `std.os.linux.BPF.btf.Param` with type `u32`.
    typ: u32,
  };

  /// The `std.os.linux.BPF.btf.VarLinkage` enum in `std.os.linux.BPF.btf`.
  pub const VarLinkage = enum {

    /// Use `.static` when a `std.os.linux.BPF.btf.VarLinkage` value is expected.
    static,

    /// Use `.global_allocated` when a `std.os.linux.BPF.btf.VarLinkage` value is expected.
    global_allocated,

    /// Use `.global_extern` when a `std.os.linux.BPF.btf.VarLinkage` value is expected.
    global_extern,
  };

  /// The `std.os.linux.BPF.btf.FuncLinkage` enum in `std.os.linux.BPF.btf`.
  pub const FuncLinkage = enum {

    /// Use `.static` when a `std.os.linux.BPF.btf.FuncLinkage` value is expected.
    static,

    /// Use `.global` when a `std.os.linux.BPF.btf.FuncLinkage` value is expected.
    global,

    /// Use `.external` when a `std.os.linux.BPF.btf.FuncLinkage` value is expected.
    external,
  };

  /// var kind is followed by a single Var struct to describe additional
  /// information related to the variable such as its linkage
  pub const Var = struct {

    /// Field of `std.os.linux.BPF.btf.Var` with type `u32`.
    linkage: u32,
  };

  /// datasec kind is followed by multiple VarSecInfo to describe all Var kind
  /// types it contains along with it's in-section offset as well as size.
  pub const VarSecInfo = struct {

    /// Field of `std.os.linux.BPF.btf.VarSecInfo` with type `u32`.
    typ: u32,

    /// Field of `std.os.linux.BPF.btf.VarSecInfo` with type `u32`.
    offset: u32,

    /// Field of `std.os.linux.BPF.btf.VarSecInfo` with type `u32`.
    size: u32,
  };

  /// The `std.os.linux.BPF.btf.DeclTag` struct in `std.os.linux.BPF.btf`.
  pub const DeclTag = struct {

    /// Field of `std.os.linux.BPF.btf.DeclTag` with type `u32`.
    component_idx: u32,
  };
};

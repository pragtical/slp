const std = @import("std");

/// Access `std.zig.llvm.Builder` after `const std = @import("std");`.
pub const Builder = struct {

  /// Use `std.zig.llvm.Builder.expected_args_len` from `std.zig.llvm.Builder`. Defined as `16`.
  pub const expected_args_len = 16;

  /// Use `std.zig.llvm.Builder.expected_attrs_len` from `std.zig.llvm.Builder`. Defined as `16`.
  pub const expected_attrs_len = 16;

  /// Use `std.zig.llvm.Builder.expected_fields_len` from `std.zig.llvm.Builder`. Defined as `32`.
  pub const expected_fields_len = 32;

  /// Use `std.zig.llvm.Builder.expected_gep_indices_len` from `std.zig.llvm.Builder`. Defined as `8`.
  pub const expected_gep_indices_len = 8;

  /// Use `std.zig.llvm.Builder.expected_cases_len` from `std.zig.llvm.Builder`. Defined as `8`.
  pub const expected_cases_len = 8;

  /// Use `std.zig.llvm.Builder.expected_incoming_len` from `std.zig.llvm.Builder`. Defined as `8`.
  pub const expected_incoming_len = 8;

  /// The `std.zig.llvm.Builder.Options` struct in `std.zig.llvm.Builder`.
  pub const Options = struct {

    /// Field of `std.zig.llvm.Builder.Options` with type `Allocator`.
    allocator: Allocator,

    /// Field of `std.zig.llvm.Builder.Options` with type `bool`. Defaults to `true`.
    strip: bool,

    /// Field of `std.zig.llvm.Builder.Options` with type `[]const u8`. Defaults to `&.{}`.
    name: []const u8,

    /// Field of `std.zig.llvm.Builder.Options` with type `*const std.Target`. Defaults to `&builtin.target`.
    target: *const std.Target,
  };

  /// Call `std.zig.llvm.Builder.tripleForTarget(allocator: Allocator, target: *const std.Target)`. The result type is `![]const u8`.
  pub fn tripleForTarget(allocator: Allocator, target: *const std.Target) ![]const u8 { unreachable; }

  /// The `std.zig.llvm.Builder.DataLayout` struct in `std.zig.llvm.Builder`.
  pub const DataLayout = struct {

    /// Field of `std.zig.llvm.Builder.DataLayout` with type `?std.lang.Endian`.
    endian: ?std.lang.Endian,

    /// Field of `std.zig.llvm.Builder.DataLayout` with type `PrimitiveSpec.Map`.
    int_specs: PrimitiveSpec.Map,

    /// Field of `std.zig.llvm.Builder.DataLayout` with type `PrimitiveSpec.Map`.
    float_specs: PrimitiveSpec.Map,

    /// Field of `std.zig.llvm.Builder.DataLayout` with type `PrimitiveSpec.Map`.
    vector_specs: PrimitiveSpec.Map,

    /// Field of `std.zig.llvm.Builder.DataLayout` with type `PointerSpec.Map`.
    pointer_specs: PointerSpec.Map,

    /// Field of `std.zig.llvm.Builder.DataLayout` with type `Alignment`.
    struct_abi_align: Alignment,

    /// Field of `std.zig.llvm.Builder.DataLayout` with type `Alignment`.
    struct_pref_align: Alignment,

    /// Field of `std.zig.llvm.Builder.DataLayout` with type `String`.
    string_repr: String,

    /// Call `std.zig.llvm.Builder.DataLayout.stringForTarget(target: *const std.Target)`. The result type is `[]const u8`.
    pub fn stringForTarget(target: *const std.Target) []const u8 { unreachable; }

    /// Call `std.zig.llvm.Builder.DataLayout.parseString(string_repr: String, builder: *Builder)`. The result type is `Allocator.Error!DataLayout`.
    pub fn parseString(string_repr: String, builder: *Builder) Allocator.Error!DataLayout { unreachable; }

    /// Call `std.zig.llvm.Builder.DataLayout.deinit(data_layout: *DataLayout, gpa: Allocator)`. The result type is `void`.
    pub fn deinit(data_layout: *DataLayout, gpa: Allocator) void { unreachable; }

    /// Call `std.zig.llvm.Builder.DataLayout.getIntegerSpec(data_layout: *const DataLayout, bit_width: Type.Size)`. The result type is `PrimitiveSpec`.
    pub fn getIntegerSpec(data_layout: *const DataLayout, bit_width: Type.Size) PrimitiveSpec { unreachable; }

    /// Call `std.zig.llvm.Builder.DataLayout.getFloatSpec(data_layout: *const DataLayout, bit_width: Type.Size)`. The result type is `PrimitiveSpec`.
    pub fn getFloatSpec(data_layout: *const DataLayout, bit_width: Type.Size) PrimitiveSpec { unreachable; }

    /// Call `std.zig.llvm.Builder.DataLayout.getVectorSpec(data_layout: *const DataLayout, bit_width: Type.Size)`. The result type is `PrimitiveSpec`.
    pub fn getVectorSpec(data_layout: *const DataLayout, bit_width: Type.Size) PrimitiveSpec { unreachable; }

    /// Call `std.zig.llvm.Builder.DataLayout.getPointerSpec(data_layout: *const DataLayout, addr_space: AddrSpace)`. The result type is `PointerSpec`.
    pub fn getPointerSpec(data_layout: *const DataLayout, addr_space: AddrSpace) PointerSpec { unreachable; }
  };

  /// The `std.zig.llvm.Builder.String` enum in `std.zig.llvm.Builder`.
  pub const String = enum {

    /// Use `.none` when a `std.zig.llvm.Builder.String` value is expected.
    none,

    /// Use `.empty` when a `std.zig.llvm.Builder.String` value is expected.
    empty,

    /// Call `std.zig.llvm.Builder.String.isAnon(self: String)`. The result type is `bool`.
    pub fn isAnon(self: String) bool { unreachable; }

    /// Call `std.zig.llvm.Builder.String.slice(self: String, builder: *const Builder)`. The result type is `?[]const u8`.
    pub fn slice(self: String, builder: *const Builder) ?[]const u8 { unreachable; }

    /// Call `std.zig.llvm.Builder.String.fmt(self: String, builder: *const Builder)`. The result type is `std.fmt.Alt(FormatData, format)`.
    pub fn fmt(self: String, builder: *const Builder) std.fmt.Alt(FormatData, format) { unreachable; }

    /// Call `std.zig.llvm.Builder.String.fmtQ(self: String, builder: *const Builder)`. The result type is `std.fmt.Alt(FormatData, format)`.
    pub fn fmtQ(self: String, builder: *const Builder) std.fmt.Alt(FormatData, format) { unreachable; }

    /// Call `std.zig.llvm.Builder.String.fmtRaw(self: String, builder: *const Builder)`. The result type is `std.fmt.Alt(FormatData, format)`.
    pub fn fmtRaw(self: String, builder: *const Builder) std.fmt.Alt(FormatData, format) { unreachable; }
  };

  /// The `std.zig.llvm.Builder.BinaryOpcode` enum in `std.zig.llvm.Builder`.
  pub const BinaryOpcode = enum {

    /// Use `.add` when a `std.zig.llvm.Builder.BinaryOpcode` value is expected.
    add,

    /// Use `.sub` when a `std.zig.llvm.Builder.BinaryOpcode` value is expected.
    sub,

    /// Use `.mul` when a `std.zig.llvm.Builder.BinaryOpcode` value is expected.
    mul,

    /// Use `.udiv` when a `std.zig.llvm.Builder.BinaryOpcode` value is expected.
    udiv,

    /// Use `.sdiv` when a `std.zig.llvm.Builder.BinaryOpcode` value is expected.
    sdiv,

    /// Use `.urem` when a `std.zig.llvm.Builder.BinaryOpcode` value is expected.
    urem,

    /// Use `.srem` when a `std.zig.llvm.Builder.BinaryOpcode` value is expected.
    srem,

    /// Use `.shl` when a `std.zig.llvm.Builder.BinaryOpcode` value is expected.
    shl,

    /// Use `.lshr` when a `std.zig.llvm.Builder.BinaryOpcode` value is expected.
    lshr,

    /// Use `.ashr` when a `std.zig.llvm.Builder.BinaryOpcode` value is expected.
    ashr,

    /// Use `.xor` when a `std.zig.llvm.Builder.BinaryOpcode` value is expected.
    xor,
  };

  /// The `std.zig.llvm.Builder.CastOpcode` enum in `std.zig.llvm.Builder`.
  pub const CastOpcode = enum {

    /// Use `.trunc` when a `std.zig.llvm.Builder.CastOpcode` value is expected.
    trunc,

    /// Use `.zext` when a `std.zig.llvm.Builder.CastOpcode` value is expected.
    zext,

    /// Use `.sext` when a `std.zig.llvm.Builder.CastOpcode` value is expected.
    sext,

    /// Use `.fptoui` when a `std.zig.llvm.Builder.CastOpcode` value is expected.
    fptoui,

    /// Use `.fptosi` when a `std.zig.llvm.Builder.CastOpcode` value is expected.
    fptosi,

    /// Use `.uitofp` when a `std.zig.llvm.Builder.CastOpcode` value is expected.
    uitofp,

    /// Use `.sitofp` when a `std.zig.llvm.Builder.CastOpcode` value is expected.
    sitofp,

    /// Use `.fptrunc` when a `std.zig.llvm.Builder.CastOpcode` value is expected.
    fptrunc,

    /// Use `.fpext` when a `std.zig.llvm.Builder.CastOpcode` value is expected.
    fpext,

    /// Use `.ptrtoint` when a `std.zig.llvm.Builder.CastOpcode` value is expected.
    ptrtoint,

    /// Use `.inttoptr` when a `std.zig.llvm.Builder.CastOpcode` value is expected.
    inttoptr,

    /// Use `.bitcast` when a `std.zig.llvm.Builder.CastOpcode` value is expected.
    bitcast,

    /// Use `.addrspacecast` when a `std.zig.llvm.Builder.CastOpcode` value is expected.
    addrspacecast,
  };

  /// The `std.zig.llvm.Builder.CmpPredicate` enum in `std.zig.llvm.Builder`.
  pub const CmpPredicate = enum {

    /// Use `.fcmp_false` when a `std.zig.llvm.Builder.CmpPredicate` value is expected.
    fcmp_false,

    /// Use `.fcmp_oeq` when a `std.zig.llvm.Builder.CmpPredicate` value is expected.
    fcmp_oeq,

    /// Use `.fcmp_ogt` when a `std.zig.llvm.Builder.CmpPredicate` value is expected.
    fcmp_ogt,

    /// Use `.fcmp_oge` when a `std.zig.llvm.Builder.CmpPredicate` value is expected.
    fcmp_oge,

    /// Use `.fcmp_olt` when a `std.zig.llvm.Builder.CmpPredicate` value is expected.
    fcmp_olt,

    /// Use `.fcmp_ole` when a `std.zig.llvm.Builder.CmpPredicate` value is expected.
    fcmp_ole,

    /// Use `.fcmp_one` when a `std.zig.llvm.Builder.CmpPredicate` value is expected.
    fcmp_one,

    /// Use `.fcmp_ord` when a `std.zig.llvm.Builder.CmpPredicate` value is expected.
    fcmp_ord,

    /// Use `.fcmp_uno` when a `std.zig.llvm.Builder.CmpPredicate` value is expected.
    fcmp_uno,

    /// Use `.fcmp_ueq` when a `std.zig.llvm.Builder.CmpPredicate` value is expected.
    fcmp_ueq,

    /// Use `.fcmp_ugt` when a `std.zig.llvm.Builder.CmpPredicate` value is expected.
    fcmp_ugt,

    /// Use `.fcmp_uge` when a `std.zig.llvm.Builder.CmpPredicate` value is expected.
    fcmp_uge,

    /// Use `.fcmp_ult` when a `std.zig.llvm.Builder.CmpPredicate` value is expected.
    fcmp_ult,

    /// Use `.fcmp_ule` when a `std.zig.llvm.Builder.CmpPredicate` value is expected.
    fcmp_ule,

    /// Use `.fcmp_une` when a `std.zig.llvm.Builder.CmpPredicate` value is expected.
    fcmp_une,

    /// Use `.fcmp_true` when a `std.zig.llvm.Builder.CmpPredicate` value is expected.
    fcmp_true,

    /// Use `.icmp_eq` when a `std.zig.llvm.Builder.CmpPredicate` value is expected.
    icmp_eq,

    /// Use `.icmp_ne` when a `std.zig.llvm.Builder.CmpPredicate` value is expected.
    icmp_ne,

    /// Use `.icmp_ugt` when a `std.zig.llvm.Builder.CmpPredicate` value is expected.
    icmp_ugt,

    /// Use `.icmp_uge` when a `std.zig.llvm.Builder.CmpPredicate` value is expected.
    icmp_uge,

    /// Use `.icmp_ult` when a `std.zig.llvm.Builder.CmpPredicate` value is expected.
    icmp_ult,

    /// Use `.icmp_ule` when a `std.zig.llvm.Builder.CmpPredicate` value is expected.
    icmp_ule,

    /// Use `.icmp_sgt` when a `std.zig.llvm.Builder.CmpPredicate` value is expected.
    icmp_sgt,

    /// Use `.icmp_sge` when a `std.zig.llvm.Builder.CmpPredicate` value is expected.
    icmp_sge,

    /// Use `.icmp_slt` when a `std.zig.llvm.Builder.CmpPredicate` value is expected.
    icmp_slt,

    /// Use `.icmp_sle` when a `std.zig.llvm.Builder.CmpPredicate` value is expected.
    icmp_sle,
  };

  /// The `std.zig.llvm.Builder.Type` enum in `std.zig.llvm.Builder`.
  pub const Type = enum {

    /// Use `.void` when a `std.zig.llvm.Builder.Type` value is expected.
    void,

    /// Use `.half` when a `std.zig.llvm.Builder.Type` value is expected.
    half,

    /// Use `.bfloat` when a `std.zig.llvm.Builder.Type` value is expected.
    bfloat,

    /// Use `.float` when a `std.zig.llvm.Builder.Type` value is expected.
    float,

    /// Use `.double` when a `std.zig.llvm.Builder.Type` value is expected.
    double,

    /// Use `.fp128` when a `std.zig.llvm.Builder.Type` value is expected.
    fp128,

    /// Use `.x86_fp80` when a `std.zig.llvm.Builder.Type` value is expected.
    x86_fp80,

    /// Use `.ppc_fp128` when a `std.zig.llvm.Builder.Type` value is expected.
    ppc_fp128,

    /// Use `.x86_amx` when a `std.zig.llvm.Builder.Type` value is expected.
    x86_amx,

    /// Use `.x86_mmx` when a `std.zig.llvm.Builder.Type` value is expected.
    x86_mmx,

    /// Use `.label` when a `std.zig.llvm.Builder.Type` value is expected.
    label,

    /// Use `.token` when a `std.zig.llvm.Builder.Type` value is expected.
    token,

    /// Use `.metadata` when a `std.zig.llvm.Builder.Type` value is expected.
    metadata,

    /// Use `.i1` when a `std.zig.llvm.Builder.Type` value is expected.
    i1,

    /// Use `.i8` when a `std.zig.llvm.Builder.Type` value is expected.
    i8,

    /// Use `.i16` when a `std.zig.llvm.Builder.Type` value is expected.
    i16,

    /// Use `.i29` when a `std.zig.llvm.Builder.Type` value is expected.
    i29,

    /// Use `.i32` when a `std.zig.llvm.Builder.Type` value is expected.
    i32,

    /// Use `.i64` when a `std.zig.llvm.Builder.Type` value is expected.
    i64,

    /// Use `.i80` when a `std.zig.llvm.Builder.Type` value is expected.
    i80,

    /// Use `.i128` when a `std.zig.llvm.Builder.Type` value is expected.
    i128,

    /// Use `.ptr` when a `std.zig.llvm.Builder.Type` value is expected.
    ptr,

    /// Use `.none` when a `std.zig.llvm.Builder.Type` value is expected.
    none,

    /// Use `std.zig.llvm.Builder.Type.ptr_amdgpu_constant` from `std.zig.llvm.Builder.Type`. See `Builder.zig` for the target-specific definition.
    pub const ptr_amdgpu_constant = undefined;

    /// The `std.zig.llvm.Builder.Type.Tag` enum in `std.zig.llvm.Builder.Type`.
    pub const Tag = enum {

      /// Use `.simple` when a `std.zig.llvm.Builder.Type.Tag` value is expected.
      simple,

      /// Use `.function` when a `std.zig.llvm.Builder.Type.Tag` value is expected.
      function,

      /// Use `.vararg_function` when a `std.zig.llvm.Builder.Type.Tag` value is expected.
      vararg_function,

      /// Use `.integer` when a `std.zig.llvm.Builder.Type.Tag` value is expected.
      integer,

      /// Use `.pointer` when a `std.zig.llvm.Builder.Type.Tag` value is expected.
      pointer,

      /// Use `.target` when a `std.zig.llvm.Builder.Type.Tag` value is expected.
      target,

      /// Use `.vector` when a `std.zig.llvm.Builder.Type.Tag` value is expected.
      vector,

      /// Use `.scalable_vector` when a `std.zig.llvm.Builder.Type.Tag` value is expected.
      scalable_vector,

      /// Use `.small_array` when a `std.zig.llvm.Builder.Type.Tag` value is expected.
      small_array,

      /// Use `.array` when a `std.zig.llvm.Builder.Type.Tag` value is expected.
      array,

      /// Use `.structure` when a `std.zig.llvm.Builder.Type.Tag` value is expected.
      structure,

      /// Use `.packed_structure` when a `std.zig.llvm.Builder.Type.Tag` value is expected.
      packed_structure,

      /// Use `.named_structure` when a `std.zig.llvm.Builder.Type.Tag` value is expected.
      named_structure,
    };

    /// The `std.zig.llvm.Builder.Type.Simple` enum in `std.zig.llvm.Builder.Type`.
    pub const Simple = enum {

      /// Use `.void` when a `std.zig.llvm.Builder.Type.Simple` value is expected.
      void,

      /// Use `.half` when a `std.zig.llvm.Builder.Type.Simple` value is expected.
      half,

      /// Use `.bfloat` when a `std.zig.llvm.Builder.Type.Simple` value is expected.
      bfloat,

      /// Use `.float` when a `std.zig.llvm.Builder.Type.Simple` value is expected.
      float,

      /// Use `.double` when a `std.zig.llvm.Builder.Type.Simple` value is expected.
      double,

      /// Use `.fp128` when a `std.zig.llvm.Builder.Type.Simple` value is expected.
      fp128,

      /// Use `.x86_fp80` when a `std.zig.llvm.Builder.Type.Simple` value is expected.
      x86_fp80,

      /// Use `.ppc_fp128` when a `std.zig.llvm.Builder.Type.Simple` value is expected.
      ppc_fp128,

      /// Use `.x86_amx` when a `std.zig.llvm.Builder.Type.Simple` value is expected.
      x86_amx,

      /// Use `.x86_mmx` when a `std.zig.llvm.Builder.Type.Simple` value is expected.
      x86_mmx,

      /// Use `.label` when a `std.zig.llvm.Builder.Type.Simple` value is expected.
      label,

      /// Use `.token` when a `std.zig.llvm.Builder.Type.Simple` value is expected.
      token,

      /// Use `.metadata` when a `std.zig.llvm.Builder.Type.Simple` value is expected.
      metadata,
    };

    /// The `std.zig.llvm.Builder.Type.Function` struct in `std.zig.llvm.Builder.Type`.
    pub const Function = struct {

      /// Field of `std.zig.llvm.Builder.Type.Function` with type `Type`.
      ret: Type,

      /// Field of `std.zig.llvm.Builder.Type.Function` with type `u32`.
      params_len: u32,

      /// Use `std.zig.llvm.Builder.Type.Function.Kind` from `std.zig.llvm.Builder.Type.Function`. Defined as `enum { normal, vararg }`.
      pub const Kind = enum { normal, vararg };
    };

    /// The `std.zig.llvm.Builder.Type.Target` struct in `std.zig.llvm.Builder.Type`.
    pub const Target = struct {

      /// Field of `std.zig.llvm.Builder.Type.Target` with type `String`.
      name: String,

      /// Field of `std.zig.llvm.Builder.Type.Target` with type `u32`.
      types_len: u32,

      /// Field of `std.zig.llvm.Builder.Type.Target` with type `u32`.
      ints_len: u32,
    };

    /// The `std.zig.llvm.Builder.Type.Vector` struct in `std.zig.llvm.Builder.Type`.
    pub const Vector = struct {

      /// Field of `std.zig.llvm.Builder.Type.Vector` with type `u32`.
      len: u32,

      /// Field of `std.zig.llvm.Builder.Type.Vector` with type `Type`.
      child: Type,

      /// Use `std.zig.llvm.Builder.Type.Vector.Kind` from `std.zig.llvm.Builder.Type.Vector`. Defined as `enum { normal, scalable }`.
      pub const Kind = enum { normal, scalable };
    };

    /// The `std.zig.llvm.Builder.Type.Array` struct in `std.zig.llvm.Builder.Type`.
    pub const Array = struct {

      /// Field of `std.zig.llvm.Builder.Type.Array` with type `u32`.
      len_lo: u32,

      /// Field of `std.zig.llvm.Builder.Type.Array` with type `u32`.
      len_hi: u32,

      /// Field of `std.zig.llvm.Builder.Type.Array` with type `Type`.
      child: Type,
    };

    /// The `std.zig.llvm.Builder.Type.Structure` struct in `std.zig.llvm.Builder.Type`.
    pub const Structure = struct {

      /// Field of `std.zig.llvm.Builder.Type.Structure` with type `u32`.
      fields_len: u32,

      /// Use `std.zig.llvm.Builder.Type.Structure.Kind` from `std.zig.llvm.Builder.Type.Structure`. Defined as `enum { normal, @"packed" }`.
      pub const Kind = enum { normal, @"packed" };
    };

    /// The `std.zig.llvm.Builder.Type.NamedStructure` struct in `std.zig.llvm.Builder.Type`.
    pub const NamedStructure = struct {

      /// Field of `std.zig.llvm.Builder.Type.NamedStructure` with type `String`.
      id: String,

      /// Field of `std.zig.llvm.Builder.Type.NamedStructure` with type `Type`.
      body: Type,
    };

    /// The `std.zig.llvm.Builder.Type.Item` struct in `std.zig.llvm.Builder.Type`.
    pub const Item = struct {

      /// Field of `std.zig.llvm.Builder.Type.Item` with type `Tag`.
      tag: Tag,

      /// Field of `std.zig.llvm.Builder.Type.Item` with type `ExtraIndex`.
      data: ExtraIndex,

      /// Use `std.zig.llvm.Builder.Type.Item.ExtraIndex` from `std.zig.llvm.Builder.Type.Item`. Defined as `u28`.
      pub const ExtraIndex = u28;
    };

    /// Call `std.zig.llvm.Builder.Type.tag(self: Type, builder: *const Builder)`. The result type is `Tag`.
    pub fn tag(self: Type, builder: *const Builder) Tag { unreachable; }

    /// Call `std.zig.llvm.Builder.Type.unnamedTag(self: Type, builder: *const Builder)`. The result type is `Tag`.
    pub fn unnamedTag(self: Type, builder: *const Builder) Tag { unreachable; }

    /// Call `std.zig.llvm.Builder.Type.scalarTag(self: Type, builder: *const Builder)`. The result type is `Tag`.
    pub fn scalarTag(self: Type, builder: *const Builder) Tag { unreachable; }

    /// Call `std.zig.llvm.Builder.Type.isFloatingPoint(self: Type)`. The result type is `bool`.
    pub fn isFloatingPoint(self: Type) bool { unreachable; }

    /// Call `std.zig.llvm.Builder.Type.isInteger(self: Type, builder: *const Builder)`. The result type is `bool`.
    pub fn isInteger(self: Type, builder: *const Builder) bool { unreachable; }

    /// Call `std.zig.llvm.Builder.Type.isPointer(self: Type, builder: *const Builder)`. The result type is `bool`.
    pub fn isPointer(self: Type, builder: *const Builder) bool { unreachable; }

    /// Call `std.zig.llvm.Builder.Type.pointerAddrSpace(self: Type, builder: *const Builder)`. The result type is `AddrSpace`.
    pub fn pointerAddrSpace(self: Type, builder: *const Builder) AddrSpace { unreachable; }

    /// Call `std.zig.llvm.Builder.Type.isFunction(self: Type, builder: *const Builder)`. The result type is `bool`.
    pub fn isFunction(self: Type, builder: *const Builder) bool { unreachable; }

    /// Call `std.zig.llvm.Builder.Type.functionKind(self: Type, builder: *const Builder)`. The result type is `Type.Function.Kind`.
    pub fn functionKind(self: Type, builder: *const Builder) Type.Function.Kind { unreachable; }

    /// Call `std.zig.llvm.Builder.Type.functionParameters(self: Type, builder: *const Builder)`. The result type is `[]const Type`.
    pub fn functionParameters(self: Type, builder: *const Builder) []const Type { unreachable; }

    /// Call `std.zig.llvm.Builder.Type.functionReturn(self: Type, builder: *const Builder)`. The result type is `Type`.
    pub fn functionReturn(self: Type, builder: *const Builder) Type { unreachable; }

    /// Call `std.zig.llvm.Builder.Type.isVector(self: Type, builder: *const Builder)`. The result type is `bool`.
    pub fn isVector(self: Type, builder: *const Builder) bool { unreachable; }

    /// Call `std.zig.llvm.Builder.Type.vectorKind(self: Type, builder: *const Builder)`. The result type is `Type.Vector.Kind`.
    pub fn vectorKind(self: Type, builder: *const Builder) Type.Vector.Kind { unreachable; }

    /// Call `std.zig.llvm.Builder.Type.isStruct(self: Type, builder: *const Builder)`. The result type is `bool`.
    pub fn isStruct(self: Type, builder: *const Builder) bool { unreachable; }

    /// Call `std.zig.llvm.Builder.Type.structKind(self: Type, builder: *const Builder)`. The result type is `Type.Structure.Kind`.
    pub fn structKind(self: Type, builder: *const Builder) Type.Structure.Kind { unreachable; }

    /// Call `std.zig.llvm.Builder.Type.isAggregate(self: Type, builder: *const Builder)`. The result type is `bool`.
    pub fn isAggregate(self: Type, builder: *const Builder) bool { unreachable; }

    /// Call `std.zig.llvm.Builder.Type.scalarBits(self: Type, builder: *const Builder)`. The result type is `u24`.
    pub fn scalarBits(self: Type, builder: *const Builder) u24 { unreachable; }

    /// Call `std.zig.llvm.Builder.Type.childType(self: Type, builder: *const Builder)`. The result type is `Type`.
    pub fn childType(self: Type, builder: *const Builder) Type { unreachable; }

    /// Call `std.zig.llvm.Builder.Type.scalarType(self: Type, builder: *const Builder)`. The result type is `Type`.
    pub fn scalarType(self: Type, builder: *const Builder) Type { unreachable; }

    /// Call `std.zig.llvm.Builder.Type.changeScalar(self: Type, scalar: Type, builder: *Builder)`. The result type is `Allocator.Error!Type`.
    pub fn changeScalar(self: Type, scalar: Type, builder: *Builder) Allocator.Error!Type { unreachable; }

    /// Call `std.zig.llvm.Builder.Type.changeScalarAssumeCapacity(self: Type, scalar: Type, builder: *Builder)`. The result type is `Type`.
    pub fn changeScalarAssumeCapacity(self: Type, scalar: Type, builder: *Builder) Type { unreachable; }

    /// Call `std.zig.llvm.Builder.Type.vectorLen(self: Type, builder: *const Builder)`. The result type is `u32`.
    pub fn vectorLen(self: Type, builder: *const Builder) u32 { unreachable; }

    /// Call `std.zig.llvm.Builder.Type.changeLength(self: Type, len: u32, builder: *Builder)`. The result type is `Allocator.Error!Type`.
    pub fn changeLength(self: Type, len: u32, builder: *Builder) Allocator.Error!Type { unreachable; }

    /// Call `std.zig.llvm.Builder.Type.changeLengthAssumeCapacity(self: Type, len: u32, builder: *Builder)`. The result type is `Type`.
    pub fn changeLengthAssumeCapacity(self: Type, len: u32, builder: *Builder) Type { unreachable; }

    /// Call `std.zig.llvm.Builder.Type.aggregateLen(self: Type, builder: *const Builder)`. The result type is `usize`.
    pub fn aggregateLen(self: Type, builder: *const Builder) usize { unreachable; }

    /// Call `std.zig.llvm.Builder.Type.structFields(self: Type, builder: *const Builder)`. The result type is `[]const Type`.
    pub fn structFields(self: Type, builder: *const Builder) []const Type { unreachable; }

    /// Call `std.zig.llvm.Builder.Type.childTypeAt(self: Type, indices: []const u32, builder: *const Builder)`. The result type is `Type`.
    pub fn childTypeAt(self: Type, indices: []const u32, builder: *const Builder) Type { unreachable; }

    /// Call `std.zig.llvm.Builder.Type.targetLayoutType(self: Type, builder: *const Builder)`. The result type is `Type`.
    pub fn targetLayoutType(self: Type, builder: *const Builder) Type { unreachable; }

    /// Call `std.zig.llvm.Builder.Type.isSized(self: Type, builder: *const Builder)`. The result type is `Allocator.Error!bool`.
    pub fn isSized(self: Type, builder: *const Builder) Allocator.Error!bool { unreachable; }

    /// Call `std.zig.llvm.Builder.Type.fmt(self: Type, builder: *const Builder, mode: FormatData.Mode)`. The result type is `std.fmt.Alt(FormatData, format)`.
    pub fn fmt(self: Type, builder: *const Builder, mode: FormatData.Mode) std.fmt.Alt(FormatData, format) { unreachable; }

    /// Call `std.zig.llvm.Builder.Type.bits(ty: Type, builder: *const Builder)`. The result type is `Size`.
    pub fn bits(ty: Type, builder: *const Builder) Size { unreachable; }

    /// Call `std.zig.llvm.Builder.Type.storeSize(ty: Type, builder: *const Builder)`. The result type is `Size`.
    pub fn storeSize(ty: Type, builder: *const Builder) Size { unreachable; }

    /// Call `std.zig.llvm.Builder.Type.allocSize(ty: Type, builder: *const Builder)`. The result type is `Size`.
    pub fn allocSize(ty: Type, builder: *const Builder) Size { unreachable; }

    /// Call `std.zig.llvm.Builder.Type.alignment(ty: Type, kind: enum { abi, pref }, builder: *const Builder)`. The result type is `Alignment`.
    pub fn alignment(ty: Type, kind: enum { abi, pref }, builder: *const Builder) Alignment { unreachable; }
  };

  /// The `std.zig.llvm.Builder.Attribute` union in `std.zig.llvm.Builder`.
  pub const Attribute = union {

    /// Use `.zeroext` when a `std.zig.llvm.Builder.Attribute` value is expected.
    zeroext,

    /// Use `.signext` when a `std.zig.llvm.Builder.Attribute` value is expected.
    signext,

    /// Use `.noext` when a `std.zig.llvm.Builder.Attribute` value is expected.
    noext,

    /// Use `.inreg` when a `std.zig.llvm.Builder.Attribute` value is expected.
    inreg,

    /// Use `.byval` when a `std.zig.llvm.Builder.Attribute` value is expected.
    byval,

    /// Use `.byref` when a `std.zig.llvm.Builder.Attribute` value is expected.
    byref,

    /// Use `.preallocated` when a `std.zig.llvm.Builder.Attribute` value is expected.
    preallocated,

    /// Use `.inalloca` when a `std.zig.llvm.Builder.Attribute` value is expected.
    inalloca,

    /// Use `.sret` when a `std.zig.llvm.Builder.Attribute` value is expected.
    sret,

    /// Use `.elementtype` when a `std.zig.llvm.Builder.Attribute` value is expected.
    elementtype,

    /// Use `.nocapture` when a `std.zig.llvm.Builder.Attribute` value is expected.
    nocapture,

    /// Use `.captures` when a `std.zig.llvm.Builder.Attribute` value is expected.
    captures,

    /// Use `.nofree` when a `std.zig.llvm.Builder.Attribute` value is expected.
    nofree,

    /// Use `.nest` when a `std.zig.llvm.Builder.Attribute` value is expected.
    nest,

    /// Use `.returned` when a `std.zig.llvm.Builder.Attribute` value is expected.
    returned,

    /// Use `.nonnull` when a `std.zig.llvm.Builder.Attribute` value is expected.
    nonnull,

    /// Use `.dereferenceable` when a `std.zig.llvm.Builder.Attribute` value is expected.
    dereferenceable,

    /// Use `.dereferenceable_or_null` when a `std.zig.llvm.Builder.Attribute` value is expected.
    dereferenceable_or_null,

    /// Use `.swiftself` when a `std.zig.llvm.Builder.Attribute` value is expected.
    swiftself,

    /// Use `.swiftasync` when a `std.zig.llvm.Builder.Attribute` value is expected.
    swiftasync,

    /// Use `.swifterror` when a `std.zig.llvm.Builder.Attribute` value is expected.
    swifterror,

    /// Use `.immarg` when a `std.zig.llvm.Builder.Attribute` value is expected.
    immarg,

    /// Use `.noundef` when a `std.zig.llvm.Builder.Attribute` value is expected.
    noundef,

    /// Use `.nofpclass` when a `std.zig.llvm.Builder.Attribute` value is expected.
    nofpclass,

    /// Use `.alignstack` when a `std.zig.llvm.Builder.Attribute` value is expected.
    alignstack,

    /// Use `.allocalign` when a `std.zig.llvm.Builder.Attribute` value is expected.
    allocalign,

    /// Use `.allocptr` when a `std.zig.llvm.Builder.Attribute` value is expected.
    allocptr,

    /// Use `.readnone` when a `std.zig.llvm.Builder.Attribute` value is expected.
    readnone,

    /// Use `.readonly` when a `std.zig.llvm.Builder.Attribute` value is expected.
    readonly,

    /// Use `.writeonly` when a `std.zig.llvm.Builder.Attribute` value is expected.
    writeonly,

    /// Use `.writable` when a `std.zig.llvm.Builder.Attribute` value is expected.
    writable,

    /// Use `.initializes` when a `std.zig.llvm.Builder.Attribute` value is expected.
    initializes,

    /// Use `.dead_on_unwind` when a `std.zig.llvm.Builder.Attribute` value is expected.
    dead_on_unwind,

    /// Use `.dead_on_return` when a `std.zig.llvm.Builder.Attribute` value is expected.
    dead_on_return,

    /// Use `.range` when a `std.zig.llvm.Builder.Attribute` value is expected.
    range,

    /// Use `.allockind` when a `std.zig.llvm.Builder.Attribute` value is expected.
    allockind,

    /// Use `.allocsize` when a `std.zig.llvm.Builder.Attribute` value is expected.
    allocsize,

    /// Use `.alwaysinline` when a `std.zig.llvm.Builder.Attribute` value is expected.
    alwaysinline,

    /// Use `.builtin` when a `std.zig.llvm.Builder.Attribute` value is expected.
    builtin,

    /// Use `.cold` when a `std.zig.llvm.Builder.Attribute` value is expected.
    cold,

    /// Use `.convergent` when a `std.zig.llvm.Builder.Attribute` value is expected.
    convergent,

    /// Use `.disable_sanitizer_instrumentation` when a `std.zig.llvm.Builder.Attribute` value is expected.
    disable_sanitizer_instrumentation,

    /// Use `.fn_ret_thunk_extern` when a `std.zig.llvm.Builder.Attribute` value is expected.
    fn_ret_thunk_extern,

    /// Use `.hot` when a `std.zig.llvm.Builder.Attribute` value is expected.
    hot,

    /// Use `.inlinehint` when a `std.zig.llvm.Builder.Attribute` value is expected.
    inlinehint,

    /// Use `.jumptable` when a `std.zig.llvm.Builder.Attribute` value is expected.
    jumptable,

    /// Use `.memory` when a `std.zig.llvm.Builder.Attribute` value is expected.
    memory,

    /// Use `.minsize` when a `std.zig.llvm.Builder.Attribute` value is expected.
    minsize,

    /// Use `.naked` when a `std.zig.llvm.Builder.Attribute` value is expected.
    naked,

    /// Use `.nobuiltin` when a `std.zig.llvm.Builder.Attribute` value is expected.
    nobuiltin,

    /// Use `.nocallback` when a `std.zig.llvm.Builder.Attribute` value is expected.
    nocallback,

    /// Use `.nodivergencesource` when a `std.zig.llvm.Builder.Attribute` value is expected.
    nodivergencesource,

    /// Use `.noduplicate` when a `std.zig.llvm.Builder.Attribute` value is expected.
    noduplicate,

    /// Use `.noimplicitfloat` when a `std.zig.llvm.Builder.Attribute` value is expected.
    noimplicitfloat,

    /// Use `.nomerge` when a `std.zig.llvm.Builder.Attribute` value is expected.
    nomerge,

    /// Use `.nonlazybind` when a `std.zig.llvm.Builder.Attribute` value is expected.
    nonlazybind,

    /// Use `.noprofile` when a `std.zig.llvm.Builder.Attribute` value is expected.
    noprofile,

    /// Use `.skipprofile` when a `std.zig.llvm.Builder.Attribute` value is expected.
    skipprofile,

    /// Use `.noredzone` when a `std.zig.llvm.Builder.Attribute` value is expected.
    noredzone,

    /// Use `.noreturn` when a `std.zig.llvm.Builder.Attribute` value is expected.
    noreturn,

    /// Use `.norecurse` when a `std.zig.llvm.Builder.Attribute` value is expected.
    norecurse,

    /// Use `.willreturn` when a `std.zig.llvm.Builder.Attribute` value is expected.
    willreturn,

    /// Use `.nosync` when a `std.zig.llvm.Builder.Attribute` value is expected.
    nosync,

    /// Use `.nounwind` when a `std.zig.llvm.Builder.Attribute` value is expected.
    nounwind,

    /// Use `.nosanitize_bounds` when a `std.zig.llvm.Builder.Attribute` value is expected.
    nosanitize_bounds,

    /// Use `.nosanitize_coverage` when a `std.zig.llvm.Builder.Attribute` value is expected.
    nosanitize_coverage,

    /// Use `.null_pointer_is_valid` when a `std.zig.llvm.Builder.Attribute` value is expected.
    null_pointer_is_valid,

    /// Use `.optdebug` when a `std.zig.llvm.Builder.Attribute` value is expected.
    optdebug,

    /// Use `.optforfuzzing` when a `std.zig.llvm.Builder.Attribute` value is expected.
    optforfuzzing,

    /// Use `.optnone` when a `std.zig.llvm.Builder.Attribute` value is expected.
    optnone,

    /// Use `.optsize` when a `std.zig.llvm.Builder.Attribute` value is expected.
    optsize,

    /// Use `.returns_twice` when a `std.zig.llvm.Builder.Attribute` value is expected.
    returns_twice,

    /// Use `.safestack` when a `std.zig.llvm.Builder.Attribute` value is expected.
    safestack,

    /// Use `.sanitize_address` when a `std.zig.llvm.Builder.Attribute` value is expected.
    sanitize_address,

    /// Use `.sanitize_memory` when a `std.zig.llvm.Builder.Attribute` value is expected.
    sanitize_memory,

    /// Use `.sanitize_thread` when a `std.zig.llvm.Builder.Attribute` value is expected.
    sanitize_thread,

    /// Use `.sanitize_hwaddress` when a `std.zig.llvm.Builder.Attribute` value is expected.
    sanitize_hwaddress,

    /// Use `.sanitize_memtag` when a `std.zig.llvm.Builder.Attribute` value is expected.
    sanitize_memtag,

    /// Use `.sanitize_realtime` when a `std.zig.llvm.Builder.Attribute` value is expected.
    sanitize_realtime,

    /// Use `.sanitize_realtime_blocking` when a `std.zig.llvm.Builder.Attribute` value is expected.
    sanitize_realtime_blocking,

    /// Use `.sanitize_alloc_token` when a `std.zig.llvm.Builder.Attribute` value is expected.
    sanitize_alloc_token,

    /// Use `.speculative_load_hardening` when a `std.zig.llvm.Builder.Attribute` value is expected.
    speculative_load_hardening,

    /// Use `.speculatable` when a `std.zig.llvm.Builder.Attribute` value is expected.
    speculatable,

    /// Use `.ssp` when a `std.zig.llvm.Builder.Attribute` value is expected.
    ssp,

    /// Use `.sspstrong` when a `std.zig.llvm.Builder.Attribute` value is expected.
    sspstrong,

    /// Use `.sspreq` when a `std.zig.llvm.Builder.Attribute` value is expected.
    sspreq,

    /// Use `.strictfp` when a `std.zig.llvm.Builder.Attribute` value is expected.
    strictfp,

    /// Use `.denormal_fpenv` when a `std.zig.llvm.Builder.Attribute` value is expected.
    denormal_fpenv,

    /// Use `.uwtable` when a `std.zig.llvm.Builder.Attribute` value is expected.
    uwtable,

    /// Use `.nocf_check` when a `std.zig.llvm.Builder.Attribute` value is expected.
    nocf_check,

    /// Use `.shadowcallstack` when a `std.zig.llvm.Builder.Attribute` value is expected.
    shadowcallstack,

    /// Use `.mustprogress` when a `std.zig.llvm.Builder.Attribute` value is expected.
    mustprogress,

    /// Use `.vscale_range` when a `std.zig.llvm.Builder.Attribute` value is expected.
    vscale_range,

    /// Use `.nooutline` when a `std.zig.llvm.Builder.Attribute` value is expected.
    nooutline,

    /// Use `.nocreateundeforpoison` when a `std.zig.llvm.Builder.Attribute` value is expected.
    nocreateundeforpoison,

    /// Use `.string` when a `std.zig.llvm.Builder.Attribute` value is expected.
    string,

    /// Use `.none` when a `std.zig.llvm.Builder.Attribute` value is expected.
    none,

    /// The `std.zig.llvm.Builder.Attribute.Index` enum in `std.zig.llvm.Builder.Attribute`.
    pub const Index = enum {

      /// Call `std.zig.llvm.Builder.Attribute.Index.getKind(self: Index, builder: *const Builder)`. The result type is `Kind`.
      pub fn getKind(self: Index, builder: *const Builder) Kind { unreachable; }

      /// Call `std.zig.llvm.Builder.Attribute.Index.toAttribute(self: Index, builder: *const Builder)`. The result type is `Attribute`.
      pub fn toAttribute(self: Index, builder: *const Builder) Attribute { unreachable; }

      /// Call `std.zig.llvm.Builder.Attribute.Index.fmt(self: Index, builder: *const Builder, flags: FormatData.Flags)`. The result type is `std.fmt.Alt(FormatData, format)`.
      pub fn fmt(self: Index, builder: *const Builder, flags: FormatData.Flags) std.fmt.Alt(FormatData, format) { unreachable; }
    };

    /// The `std.zig.llvm.Builder.Attribute.Kind` enum in `std.zig.llvm.Builder.Attribute`.
    pub const Kind = enum {

      /// Use `.zeroext` when a `std.zig.llvm.Builder.Attribute.Kind` value is expected.
      zeroext,

      /// Use `.signext` when a `std.zig.llvm.Builder.Attribute.Kind` value is expected.
      signext,

      /// Use `.noext` when a `std.zig.llvm.Builder.Attribute.Kind` value is expected.
      noext,

      /// Use `.inreg` when a `std.zig.llvm.Builder.Attribute.Kind` value is expected.
      inreg,

      /// Use `.byval` when a `std.zig.llvm.Builder.Attribute.Kind` value is expected.
      byval,

      /// Use `.byref` when a `std.zig.llvm.Builder.Attribute.Kind` value is expected.
      byref,

      /// Use `.preallocated` when a `std.zig.llvm.Builder.Attribute.Kind` value is expected.
      preallocated,

      /// Use `.inalloca` when a `std.zig.llvm.Builder.Attribute.Kind` value is expected.
      inalloca,

      /// Use `.sret` when a `std.zig.llvm.Builder.Attribute.Kind` value is expected.
      sret,

      /// Use `.elementtype` when a `std.zig.llvm.Builder.Attribute.Kind` value is expected.
      elementtype,

      /// Use `.nocapture` when a `std.zig.llvm.Builder.Attribute.Kind` value is expected.
      nocapture,

      /// Use `.captures` when a `std.zig.llvm.Builder.Attribute.Kind` value is expected.
      captures,

      /// Use `.nofree` when a `std.zig.llvm.Builder.Attribute.Kind` value is expected.
      nofree,

      /// Use `.nest` when a `std.zig.llvm.Builder.Attribute.Kind` value is expected.
      nest,

      /// Use `.returned` when a `std.zig.llvm.Builder.Attribute.Kind` value is expected.
      returned,

      /// Use `.nonnull` when a `std.zig.llvm.Builder.Attribute.Kind` value is expected.
      nonnull,

      /// Use `.dereferenceable` when a `std.zig.llvm.Builder.Attribute.Kind` value is expected.
      dereferenceable,

      /// Use `.dereferenceable_or_null` when a `std.zig.llvm.Builder.Attribute.Kind` value is expected.
      dereferenceable_or_null,

      /// Use `.swiftself` when a `std.zig.llvm.Builder.Attribute.Kind` value is expected.
      swiftself,

      /// Use `.swiftasync` when a `std.zig.llvm.Builder.Attribute.Kind` value is expected.
      swiftasync,

      /// Use `.swifterror` when a `std.zig.llvm.Builder.Attribute.Kind` value is expected.
      swifterror,

      /// Use `.immarg` when a `std.zig.llvm.Builder.Attribute.Kind` value is expected.
      immarg,

      /// Use `.noundef` when a `std.zig.llvm.Builder.Attribute.Kind` value is expected.
      noundef,

      /// Use `.nofpclass` when a `std.zig.llvm.Builder.Attribute.Kind` value is expected.
      nofpclass,

      /// Use `.alignstack` when a `std.zig.llvm.Builder.Attribute.Kind` value is expected.
      alignstack,

      /// Use `.allocalign` when a `std.zig.llvm.Builder.Attribute.Kind` value is expected.
      allocalign,

      /// Use `.allocptr` when a `std.zig.llvm.Builder.Attribute.Kind` value is expected.
      allocptr,

      /// Use `.readnone` when a `std.zig.llvm.Builder.Attribute.Kind` value is expected.
      readnone,

      /// Use `.readonly` when a `std.zig.llvm.Builder.Attribute.Kind` value is expected.
      readonly,

      /// Use `.writeonly` when a `std.zig.llvm.Builder.Attribute.Kind` value is expected.
      writeonly,

      /// Use `.writable` when a `std.zig.llvm.Builder.Attribute.Kind` value is expected.
      writable,

      /// Use `.initializes` when a `std.zig.llvm.Builder.Attribute.Kind` value is expected.
      initializes,

      /// Use `.dead_on_unwind` when a `std.zig.llvm.Builder.Attribute.Kind` value is expected.
      dead_on_unwind,

      /// Use `.dead_on_return` when a `std.zig.llvm.Builder.Attribute.Kind` value is expected.
      dead_on_return,

      /// Use `.range` when a `std.zig.llvm.Builder.Attribute.Kind` value is expected.
      range,

      /// Use `.allockind` when a `std.zig.llvm.Builder.Attribute.Kind` value is expected.
      allockind,

      /// Use `.allocsize` when a `std.zig.llvm.Builder.Attribute.Kind` value is expected.
      allocsize,

      /// Use `.alwaysinline` when a `std.zig.llvm.Builder.Attribute.Kind` value is expected.
      alwaysinline,

      /// Use `.builtin` when a `std.zig.llvm.Builder.Attribute.Kind` value is expected.
      builtin,

      /// Use `.cold` when a `std.zig.llvm.Builder.Attribute.Kind` value is expected.
      cold,

      /// Use `.convergent` when a `std.zig.llvm.Builder.Attribute.Kind` value is expected.
      convergent,

      /// Use `.disable_sanitizer_instrumentation` when a `std.zig.llvm.Builder.Attribute.Kind` value is expected.
      disable_sanitizer_instrumentation,

      /// Use `.fn_ret_thunk_extern` when a `std.zig.llvm.Builder.Attribute.Kind` value is expected.
      fn_ret_thunk_extern,

      /// Use `.hot` when a `std.zig.llvm.Builder.Attribute.Kind` value is expected.
      hot,

      /// Use `.inlinehint` when a `std.zig.llvm.Builder.Attribute.Kind` value is expected.
      inlinehint,

      /// Use `.jumptable` when a `std.zig.llvm.Builder.Attribute.Kind` value is expected.
      jumptable,

      /// Use `.memory` when a `std.zig.llvm.Builder.Attribute.Kind` value is expected.
      memory,

      /// Use `.minsize` when a `std.zig.llvm.Builder.Attribute.Kind` value is expected.
      minsize,

      /// Use `.naked` when a `std.zig.llvm.Builder.Attribute.Kind` value is expected.
      naked,

      /// Use `.nobuiltin` when a `std.zig.llvm.Builder.Attribute.Kind` value is expected.
      nobuiltin,

      /// Use `.nocallback` when a `std.zig.llvm.Builder.Attribute.Kind` value is expected.
      nocallback,

      /// Use `.nodivergencesource` when a `std.zig.llvm.Builder.Attribute.Kind` value is expected.
      nodivergencesource,

      /// Use `.noduplicate` when a `std.zig.llvm.Builder.Attribute.Kind` value is expected.
      noduplicate,

      /// Use `.noimplicitfloat` when a `std.zig.llvm.Builder.Attribute.Kind` value is expected.
      noimplicitfloat,

      /// Use `.nomerge` when a `std.zig.llvm.Builder.Attribute.Kind` value is expected.
      nomerge,

      /// Use `.nonlazybind` when a `std.zig.llvm.Builder.Attribute.Kind` value is expected.
      nonlazybind,

      /// Use `.noprofile` when a `std.zig.llvm.Builder.Attribute.Kind` value is expected.
      noprofile,

      /// Use `.skipprofile` when a `std.zig.llvm.Builder.Attribute.Kind` value is expected.
      skipprofile,

      /// Use `.noredzone` when a `std.zig.llvm.Builder.Attribute.Kind` value is expected.
      noredzone,

      /// Use `.noreturn` when a `std.zig.llvm.Builder.Attribute.Kind` value is expected.
      noreturn,

      /// Use `.norecurse` when a `std.zig.llvm.Builder.Attribute.Kind` value is expected.
      norecurse,

      /// Use `.willreturn` when a `std.zig.llvm.Builder.Attribute.Kind` value is expected.
      willreturn,

      /// Use `.nosync` when a `std.zig.llvm.Builder.Attribute.Kind` value is expected.
      nosync,

      /// Use `.nounwind` when a `std.zig.llvm.Builder.Attribute.Kind` value is expected.
      nounwind,

      /// Use `.nosanitize_bounds` when a `std.zig.llvm.Builder.Attribute.Kind` value is expected.
      nosanitize_bounds,

      /// Use `.nosanitize_coverage` when a `std.zig.llvm.Builder.Attribute.Kind` value is expected.
      nosanitize_coverage,

      /// Use `.null_pointer_is_valid` when a `std.zig.llvm.Builder.Attribute.Kind` value is expected.
      null_pointer_is_valid,

      /// Use `.optdebug` when a `std.zig.llvm.Builder.Attribute.Kind` value is expected.
      optdebug,

      /// Use `.optforfuzzing` when a `std.zig.llvm.Builder.Attribute.Kind` value is expected.
      optforfuzzing,

      /// Use `.optnone` when a `std.zig.llvm.Builder.Attribute.Kind` value is expected.
      optnone,

      /// Use `.optsize` when a `std.zig.llvm.Builder.Attribute.Kind` value is expected.
      optsize,

      /// Use `.returns_twice` when a `std.zig.llvm.Builder.Attribute.Kind` value is expected.
      returns_twice,

      /// Use `.safestack` when a `std.zig.llvm.Builder.Attribute.Kind` value is expected.
      safestack,

      /// Use `.sanitize_address` when a `std.zig.llvm.Builder.Attribute.Kind` value is expected.
      sanitize_address,

      /// Use `.sanitize_memory` when a `std.zig.llvm.Builder.Attribute.Kind` value is expected.
      sanitize_memory,

      /// Use `.sanitize_thread` when a `std.zig.llvm.Builder.Attribute.Kind` value is expected.
      sanitize_thread,

      /// Use `.sanitize_hwaddress` when a `std.zig.llvm.Builder.Attribute.Kind` value is expected.
      sanitize_hwaddress,

      /// Use `.sanitize_memtag` when a `std.zig.llvm.Builder.Attribute.Kind` value is expected.
      sanitize_memtag,

      /// Use `.sanitize_realtime` when a `std.zig.llvm.Builder.Attribute.Kind` value is expected.
      sanitize_realtime,

      /// Use `.sanitize_realtime_blocking` when a `std.zig.llvm.Builder.Attribute.Kind` value is expected.
      sanitize_realtime_blocking,

      /// Use `.sanitize_alloc_token` when a `std.zig.llvm.Builder.Attribute.Kind` value is expected.
      sanitize_alloc_token,

      /// Use `.speculative_load_hardening` when a `std.zig.llvm.Builder.Attribute.Kind` value is expected.
      speculative_load_hardening,

      /// Use `.speculatable` when a `std.zig.llvm.Builder.Attribute.Kind` value is expected.
      speculatable,

      /// Use `.ssp` when a `std.zig.llvm.Builder.Attribute.Kind` value is expected.
      ssp,

      /// Use `.sspstrong` when a `std.zig.llvm.Builder.Attribute.Kind` value is expected.
      sspstrong,

      /// Use `.sspreq` when a `std.zig.llvm.Builder.Attribute.Kind` value is expected.
      sspreq,

      /// Use `.strictfp` when a `std.zig.llvm.Builder.Attribute.Kind` value is expected.
      strictfp,

      /// Use `.denormal_fpenv` when a `std.zig.llvm.Builder.Attribute.Kind` value is expected.
      denormal_fpenv,

      /// Use `.uwtable` when a `std.zig.llvm.Builder.Attribute.Kind` value is expected.
      uwtable,

      /// Use `.nocf_check` when a `std.zig.llvm.Builder.Attribute.Kind` value is expected.
      nocf_check,

      /// Use `.shadowcallstack` when a `std.zig.llvm.Builder.Attribute.Kind` value is expected.
      shadowcallstack,

      /// Use `.mustprogress` when a `std.zig.llvm.Builder.Attribute.Kind` value is expected.
      mustprogress,

      /// Use `.vscale_range` when a `std.zig.llvm.Builder.Attribute.Kind` value is expected.
      vscale_range,

      /// Use `.nooutline` when a `std.zig.llvm.Builder.Attribute.Kind` value is expected.
      nooutline,

      /// Use `.nocreateundeforpoison` when a `std.zig.llvm.Builder.Attribute.Kind` value is expected.
      nocreateundeforpoison,

      /// Use `.string` when a `std.zig.llvm.Builder.Attribute.Kind` value is expected.
      string,

      /// Use `.none` when a `std.zig.llvm.Builder.Attribute.Kind` value is expected.
      none,

      /// Use `std.zig.llvm.Builder.Attribute.Kind.len` from `std.zig.llvm.Builder.Attribute.Kind`. Defined as `@typeInfo(Kind).@"enum".field_names.len - 2`.
      pub const len = @typeInfo(Kind).@"enum".field_names.len - 2;

      /// Call `std.zig.llvm.Builder.Attribute.Kind.fromString(str: String)`. The result type is `Kind`.
      pub fn fromString(str: String) Kind { unreachable; }
    };

    /// The `std.zig.llvm.Builder.Attribute.FpClass` struct in `std.zig.llvm.Builder.Attribute`.
    pub const FpClass = struct {

      /// Field of `std.zig.llvm.Builder.Attribute.FpClass` with type `bool`. Defaults to `false`.
      signaling_nan: bool,

      /// Field of `std.zig.llvm.Builder.Attribute.FpClass` with type `bool`. Defaults to `false`.
      quiet_nan: bool,

      /// Field of `std.zig.llvm.Builder.Attribute.FpClass` with type `bool`. Defaults to `false`.
      negative_infinity: bool,

      /// Field of `std.zig.llvm.Builder.Attribute.FpClass` with type `bool`. Defaults to `false`.
      negative_normal: bool,

      /// Field of `std.zig.llvm.Builder.Attribute.FpClass` with type `bool`. Defaults to `false`.
      negative_subnormal: bool,

      /// Field of `std.zig.llvm.Builder.Attribute.FpClass` with type `bool`. Defaults to `false`.
      negative_zero: bool,

      /// Field of `std.zig.llvm.Builder.Attribute.FpClass` with type `bool`. Defaults to `false`.
      positive_zero: bool,

      /// Field of `std.zig.llvm.Builder.Attribute.FpClass` with type `bool`. Defaults to `false`.
      positive_subnormal: bool,

      /// Field of `std.zig.llvm.Builder.Attribute.FpClass` with type `bool`. Defaults to `false`.
      positive_normal: bool,

      /// Field of `std.zig.llvm.Builder.Attribute.FpClass` with type `bool`. Defaults to `false`.
      positive_infinity: bool,

      /// Field of `std.zig.llvm.Builder.Attribute.FpClass` with type `u22`. Defaults to `0`.
      _: u22,

      /// Use `std.zig.llvm.Builder.Attribute.FpClass.all` from `std.zig.llvm.Builder.Attribute.FpClass`. See `Builder.zig` for the target-specific definition.
      pub const all = undefined;

      /// Use `std.zig.llvm.Builder.Attribute.FpClass.nan` from `std.zig.llvm.Builder.Attribute.FpClass`. Defined as `FpClass{ .signaling_nan = true, .quiet_nan = true }`.
      pub const nan = FpClass{ .signaling_nan = true, .quiet_nan = true };

      /// Use `std.zig.llvm.Builder.Attribute.FpClass.snan` from `std.zig.llvm.Builder.Attribute.FpClass`. Defined as `FpClass{ .signaling_nan = true }`.
      pub const snan = FpClass{ .signaling_nan = true };

      /// Use `std.zig.llvm.Builder.Attribute.FpClass.qnan` from `std.zig.llvm.Builder.Attribute.FpClass`. Defined as `FpClass{ .quiet_nan = true }`.
      pub const qnan = FpClass{ .quiet_nan = true };

      /// Use `std.zig.llvm.Builder.Attribute.FpClass.inf` from `std.zig.llvm.Builder.Attribute.FpClass`. Defined as `FpClass{ .negative_infinity = true, .positive_infinity = true }`.
      pub const inf = FpClass{ .negative_infinity = true, .positive_infinity = true };

      /// Use `std.zig.llvm.Builder.Attribute.FpClass.ninf` from `std.zig.llvm.Builder.Attribute.FpClass`. Defined as `FpClass{ .negative_infinity = true }`.
      pub const ninf = FpClass{ .negative_infinity = true };

      /// Use `std.zig.llvm.Builder.Attribute.FpClass.pinf` from `std.zig.llvm.Builder.Attribute.FpClass`. Defined as `FpClass{ .positive_infinity = true }`.
      pub const pinf = FpClass{ .positive_infinity = true };

      /// Use `std.zig.llvm.Builder.Attribute.FpClass.zero` from `std.zig.llvm.Builder.Attribute.FpClass`. Defined as `FpClass{ .positive_zero = true, .negative_zero = true }`.
      pub const zero = FpClass{ .positive_zero = true, .negative_zero = true };

      /// Use `std.zig.llvm.Builder.Attribute.FpClass.nzero` from `std.zig.llvm.Builder.Attribute.FpClass`. Defined as `FpClass{ .negative_zero = true }`.
      pub const nzero = FpClass{ .negative_zero = true };

      /// Use `std.zig.llvm.Builder.Attribute.FpClass.pzero` from `std.zig.llvm.Builder.Attribute.FpClass`. Defined as `FpClass{ .positive_zero = true }`.
      pub const pzero = FpClass{ .positive_zero = true };

      /// Use `std.zig.llvm.Builder.Attribute.FpClass.sub` from `std.zig.llvm.Builder.Attribute.FpClass`. Defined as `FpClass{ .positive_subnormal = true, .negative_subnormal = true }`.
      pub const sub = FpClass{ .positive_subnormal = true, .negative_subnormal = true };

      /// Use `std.zig.llvm.Builder.Attribute.FpClass.nsub` from `std.zig.llvm.Builder.Attribute.FpClass`. Defined as `FpClass{ .negative_subnormal = true }`.
      pub const nsub = FpClass{ .negative_subnormal = true };

      /// Use `std.zig.llvm.Builder.Attribute.FpClass.psub` from `std.zig.llvm.Builder.Attribute.FpClass`. Defined as `FpClass{ .positive_subnormal = true }`.
      pub const psub = FpClass{ .positive_subnormal = true };

      /// Use `std.zig.llvm.Builder.Attribute.FpClass.norm` from `std.zig.llvm.Builder.Attribute.FpClass`. Defined as `FpClass{ .positive_normal = true, .negative_normal = true }`.
      pub const norm = FpClass{ .positive_normal = true, .negative_normal = true };

      /// Use `std.zig.llvm.Builder.Attribute.FpClass.nnorm` from `std.zig.llvm.Builder.Attribute.FpClass`. Defined as `FpClass{ .negative_normal = true }`.
      pub const nnorm = FpClass{ .negative_normal = true };

      /// Use `std.zig.llvm.Builder.Attribute.FpClass.pnorm` from `std.zig.llvm.Builder.Attribute.FpClass`. Defined as `FpClass{ .positive_normal = true }`.
      pub const pnorm = FpClass{ .positive_normal = true };
    };

    /// The `std.zig.llvm.Builder.Attribute.Captures` struct in `std.zig.llvm.Builder.Attribute`.
    pub const Captures = struct {

      /// Field of `std.zig.llvm.Builder.Attribute.Captures` with type `Components`. Defaults to `.none`.
      other: Components,

      /// Field of `std.zig.llvm.Builder.Attribute.Captures` with type `Components`. Defaults to `.none`.
      ret: Components,

      /// Field of `std.zig.llvm.Builder.Attribute.Captures` with type `u24`. Defaults to `0`.
      _: u24,

      /// Use `std.zig.llvm.Builder.Attribute.Captures.none` from `std.zig.llvm.Builder.Attribute.Captures`. Defined as `.{}`.
      pub const none: Captures = .{};

      /// The `std.zig.llvm.Builder.Attribute.Captures.Components` struct in `std.zig.llvm.Builder.Attribute.Captures`.
      pub const Components = struct {

        /// Field of `std.zig.llvm.Builder.Attribute.Captures.Components` with type `bool`. Defaults to `false`.
        address_is_null: bool,

        /// Field of `std.zig.llvm.Builder.Attribute.Captures.Components` with type `bool`. Defaults to `false`.
        address: bool,

        /// Field of `std.zig.llvm.Builder.Attribute.Captures.Components` with type `bool`. Defaults to `false`.
        read_provenance: bool,

        /// Field of `std.zig.llvm.Builder.Attribute.Captures.Components` with type `bool`. Defaults to `false`.
        provenance: bool,

        /// Use `std.zig.llvm.Builder.Attribute.Captures.Components.none` from `std.zig.llvm.Builder.Attribute.Captures.Components`. Defined as `.{}`.
        pub const none: Components = .{};

        /// Use `std.zig.llvm.Builder.Attribute.Captures.Components.all` from `std.zig.llvm.Builder.Attribute.Captures.Components`. See `Builder.zig` for the target-specific definition.
        pub const all: Components = undefined;
      };
    };

    /// The `std.zig.llvm.Builder.Attribute.AllocKind` struct in `std.zig.llvm.Builder.Attribute`.
    pub const AllocKind = struct {

      /// Field of `std.zig.llvm.Builder.Attribute.AllocKind` with type `bool`.
      alloc: bool,

      /// Field of `std.zig.llvm.Builder.Attribute.AllocKind` with type `bool`.
      realloc: bool,

      /// Field of `std.zig.llvm.Builder.Attribute.AllocKind` with type `bool`.
      free: bool,

      /// Field of `std.zig.llvm.Builder.Attribute.AllocKind` with type `bool`.
      uninitialized: bool,

      /// Field of `std.zig.llvm.Builder.Attribute.AllocKind` with type `bool`.
      zeroed: bool,

      /// Field of `std.zig.llvm.Builder.Attribute.AllocKind` with type `bool`.
      aligned: bool,

      /// Field of `std.zig.llvm.Builder.Attribute.AllocKind` with type `u26`. Defaults to `0`.
      _: u26,
    };

    /// The `std.zig.llvm.Builder.Attribute.AllocSize` struct in `std.zig.llvm.Builder.Attribute`.
    pub const AllocSize = struct {

      /// Field of `std.zig.llvm.Builder.Attribute.AllocSize` with type `u16`.
      elem_size: u16,

      /// Field of `std.zig.llvm.Builder.Attribute.AllocSize` with type `u16`.
      num_elems: u16,

      /// Use `std.zig.llvm.Builder.Attribute.AllocSize.none` from `std.zig.llvm.Builder.Attribute.AllocSize`. Defined as `maxInt(u16)`.
      pub const none = maxInt(u16);
    };

    /// The `std.zig.llvm.Builder.Attribute.Memory` struct in `std.zig.llvm.Builder.Attribute`.
    pub const Memory = struct {

      /// Field of `std.zig.llvm.Builder.Attribute.Memory` with type `Effect`. Defaults to `.none`.
      argmem: Effect,

      /// Field of `std.zig.llvm.Builder.Attribute.Memory` with type `Effect`. Defaults to `.none`.
      inaccessiblemem: Effect,

      /// Field of `std.zig.llvm.Builder.Attribute.Memory` with type `Effect`. Defaults to `.none`.
      other: Effect,

      /// Field of `std.zig.llvm.Builder.Attribute.Memory` with type `u26`. Defaults to `0`.
      _: u26,

      /// Use `std.zig.llvm.Builder.Attribute.Memory.Effect` from `std.zig.llvm.Builder.Attribute.Memory`. Defined as `enum(u2) { none, read, write, readwrite }`.
      pub const Effect = enum(u2) { none, read, write, readwrite };
    };

    /// The `std.zig.llvm.Builder.Attribute.UwTable` enum in `std.zig.llvm.Builder.Attribute`.
    pub const UwTable = enum {

      /// Use `.none` when a `std.zig.llvm.Builder.Attribute.UwTable` value is expected.
      none,

      /// Use `.sync` when a `std.zig.llvm.Builder.Attribute.UwTable` value is expected.
      sync,

      /// Use `.async` when a `std.zig.llvm.Builder.Attribute.UwTable` value is expected.
      async,

      /// Use `std.zig.llvm.Builder.Attribute.UwTable.default` from `std.zig.llvm.Builder.Attribute.UwTable`. Defined as `UwTable.async`.
      pub const default = UwTable.async;
    };

    /// The `std.zig.llvm.Builder.Attribute.VScaleRange` struct in `std.zig.llvm.Builder.Attribute`.
    pub const VScaleRange = struct {

      /// Field of `std.zig.llvm.Builder.Attribute.VScaleRange` with type `Alignment`.
      min: Alignment,

      /// Field of `std.zig.llvm.Builder.Attribute.VScaleRange` with type `Alignment`.
      max: Alignment,

      /// Field of `std.zig.llvm.Builder.Attribute.VScaleRange` with type `u20`. Defaults to `0`.
      _: u20,
    };

    /// Call `std.zig.llvm.Builder.Attribute.getKind(self: Attribute)`. The result type is `Kind`.
    pub fn getKind(self: Attribute) Kind { unreachable; }
  };

  /// The `std.zig.llvm.Builder.Attributes` enum in `std.zig.llvm.Builder`.
  pub const Attributes = enum {

    /// Use `.none` when a `std.zig.llvm.Builder.Attributes` value is expected.
    none,

    /// Call `std.zig.llvm.Builder.Attributes.slice(self: Attributes, builder: *const Builder)`. The result type is `[]const Attribute.Index`.
    pub fn slice(self: Attributes, builder: *const Builder) []const Attribute.Index { unreachable; }

    /// Call `std.zig.llvm.Builder.Attributes.fmt(self: Attributes, builder: *const Builder, flags: FormatData.Flags)`. The result type is `std.fmt.Alt(FormatData, format)`.
    pub fn fmt(self: Attributes, builder: *const Builder, flags: FormatData.Flags) std.fmt.Alt(FormatData, format) { unreachable; }
  };

  /// The `std.zig.llvm.Builder.FunctionAttributes` enum in `std.zig.llvm.Builder`.
  pub const FunctionAttributes = enum {

    /// Use `.none` when a `std.zig.llvm.Builder.FunctionAttributes` value is expected.
    none,

    /// The `std.zig.llvm.Builder.FunctionAttributes.Wip` struct in `std.zig.llvm.Builder.FunctionAttributes`.
    pub const Wip = struct {

      /// Field of `std.zig.llvm.Builder.FunctionAttributes.Wip` with type `Maps`. Defaults to `.empty`.
      maps: Maps,

      /// Call `std.zig.llvm.Builder.FunctionAttributes.Wip.deinit(self: *Wip, builder: *const Builder)`. The result type is `void`.
      pub fn deinit(self: *Wip, builder: *const Builder) void { unreachable; }

      /// Call `std.zig.llvm.Builder.FunctionAttributes.Wip.addFnAttr(self: *Wip, attribute: Attribute, builder: *Builder)`. The result type is `Allocator.Error!void`.
      pub fn addFnAttr(self: *Wip, attribute: Attribute, builder: *Builder) Allocator.Error!void { unreachable; }

      /// Call `std.zig.llvm.Builder.FunctionAttributes.Wip.addFnAttrIndex(self: *Wip, attribute_index: Attribute.Index, builder: *const Builder)`. The result type is `Allocator.Error!void`.
      pub fn addFnAttrIndex(self: *Wip, attribute_index: Attribute.Index, builder: *const Builder) Allocator.Error!void { unreachable; }

      /// Call `std.zig.llvm.Builder.FunctionAttributes.Wip.removeFnAttr(self: *Wip, attribute_kind: Attribute.Kind)`. The result type is `Allocator.Error!bool`.
      pub fn removeFnAttr(self: *Wip, attribute_kind: Attribute.Kind) Allocator.Error!bool { unreachable; }

      /// Call `std.zig.llvm.Builder.FunctionAttributes.Wip.addRetAttr(self: *Wip, attribute: Attribute, builder: *Builder)`. The result type is `Allocator.Error!void`.
      pub fn addRetAttr(self: *Wip, attribute: Attribute, builder: *Builder) Allocator.Error!void { unreachable; }

      /// Call `std.zig.llvm.Builder.FunctionAttributes.Wip.addRetAttrIndex(self: *Wip, attribute_index: Attribute.Index, builder: *const Builder)`. The result type is `Allocator.Error!void`.
      pub fn addRetAttrIndex(self: *Wip, attribute_index: Attribute.Index, builder: *const Builder) Allocator.Error!void { unreachable; }

      /// Call `std.zig.llvm.Builder.FunctionAttributes.Wip.removeRetAttr(self: *Wip, attribute_kind: Attribute.Kind)`. The result type is `Allocator.Error!bool`.
      pub fn removeRetAttr(self: *Wip, attribute_kind: Attribute.Kind) Allocator.Error!bool { unreachable; }

      /// Call `std.zig.llvm.Builder.FunctionAttributes.Wip.addParamAttr(self: *Wip, param_index: usize, attribute: Attribute, builder: *Builder)`. The result type is `Allocator.Error!void`.
      pub fn addParamAttr(self: *Wip, param_index: usize, attribute: Attribute, builder: *Builder) Allocator.Error!void { unreachable; }

      /// Call `std.zig.llvm.Builder.FunctionAttributes.Wip.addParamAttrIndex(self: *Wip, param_index: usize, attribute_index: Attribute.Index, builder: *const Builder)`. The result type is `Allocator.Error!void`.
      pub fn addParamAttrIndex(self: *Wip, param_index: usize, attribute_index: Attribute.Index, builder: *const Builder) Allocator.Error!void { unreachable; }

      /// Call `std.zig.llvm.Builder.FunctionAttributes.Wip.removeParamAttr(self: *Wip, param_index: usize, attribute_kind: Attribute.Kind)`. The result type is `Allocator.Error!bool`.
      pub fn removeParamAttr(self: *Wip, param_index: usize, attribute_kind: Attribute.Kind) Allocator.Error!bool { unreachable; }

      /// Call `std.zig.llvm.Builder.FunctionAttributes.Wip.finish(self: *const Wip, builder: *Builder)`. The result type is `Allocator.Error!FunctionAttributes`.
      pub fn finish(self: *const Wip, builder: *Builder) Allocator.Error!FunctionAttributes { unreachable; }
    };

    /// Call `std.zig.llvm.Builder.FunctionAttributes.func(self: FunctionAttributes, builder: *const Builder)`. The result type is `Attributes`.
    pub fn func(self: FunctionAttributes, builder: *const Builder) Attributes { unreachable; }

    /// Call `std.zig.llvm.Builder.FunctionAttributes.ret(self: FunctionAttributes, builder: *const Builder)`. The result type is `Attributes`.
    pub fn ret(self: FunctionAttributes, builder: *const Builder) Attributes { unreachable; }

    /// Call `std.zig.llvm.Builder.FunctionAttributes.param(self: FunctionAttributes, param_index: usize, builder: *const Builder)`. The result type is `Attributes`.
    pub fn param(self: FunctionAttributes, param_index: usize, builder: *const Builder) Attributes { unreachable; }

    /// Call `std.zig.llvm.Builder.FunctionAttributes.toWip(self: FunctionAttributes, builder: *const Builder)`. The result type is `Allocator.Error!Wip`.
    pub fn toWip(self: FunctionAttributes, builder: *const Builder) Allocator.Error!Wip { unreachable; }
  };

  /// The `std.zig.llvm.Builder.Linkage` enum in `std.zig.llvm.Builder`.
  pub const Linkage = enum {

    /// Use `.private` when a `std.zig.llvm.Builder.Linkage` value is expected.
    private,

    /// Use `.internal` when a `std.zig.llvm.Builder.Linkage` value is expected.
    internal,

    /// Use `.weak` when a `std.zig.llvm.Builder.Linkage` value is expected.
    weak,

    /// Use `.weak_odr` when a `std.zig.llvm.Builder.Linkage` value is expected.
    weak_odr,

    /// Use `.linkonce` when a `std.zig.llvm.Builder.Linkage` value is expected.
    linkonce,

    /// Use `.linkonce_odr` when a `std.zig.llvm.Builder.Linkage` value is expected.
    linkonce_odr,

    /// Use `.available_externally` when a `std.zig.llvm.Builder.Linkage` value is expected.
    available_externally,

    /// Use `.appending` when a `std.zig.llvm.Builder.Linkage` value is expected.
    appending,

    /// Use `.common` when a `std.zig.llvm.Builder.Linkage` value is expected.
    common,

    /// Use `.extern_weak` when a `std.zig.llvm.Builder.Linkage` value is expected.
    extern_weak,

    /// Use `.external` when a `std.zig.llvm.Builder.Linkage` value is expected.
    external,

    /// Call `std.zig.llvm.Builder.Linkage.format(self: Linkage, w: *Writer)`. The result type is `Writer.Error!void`.
    pub fn format(self: Linkage, w: *Writer) Writer.Error!void { unreachable; }

    /// Call `std.zig.llvm.Builder.Linkage.fmtOptional(self: ?Linkage)`. The result type is `std.fmt.Alt(?Linkage, formatOptional)`.
    pub fn fmtOptional(self: ?Linkage) std.fmt.Alt(?Linkage, formatOptional) { unreachable; }
  };

  /// The `std.zig.llvm.Builder.Preemption` enum in `std.zig.llvm.Builder`.
  pub const Preemption = enum {

    /// Use `.dso_preemptable` when a `std.zig.llvm.Builder.Preemption` value is expected.
    dso_preemptable,

    /// Use `.dso_local` when a `std.zig.llvm.Builder.Preemption` value is expected.
    dso_local,

    /// Use `.implicit_dso_local` when a `std.zig.llvm.Builder.Preemption` value is expected.
    implicit_dso_local,

    /// Call `std.zig.llvm.Builder.Preemption.format(self: Preemption, w: *Writer)`. The result type is `Writer.Error!void`.
    pub fn format(self: Preemption, w: *Writer) Writer.Error!void { unreachable; }
  };

  /// The `std.zig.llvm.Builder.Visibility` enum in `std.zig.llvm.Builder`.
  pub const Visibility = enum {

    /// Use `.default` when a `std.zig.llvm.Builder.Visibility` value is expected.
    default,

    /// Use `.hidden` when a `std.zig.llvm.Builder.Visibility` value is expected.
    hidden,

    /// Use `.protected` when a `std.zig.llvm.Builder.Visibility` value is expected.
    protected,

    /// Call `std.zig.llvm.Builder.Visibility.fromSymbolVisibility(sv: std.lang.SymbolVisibility)`. The result type is `Visibility`.
    pub fn fromSymbolVisibility(sv: std.lang.SymbolVisibility) Visibility { unreachable; }

    /// Call `std.zig.llvm.Builder.Visibility.format(self: Visibility, writer: *Writer)`. The result type is `Writer.Error!void`.
    pub fn format(self: Visibility, writer: *Writer) Writer.Error!void { unreachable; }
  };

  /// The `std.zig.llvm.Builder.DllStorageClass` enum in `std.zig.llvm.Builder`.
  pub const DllStorageClass = enum {

    /// Use `.default` when a `std.zig.llvm.Builder.DllStorageClass` value is expected.
    default,

    /// Use `.dllimport` when a `std.zig.llvm.Builder.DllStorageClass` value is expected.
    dllimport,

    /// Use `.dllexport` when a `std.zig.llvm.Builder.DllStorageClass` value is expected.
    dllexport,

    /// Call `std.zig.llvm.Builder.DllStorageClass.format(self: DllStorageClass, w: *Writer)`. The result type is `Writer.Error!void`.
    pub fn format(self: DllStorageClass, w: *Writer) Writer.Error!void { unreachable; }
  };

  /// The `std.zig.llvm.Builder.ThreadLocal` enum in `std.zig.llvm.Builder`.
  pub const ThreadLocal = enum {

    /// Use `.default` when a `std.zig.llvm.Builder.ThreadLocal` value is expected.
    default,

    /// Use `.generaldynamic` when a `std.zig.llvm.Builder.ThreadLocal` value is expected.
    generaldynamic,

    /// Use `.localdynamic` when a `std.zig.llvm.Builder.ThreadLocal` value is expected.
    localdynamic,

    /// Use `.initialexec` when a `std.zig.llvm.Builder.ThreadLocal` value is expected.
    initialexec,

    /// Use `.localexec` when a `std.zig.llvm.Builder.ThreadLocal` value is expected.
    localexec,

    /// Call `std.zig.llvm.Builder.ThreadLocal.format(tl: ThreadLocal, w: *Writer)`. The result type is `Writer.Error!void`.
    pub fn format(tl: ThreadLocal, w: *Writer) Writer.Error!void { unreachable; }

    /// The `std.zig.llvm.Builder.ThreadLocal.Prefixed` struct in `std.zig.llvm.Builder.ThreadLocal`.
    pub const Prefixed = struct {

      /// Field of `std.zig.llvm.Builder.ThreadLocal.Prefixed` with type `ThreadLocal`.
      thread_local: ThreadLocal,

      /// Field of `std.zig.llvm.Builder.ThreadLocal.Prefixed` with type `[]const u8`.
      prefix: []const u8,

      /// Call `std.zig.llvm.Builder.ThreadLocal.Prefixed.format(p: Prefixed, w: *Writer)`. The result type is `Writer.Error!void`.
      pub fn format(p: Prefixed, w: *Writer) Writer.Error!void { unreachable; }
    };

    /// Call `std.zig.llvm.Builder.ThreadLocal.fmt(tl: ThreadLocal, prefix: []const u8)`. The result type is `Prefixed`.
    pub fn fmt(tl: ThreadLocal, prefix: []const u8) Prefixed { unreachable; }
  };

  /// Use `std.zig.llvm.Builder.Mutability` from `std.zig.llvm.Builder`. Defined as `enum { global, constant }`.
  pub const Mutability = enum { global, constant };

  /// The `std.zig.llvm.Builder.UnnamedAddr` enum in `std.zig.llvm.Builder`.
  pub const UnnamedAddr = enum {

    /// Use `.default` when a `std.zig.llvm.Builder.UnnamedAddr` value is expected.
    default,

    /// Use `.unnamed_addr` when a `std.zig.llvm.Builder.UnnamedAddr` value is expected.
    unnamed_addr,

    /// Use `.local_unnamed_addr` when a `std.zig.llvm.Builder.UnnamedAddr` value is expected.
    local_unnamed_addr,

    /// Call `std.zig.llvm.Builder.UnnamedAddr.format(self: UnnamedAddr, w: *Writer)`. The result type is `Writer.Error!void`.
    pub fn format(self: UnnamedAddr, w: *Writer) Writer.Error!void { unreachable; }
  };

  /// The `std.zig.llvm.Builder.AddrSpace` enum in `std.zig.llvm.Builder`.
  pub const AddrSpace = enum {

    /// Use `.default` when a `std.zig.llvm.Builder.AddrSpace` value is expected.
    default,

    /// The `std.zig.llvm.Builder.AddrSpace.x86` struct in `std.zig.llvm.Builder.AddrSpace`.
    pub const x86 = struct {

      /// Use `std.zig.llvm.Builder.AddrSpace.x86.gs` from `std.zig.llvm.Builder.AddrSpace.x86`. Defined as `@fromBackingInt(256)`.
      pub const gs: AddrSpace = @fromBackingInt(256);

      /// Use `std.zig.llvm.Builder.AddrSpace.x86.fs` from `std.zig.llvm.Builder.AddrSpace.x86`. Defined as `@fromBackingInt(257)`.
      pub const fs: AddrSpace = @fromBackingInt(257);

      /// Use `std.zig.llvm.Builder.AddrSpace.x86.ss` from `std.zig.llvm.Builder.AddrSpace.x86`. Defined as `@fromBackingInt(258)`.
      pub const ss: AddrSpace = @fromBackingInt(258);

      /// Use `std.zig.llvm.Builder.AddrSpace.x86.ptr32_sptr` from `std.zig.llvm.Builder.AddrSpace.x86`. Defined as `@fromBackingInt(270)`.
      pub const ptr32_sptr: AddrSpace = @fromBackingInt(270);

      /// Use `std.zig.llvm.Builder.AddrSpace.x86.ptr32_uptr` from `std.zig.llvm.Builder.AddrSpace.x86`. Defined as `@fromBackingInt(271)`.
      pub const ptr32_uptr: AddrSpace = @fromBackingInt(271);

      /// Use `std.zig.llvm.Builder.AddrSpace.x86.ptr64` from `std.zig.llvm.Builder.AddrSpace.x86`. Defined as `@fromBackingInt(272)`.
      pub const ptr64: AddrSpace = @fromBackingInt(272);
    };

    /// Use `std.zig.llvm.Builder.AddrSpace.x86_64` from `std.zig.llvm.Builder.AddrSpace`. Defined as `x86`.
    pub const x86_64 = x86;

    /// The `std.zig.llvm.Builder.AddrSpace.avr` struct in `std.zig.llvm.Builder.AddrSpace`.
    pub const avr = struct {

      /// Use `std.zig.llvm.Builder.AddrSpace.avr.data` from `std.zig.llvm.Builder.AddrSpace.avr`. Defined as `@fromBackingInt(0)`.
      pub const data: AddrSpace = @fromBackingInt(0);

      /// Use `std.zig.llvm.Builder.AddrSpace.avr.program` from `std.zig.llvm.Builder.AddrSpace.avr`. Defined as `@fromBackingInt(1)`.
      pub const program: AddrSpace = @fromBackingInt(1);

      /// Use `std.zig.llvm.Builder.AddrSpace.avr.program1` from `std.zig.llvm.Builder.AddrSpace.avr`. Defined as `@fromBackingInt(2)`.
      pub const program1: AddrSpace = @fromBackingInt(2);

      /// Use `std.zig.llvm.Builder.AddrSpace.avr.program2` from `std.zig.llvm.Builder.AddrSpace.avr`. Defined as `@fromBackingInt(3)`.
      pub const program2: AddrSpace = @fromBackingInt(3);

      /// Use `std.zig.llvm.Builder.AddrSpace.avr.program3` from `std.zig.llvm.Builder.AddrSpace.avr`. Defined as `@fromBackingInt(4)`.
      pub const program3: AddrSpace = @fromBackingInt(4);

      /// Use `std.zig.llvm.Builder.AddrSpace.avr.program4` from `std.zig.llvm.Builder.AddrSpace.avr`. Defined as `@fromBackingInt(5)`.
      pub const program4: AddrSpace = @fromBackingInt(5);

      /// Use `std.zig.llvm.Builder.AddrSpace.avr.program5` from `std.zig.llvm.Builder.AddrSpace.avr`. Defined as `@fromBackingInt(6)`.
      pub const program5: AddrSpace = @fromBackingInt(6);
    };

    /// The `std.zig.llvm.Builder.AddrSpace.nvptx` struct in `std.zig.llvm.Builder.AddrSpace`.
    pub const nvptx = struct {

      /// Use `std.zig.llvm.Builder.AddrSpace.nvptx.generic` from `std.zig.llvm.Builder.AddrSpace.nvptx`. Defined as `@fromBackingInt(0)`.
      pub const generic: AddrSpace = @fromBackingInt(0);

      /// Use `std.zig.llvm.Builder.AddrSpace.nvptx.global` from `std.zig.llvm.Builder.AddrSpace.nvptx`. Defined as `@fromBackingInt(1)`.
      pub const global: AddrSpace = @fromBackingInt(1);

      /// Use `std.zig.llvm.Builder.AddrSpace.nvptx.constant` from `std.zig.llvm.Builder.AddrSpace.nvptx`. Defined as `@fromBackingInt(2)`.
      pub const constant: AddrSpace = @fromBackingInt(2);

      /// Use `std.zig.llvm.Builder.AddrSpace.nvptx.shared` from `std.zig.llvm.Builder.AddrSpace.nvptx`. Defined as `@fromBackingInt(3)`.
      pub const shared: AddrSpace = @fromBackingInt(3);

      /// Use `std.zig.llvm.Builder.AddrSpace.nvptx.param` from `std.zig.llvm.Builder.AddrSpace.nvptx`. Defined as `@fromBackingInt(4)`.
      pub const param: AddrSpace = @fromBackingInt(4);

      /// Use `std.zig.llvm.Builder.AddrSpace.nvptx.local` from `std.zig.llvm.Builder.AddrSpace.nvptx`. Defined as `@fromBackingInt(5)`.
      pub const local: AddrSpace = @fromBackingInt(5);
    };

    /// The `std.zig.llvm.Builder.AddrSpace.amdgpu` struct in `std.zig.llvm.Builder.AddrSpace`.
    pub const amdgpu = struct {

      /// Use `std.zig.llvm.Builder.AddrSpace.amdgpu.flat` from `std.zig.llvm.Builder.AddrSpace.amdgpu`. Defined as `@fromBackingInt(0)`.
      pub const flat: AddrSpace = @fromBackingInt(0);

      /// Use `std.zig.llvm.Builder.AddrSpace.amdgpu.global` from `std.zig.llvm.Builder.AddrSpace.amdgpu`. Defined as `@fromBackingInt(1)`.
      pub const global: AddrSpace = @fromBackingInt(1);

      /// Use `std.zig.llvm.Builder.AddrSpace.amdgpu.region` from `std.zig.llvm.Builder.AddrSpace.amdgpu`. Defined as `@fromBackingInt(2)`.
      pub const region: AddrSpace = @fromBackingInt(2);

      /// Use `std.zig.llvm.Builder.AddrSpace.amdgpu.local` from `std.zig.llvm.Builder.AddrSpace.amdgpu`. Defined as `@fromBackingInt(3)`.
      pub const local: AddrSpace = @fromBackingInt(3);

      /// Use `std.zig.llvm.Builder.AddrSpace.amdgpu.constant` from `std.zig.llvm.Builder.AddrSpace.amdgpu`. Defined as `@fromBackingInt(4)`.
      pub const constant: AddrSpace = @fromBackingInt(4);

      /// Use `std.zig.llvm.Builder.AddrSpace.amdgpu.private` from `std.zig.llvm.Builder.AddrSpace.amdgpu`. Defined as `@fromBackingInt(5)`.
      pub const private: AddrSpace = @fromBackingInt(5);

      /// Use `std.zig.llvm.Builder.AddrSpace.amdgpu.constant_32bit` from `std.zig.llvm.Builder.AddrSpace.amdgpu`. Defined as `@fromBackingInt(6)`.
      pub const constant_32bit: AddrSpace = @fromBackingInt(6);

      /// Use `std.zig.llvm.Builder.AddrSpace.amdgpu.buffer_fat_pointer` from `std.zig.llvm.Builder.AddrSpace.amdgpu`. Defined as `@fromBackingInt(7)`.
      pub const buffer_fat_pointer: AddrSpace = @fromBackingInt(7);

      /// Use `std.zig.llvm.Builder.AddrSpace.amdgpu.buffer_resource` from `std.zig.llvm.Builder.AddrSpace.amdgpu`. Defined as `@fromBackingInt(8)`.
      pub const buffer_resource: AddrSpace = @fromBackingInt(8);

      /// Use `std.zig.llvm.Builder.AddrSpace.amdgpu.buffer_strided_pointer` from `std.zig.llvm.Builder.AddrSpace.amdgpu`. Defined as `@fromBackingInt(9)`.
      pub const buffer_strided_pointer: AddrSpace = @fromBackingInt(9);

      /// Use `std.zig.llvm.Builder.AddrSpace.amdgpu.param_d` from `std.zig.llvm.Builder.AddrSpace.amdgpu`. Defined as `@fromBackingInt(6)`.
      pub const param_d: AddrSpace = @fromBackingInt(6);

      /// Use `std.zig.llvm.Builder.AddrSpace.amdgpu.param_i` from `std.zig.llvm.Builder.AddrSpace.amdgpu`. Defined as `@fromBackingInt(7)`.
      pub const param_i: AddrSpace = @fromBackingInt(7);

      /// Use `std.zig.llvm.Builder.AddrSpace.amdgpu.constant_buffer_0` from `std.zig.llvm.Builder.AddrSpace.amdgpu`. Defined as `@fromBackingInt(8)`.
      pub const constant_buffer_0: AddrSpace = @fromBackingInt(8);

      /// Use `std.zig.llvm.Builder.AddrSpace.amdgpu.constant_buffer_1` from `std.zig.llvm.Builder.AddrSpace.amdgpu`. Defined as `@fromBackingInt(9)`.
      pub const constant_buffer_1: AddrSpace = @fromBackingInt(9);

      /// Use `std.zig.llvm.Builder.AddrSpace.amdgpu.constant_buffer_2` from `std.zig.llvm.Builder.AddrSpace.amdgpu`. Defined as `@fromBackingInt(10)`.
      pub const constant_buffer_2: AddrSpace = @fromBackingInt(10);

      /// Use `std.zig.llvm.Builder.AddrSpace.amdgpu.constant_buffer_3` from `std.zig.llvm.Builder.AddrSpace.amdgpu`. Defined as `@fromBackingInt(11)`.
      pub const constant_buffer_3: AddrSpace = @fromBackingInt(11);

      /// Use `std.zig.llvm.Builder.AddrSpace.amdgpu.constant_buffer_4` from `std.zig.llvm.Builder.AddrSpace.amdgpu`. Defined as `@fromBackingInt(12)`.
      pub const constant_buffer_4: AddrSpace = @fromBackingInt(12);

      /// Use `std.zig.llvm.Builder.AddrSpace.amdgpu.constant_buffer_5` from `std.zig.llvm.Builder.AddrSpace.amdgpu`. Defined as `@fromBackingInt(13)`.
      pub const constant_buffer_5: AddrSpace = @fromBackingInt(13);

      /// Use `std.zig.llvm.Builder.AddrSpace.amdgpu.constant_buffer_6` from `std.zig.llvm.Builder.AddrSpace.amdgpu`. Defined as `@fromBackingInt(14)`.
      pub const constant_buffer_6: AddrSpace = @fromBackingInt(14);

      /// Use `std.zig.llvm.Builder.AddrSpace.amdgpu.constant_buffer_7` from `std.zig.llvm.Builder.AddrSpace.amdgpu`. Defined as `@fromBackingInt(15)`.
      pub const constant_buffer_7: AddrSpace = @fromBackingInt(15);

      /// Use `std.zig.llvm.Builder.AddrSpace.amdgpu.constant_buffer_8` from `std.zig.llvm.Builder.AddrSpace.amdgpu`. Defined as `@fromBackingInt(16)`.
      pub const constant_buffer_8: AddrSpace = @fromBackingInt(16);

      /// Use `std.zig.llvm.Builder.AddrSpace.amdgpu.constant_buffer_9` from `std.zig.llvm.Builder.AddrSpace.amdgpu`. Defined as `@fromBackingInt(17)`.
      pub const constant_buffer_9: AddrSpace = @fromBackingInt(17);

      /// Use `std.zig.llvm.Builder.AddrSpace.amdgpu.constant_buffer_10` from `std.zig.llvm.Builder.AddrSpace.amdgpu`. Defined as `@fromBackingInt(18)`.
      pub const constant_buffer_10: AddrSpace = @fromBackingInt(18);

      /// Use `std.zig.llvm.Builder.AddrSpace.amdgpu.constant_buffer_11` from `std.zig.llvm.Builder.AddrSpace.amdgpu`. Defined as `@fromBackingInt(19)`.
      pub const constant_buffer_11: AddrSpace = @fromBackingInt(19);

      /// Use `std.zig.llvm.Builder.AddrSpace.amdgpu.constant_buffer_12` from `std.zig.llvm.Builder.AddrSpace.amdgpu`. Defined as `@fromBackingInt(20)`.
      pub const constant_buffer_12: AddrSpace = @fromBackingInt(20);

      /// Use `std.zig.llvm.Builder.AddrSpace.amdgpu.constant_buffer_13` from `std.zig.llvm.Builder.AddrSpace.amdgpu`. Defined as `@fromBackingInt(21)`.
      pub const constant_buffer_13: AddrSpace = @fromBackingInt(21);

      /// Use `std.zig.llvm.Builder.AddrSpace.amdgpu.constant_buffer_14` from `std.zig.llvm.Builder.AddrSpace.amdgpu`. Defined as `@fromBackingInt(22)`.
      pub const constant_buffer_14: AddrSpace = @fromBackingInt(22);

      /// Use `std.zig.llvm.Builder.AddrSpace.amdgpu.constant_buffer_15` from `std.zig.llvm.Builder.AddrSpace.amdgpu`. Defined as `@fromBackingInt(23)`.
      pub const constant_buffer_15: AddrSpace = @fromBackingInt(23);

      /// Use `std.zig.llvm.Builder.AddrSpace.amdgpu.streamout_register` from `std.zig.llvm.Builder.AddrSpace.amdgpu`. Defined as `@fromBackingInt(128)`.
      pub const streamout_register: AddrSpace = @fromBackingInt(128);
    };

    /// The `std.zig.llvm.Builder.AddrSpace.spirv` struct in `std.zig.llvm.Builder.AddrSpace`.
    pub const spirv = struct {

      /// Use `std.zig.llvm.Builder.AddrSpace.spirv.function` from `std.zig.llvm.Builder.AddrSpace.spirv`. Defined as `@fromBackingInt(0)`.
      pub const function: AddrSpace = @fromBackingInt(0);

      /// Use `std.zig.llvm.Builder.AddrSpace.spirv.cross_workgroup` from `std.zig.llvm.Builder.AddrSpace.spirv`. Defined as `@fromBackingInt(1)`.
      pub const cross_workgroup: AddrSpace = @fromBackingInt(1);

      /// Use `std.zig.llvm.Builder.AddrSpace.spirv.uniform_constant` from `std.zig.llvm.Builder.AddrSpace.spirv`. Defined as `@fromBackingInt(2)`.
      pub const uniform_constant: AddrSpace = @fromBackingInt(2);

      /// Use `std.zig.llvm.Builder.AddrSpace.spirv.workgroup` from `std.zig.llvm.Builder.AddrSpace.spirv`. Defined as `@fromBackingInt(3)`.
      pub const workgroup: AddrSpace = @fromBackingInt(3);

      /// Use `std.zig.llvm.Builder.AddrSpace.spirv.generic` from `std.zig.llvm.Builder.AddrSpace.spirv`. Defined as `@fromBackingInt(4)`.
      pub const generic: AddrSpace = @fromBackingInt(4);

      /// Use `std.zig.llvm.Builder.AddrSpace.spirv.device_only_intel` from `std.zig.llvm.Builder.AddrSpace.spirv`. Defined as `@fromBackingInt(5)`.
      pub const device_only_intel: AddrSpace = @fromBackingInt(5);

      /// Use `std.zig.llvm.Builder.AddrSpace.spirv.host_only_intel` from `std.zig.llvm.Builder.AddrSpace.spirv`. Defined as `@fromBackingInt(6)`.
      pub const host_only_intel: AddrSpace = @fromBackingInt(6);

      /// Use `std.zig.llvm.Builder.AddrSpace.spirv.input` from `std.zig.llvm.Builder.AddrSpace.spirv`. Defined as `@fromBackingInt(7)`.
      pub const input: AddrSpace = @fromBackingInt(7);
    };

    /// The `std.zig.llvm.Builder.AddrSpace.wasm` struct in `std.zig.llvm.Builder.AddrSpace`.
    pub const wasm = struct {

      /// Use `std.zig.llvm.Builder.AddrSpace.wasm.default` from `std.zig.llvm.Builder.AddrSpace.wasm`. Defined as `@fromBackingInt(0)`.
      pub const default: AddrSpace = @fromBackingInt(0);

      /// Use `std.zig.llvm.Builder.AddrSpace.wasm.variable` from `std.zig.llvm.Builder.AddrSpace.wasm`. Defined as `@fromBackingInt(1)`.
      pub const variable: AddrSpace = @fromBackingInt(1);

      /// Use `std.zig.llvm.Builder.AddrSpace.wasm.externref` from `std.zig.llvm.Builder.AddrSpace.wasm`. Defined as `@fromBackingInt(10)`.
      pub const externref: AddrSpace = @fromBackingInt(10);

      /// Use `std.zig.llvm.Builder.AddrSpace.wasm.funcref` from `std.zig.llvm.Builder.AddrSpace.wasm`. Defined as `@fromBackingInt(20)`.
      pub const funcref: AddrSpace = @fromBackingInt(20);
    };

    /// Call `std.zig.llvm.Builder.AddrSpace.format(addr_space: AddrSpace, w: *Writer)`. The result type is `Writer.Error!void`.
    pub fn format(addr_space: AddrSpace, w: *Writer) Writer.Error!void { unreachable; }

    /// The `std.zig.llvm.Builder.AddrSpace.Prefixed` struct in `std.zig.llvm.Builder.AddrSpace`.
    pub const Prefixed = struct {

      /// Field of `std.zig.llvm.Builder.AddrSpace.Prefixed` with type `AddrSpace`.
      addr_space: AddrSpace,

      /// Field of `std.zig.llvm.Builder.AddrSpace.Prefixed` with type `[]const u8`.
      prefix: []const u8,

      /// Call `std.zig.llvm.Builder.AddrSpace.Prefixed.format(p: Prefixed, w: *Writer)`. The result type is `Writer.Error!void`.
      pub fn format(p: Prefixed, w: *Writer) Writer.Error!void { unreachable; }
    };

    /// Call `std.zig.llvm.Builder.AddrSpace.fmt(addr_space: AddrSpace, prefix: []const u8)`. The result type is `Prefixed`.
    pub fn fmt(addr_space: AddrSpace, prefix: []const u8) Prefixed { unreachable; }
  };

  /// The `std.zig.llvm.Builder.ExternallyInitialized` enum in `std.zig.llvm.Builder`.
  pub const ExternallyInitialized = enum {

    /// Use `.default` when a `std.zig.llvm.Builder.ExternallyInitialized` value is expected.
    default,

    /// Use `.externally_initialized` when a `std.zig.llvm.Builder.ExternallyInitialized` value is expected.
    externally_initialized,

    /// Call `std.zig.llvm.Builder.ExternallyInitialized.format(self: ExternallyInitialized, w: *Writer)`. The result type is `Writer.Error!void`.
    pub fn format(self: ExternallyInitialized, w: *Writer) Writer.Error!void { unreachable; }
  };

  /// The `std.zig.llvm.Builder.Alignment` enum in `std.zig.llvm.Builder`.
  pub const Alignment = enum {

    /// Use `.default` when a `std.zig.llvm.Builder.Alignment` value is expected.
    default,

    /// The `std.zig.llvm.Builder.Alignment.Lazy` enum in `std.zig.llvm.Builder.Alignment`.
    pub const Lazy = enum {

      /// Call `std.zig.llvm.Builder.Alignment.Lazy.wrap(a: Alignment)`. The result type is `Lazy`.
      pub fn wrap(a: Alignment) Lazy { unreachable; }

      /// Call `std.zig.llvm.Builder.Alignment.Lazy.resolve(l: Lazy, b: *const Builder)`. The result type is `Alignment`.
      pub fn resolve(l: Lazy, b: *const Builder) Alignment { unreachable; }
    };

    /// Call `std.zig.llvm.Builder.Alignment.fromByteUnits(bytes: u64)`. The result type is `Alignment`.
    pub fn fromByteUnits(bytes: u64) Alignment { unreachable; }

    /// Call `std.zig.llvm.Builder.Alignment.toByteUnits(self: Alignment)`. The result type is `?u64`.
    pub fn toByteUnits(self: Alignment) ?u64 { unreachable; }

    /// Align an address forward to this alignment. Asserts that `a` is not `.default`.
    pub fn forward(a: Alignment, addr: u64) u64 { unreachable; }

    /// Check if an address is aligned to this amount. Asserts that `a` is not `.default`.
    pub fn check(a: Alignment, addr: u64) bool { unreachable; }

    /// Asserts that neither `lhs` nor `rhs` is `.default`.
    pub fn max(lhs: Alignment, rhs: Alignment) Alignment { unreachable; }

    /// Asserts that neither `lhs` nor `rhs` is `.default`.
    pub fn order(lhs: Alignment, rhs: Alignment) std.math.Order { unreachable; }

    /// Call `std.zig.llvm.Builder.Alignment.toLlvm(self: Alignment)`. The result type is `u6`.
    pub fn toLlvm(self: Alignment) u6 { unreachable; }

    /// The `std.zig.llvm.Builder.Alignment.Prefixed` struct in `std.zig.llvm.Builder.Alignment`.
    pub const Prefixed = struct {

      /// Field of `std.zig.llvm.Builder.Alignment.Prefixed` with type `Alignment`.
      alignment: Alignment,

      /// Field of `std.zig.llvm.Builder.Alignment.Prefixed` with type `[]const u8`.
      prefix: []const u8,

      /// Call `std.zig.llvm.Builder.Alignment.Prefixed.format(p: Prefixed, w: *Writer)`. The result type is `Writer.Error!void`.
      pub fn format(p: Prefixed, w: *Writer) Writer.Error!void { unreachable; }
    };

    /// Call `std.zig.llvm.Builder.Alignment.fmt(alignment: Alignment, prefix: []const u8)`. The result type is `Prefixed`.
    pub fn fmt(alignment: Alignment, prefix: []const u8) Prefixed { unreachable; }
  };

  /// The `std.zig.llvm.Builder.CallConv` enum in `std.zig.llvm.Builder`.
  pub const CallConv = enum {

    /// Use `.ccc` when a `std.zig.llvm.Builder.CallConv` value is expected.
    ccc,

    /// Use `.fastcc` when a `std.zig.llvm.Builder.CallConv` value is expected.
    fastcc,

    /// Use `.coldcc` when a `std.zig.llvm.Builder.CallConv` value is expected.
    coldcc,

    /// Use `.ghccc` when a `std.zig.llvm.Builder.CallConv` value is expected.
    ghccc,

    /// Use `.webkit_jscc` when a `std.zig.llvm.Builder.CallConv` value is expected.
    webkit_jscc,

    /// Use `.anyregcc` when a `std.zig.llvm.Builder.CallConv` value is expected.
    anyregcc,

    /// Use `.preserve_mostcc` when a `std.zig.llvm.Builder.CallConv` value is expected.
    preserve_mostcc,

    /// Use `.preserve_allcc` when a `std.zig.llvm.Builder.CallConv` value is expected.
    preserve_allcc,

    /// Use `.swiftcc` when a `std.zig.llvm.Builder.CallConv` value is expected.
    swiftcc,

    /// Use `.cxx_fast_tlscc` when a `std.zig.llvm.Builder.CallConv` value is expected.
    cxx_fast_tlscc,

    /// Use `.tailcc` when a `std.zig.llvm.Builder.CallConv` value is expected.
    tailcc,

    /// Use `.cfguard_checkcc` when a `std.zig.llvm.Builder.CallConv` value is expected.
    cfguard_checkcc,

    /// Use `.swifttailcc` when a `std.zig.llvm.Builder.CallConv` value is expected.
    swifttailcc,

    /// Use `.preserve_nonecc` when a `std.zig.llvm.Builder.CallConv` value is expected.
    preserve_nonecc,

    /// Use `.x86_stdcallcc` when a `std.zig.llvm.Builder.CallConv` value is expected.
    x86_stdcallcc,

    /// Use `.x86_fastcallcc` when a `std.zig.llvm.Builder.CallConv` value is expected.
    x86_fastcallcc,

    /// Use `.arm_apcscc` when a `std.zig.llvm.Builder.CallConv` value is expected.
    arm_apcscc,

    /// Use `.arm_aapcscc` when a `std.zig.llvm.Builder.CallConv` value is expected.
    arm_aapcscc,

    /// Use `.arm_aapcs_vfpcc` when a `std.zig.llvm.Builder.CallConv` value is expected.
    arm_aapcs_vfpcc,

    /// Use `.msp430_intrcc` when a `std.zig.llvm.Builder.CallConv` value is expected.
    msp430_intrcc,

    /// Use `.x86_thiscallcc` when a `std.zig.llvm.Builder.CallConv` value is expected.
    x86_thiscallcc,

    /// Use `.ptx_kernel` when a `std.zig.llvm.Builder.CallConv` value is expected.
    ptx_kernel,

    /// Use `.ptx_device` when a `std.zig.llvm.Builder.CallConv` value is expected.
    ptx_device,

    /// Use `.spir_func` when a `std.zig.llvm.Builder.CallConv` value is expected.
    spir_func,

    /// Use `.spir_kernel` when a `std.zig.llvm.Builder.CallConv` value is expected.
    spir_kernel,

    /// Use `.intel_ocl_bicc` when a `std.zig.llvm.Builder.CallConv` value is expected.
    intel_ocl_bicc,

    /// Use `.x86_64_sysvcc` when a `std.zig.llvm.Builder.CallConv` value is expected.
    x86_64_sysvcc,

    /// Use `.win64cc` when a `std.zig.llvm.Builder.CallConv` value is expected.
    win64cc,

    /// Use `.x86_vectorcallcc` when a `std.zig.llvm.Builder.CallConv` value is expected.
    x86_vectorcallcc,

    /// Use `.hhvmcc` when a `std.zig.llvm.Builder.CallConv` value is expected.
    hhvmcc,

    /// Use `.hhvm_ccc` when a `std.zig.llvm.Builder.CallConv` value is expected.
    hhvm_ccc,

    /// Use `.x86_intrcc` when a `std.zig.llvm.Builder.CallConv` value is expected.
    x86_intrcc,

    /// Use `.avr_intrcc` when a `std.zig.llvm.Builder.CallConv` value is expected.
    avr_intrcc,

    /// Use `.avr_signalcc` when a `std.zig.llvm.Builder.CallConv` value is expected.
    avr_signalcc,

    /// Use `.avr_builtincc` when a `std.zig.llvm.Builder.CallConv` value is expected.
    avr_builtincc,

    /// Use `.amdgpu_vs` when a `std.zig.llvm.Builder.CallConv` value is expected.
    amdgpu_vs,

    /// Use `.amdgpu_gs` when a `std.zig.llvm.Builder.CallConv` value is expected.
    amdgpu_gs,

    /// Use `.amdgpu_ps` when a `std.zig.llvm.Builder.CallConv` value is expected.
    amdgpu_ps,

    /// Use `.amdgpu_cs` when a `std.zig.llvm.Builder.CallConv` value is expected.
    amdgpu_cs,

    /// Use `.amdgpu_kernel` when a `std.zig.llvm.Builder.CallConv` value is expected.
    amdgpu_kernel,

    /// Use `.x86_regcallcc` when a `std.zig.llvm.Builder.CallConv` value is expected.
    x86_regcallcc,

    /// Use `.amdgpu_hs` when a `std.zig.llvm.Builder.CallConv` value is expected.
    amdgpu_hs,

    /// Use `.msp430_builtincc` when a `std.zig.llvm.Builder.CallConv` value is expected.
    msp430_builtincc,

    /// Use `.amdgpu_ls` when a `std.zig.llvm.Builder.CallConv` value is expected.
    amdgpu_ls,

    /// Use `.amdgpu_es` when a `std.zig.llvm.Builder.CallConv` value is expected.
    amdgpu_es,

    /// Use `.aarch64_vector_pcs` when a `std.zig.llvm.Builder.CallConv` value is expected.
    aarch64_vector_pcs,

    /// Use `.aarch64_sve_vector_pcs` when a `std.zig.llvm.Builder.CallConv` value is expected.
    aarch64_sve_vector_pcs,

    /// Use `.amdgpu_gfx` when a `std.zig.llvm.Builder.CallConv` value is expected.
    amdgpu_gfx,

    /// Use `.m68k_intrcc` when a `std.zig.llvm.Builder.CallConv` value is expected.
    m68k_intrcc,

    /// Use `.aarch64_sme_preservemost_from_x0` when a `std.zig.llvm.Builder.CallConv` value is expected.
    aarch64_sme_preservemost_from_x0,

    /// Use `.aarch64_sme_preservemost_from_x2` when a `std.zig.llvm.Builder.CallConv` value is expected.
    aarch64_sme_preservemost_from_x2,

    /// Use `.m68k_rtdcc` when a `std.zig.llvm.Builder.CallConv` value is expected.
    m68k_rtdcc,

    /// Use `.riscv_vectorcallcc` when a `std.zig.llvm.Builder.CallConv` value is expected.
    riscv_vectorcallcc,

    /// Use `std.zig.llvm.Builder.CallConv.default` from `std.zig.llvm.Builder.CallConv`. Defined as `CallConv.ccc`.
    pub const default = CallConv.ccc;

    /// Call `std.zig.llvm.Builder.CallConv.format(self: CallConv, w: *Writer)`. The result type is `Writer.Error!void`.
    pub fn format(self: CallConv, w: *Writer) Writer.Error!void { unreachable; }
  };

  /// The `std.zig.llvm.Builder.StrtabString` enum in `std.zig.llvm.Builder`.
  pub const StrtabString = enum {

    /// Use `.none` when a `std.zig.llvm.Builder.StrtabString` value is expected.
    none,

    /// Use `.empty` when a `std.zig.llvm.Builder.StrtabString` value is expected.
    empty,

    /// Call `std.zig.llvm.Builder.StrtabString.isAnon(self: StrtabString)`. The result type is `bool`.
    pub fn isAnon(self: StrtabString) bool { unreachable; }

    /// Call `std.zig.llvm.Builder.StrtabString.slice(self: StrtabString, builder: *const Builder)`. The result type is `?[]const u8`.
    pub fn slice(self: StrtabString, builder: *const Builder) ?[]const u8 { unreachable; }

    /// Call `std.zig.llvm.Builder.StrtabString.fmt(self: StrtabString, builder: *const Builder, quote_behavior: ?QuoteBehavior)`. The result type is `std.fmt.Alt(FormatData, format)`.
    pub fn fmt(self: StrtabString, builder: *const Builder, quote_behavior: ?QuoteBehavior) std.fmt.Alt(FormatData, format) { unreachable; }
  };

  /// Call `std.zig.llvm.Builder.strtabString(self: *Builder, bytes: []const u8)`. The result type is `Allocator.Error!StrtabString`.
  pub fn strtabString(self: *Builder, bytes: []const u8) Allocator.Error!StrtabString { unreachable; }

  /// Call `std.zig.llvm.Builder.strtabStringIfExists(self: *const Builder, bytes: []const u8)`. The result type is `?StrtabString`.
  pub fn strtabStringIfExists(self: *const Builder, bytes: []const u8) ?StrtabString { unreachable; }

  /// Call `std.zig.llvm.Builder.strtabStringFmt(self: *Builder, comptime fmt_str: []const u8, fmt_args: anytype)`. The result type is `Allocator.Error!StrtabString`.
  pub fn strtabStringFmt(self: *Builder, comptime fmt_str: []const u8, fmt_args: anytype) Allocator.Error!StrtabString { unreachable; }

  /// Call `std.zig.llvm.Builder.strtabStringFmtAssumeCapacity(self: *Builder, comptime fmt_str: []const u8, fmt_args: anytype)`. The result type is `StrtabString`.
  pub fn strtabStringFmtAssumeCapacity(self: *Builder, comptime fmt_str: []const u8, fmt_args: anytype) StrtabString { unreachable; }

  /// Call `std.zig.llvm.Builder.trailingStrtabString(self: *Builder)`. The result type is `Allocator.Error!StrtabString`.
  pub fn trailingStrtabString(self: *Builder) Allocator.Error!StrtabString { unreachable; }

  /// Call `std.zig.llvm.Builder.trailingStrtabStringAssumeCapacity(self: *Builder)`. The result type is `StrtabString`.
  pub fn trailingStrtabStringAssumeCapacity(self: *Builder) StrtabString { unreachable; }

  /// The `std.zig.llvm.Builder.Global` struct in `std.zig.llvm.Builder`.
  pub const Global = struct {

    /// Field of `std.zig.llvm.Builder.Global` with type `Linkage`. Defaults to `.external`.
    linkage: Linkage,

    /// Field of `std.zig.llvm.Builder.Global` with type `Preemption`. Defaults to `.dso_preemptable`.
    preemption: Preemption,

    /// Field of `std.zig.llvm.Builder.Global` with type `Visibility`. Defaults to `.default`.
    visibility: Visibility,

    /// Field of `std.zig.llvm.Builder.Global` with type `DllStorageClass`. Defaults to `.default`.
    dll_storage_class: DllStorageClass,

    /// Field of `std.zig.llvm.Builder.Global` with type `UnnamedAddr`. Defaults to `.default`.
    unnamed_addr: UnnamedAddr,

    /// Field of `std.zig.llvm.Builder.Global` with type `AddrSpace`. Defaults to `.default`.
    addr_space: AddrSpace,

    /// Field of `std.zig.llvm.Builder.Global` with type `ExternallyInitialized`. Defaults to `.default`.
    externally_initialized: ExternallyInitialized,

    /// Field of `std.zig.llvm.Builder.Global` with type `Type`.
    type: Type,

    /// Field of `std.zig.llvm.Builder.Global` with type `String`. Defaults to `.none`.
    partition: String,

    /// Field of `std.zig.llvm.Builder.Global` with type `Metadata.Optional`. Defaults to `.none`.
    dbg: Metadata.Optional,

    /// The `std.zig.llvm.Builder.Global.Index` enum in `std.zig.llvm.Builder.Global`.
    pub const Index = enum {

      /// Use `.none` when a `std.zig.llvm.Builder.Global.Index` value is expected.
      none,

      /// Call `std.zig.llvm.Builder.Global.Index.unwrap(orig_index: Index, builder: *const Builder)`. The result type is `Index`.
      pub fn unwrap(orig_index: Index, builder: *const Builder) Index { unreachable; }

      /// Call `std.zig.llvm.Builder.Global.Index.eql(self: Index, other: Index, builder: *const Builder)`. The result type is `bool`.
      pub fn eql(self: Index, other: Index, builder: *const Builder) bool { unreachable; }

      /// Call `std.zig.llvm.Builder.Global.Index.ptr(self: Index, builder: *Builder)`. The result type is `*Global`.
      pub fn ptr(self: Index, builder: *Builder) *Global { unreachable; }

      /// Call `std.zig.llvm.Builder.Global.Index.ptrConst(self: Index, builder: *const Builder)`. The result type is `*const Global`.
      pub fn ptrConst(self: Index, builder: *const Builder) *const Global { unreachable; }

      /// Call `std.zig.llvm.Builder.Global.Index.name(self: Index, builder: *const Builder)`. The result type is `StrtabString`.
      pub fn name(self: Index, builder: *const Builder) StrtabString { unreachable; }

      /// Call `std.zig.llvm.Builder.Global.Index.strtab(self: Index, builder: *const Builder)`. The result type is `struct`.
      pub fn strtab(self: Index, builder: *const Builder) struct { unreachable; }

      /// Call `std.zig.llvm.Builder.Global.Index.typeOf(self: Index, builder: *const Builder)`. The result type is `Type`.
      pub fn typeOf(self: Index, builder: *const Builder) Type { unreachable; }

      /// Call `std.zig.llvm.Builder.Global.Index.toConst(global: Index)`. The result type is `Constant`.
      pub fn toConst(global: Index) Constant { unreachable; }

      /// Call `std.zig.llvm.Builder.Global.Index.toValue(global: Index)`. The result type is `Value`.
      pub fn toValue(global: Index) Value { unreachable; }

      /// Call `std.zig.llvm.Builder.Global.Index.setLinkage(self: Index, linkage: Linkage, builder: *Builder)`. The result type is `void`.
      pub fn setLinkage(self: Index, linkage: Linkage, builder: *Builder) void { unreachable; }

      /// Call `std.zig.llvm.Builder.Global.Index.setVisibility(self: Index, visibility: Visibility, builder: *Builder)`. The result type is `void`.
      pub fn setVisibility(self: Index, visibility: Visibility, builder: *Builder) void { unreachable; }

      /// Call `std.zig.llvm.Builder.Global.Index.setDllStorageClass(self: Index, class: DllStorageClass, builder: *Builder)`. The result type is `void`.
      pub fn setDllStorageClass(self: Index, class: DllStorageClass, builder: *Builder) void { unreachable; }

      /// Call `std.zig.llvm.Builder.Global.Index.setUnnamedAddr(self: Index, unnamed_addr: UnnamedAddr, builder: *Builder)`. The result type is `void`.
      pub fn setUnnamedAddr(self: Index, unnamed_addr: UnnamedAddr, builder: *Builder) void { unreachable; }

      /// Call `std.zig.llvm.Builder.Global.Index.setDebugMetadata(self: Index, dbg: Metadata, builder: *Builder)`. The result type is `void`.
      pub fn setDebugMetadata(self: Index, dbg: Metadata, builder: *Builder) void { unreachable; }

      /// Call `std.zig.llvm.Builder.Global.Index.getDebugMetadata(self: Index, builder: *const Builder)`. The result type is `Metadata.Optional`.
      pub fn getDebugMetadata(self: Index, builder: *const Builder) Metadata.Optional { unreachable; }

      /// Call `std.zig.llvm.Builder.Global.Index.fmt(self: Index, builder: *const Builder)`. The result type is `std.fmt.Alt(FormatData, format)`.
      pub fn fmt(self: Index, builder: *const Builder) std.fmt.Alt(FormatData, format) { unreachable; }

      /// Call `std.zig.llvm.Builder.Global.Index.rename(self: Index, new_name: StrtabString, builder: *Builder)`. The result type is `Allocator.Error!void`.
      pub fn rename(self: Index, new_name: StrtabString, builder: *Builder) Allocator.Error!void { unreachable; }

      /// Call `std.zig.llvm.Builder.Global.Index.takeName(self: Index, other: Index, builder: *Builder)`. The result type is `Allocator.Error!void`.
      pub fn takeName(self: Index, other: Index, builder: *Builder) Allocator.Error!void { unreachable; }

      /// Call `std.zig.llvm.Builder.Global.Index.replace(self: Index, other: Index, builder: *Builder)`. The result type is `Allocator.Error!void`.
      pub fn replace(self: Index, other: Index, builder: *Builder) Allocator.Error!void { unreachable; }

      /// Call `std.zig.llvm.Builder.Global.Index.delete(self: Index, builder: *Builder)`. The result type is `void`.
      pub fn delete(self: Index, builder: *Builder) void { unreachable; }

      /// Replaces whatever this `Global` currently contains with a new `Function`. Similar to
      /// `Builder.addFunction`, but the same `Global` is reused.
      pub fn toNewFunction(global: Index, builder: *Builder) Allocator.Error!Function.Index { unreachable; }

      /// Replaces whatever this `Global` currently contains with a new `Variable`. Similar to
      /// `Builder.addVariable`, but the same `Global` is reused.
      pub fn toNewVariable(global: Index, builder: *Builder) Allocator.Error!Variable.Index { unreachable; }

      /// Replaces whatever this `Global` currently contains with a new `Alias`. Similar to
      /// `Builder.addAlias`, but the same `Global` is reused.
      pub fn toNewAlias(global: Index, builder: *Builder) Allocator.Error!Alias.Index { unreachable; }
    };
  };

  /// The `std.zig.llvm.Builder.Alias` struct in `std.zig.llvm.Builder`.
  pub const Alias = struct {

    /// Field of `std.zig.llvm.Builder.Alias` with type `Global.Index`.
    global: Global.Index,

    /// Field of `std.zig.llvm.Builder.Alias` with type `ThreadLocal`. Defaults to `.default`.
    thread_local: ThreadLocal,

    /// Field of `std.zig.llvm.Builder.Alias` with type `Constant`. Defaults to `.no_init`.
    aliasee: Constant,

    /// The `std.zig.llvm.Builder.Alias.Index` enum in `std.zig.llvm.Builder.Alias`.
    pub const Index = enum {

      /// Use `.none` when a `std.zig.llvm.Builder.Alias.Index` value is expected.
      none,

      /// Call `std.zig.llvm.Builder.Alias.Index.ptr(self: Index, builder: *Builder)`. The result type is `*Alias`.
      pub fn ptr(self: Index, builder: *Builder) *Alias { unreachable; }

      /// Call `std.zig.llvm.Builder.Alias.Index.ptrConst(self: Index, builder: *const Builder)`. The result type is `*const Alias`.
      pub fn ptrConst(self: Index, builder: *const Builder) *const Alias { unreachable; }

      /// Call `std.zig.llvm.Builder.Alias.Index.name(self: Index, builder: *const Builder)`. The result type is `StrtabString`.
      pub fn name(self: Index, builder: *const Builder) StrtabString { unreachable; }

      /// Call `std.zig.llvm.Builder.Alias.Index.rename(self: Index, new_name: StrtabString, builder: *Builder)`. The result type is `Allocator.Error!void`.
      pub fn rename(self: Index, new_name: StrtabString, builder: *Builder) Allocator.Error!void { unreachable; }

      /// Call `std.zig.llvm.Builder.Alias.Index.typeOf(self: Index, builder: *const Builder)`. The result type is `Type`.
      pub fn typeOf(self: Index, builder: *const Builder) Type { unreachable; }

      /// Call `std.zig.llvm.Builder.Alias.Index.toConst(self: Index, builder: *const Builder)`. The result type is `Constant`.
      pub fn toConst(self: Index, builder: *const Builder) Constant { unreachable; }

      /// Call `std.zig.llvm.Builder.Alias.Index.toValue(self: Index, builder: *const Builder)`. The result type is `Value`.
      pub fn toValue(self: Index, builder: *const Builder) Value { unreachable; }

      /// Call `std.zig.llvm.Builder.Alias.Index.getAliasee(self: Index, builder: *const Builder)`. The result type is `Global.Index`.
      pub fn getAliasee(self: Index, builder: *const Builder) Global.Index { unreachable; }

      /// Call `std.zig.llvm.Builder.Alias.Index.setAliasee(self: Index, aliasee: Constant, builder: *Builder)`. The result type is `void`.
      pub fn setAliasee(self: Index, aliasee: Constant, builder: *Builder) void { unreachable; }
    };
  };

  /// The `std.zig.llvm.Builder.Variable` struct in `std.zig.llvm.Builder`.
  pub const Variable = struct {

    /// Field of `std.zig.llvm.Builder.Variable` with type `Global.Index`.
    global: Global.Index,

    /// Field of `std.zig.llvm.Builder.Variable` with type `ThreadLocal`. Defaults to `.default`.
    thread_local: ThreadLocal,

    /// Field of `std.zig.llvm.Builder.Variable` with type `Mutability`. Defaults to `.global`.
    mutability: Mutability,

    /// Field of `std.zig.llvm.Builder.Variable` with type `Constant`. Defaults to `.no_init`.
    init: Constant,

    /// Field of `std.zig.llvm.Builder.Variable` with type `String`. Defaults to `.none`.
    section: String,

    /// Field of `std.zig.llvm.Builder.Variable` with type `Alignment`. Defaults to `.default`.
    alignment: Alignment,

    /// The `std.zig.llvm.Builder.Variable.Index` enum in `std.zig.llvm.Builder.Variable`.
    pub const Index = enum {

      /// Use `.none` when a `std.zig.llvm.Builder.Variable.Index` value is expected.
      none,

      /// Call `std.zig.llvm.Builder.Variable.Index.ptr(self: Index, builder: *Builder)`. The result type is `*Variable`.
      pub fn ptr(self: Index, builder: *Builder) *Variable { unreachable; }

      /// Call `std.zig.llvm.Builder.Variable.Index.ptrConst(self: Index, builder: *const Builder)`. The result type is `*const Variable`.
      pub fn ptrConst(self: Index, builder: *const Builder) *const Variable { unreachable; }

      /// Call `std.zig.llvm.Builder.Variable.Index.name(self: Index, builder: *const Builder)`. The result type is `StrtabString`.
      pub fn name(self: Index, builder: *const Builder) StrtabString { unreachable; }

      /// Call `std.zig.llvm.Builder.Variable.Index.rename(self: Index, new_name: StrtabString, builder: *Builder)`. The result type is `Allocator.Error!void`.
      pub fn rename(self: Index, new_name: StrtabString, builder: *Builder) Allocator.Error!void { unreachable; }

      /// Call `std.zig.llvm.Builder.Variable.Index.typeOf(self: Index, builder: *const Builder)`. The result type is `Type`.
      pub fn typeOf(self: Index, builder: *const Builder) Type { unreachable; }

      /// Call `std.zig.llvm.Builder.Variable.Index.toConst(self: Index, builder: *const Builder)`. The result type is `Constant`.
      pub fn toConst(self: Index, builder: *const Builder) Constant { unreachable; }

      /// Call `std.zig.llvm.Builder.Variable.Index.toValue(self: Index, builder: *const Builder)`. The result type is `Value`.
      pub fn toValue(self: Index, builder: *const Builder) Value { unreachable; }

      /// Call `std.zig.llvm.Builder.Variable.Index.setThreadLocal(self: Index, thread_local: ThreadLocal, builder: *Builder)`. The result type is `void`.
      pub fn setThreadLocal(self: Index, thread_local: ThreadLocal, builder: *Builder) void { unreachable; }

      /// Call `std.zig.llvm.Builder.Variable.Index.setMutability(self: Index, mutability: Mutability, builder: *Builder)`. The result type is `void`.
      pub fn setMutability(self: Index, mutability: Mutability, builder: *Builder) void { unreachable; }

      /// Call `std.zig.llvm.Builder.Variable.Index.setInitializer(self: Index, initializer: Constant, builder: *Builder)`. The result type is `Allocator.Error!void`.
      pub fn setInitializer(self: Index, initializer: Constant, builder: *Builder) Allocator.Error!void { unreachable; }

      /// Call `std.zig.llvm.Builder.Variable.Index.setSection(self: Index, section: String, builder: *Builder)`. The result type is `void`.
      pub fn setSection(self: Index, section: String, builder: *Builder) void { unreachable; }

      /// Call `std.zig.llvm.Builder.Variable.Index.setAlignment(self: Index, alignment: Alignment, builder: *Builder)`. The result type is `void`.
      pub fn setAlignment(self: Index, alignment: Alignment, builder: *Builder) void { unreachable; }

      /// Call `std.zig.llvm.Builder.Variable.Index.getAlignment(self: Index, builder: *Builder)`. The result type is `Alignment`.
      pub fn getAlignment(self: Index, builder: *Builder) Alignment { unreachable; }

      /// Call `std.zig.llvm.Builder.Variable.Index.setGlobalVariableExpression(self: Index, expression: Metadata, builder: *Builder)`. The result type is `void`.
      pub fn setGlobalVariableExpression(self: Index, expression: Metadata, builder: *Builder) void { unreachable; }

      /// Call `std.zig.llvm.Builder.Variable.Index.getGlobalVariableExpression(self: Index, builder: *Builder)`. The result type is `Metadata.Optional`.
      pub fn getGlobalVariableExpression(self: Index, builder: *Builder) Metadata.Optional { unreachable; }
    };
  };

  /// The `std.zig.llvm.Builder.Intrinsic` enum in `std.zig.llvm.Builder`.
  pub const Intrinsic = enum {

    /// Use `.va_start` when a `std.zig.llvm.Builder.Intrinsic` value is expected.
    va_start,

    /// Use `.va_end` when a `std.zig.llvm.Builder.Intrinsic` value is expected.
    va_end,

    /// Use `.va_copy` when a `std.zig.llvm.Builder.Intrinsic` value is expected.
    va_copy,

    /// Use `.returnaddress` when a `std.zig.llvm.Builder.Intrinsic` value is expected.
    returnaddress,

    /// Use `.addressofreturnaddress` when a `std.zig.llvm.Builder.Intrinsic` value is expected.
    addressofreturnaddress,

    /// Use `.sponentry` when a `std.zig.llvm.Builder.Intrinsic` value is expected.
    sponentry,

    /// Use `.frameaddress` when a `std.zig.llvm.Builder.Intrinsic` value is expected.
    frameaddress,

    /// Use `.prefetch` when a `std.zig.llvm.Builder.Intrinsic` value is expected.
    prefetch,

    /// Use `.abs` when a `std.zig.llvm.Builder.Intrinsic` value is expected.
    abs,

    /// Use `.smax` when a `std.zig.llvm.Builder.Intrinsic` value is expected.
    smax,

    /// Use `.smin` when a `std.zig.llvm.Builder.Intrinsic` value is expected.
    smin,

    /// Use `.umax` when a `std.zig.llvm.Builder.Intrinsic` value is expected.
    umax,

    /// Use `.umin` when a `std.zig.llvm.Builder.Intrinsic` value is expected.
    umin,

    /// Use `.scmp` when a `std.zig.llvm.Builder.Intrinsic` value is expected.
    scmp,

    /// Use `.ucmp` when a `std.zig.llvm.Builder.Intrinsic` value is expected.
    ucmp,

    /// Use `.memcpy` when a `std.zig.llvm.Builder.Intrinsic` value is expected.
    memcpy,

    /// Use `.memmove` when a `std.zig.llvm.Builder.Intrinsic` value is expected.
    memmove,

    /// Use `.memset` when a `std.zig.llvm.Builder.Intrinsic` value is expected.
    memset,

    /// Use `.sqrt` when a `std.zig.llvm.Builder.Intrinsic` value is expected.
    sqrt,

    /// Use `.powi` when a `std.zig.llvm.Builder.Intrinsic` value is expected.
    powi,

    /// Use `.sin` when a `std.zig.llvm.Builder.Intrinsic` value is expected.
    sin,

    /// Use `.cos` when a `std.zig.llvm.Builder.Intrinsic` value is expected.
    cos,

    /// Use `.tan` when a `std.zig.llvm.Builder.Intrinsic` value is expected.
    tan,

    /// Use `.asin` when a `std.zig.llvm.Builder.Intrinsic` value is expected.
    asin,

    /// Use `.acos` when a `std.zig.llvm.Builder.Intrinsic` value is expected.
    acos,

    /// Use `.atan` when a `std.zig.llvm.Builder.Intrinsic` value is expected.
    atan,

    /// Use `.atan2` when a `std.zig.llvm.Builder.Intrinsic` value is expected.
    atan2,

    /// Use `.sinh` when a `std.zig.llvm.Builder.Intrinsic` value is expected.
    sinh,

    /// Use `.cosh` when a `std.zig.llvm.Builder.Intrinsic` value is expected.
    cosh,

    /// Use `.tanh` when a `std.zig.llvm.Builder.Intrinsic` value is expected.
    tanh,

    /// Use `.sincos` when a `std.zig.llvm.Builder.Intrinsic` value is expected.
    sincos,

    /// Use `.sincospi` when a `std.zig.llvm.Builder.Intrinsic` value is expected.
    sincospi,

    /// Use `.modf` when a `std.zig.llvm.Builder.Intrinsic` value is expected.
    modf,

    /// Use `.pow` when a `std.zig.llvm.Builder.Intrinsic` value is expected.
    pow,

    /// Use `.exp` when a `std.zig.llvm.Builder.Intrinsic` value is expected.
    exp,

    /// Use `.exp2` when a `std.zig.llvm.Builder.Intrinsic` value is expected.
    exp2,

    /// Use `.exp10` when a `std.zig.llvm.Builder.Intrinsic` value is expected.
    exp10,

    /// Use `.ldexp` when a `std.zig.llvm.Builder.Intrinsic` value is expected.
    ldexp,

    /// Use `.frexp` when a `std.zig.llvm.Builder.Intrinsic` value is expected.
    frexp,

    /// Use `.log` when a `std.zig.llvm.Builder.Intrinsic` value is expected.
    log,

    /// Use `.log10` when a `std.zig.llvm.Builder.Intrinsic` value is expected.
    log10,

    /// Use `.log2` when a `std.zig.llvm.Builder.Intrinsic` value is expected.
    log2,

    /// Use `.fma` when a `std.zig.llvm.Builder.Intrinsic` value is expected.
    fma,

    /// Use `.fabs` when a `std.zig.llvm.Builder.Intrinsic` value is expected.
    fabs,

    /// Use `.minnum` when a `std.zig.llvm.Builder.Intrinsic` value is expected.
    minnum,

    /// Use `.maxnum` when a `std.zig.llvm.Builder.Intrinsic` value is expected.
    maxnum,

    /// Use `.minimum` when a `std.zig.llvm.Builder.Intrinsic` value is expected.
    minimum,

    /// Use `.maximum` when a `std.zig.llvm.Builder.Intrinsic` value is expected.
    maximum,

    /// Use `.minimumnum` when a `std.zig.llvm.Builder.Intrinsic` value is expected.
    minimumnum,

    /// Use `.maximumnum` when a `std.zig.llvm.Builder.Intrinsic` value is expected.
    maximumnum,

    /// Use `.copysign` when a `std.zig.llvm.Builder.Intrinsic` value is expected.
    copysign,

    /// Use `.floor` when a `std.zig.llvm.Builder.Intrinsic` value is expected.
    floor,

    /// Use `.ceil` when a `std.zig.llvm.Builder.Intrinsic` value is expected.
    ceil,

    /// Use `.trunc` when a `std.zig.llvm.Builder.Intrinsic` value is expected.
    trunc,

    /// Use `.rint` when a `std.zig.llvm.Builder.Intrinsic` value is expected.
    rint,

    /// Use `.nearbyint` when a `std.zig.llvm.Builder.Intrinsic` value is expected.
    nearbyint,

    /// Use `.round` when a `std.zig.llvm.Builder.Intrinsic` value is expected.
    round,

    /// Use `.roundeven` when a `std.zig.llvm.Builder.Intrinsic` value is expected.
    roundeven,

    /// Use `.lround` when a `std.zig.llvm.Builder.Intrinsic` value is expected.
    lround,

    /// Use `.llround` when a `std.zig.llvm.Builder.Intrinsic` value is expected.
    llround,

    /// Use `.lrint` when a `std.zig.llvm.Builder.Intrinsic` value is expected.
    lrint,

    /// Use `.llrint` when a `std.zig.llvm.Builder.Intrinsic` value is expected.
    llrint,

    /// Use `.bitreverse` when a `std.zig.llvm.Builder.Intrinsic` value is expected.
    bitreverse,

    /// Use `.bswap` when a `std.zig.llvm.Builder.Intrinsic` value is expected.
    bswap,

    /// Use `.ctpop` when a `std.zig.llvm.Builder.Intrinsic` value is expected.
    ctpop,

    /// Use `.ctlz` when a `std.zig.llvm.Builder.Intrinsic` value is expected.
    ctlz,

    /// Use `.cttz` when a `std.zig.llvm.Builder.Intrinsic` value is expected.
    cttz,

    /// Use `.fshl` when a `std.zig.llvm.Builder.Intrinsic` value is expected.
    fshl,

    /// Use `.fshr` when a `std.zig.llvm.Builder.Intrinsic` value is expected.
    fshr,

    /// Use `.clmul` when a `std.zig.llvm.Builder.Intrinsic` value is expected.
    clmul,

    /// Use `.canonicalize` when a `std.zig.llvm.Builder.Intrinsic` value is expected.
    canonicalize,

    /// Use `.fmuladd` when a `std.zig.llvm.Builder.Intrinsic` value is expected.
    fmuladd,

    /// Use `.annotation` when a `std.zig.llvm.Builder.Intrinsic` value is expected.
    annotation,

    /// Use `.trap` when a `std.zig.llvm.Builder.Intrinsic` value is expected.
    trap,

    /// Use `.debugtrap` when a `std.zig.llvm.Builder.Intrinsic` value is expected.
    debugtrap,

    /// Use `.ubsantrap` when a `std.zig.llvm.Builder.Intrinsic` value is expected.
    ubsantrap,

    /// Use `.stackprotector` when a `std.zig.llvm.Builder.Intrinsic` value is expected.
    stackprotector,

    /// Use `.stackguard` when a `std.zig.llvm.Builder.Intrinsic` value is expected.
    stackguard,

    /// Use `.objectsize` when a `std.zig.llvm.Builder.Intrinsic` value is expected.
    objectsize,

    /// Use `.expect` when a `std.zig.llvm.Builder.Intrinsic` value is expected.
    expect,

    /// Use `.assume` when a `std.zig.llvm.Builder.Intrinsic` value is expected.
    assume,

    /// Use `.donothing` when a `std.zig.llvm.Builder.Intrinsic` value is expected.
    donothing,

    /// Use `.sideeffect` when a `std.zig.llvm.Builder.Intrinsic` value is expected.
    sideeffect,

    /// Use `.ptrmask` when a `std.zig.llvm.Builder.Intrinsic` value is expected.
    ptrmask,

    /// Use `.vscale` when a `std.zig.llvm.Builder.Intrinsic` value is expected.
    vscale,
  };

  /// The `std.zig.llvm.Builder.Function` struct in `std.zig.llvm.Builder`.
  pub const Function = struct {

    /// Field of `std.zig.llvm.Builder.Function` with type `Global.Index`.
    global: Global.Index,

    /// Field of `std.zig.llvm.Builder.Function` with type `CallConv`. Defaults to `CallConv.default`.
    call_conv: CallConv,

    /// Field of `std.zig.llvm.Builder.Function` with type `FunctionAttributes`. Defaults to `.none`.
    attributes: FunctionAttributes,

    /// Field of `std.zig.llvm.Builder.Function` with type `String`. Defaults to `.none`.
    section: String,

    /// Field of `std.zig.llvm.Builder.Function` with type `Alignment`. Defaults to `.default`.
    alignment: Alignment,

    /// Field of `std.zig.llvm.Builder.Function` with type `[]const Block`. Defaults to `&.{}`.
    blocks: []const Block,

    /// Field of `std.zig.llvm.Builder.Function` with type `std.MultiArrayList(Instruction)`. Defaults to `.empty`.
    instructions: std.MultiArrayList(Instruction),

    /// Field of `std.zig.llvm.Builder.Function` with type `[*]const String`. Defaults to `&[0]String{}`.
    names: [*]const String,

    /// Field of `std.zig.llvm.Builder.Function` with type `[*]const u32`. Defaults to `&[0]u32{}`.
    value_indices: [*]const u32,

    /// Field of `std.zig.llvm.Builder.Function` with type `bool`.
    strip: bool,

    /// Field of `std.zig.llvm.Builder.Function` with type `std.AutoHashMapUnmanaged(Instruction.Index, DebugLocation)`. Defaults to `.empty`.
    debug_locations: std.AutoHashMapUnmanaged(Instruction.Index, DebugLocation),

    /// Field of `std.zig.llvm.Builder.Function` with type `[]const Instruction.Index`. Defaults to `&.{}`.
    debug_values: []const Instruction.Index,

    /// Field of `std.zig.llvm.Builder.Function` with type `[]const u32`. Defaults to `&.{}`.
    extra: []const u32,

    /// The `std.zig.llvm.Builder.Function.Index` enum in `std.zig.llvm.Builder.Function`.
    pub const Index = enum {

      /// Use `.none` when a `std.zig.llvm.Builder.Function.Index` value is expected.
      none,

      /// Call `std.zig.llvm.Builder.Function.Index.ptr(self: Index, builder: *Builder)`. The result type is `*Function`.
      pub fn ptr(self: Index, builder: *Builder) *Function { unreachable; }

      /// Call `std.zig.llvm.Builder.Function.Index.ptrConst(self: Index, builder: *const Builder)`. The result type is `*const Function`.
      pub fn ptrConst(self: Index, builder: *const Builder) *const Function { unreachable; }

      /// Call `std.zig.llvm.Builder.Function.Index.name(self: Index, builder: *const Builder)`. The result type is `StrtabString`.
      pub fn name(self: Index, builder: *const Builder) StrtabString { unreachable; }

      /// Call `std.zig.llvm.Builder.Function.Index.rename(self: Index, new_name: StrtabString, builder: *Builder)`. The result type is `Allocator.Error!void`.
      pub fn rename(self: Index, new_name: StrtabString, builder: *Builder) Allocator.Error!void { unreachable; }

      /// Call `std.zig.llvm.Builder.Function.Index.typeOf(self: Index, builder: *const Builder)`. The result type is `Type`.
      pub fn typeOf(self: Index, builder: *const Builder) Type { unreachable; }

      /// Call `std.zig.llvm.Builder.Function.Index.toConst(self: Index, builder: *const Builder)`. The result type is `Constant`.
      pub fn toConst(self: Index, builder: *const Builder) Constant { unreachable; }

      /// Call `std.zig.llvm.Builder.Function.Index.toValue(self: Index, builder: *const Builder)`. The result type is `Value`.
      pub fn toValue(self: Index, builder: *const Builder) Value { unreachable; }

      /// Call `std.zig.llvm.Builder.Function.Index.setLinkage(self: Index, linkage: Linkage, builder: *Builder)`. The result type is `void`.
      pub fn setLinkage(self: Index, linkage: Linkage, builder: *Builder) void { unreachable; }

      /// Call `std.zig.llvm.Builder.Function.Index.setUnnamedAddr(self: Index, unnamed_addr: UnnamedAddr, builder: *Builder)`. The result type is `void`.
      pub fn setUnnamedAddr(self: Index, unnamed_addr: UnnamedAddr, builder: *Builder) void { unreachable; }

      /// Call `std.zig.llvm.Builder.Function.Index.setCallConv(self: Index, call_conv: CallConv, builder: *Builder)`. The result type is `void`.
      pub fn setCallConv(self: Index, call_conv: CallConv, builder: *Builder) void { unreachable; }

      /// Call `std.zig.llvm.Builder.Function.Index.setAttributes(self: Index, new_function_attributes: FunctionAttributes, builder: *Builder)`. The result type is `void`.
      pub fn setAttributes(self: Index, new_function_attributes: FunctionAttributes, builder: *Builder) void { unreachable; }

      /// Call `std.zig.llvm.Builder.Function.Index.getAttributes(self: Index, builder: *Builder)`. The result type is `FunctionAttributes`.
      pub fn getAttributes(self: Index, builder: *Builder) FunctionAttributes { unreachable; }

      /// Call `std.zig.llvm.Builder.Function.Index.setSection(self: Index, section: String, builder: *Builder)`. The result type is `void`.
      pub fn setSection(self: Index, section: String, builder: *Builder) void { unreachable; }

      /// Call `std.zig.llvm.Builder.Function.Index.setAlignment(self: Index, alignment: Alignment, builder: *Builder)`. The result type is `void`.
      pub fn setAlignment(self: Index, alignment: Alignment, builder: *Builder) void { unreachable; }

      /// Call `std.zig.llvm.Builder.Function.Index.setSubprogram(self: Index, subprogram: Metadata, builder: *Builder)`. The result type is `void`.
      pub fn setSubprogram(self: Index, subprogram: Metadata, builder: *Builder) void { unreachable; }

      /// Call `std.zig.llvm.Builder.Function.Index.getSubprogram(self: Index, builder: *const Builder)`. The result type is `Metadata.Optional`.
      pub fn getSubprogram(self: Index, builder: *const Builder) Metadata.Optional { unreachable; }
    };

    /// The `std.zig.llvm.Builder.Function.Block` struct in `std.zig.llvm.Builder.Function`.
    pub const Block = struct {

      /// Field of `std.zig.llvm.Builder.Function.Block` with type `Instruction.Index`.
      instruction: Instruction.Index,

      /// Use `std.zig.llvm.Builder.Function.Block.Index` from `std.zig.llvm.Builder.Function.Block`. Defined as `WipFunction.Block.Index`.
      pub const Index = WipFunction.Block.Index;
    };

    /// The `std.zig.llvm.Builder.Function.Instruction` struct in `std.zig.llvm.Builder.Function`.
    pub const Instruction = struct {

      /// Field of `std.zig.llvm.Builder.Function.Instruction` with type `Tag`.
      tag: Tag,

      /// Field of `std.zig.llvm.Builder.Function.Instruction` with type `u32`.
      data: u32,

      /// The `std.zig.llvm.Builder.Function.Instruction.Tag` enum in `std.zig.llvm.Builder.Function.Instruction`.
      pub const Tag = enum {

        /// Use `.add` when a `std.zig.llvm.Builder.Function.Instruction.Tag` value is expected.
        add,

        /// Use `.addrspacecast` when a `std.zig.llvm.Builder.Function.Instruction.Tag` value is expected.
        addrspacecast,

        /// Use `.alloca` when a `std.zig.llvm.Builder.Function.Instruction.Tag` value is expected.
        alloca,

        /// Use `.arg` when a `std.zig.llvm.Builder.Function.Instruction.Tag` value is expected.
        arg,

        /// Use `.ashr` when a `std.zig.llvm.Builder.Function.Instruction.Tag` value is expected.
        ashr,

        /// Use `.atomicrmw` when a `std.zig.llvm.Builder.Function.Instruction.Tag` value is expected.
        atomicrmw,

        /// Use `.bitcast` when a `std.zig.llvm.Builder.Function.Instruction.Tag` value is expected.
        bitcast,

        /// Use `.block` when a `std.zig.llvm.Builder.Function.Instruction.Tag` value is expected.
        block,

        /// Use `.br` when a `std.zig.llvm.Builder.Function.Instruction.Tag` value is expected.
        br,

        /// Use `.br_cond` when a `std.zig.llvm.Builder.Function.Instruction.Tag` value is expected.
        br_cond,

        /// Use `.call` when a `std.zig.llvm.Builder.Function.Instruction.Tag` value is expected.
        call,

        /// Use `.cmpxchg` when a `std.zig.llvm.Builder.Function.Instruction.Tag` value is expected.
        cmpxchg,

        /// Use `.extractelement` when a `std.zig.llvm.Builder.Function.Instruction.Tag` value is expected.
        extractelement,

        /// Use `.extractvalue` when a `std.zig.llvm.Builder.Function.Instruction.Tag` value is expected.
        extractvalue,

        /// Use `.fadd` when a `std.zig.llvm.Builder.Function.Instruction.Tag` value is expected.
        fadd,

        /// Use `.fdiv` when a `std.zig.llvm.Builder.Function.Instruction.Tag` value is expected.
        fdiv,

        /// Use `.fence` when a `std.zig.llvm.Builder.Function.Instruction.Tag` value is expected.
        fence,

        /// Use `.fmul` when a `std.zig.llvm.Builder.Function.Instruction.Tag` value is expected.
        fmul,

        /// Use `.fneg` when a `std.zig.llvm.Builder.Function.Instruction.Tag` value is expected.
        fneg,

        /// Use `.fpext` when a `std.zig.llvm.Builder.Function.Instruction.Tag` value is expected.
        fpext,

        /// Use `.fptosi` when a `std.zig.llvm.Builder.Function.Instruction.Tag` value is expected.
        fptosi,

        /// Use `.fptoui` when a `std.zig.llvm.Builder.Function.Instruction.Tag` value is expected.
        fptoui,

        /// Use `.fptrunc` when a `std.zig.llvm.Builder.Function.Instruction.Tag` value is expected.
        fptrunc,

        /// Use `.frem` when a `std.zig.llvm.Builder.Function.Instruction.Tag` value is expected.
        frem,

        /// Use `.fsub` when a `std.zig.llvm.Builder.Function.Instruction.Tag` value is expected.
        fsub,

        /// Use `.getelementptr` when a `std.zig.llvm.Builder.Function.Instruction.Tag` value is expected.
        getelementptr,

        /// Use `.indirectbr` when a `std.zig.llvm.Builder.Function.Instruction.Tag` value is expected.
        indirectbr,

        /// Use `.insertelement` when a `std.zig.llvm.Builder.Function.Instruction.Tag` value is expected.
        insertelement,

        /// Use `.insertvalue` when a `std.zig.llvm.Builder.Function.Instruction.Tag` value is expected.
        insertvalue,

        /// Use `.inttoptr` when a `std.zig.llvm.Builder.Function.Instruction.Tag` value is expected.
        inttoptr,

        /// Use `.load` when a `std.zig.llvm.Builder.Function.Instruction.Tag` value is expected.
        load,

        /// Use `.lshr` when a `std.zig.llvm.Builder.Function.Instruction.Tag` value is expected.
        lshr,

        /// Use `.mul` when a `std.zig.llvm.Builder.Function.Instruction.Tag` value is expected.
        mul,

        /// Use `.phi` when a `std.zig.llvm.Builder.Function.Instruction.Tag` value is expected.
        phi,

        /// Use `.ptrtoint` when a `std.zig.llvm.Builder.Function.Instruction.Tag` value is expected.
        ptrtoint,

        /// Use `.ret` when a `std.zig.llvm.Builder.Function.Instruction.Tag` value is expected.
        ret,

        /// Use `.sdiv` when a `std.zig.llvm.Builder.Function.Instruction.Tag` value is expected.
        sdiv,

        /// Use `.select` when a `std.zig.llvm.Builder.Function.Instruction.Tag` value is expected.
        select,

        /// Use `.sext` when a `std.zig.llvm.Builder.Function.Instruction.Tag` value is expected.
        sext,

        /// Use `.shl` when a `std.zig.llvm.Builder.Function.Instruction.Tag` value is expected.
        shl,

        /// Use `.shufflevector` when a `std.zig.llvm.Builder.Function.Instruction.Tag` value is expected.
        shufflevector,

        /// Use `.sitofp` when a `std.zig.llvm.Builder.Function.Instruction.Tag` value is expected.
        sitofp,

        /// Use `.srem` when a `std.zig.llvm.Builder.Function.Instruction.Tag` value is expected.
        srem,

        /// Use `.store` when a `std.zig.llvm.Builder.Function.Instruction.Tag` value is expected.
        store,

        /// Use `.sub` when a `std.zig.llvm.Builder.Function.Instruction.Tag` value is expected.
        sub,

        /// Use `.trunc` when a `std.zig.llvm.Builder.Function.Instruction.Tag` value is expected.
        trunc,

        /// Use `.udiv` when a `std.zig.llvm.Builder.Function.Instruction.Tag` value is expected.
        udiv,

        /// Use `.urem` when a `std.zig.llvm.Builder.Function.Instruction.Tag` value is expected.
        urem,

        /// Use `.uitofp` when a `std.zig.llvm.Builder.Function.Instruction.Tag` value is expected.
        uitofp,

        /// Use `.va_arg` when a `std.zig.llvm.Builder.Function.Instruction.Tag` value is expected.
        va_arg,

        /// Use `.xor` when a `std.zig.llvm.Builder.Function.Instruction.Tag` value is expected.
        xor,

        /// Use `.zext` when a `std.zig.llvm.Builder.Function.Instruction.Tag` value is expected.
        zext,

        /// Call `std.zig.llvm.Builder.Function.Instruction.Tag.toBinaryOpcode(self: Tag)`. The result type is `BinaryOpcode`.
        pub fn toBinaryOpcode(self: Tag) BinaryOpcode { unreachable; }

        /// Call `std.zig.llvm.Builder.Function.Instruction.Tag.toCmpPredicate(self: Tag)`. The result type is `CmpPredicate`.
        pub fn toCmpPredicate(self: Tag) CmpPredicate { unreachable; }
      };

      /// The `std.zig.llvm.Builder.Function.Instruction.Index` enum in `std.zig.llvm.Builder.Function.Instruction`.
      pub const Index = enum {

        /// Use `.none` when a `std.zig.llvm.Builder.Function.Instruction.Index` value is expected.
        none,

        /// Call `std.zig.llvm.Builder.Function.Instruction.Index.name(self: Instruction.Index, function: *const Function)`. The result type is `String`.
        pub fn name(self: Instruction.Index, function: *const Function) String { unreachable; }

        /// Call `std.zig.llvm.Builder.Function.Instruction.Index.valueIndex(self: Instruction.Index, function: *const Function)`. The result type is `u32`.
        pub fn valueIndex(self: Instruction.Index, function: *const Function) u32 { unreachable; }

        /// Call `std.zig.llvm.Builder.Function.Instruction.Index.toValue(self: Instruction.Index)`. The result type is `Value`.
        pub fn toValue(self: Instruction.Index) Value { unreachable; }

        /// Call `std.zig.llvm.Builder.Function.Instruction.Index.isTerminatorWip(self: Instruction.Index, wip: *const WipFunction)`. The result type is `bool`.
        pub fn isTerminatorWip(self: Instruction.Index, wip: *const WipFunction) bool { unreachable; }

        /// Call `std.zig.llvm.Builder.Function.Instruction.Index.hasResultWip(self: Instruction.Index, wip: *const WipFunction)`. The result type is `bool`.
        pub fn hasResultWip(self: Instruction.Index, wip: *const WipFunction) bool { unreachable; }

        /// Call `std.zig.llvm.Builder.Function.Instruction.Index.typeOfWip(self: Instruction.Index, wip: *const WipFunction)`. The result type is `Type`.
        pub fn typeOfWip(self: Instruction.Index, wip: *const WipFunction) Type { unreachable; }

        /// Call `std.zig.llvm.Builder.Function.Instruction.Index.typeOf(self: Instruction.Index, function_index: Function.Index, builder: *Builder)`. The result type is `Type`.
        pub fn typeOf(self: Instruction.Index, function_index: Function.Index, builder: *Builder) Type { unreachable; }

        /// Call `std.zig.llvm.Builder.Function.Instruction.Index.fmt(self: Instruction.Index, function: Function.Index, builder: *Builder, flags: FormatFlags)`. The result type is `std.fmt.Alt(FormatData, format)`.
        pub fn fmt(self: Instruction.Index, function: Function.Index, builder: *Builder, flags: FormatFlags) std.fmt.Alt(FormatData, format) { unreachable; }
      };

      /// Use `std.zig.llvm.Builder.Function.Instruction.ExtraIndex` from `std.zig.llvm.Builder.Function.Instruction`. Defined as `u32`.
      pub const ExtraIndex = u32;

      /// The `std.zig.llvm.Builder.Function.Instruction.BrCond` struct in `std.zig.llvm.Builder.Function.Instruction`.
      pub const BrCond = struct {

        /// Field of `std.zig.llvm.Builder.Function.Instruction.BrCond` with type `Value`.
        cond: Value,

        /// Field of `std.zig.llvm.Builder.Function.Instruction.BrCond` with type `Block.Index`.
        then: Block.Index,

        /// Field of `std.zig.llvm.Builder.Function.Instruction.BrCond` with type `Weights`.
        weights: Weights,

        /// The `std.zig.llvm.Builder.Function.Instruction.BrCond.Weights` enum in `std.zig.llvm.Builder.Function.Instruction.BrCond`.
        pub const Weights = enum {

          /// Use `.none` when a `std.zig.llvm.Builder.Function.Instruction.BrCond.Weights` value is expected.
          none,

          /// Use `.unpredictable` when a `std.zig.llvm.Builder.Function.Instruction.BrCond.Weights` value is expected.
          unpredictable,

          /// Call `std.zig.llvm.Builder.Function.Instruction.BrCond.Weights.fromMetadata(metadata: Metadata)`. The result type is `Weights`.
          pub fn fromMetadata(metadata: Metadata) Weights { unreachable; }

          /// Call `std.zig.llvm.Builder.Function.Instruction.BrCond.Weights.toMetadata(weights: Weights)`. The result type is `Metadata`.
          pub fn toMetadata(weights: Weights) Metadata { unreachable; }
        };
      };

      /// The `std.zig.llvm.Builder.Function.Instruction.Switch` struct in `std.zig.llvm.Builder.Function.Instruction`.
      pub const Switch = struct {

        /// Field of `std.zig.llvm.Builder.Function.Instruction.Switch` with type `Value`.
        val: Value,

        /// Field of `std.zig.llvm.Builder.Function.Instruction.Switch` with type `Block.Index`.
        default: Block.Index,

        /// Field of `std.zig.llvm.Builder.Function.Instruction.Switch` with type `u32`.
        cases_len: u32,

        /// Field of `std.zig.llvm.Builder.Function.Instruction.Switch` with type `BrCond.Weights`.
        weights: BrCond.Weights,
      };

      /// The `std.zig.llvm.Builder.Function.Instruction.IndirectBr` struct in `std.zig.llvm.Builder.Function.Instruction`.
      pub const IndirectBr = struct {

        /// Field of `std.zig.llvm.Builder.Function.Instruction.IndirectBr` with type `Value`.
        addr: Value,

        /// Field of `std.zig.llvm.Builder.Function.Instruction.IndirectBr` with type `u32`.
        targets_len: u32,
      };

      /// The `std.zig.llvm.Builder.Function.Instruction.Binary` struct in `std.zig.llvm.Builder.Function.Instruction`.
      pub const Binary = struct {

        /// Field of `std.zig.llvm.Builder.Function.Instruction.Binary` with type `Value`.
        lhs: Value,

        /// Field of `std.zig.llvm.Builder.Function.Instruction.Binary` with type `Value`.
        rhs: Value,
      };

      /// The `std.zig.llvm.Builder.Function.Instruction.ExtractElement` struct in `std.zig.llvm.Builder.Function.Instruction`.
      pub const ExtractElement = struct {

        /// Field of `std.zig.llvm.Builder.Function.Instruction.ExtractElement` with type `Value`.
        val: Value,

        /// Field of `std.zig.llvm.Builder.Function.Instruction.ExtractElement` with type `Value`.
        index: Value,
      };

      /// The `std.zig.llvm.Builder.Function.Instruction.InsertElement` struct in `std.zig.llvm.Builder.Function.Instruction`.
      pub const InsertElement = struct {

        /// Field of `std.zig.llvm.Builder.Function.Instruction.InsertElement` with type `Value`.
        val: Value,

        /// Field of `std.zig.llvm.Builder.Function.Instruction.InsertElement` with type `Value`.
        elem: Value,

        /// Field of `std.zig.llvm.Builder.Function.Instruction.InsertElement` with type `Value`.
        index: Value,
      };

      /// The `std.zig.llvm.Builder.Function.Instruction.ShuffleVector` struct in `std.zig.llvm.Builder.Function.Instruction`.
      pub const ShuffleVector = struct {

        /// Field of `std.zig.llvm.Builder.Function.Instruction.ShuffleVector` with type `Value`.
        lhs: Value,

        /// Field of `std.zig.llvm.Builder.Function.Instruction.ShuffleVector` with type `Value`.
        rhs: Value,

        /// Field of `std.zig.llvm.Builder.Function.Instruction.ShuffleVector` with type `Value`.
        mask: Value,
      };

      /// The `std.zig.llvm.Builder.Function.Instruction.ExtractValue` struct in `std.zig.llvm.Builder.Function.Instruction`.
      pub const ExtractValue = struct {

        /// Field of `std.zig.llvm.Builder.Function.Instruction.ExtractValue` with type `Value`.
        val: Value,

        /// Field of `std.zig.llvm.Builder.Function.Instruction.ExtractValue` with type `u32`.
        indices_len: u32,
      };

      /// The `std.zig.llvm.Builder.Function.Instruction.InsertValue` struct in `std.zig.llvm.Builder.Function.Instruction`.
      pub const InsertValue = struct {

        /// Field of `std.zig.llvm.Builder.Function.Instruction.InsertValue` with type `Value`.
        val: Value,

        /// Field of `std.zig.llvm.Builder.Function.Instruction.InsertValue` with type `Value`.
        elem: Value,

        /// Field of `std.zig.llvm.Builder.Function.Instruction.InsertValue` with type `u32`.
        indices_len: u32,
      };

      /// The `std.zig.llvm.Builder.Function.Instruction.Alloca` struct in `std.zig.llvm.Builder.Function.Instruction`.
      pub const Alloca = struct {

        /// Field of `std.zig.llvm.Builder.Function.Instruction.Alloca` with type `Type`.
        type: Type,

        /// Field of `std.zig.llvm.Builder.Function.Instruction.Alloca` with type `Value`.
        len: Value,

        /// Field of `std.zig.llvm.Builder.Function.Instruction.Alloca` with type `Info`.
        info: Info,

        /// Use `std.zig.llvm.Builder.Function.Instruction.Alloca.Kind` from `std.zig.llvm.Builder.Function.Instruction.Alloca`. Defined as `enum { normal, inalloca }`.
        pub const Kind = enum { normal, inalloca };

        /// The `std.zig.llvm.Builder.Function.Instruction.Alloca.Info` struct in `std.zig.llvm.Builder.Function.Instruction.Alloca`.
        pub const Info = struct {

          /// Field of `std.zig.llvm.Builder.Function.Instruction.Alloca.Info` with type `Alignment`.
          alignment: Alignment,

          /// Field of `std.zig.llvm.Builder.Function.Instruction.Alloca.Info` with type `AddrSpace`.
          addr_space: AddrSpace,

          /// Field of `std.zig.llvm.Builder.Function.Instruction.Alloca.Info` with type `u2`. Defaults to `undefined`.
          _: u2,
        };
      };

      /// The `std.zig.llvm.Builder.Function.Instruction.Load` struct in `std.zig.llvm.Builder.Function.Instruction`.
      pub const Load = struct {

        /// Field of `std.zig.llvm.Builder.Function.Instruction.Load` with type `MemoryAccessInfo`.
        info: MemoryAccessInfo,

        /// Field of `std.zig.llvm.Builder.Function.Instruction.Load` with type `Type`.
        type: Type,

        /// Field of `std.zig.llvm.Builder.Function.Instruction.Load` with type `Value`.
        ptr: Value,
      };

      /// The `std.zig.llvm.Builder.Function.Instruction.Store` struct in `std.zig.llvm.Builder.Function.Instruction`.
      pub const Store = struct {

        /// Field of `std.zig.llvm.Builder.Function.Instruction.Store` with type `MemoryAccessInfo`.
        info: MemoryAccessInfo,

        /// Field of `std.zig.llvm.Builder.Function.Instruction.Store` with type `Value`.
        val: Value,

        /// Field of `std.zig.llvm.Builder.Function.Instruction.Store` with type `Value`.
        ptr: Value,
      };

      /// The `std.zig.llvm.Builder.Function.Instruction.CmpXchg` struct in `std.zig.llvm.Builder.Function.Instruction`.
      pub const CmpXchg = struct {

        /// Field of `std.zig.llvm.Builder.Function.Instruction.CmpXchg` with type `MemoryAccessInfo`.
        info: MemoryAccessInfo,

        /// Field of `std.zig.llvm.Builder.Function.Instruction.CmpXchg` with type `Value`.
        ptr: Value,

        /// Field of `std.zig.llvm.Builder.Function.Instruction.CmpXchg` with type `Value`.
        cmp: Value,

        /// Field of `std.zig.llvm.Builder.Function.Instruction.CmpXchg` with type `Value`.
        new: Value,

        /// Use `std.zig.llvm.Builder.Function.Instruction.CmpXchg.Kind` from `std.zig.llvm.Builder.Function.Instruction.CmpXchg`. Defined as `enum { strong, weak }`.
        pub const Kind = enum { strong, weak };
      };

      /// The `std.zig.llvm.Builder.Function.Instruction.AtomicRmw` struct in `std.zig.llvm.Builder.Function.Instruction`.
      pub const AtomicRmw = struct {

        /// Field of `std.zig.llvm.Builder.Function.Instruction.AtomicRmw` with type `MemoryAccessInfo`.
        info: MemoryAccessInfo,

        /// Field of `std.zig.llvm.Builder.Function.Instruction.AtomicRmw` with type `Value`.
        ptr: Value,

        /// Field of `std.zig.llvm.Builder.Function.Instruction.AtomicRmw` with type `Value`.
        val: Value,

        /// The `std.zig.llvm.Builder.Function.Instruction.AtomicRmw.Operation` enum in `std.zig.llvm.Builder.Function.Instruction.AtomicRmw`.
        pub const Operation = enum {

          /// Use `.xchg` when a `std.zig.llvm.Builder.Function.Instruction.AtomicRmw.Operation` value is expected.
          xchg,

          /// Use `.add` when a `std.zig.llvm.Builder.Function.Instruction.AtomicRmw.Operation` value is expected.
          add,

          /// Use `.sub` when a `std.zig.llvm.Builder.Function.Instruction.AtomicRmw.Operation` value is expected.
          sub,

          /// Use `.nand` when a `std.zig.llvm.Builder.Function.Instruction.AtomicRmw.Operation` value is expected.
          nand,

          /// Use `.xor` when a `std.zig.llvm.Builder.Function.Instruction.AtomicRmw.Operation` value is expected.
          xor,

          /// Use `.max` when a `std.zig.llvm.Builder.Function.Instruction.AtomicRmw.Operation` value is expected.
          max,

          /// Use `.min` when a `std.zig.llvm.Builder.Function.Instruction.AtomicRmw.Operation` value is expected.
          min,

          /// Use `.umax` when a `std.zig.llvm.Builder.Function.Instruction.AtomicRmw.Operation` value is expected.
          umax,

          /// Use `.umin` when a `std.zig.llvm.Builder.Function.Instruction.AtomicRmw.Operation` value is expected.
          umin,

          /// Use `.fadd` when a `std.zig.llvm.Builder.Function.Instruction.AtomicRmw.Operation` value is expected.
          fadd,

          /// Use `.fsub` when a `std.zig.llvm.Builder.Function.Instruction.AtomicRmw.Operation` value is expected.
          fsub,

          /// Use `.fmax` when a `std.zig.llvm.Builder.Function.Instruction.AtomicRmw.Operation` value is expected.
          fmax,

          /// Use `.fmin` when a `std.zig.llvm.Builder.Function.Instruction.AtomicRmw.Operation` value is expected.
          fmin,

          /// Use `.none` when a `std.zig.llvm.Builder.Function.Instruction.AtomicRmw.Operation` value is expected.
          none,
        };
      };

      /// The `std.zig.llvm.Builder.Function.Instruction.GetElementPtr` struct in `std.zig.llvm.Builder.Function.Instruction`.
      pub const GetElementPtr = struct {

        /// Field of `std.zig.llvm.Builder.Function.Instruction.GetElementPtr` with type `Type`.
        type: Type,

        /// Field of `std.zig.llvm.Builder.Function.Instruction.GetElementPtr` with type `Value`.
        base: Value,

        /// Field of `std.zig.llvm.Builder.Function.Instruction.GetElementPtr` with type `u32`.
        indices_len: u32,

        /// Use `std.zig.llvm.Builder.Function.Instruction.GetElementPtr.Kind` from `std.zig.llvm.Builder.Function.Instruction.GetElementPtr`. Defined as `Constant.GetElementPtr.Kind`.
        pub const Kind = Constant.GetElementPtr.Kind;
      };

      /// The `std.zig.llvm.Builder.Function.Instruction.Cast` struct in `std.zig.llvm.Builder.Function.Instruction`.
      pub const Cast = struct {

        /// Field of `std.zig.llvm.Builder.Function.Instruction.Cast` with type `Value`.
        val: Value,

        /// Field of `std.zig.llvm.Builder.Function.Instruction.Cast` with type `Type`.
        type: Type,

        /// Use `std.zig.llvm.Builder.Function.Instruction.Cast.Signedness` from `std.zig.llvm.Builder.Function.Instruction.Cast`. Defined as `Constant.Cast.Signedness`.
        pub const Signedness = Constant.Cast.Signedness;
      };

      /// The `std.zig.llvm.Builder.Function.Instruction.Phi` struct in `std.zig.llvm.Builder.Function.Instruction`.
      pub const Phi = struct {

        /// Field of `std.zig.llvm.Builder.Function.Instruction.Phi` with type `Type`.
        type: Type,
      };

      /// The `std.zig.llvm.Builder.Function.Instruction.Select` struct in `std.zig.llvm.Builder.Function.Instruction`.
      pub const Select = struct {

        /// Field of `std.zig.llvm.Builder.Function.Instruction.Select` with type `Value`.
        cond: Value,

        /// Field of `std.zig.llvm.Builder.Function.Instruction.Select` with type `Value`.
        lhs: Value,

        /// Field of `std.zig.llvm.Builder.Function.Instruction.Select` with type `Value`.
        rhs: Value,
      };

      /// The `std.zig.llvm.Builder.Function.Instruction.Call` struct in `std.zig.llvm.Builder.Function.Instruction`.
      pub const Call = struct {

        /// Field of `std.zig.llvm.Builder.Function.Instruction.Call` with type `Info`.
        info: Info,

        /// Field of `std.zig.llvm.Builder.Function.Instruction.Call` with type `FunctionAttributes`.
        attributes: FunctionAttributes,

        /// Field of `std.zig.llvm.Builder.Function.Instruction.Call` with type `Type`.
        ty: Type,

        /// Field of `std.zig.llvm.Builder.Function.Instruction.Call` with type `Value`.
        callee: Value,

        /// Field of `std.zig.llvm.Builder.Function.Instruction.Call` with type `u32`.
        args_len: u32,

        /// The `std.zig.llvm.Builder.Function.Instruction.Call.Kind` enum in `std.zig.llvm.Builder.Function.Instruction.Call`.
        pub const Kind = enum {

          /// Use `.normal` when a `std.zig.llvm.Builder.Function.Instruction.Call.Kind` value is expected.
          normal,

          /// Use `.fast` when a `std.zig.llvm.Builder.Function.Instruction.Call.Kind` value is expected.
          fast,

          /// Use `.musttail` when a `std.zig.llvm.Builder.Function.Instruction.Call.Kind` value is expected.
          musttail,

          /// Use `.musttail_fast` when a `std.zig.llvm.Builder.Function.Instruction.Call.Kind` value is expected.
          musttail_fast,

          /// Use `.notail` when a `std.zig.llvm.Builder.Function.Instruction.Call.Kind` value is expected.
          notail,

          /// Use `.notail_fast` when a `std.zig.llvm.Builder.Function.Instruction.Call.Kind` value is expected.
          notail_fast,

          /// Use `.tail` when a `std.zig.llvm.Builder.Function.Instruction.Call.Kind` value is expected.
          tail,

          /// Use `.tail_fast` when a `std.zig.llvm.Builder.Function.Instruction.Call.Kind` value is expected.
          tail_fast,
        };

        /// The `std.zig.llvm.Builder.Function.Instruction.Call.Info` struct in `std.zig.llvm.Builder.Function.Instruction.Call`.
        pub const Info = struct {

          /// Field of `std.zig.llvm.Builder.Function.Instruction.Call.Info` with type `CallConv`.
          call_conv: CallConv,

          /// Field of `std.zig.llvm.Builder.Function.Instruction.Call.Info` with type `bool`.
          has_op_bundle_cold: bool,

          /// Field of `std.zig.llvm.Builder.Function.Instruction.Call.Info` with type `u21`. Defaults to `undefined`.
          _: u21,
        };
      };

      /// The `std.zig.llvm.Builder.Function.Instruction.VaArg` struct in `std.zig.llvm.Builder.Function.Instruction`.
      pub const VaArg = struct {

        /// Field of `std.zig.llvm.Builder.Function.Instruction.VaArg` with type `Value`.
        list: Value,

        /// Field of `std.zig.llvm.Builder.Function.Instruction.VaArg` with type `Type`.
        type: Type,
      };
    };

    /// Call `std.zig.llvm.Builder.Function.deinit(self: *Function, gpa: Allocator)`. The result type is `void`.
    pub fn deinit(self: *Function, gpa: Allocator) void { unreachable; }

    /// Call `std.zig.llvm.Builder.Function.arg(self: *const Function, index: u32)`. The result type is `Value`.
    pub fn arg(self: *const Function, index: u32) Value { unreachable; }
  };

  /// The `std.zig.llvm.Builder.DebugLocation` union in `std.zig.llvm.Builder`.
  pub const DebugLocation = union {

    /// Use `.no_location` when a `std.zig.llvm.Builder.DebugLocation` value is expected.
    no_location,

    /// Use `.location` when a `std.zig.llvm.Builder.DebugLocation` value is expected.
    location,

    /// The `std.zig.llvm.Builder.DebugLocation.Location` struct in `std.zig.llvm.Builder.DebugLocation`.
    pub const Location = struct {

      /// Field of `std.zig.llvm.Builder.DebugLocation.Location` with type `u32`.
      line: u32,

      /// Field of `std.zig.llvm.Builder.DebugLocation.Location` with type `u32`.
      column: u32,

      /// Field of `std.zig.llvm.Builder.DebugLocation.Location` with type `Builder.Metadata.Optional`.
      scope: Builder.Metadata.Optional,

      /// Field of `std.zig.llvm.Builder.DebugLocation.Location` with type `Builder.Metadata.Optional`.
      inlined_at: Builder.Metadata.Optional,
    };

    /// Call `std.zig.llvm.Builder.DebugLocation.toMetadata(self: DebugLocation, builder: *Builder)`. The result type is `Allocator.Error!Metadata.Optional`.
    pub fn toMetadata(self: DebugLocation, builder: *Builder) Allocator.Error!Metadata.Optional { unreachable; }
  };

  /// The `std.zig.llvm.Builder.WipFunction` struct in `std.zig.llvm.Builder`.
  pub const WipFunction = struct {

    /// Field of `std.zig.llvm.Builder.WipFunction` with type `*Builder`.
    builder: *Builder,

    /// Field of `std.zig.llvm.Builder.WipFunction` with type `Function.Index`.
    function: Function.Index,

    /// Field of `std.zig.llvm.Builder.WipFunction` with type `DebugLocation`.
    prev_debug_location: DebugLocation,

    /// Field of `std.zig.llvm.Builder.WipFunction` with type `DebugLocation`.
    debug_location: DebugLocation,

    /// Field of `std.zig.llvm.Builder.WipFunction` with type `Cursor`.
    cursor: Cursor,

    /// Field of `std.zig.llvm.Builder.WipFunction` with type `std.ArrayList(Block)`.
    blocks: std.ArrayList(Block),

    /// Field of `std.zig.llvm.Builder.WipFunction` with type `std.MultiArrayList(Instruction)`.
    instructions: std.MultiArrayList(Instruction),

    /// Field of `std.zig.llvm.Builder.WipFunction` with type `std.ArrayList(String)`.
    names: std.ArrayList(String),

    /// Field of `std.zig.llvm.Builder.WipFunction` with type `bool`.
    strip: bool,

    /// Field of `std.zig.llvm.Builder.WipFunction` with type `std.array_hash_map.Auto(Instruction.Index, DebugLocation)`.
    debug_locations: std.array_hash_map.Auto(Instruction.Index, DebugLocation),

    /// Field of `std.zig.llvm.Builder.WipFunction` with type `std.array_hash_map.Auto(Instruction.Index, void)`.
    debug_values: std.array_hash_map.Auto(Instruction.Index, void),

    /// Field of `std.zig.llvm.Builder.WipFunction` with type `std.ArrayList(u32)`.
    extra: std.ArrayList(u32),

    /// Use `std.zig.llvm.Builder.WipFunction.Cursor` from `std.zig.llvm.Builder.WipFunction`. Defined as `struct { block: Block.Index, instruction: u32 = 0 }`.
    pub const Cursor = struct { block: Block.Index, instruction: u32 = 0 };

    /// The `std.zig.llvm.Builder.WipFunction.Block` struct in `std.zig.llvm.Builder.WipFunction`.
    pub const Block = struct {

      /// Field of `std.zig.llvm.Builder.WipFunction.Block` with type `String`.
      name: String,

      /// Field of `std.zig.llvm.Builder.WipFunction.Block` with type `u32`.
      incoming: u32,

      /// Field of `std.zig.llvm.Builder.WipFunction.Block` with type `u32`. Defaults to `0`.
      branches: u32,

      /// Field of `std.zig.llvm.Builder.WipFunction.Block` with type `std.ArrayList(Instruction.Index)`.
      instructions: std.ArrayList(Instruction.Index),
    };

    /// Use `std.zig.llvm.Builder.WipFunction.Instruction` from `std.zig.llvm.Builder.WipFunction`. Defined as `Function.Instruction`.
    pub const Instruction = Function.Instruction;

    /// Call `std.zig.llvm.Builder.WipFunction.init(builder: *Builder, options: struct { function: Function.Index, strip: bool, })`. The result type is `Allocator.Error!WipFunction`.
    pub fn init(builder: *Builder, options: struct { function: Function.Index, strip: bool, }) Allocator.Error!WipFunction { unreachable; }

    /// Call `std.zig.llvm.Builder.WipFunction.arg(self: *const WipFunction, index: u32)`. The result type is `Value`.
    pub fn arg(self: *const WipFunction, index: u32) Value { unreachable; }

    /// Call `std.zig.llvm.Builder.WipFunction.block(self: *WipFunction, incoming: u32, name: []const u8)`. The result type is `Allocator.Error!Block.Index`.
    pub fn block(self: *WipFunction, incoming: u32, name: []const u8) Allocator.Error!Block.Index { unreachable; }

    /// Call `std.zig.llvm.Builder.WipFunction.ret(self: *WipFunction, val: Value)`. The result type is `Allocator.Error!Instruction.Index`.
    pub fn ret(self: *WipFunction, val: Value) Allocator.Error!Instruction.Index { unreachable; }

    /// Call `std.zig.llvm.Builder.WipFunction.retVoid(self: *WipFunction)`. The result type is `Allocator.Error!Instruction.Index`.
    pub fn retVoid(self: *WipFunction) Allocator.Error!Instruction.Index { unreachable; }

    /// Call `std.zig.llvm.Builder.WipFunction.br(self: *WipFunction, dest: Block.Index)`. The result type is `Allocator.Error!Instruction.Index`.
    pub fn br(self: *WipFunction, dest: Block.Index) Allocator.Error!Instruction.Index { unreachable; }

    /// Call `std.zig.llvm.Builder.WipFunction.brCond(self: *WipFunction, cond: Value, then: Block.Index, @"else": Block.Index, weights: enum { none, unpredictable, then_likely, else_likely })`. The result type is `Allocator.Error!Instruction.Index`.
    pub fn brCond(self: *WipFunction, cond: Value, then: Block.Index, @"else": Block.Index, weights: enum { none, unpredictable, then_likely, else_likely }) Allocator.Error!Instruction.Index { unreachable; }

    /// The `std.zig.llvm.Builder.WipFunction.WipSwitch` struct in `std.zig.llvm.Builder.WipFunction`.
    pub const WipSwitch = struct {

      /// Field of `std.zig.llvm.Builder.WipFunction.WipSwitch` with type `u32`.
      index: u32,

      /// Field of `std.zig.llvm.Builder.WipFunction.WipSwitch` with type `Instruction.Index`.
      instruction: Instruction.Index,

      /// Call `std.zig.llvm.Builder.WipFunction.WipSwitch.addCase(self: *WipSwitch, val: Constant, dest: Block.Index, wip: *WipFunction)`. The result type is `Allocator.Error!void`.
      pub fn addCase(self: *WipSwitch, val: Constant, dest: Block.Index, wip: *WipFunction) Allocator.Error!void { unreachable; }

      /// Call `std.zig.llvm.Builder.WipFunction.WipSwitch.finish(self: WipSwitch, wip: *WipFunction)`. The result type is `void`.
      pub fn finish(self: WipSwitch, wip: *WipFunction) void { unreachable; }
    };

    /// Call `std.zig.llvm.Builder.WipFunction.indirectbr(self: *WipFunction, addr: Value, targets: []const Block.Index)`. The result type is `Allocator.Error!Instruction.Index`.
    pub fn indirectbr(self: *WipFunction, addr: Value, targets: []const Block.Index) Allocator.Error!Instruction.Index { unreachable; }

    /// Call `std.zig.llvm.Builder.WipFunction.un(self: *WipFunction, tag: Instruction.Tag, val: Value, name: []const u8)`. The result type is `Allocator.Error!Value`.
    pub fn un(self: *WipFunction, tag: Instruction.Tag, val: Value, name: []const u8) Allocator.Error!Value { unreachable; }

    /// Call `std.zig.llvm.Builder.WipFunction.not(self: *WipFunction, val: Value, name: []const u8)`. The result type is `Allocator.Error!Value`.
    pub fn not(self: *WipFunction, val: Value, name: []const u8) Allocator.Error!Value { unreachable; }

    /// Call `std.zig.llvm.Builder.WipFunction.neg(self: *WipFunction, val: Value, name: []const u8)`. The result type is `Allocator.Error!Value`.
    pub fn neg(self: *WipFunction, val: Value, name: []const u8) Allocator.Error!Value { unreachable; }

    /// Call `std.zig.llvm.Builder.WipFunction.bin(self: *WipFunction, tag: Instruction.Tag, lhs: Value, rhs: Value, name: []const u8)`. The result type is `Allocator.Error!Value`.
    pub fn bin(self: *WipFunction, tag: Instruction.Tag, lhs: Value, rhs: Value, name: []const u8) Allocator.Error!Value { unreachable; }

    /// Call `std.zig.llvm.Builder.WipFunction.extractElement(self: *WipFunction, val: Value, index: Value, name: []const u8)`. The result type is `Allocator.Error!Value`.
    pub fn extractElement(self: *WipFunction, val: Value, index: Value, name: []const u8) Allocator.Error!Value { unreachable; }

    /// Call `std.zig.llvm.Builder.WipFunction.insertElement(self: *WipFunction, val: Value, elem: Value, index: Value, name: []const u8)`. The result type is `Allocator.Error!Value`.
    pub fn insertElement(self: *WipFunction, val: Value, elem: Value, index: Value, name: []const u8) Allocator.Error!Value { unreachable; }

    /// Call `std.zig.llvm.Builder.WipFunction.shuffleVector(self: *WipFunction, lhs: Value, rhs: Value, mask: Value, name: []const u8)`. The result type is `Allocator.Error!Value`.
    pub fn shuffleVector(self: *WipFunction, lhs: Value, rhs: Value, mask: Value, name: []const u8) Allocator.Error!Value { unreachable; }

    /// Call `std.zig.llvm.Builder.WipFunction.splatVector(self: *WipFunction, ty: Type, elem: Value, name: []const u8)`. The result type is `Allocator.Error!Value`.
    pub fn splatVector(self: *WipFunction, ty: Type, elem: Value, name: []const u8) Allocator.Error!Value { unreachable; }

    /// Call `std.zig.llvm.Builder.WipFunction.extractValue(self: *WipFunction, val: Value, indices: []const u32, name: []const u8)`. The result type is `Allocator.Error!Value`.
    pub fn extractValue(self: *WipFunction, val: Value, indices: []const u32, name: []const u8) Allocator.Error!Value { unreachable; }

    /// Call `std.zig.llvm.Builder.WipFunction.insertValue(self: *WipFunction, val: Value, elem: Value, indices: []const u32, name: []const u8)`. The result type is `Allocator.Error!Value`.
    pub fn insertValue(self: *WipFunction, val: Value, elem: Value, indices: []const u32, name: []const u8) Allocator.Error!Value { unreachable; }

    /// Call `std.zig.llvm.Builder.WipFunction.buildAggregate(self: *WipFunction, ty: Type, elems: []const Value, name: []const u8)`. The result type is `Allocator.Error!Value`.
    pub fn buildAggregate(self: *WipFunction, ty: Type, elems: []const Value, name: []const u8) Allocator.Error!Value { unreachable; }

    /// Call `std.zig.llvm.Builder.WipFunction.alloca(self: *WipFunction, kind: Instruction.Alloca.Kind, ty: Type, len: Value, alignment: Alignment, addr_space: AddrSpace, name: []const u8)`. The result type is `Allocator.Error!Value`.
    pub fn alloca(self: *WipFunction, kind: Instruction.Alloca.Kind, ty: Type, len: Value, alignment: Alignment, addr_space: AddrSpace, name: []const u8) Allocator.Error!Value { unreachable; }

    /// Call `std.zig.llvm.Builder.WipFunction.load(self: *WipFunction, access_kind: MemoryAccessKind, ty: Type, ptr: Value, alignment: Alignment, name: []const u8)`. The result type is `Allocator.Error!Value`.
    pub fn load(self: *WipFunction, access_kind: MemoryAccessKind, ty: Type, ptr: Value, alignment: Alignment, name: []const u8) Allocator.Error!Value { unreachable; }

    /// Call `std.zig.llvm.Builder.WipFunction.loadAtomic(self: *WipFunction, access_kind: MemoryAccessKind, ty: Type, ptr: Value, sync_scope: SyncScope, ordering: AtomicOrdering, alignment: Alignment, name: []const u8)`. The result type is `Allocator.Error!Value`.
    pub fn loadAtomic(self: *WipFunction, access_kind: MemoryAccessKind, ty: Type, ptr: Value, sync_scope: SyncScope, ordering: AtomicOrdering, alignment: Alignment, name: []const u8) Allocator.Error!Value { unreachable; }

    /// Call `std.zig.llvm.Builder.WipFunction.store(self: *WipFunction, kind: MemoryAccessKind, val: Value, ptr: Value, alignment: Alignment)`. The result type is `Allocator.Error!Instruction.Index`.
    pub fn store(self: *WipFunction, kind: MemoryAccessKind, val: Value, ptr: Value, alignment: Alignment) Allocator.Error!Instruction.Index { unreachable; }

    /// Call `std.zig.llvm.Builder.WipFunction.storeAtomic(self: *WipFunction, access_kind: MemoryAccessKind, val: Value, ptr: Value, sync_scope: SyncScope, ordering: AtomicOrdering, alignment: Alignment)`. The result type is `Allocator.Error!Instruction.Index`.
    pub fn storeAtomic(self: *WipFunction, access_kind: MemoryAccessKind, val: Value, ptr: Value, sync_scope: SyncScope, ordering: AtomicOrdering, alignment: Alignment) Allocator.Error!Instruction.Index { unreachable; }

    /// Call `std.zig.llvm.Builder.WipFunction.fence(self: *WipFunction, sync_scope: SyncScope, ordering: AtomicOrdering)`. The result type is `Allocator.Error!Instruction.Index`.
    pub fn fence(self: *WipFunction, sync_scope: SyncScope, ordering: AtomicOrdering) Allocator.Error!Instruction.Index { unreachable; }

    /// Call `std.zig.llvm.Builder.WipFunction.cmpxchg(self: *WipFunction, kind: Instruction.CmpXchg.Kind, access_kind: MemoryAccessKind, ptr: Value, cmp: Value, new: Value, sync_scope: SyncScope, success_ordering: AtomicOrdering, failure_ordering: AtomicOrdering, alignment: Alignment, name: []const u8)`. The result type is `Allocator.Error!Value`.
    pub fn cmpxchg(self: *WipFunction, kind: Instruction.CmpXchg.Kind, access_kind: MemoryAccessKind, ptr: Value, cmp: Value, new: Value, sync_scope: SyncScope, success_ordering: AtomicOrdering, failure_ordering: AtomicOrdering, alignment: Alignment, name: []const u8) Allocator.Error!Value { unreachable; }

    /// Call `std.zig.llvm.Builder.WipFunction.atomicrmw(self: *WipFunction, access_kind: MemoryAccessKind, operation: Instruction.AtomicRmw.Operation, ptr: Value, val: Value, sync_scope: SyncScope, ordering: AtomicOrdering, alignment: Alignment, name: []const u8)`. The result type is `Allocator.Error!Value`.
    pub fn atomicrmw(self: *WipFunction, access_kind: MemoryAccessKind, operation: Instruction.AtomicRmw.Operation, ptr: Value, val: Value, sync_scope: SyncScope, ordering: AtomicOrdering, alignment: Alignment, name: []const u8) Allocator.Error!Value { unreachable; }

    /// Call `std.zig.llvm.Builder.WipFunction.gep(self: *WipFunction, kind: Instruction.GetElementPtr.Kind, ty: Type, base: Value, indices: []const Value, name: []const u8)`. The result type is `Allocator.Error!Value`.
    pub fn gep(self: *WipFunction, kind: Instruction.GetElementPtr.Kind, ty: Type, base: Value, indices: []const Value, name: []const u8) Allocator.Error!Value { unreachable; }

    /// Call `std.zig.llvm.Builder.WipFunction.gepStruct(self: *WipFunction, ty: Type, base: Value, index: usize, name: []const u8)`. The result type is `Allocator.Error!Value`.
    pub fn gepStruct(self: *WipFunction, ty: Type, base: Value, index: usize, name: []const u8) Allocator.Error!Value { unreachable; }

    /// Call `std.zig.llvm.Builder.WipFunction.conv(self: *WipFunction, val_signedness: Instruction.Cast.Signedness, val: Value, ty_signedness: Instruction.Cast.Signedness, ty: Type, name: []const u8)`. The result type is `Allocator.Error!Value`.
    pub fn conv(self: *WipFunction, val_signedness: Instruction.Cast.Signedness, val: Value, ty_signedness: Instruction.Cast.Signedness, ty: Type, name: []const u8) Allocator.Error!Value { unreachable; }

    /// Call `std.zig.llvm.Builder.WipFunction.cast(self: *WipFunction, tag: Instruction.Tag, val: Value, ty: Type, name: []const u8)`. The result type is `Allocator.Error!Value`.
    pub fn cast(self: *WipFunction, tag: Instruction.Tag, val: Value, ty: Type, name: []const u8) Allocator.Error!Value { unreachable; }

    /// Call `std.zig.llvm.Builder.WipFunction.icmp(self: *WipFunction, cond: IntegerCondition, lhs: Value, rhs: Value, name: []const u8)`. The result type is `Allocator.Error!Value`.
    pub fn icmp(self: *WipFunction, cond: IntegerCondition, lhs: Value, rhs: Value, name: []const u8) Allocator.Error!Value { unreachable; }

    /// Call `std.zig.llvm.Builder.WipFunction.fcmp(self: *WipFunction, fast: FastMathKind, cond: FloatCondition, lhs: Value, rhs: Value, name: []const u8)`. The result type is `Allocator.Error!Value`.
    pub fn fcmp(self: *WipFunction, fast: FastMathKind, cond: FloatCondition, lhs: Value, rhs: Value, name: []const u8) Allocator.Error!Value { unreachable; }

    /// The `std.zig.llvm.Builder.WipFunction.WipPhi` struct in `std.zig.llvm.Builder.WipFunction`.
    pub const WipPhi = struct {

      /// Field of `std.zig.llvm.Builder.WipFunction.WipPhi` with type `Block.Index`.
      block: Block.Index,

      /// Field of `std.zig.llvm.Builder.WipFunction.WipPhi` with type `Instruction.Index`.
      instruction: Instruction.Index,

      /// Call `std.zig.llvm.Builder.WipFunction.WipPhi.toValue(self: WipPhi)`. The result type is `Value`.
      pub fn toValue(self: WipPhi) Value { unreachable; }

      /// Call `std.zig.llvm.Builder.WipFunction.WipPhi.finish(self: WipPhi, vals: []const Value, blocks: []const Block.Index, wip: *WipFunction)`. The result type is `void`.
      pub fn finish(self: WipPhi, vals: []const Value, blocks: []const Block.Index, wip: *WipFunction) void { unreachable; }
    };

    /// Call `std.zig.llvm.Builder.WipFunction.phi(self: *WipFunction, ty: Type, name: []const u8)`. The result type is `Allocator.Error!WipPhi`.
    pub fn phi(self: *WipFunction, ty: Type, name: []const u8) Allocator.Error!WipPhi { unreachable; }

    /// Call `std.zig.llvm.Builder.WipFunction.phiFast(self: *WipFunction, ty: Type, name: []const u8)`. The result type is `Allocator.Error!WipPhi`.
    pub fn phiFast(self: *WipFunction, ty: Type, name: []const u8) Allocator.Error!WipPhi { unreachable; }

    /// Call `std.zig.llvm.Builder.WipFunction.select(self: *WipFunction, fast: FastMathKind, cond: Value, lhs: Value, rhs: Value, name: []const u8)`. The result type is `Allocator.Error!Value`.
    pub fn select(self: *WipFunction, fast: FastMathKind, cond: Value, lhs: Value, rhs: Value, name: []const u8) Allocator.Error!Value { unreachable; }

    /// Call `std.zig.llvm.Builder.WipFunction.call(self: *WipFunction, kind: Instruction.Call.Kind, call_conv: CallConv, function_attributes: FunctionAttributes, ty: Type, callee: Value, args: []const Value, name: []const u8)`. The result type is `Allocator.Error!Value`.
    pub fn call(self: *WipFunction, kind: Instruction.Call.Kind, call_conv: CallConv, function_attributes: FunctionAttributes, ty: Type, callee: Value, args: []const Value, name: []const u8) Allocator.Error!Value { unreachable; }

    /// Call `std.zig.llvm.Builder.WipFunction.callAsm(self: *WipFunction, function_attributes: FunctionAttributes, ty: Type, kind: Constant.Assembly.Info, assembly: String, constraints: String, args: []const Value, name: []const u8)`. The result type is `Allocator.Error!Value`.
    pub fn callAsm(self: *WipFunction, function_attributes: FunctionAttributes, ty: Type, kind: Constant.Assembly.Info, assembly: String, constraints: String, args: []const Value, name: []const u8) Allocator.Error!Value { unreachable; }

    /// Call `std.zig.llvm.Builder.WipFunction.callIntrinsic(self: *WipFunction, fast: FastMathKind, function_attributes: FunctionAttributes, id: Intrinsic, overload: []const Type, args: []const Value, name: []const u8)`. The result type is `Allocator.Error!Value`.
    pub fn callIntrinsic(self: *WipFunction, fast: FastMathKind, function_attributes: FunctionAttributes, id: Intrinsic, overload: []const Type, args: []const Value, name: []const u8) Allocator.Error!Value { unreachable; }

    /// Call `std.zig.llvm.Builder.WipFunction.callIntrinsicAssumeCold(self: *WipFunction)`. The result type is `Allocator.Error!Value`.
    pub fn callIntrinsicAssumeCold(self: *WipFunction) Allocator.Error!Value { unreachable; }

    /// Call `std.zig.llvm.Builder.WipFunction.callMemCpy(self: *WipFunction, dst: Value, dst_align: Alignment, src: Value, src_align: Alignment, len: Value, kind: MemoryAccessKind, @"inline": bool)`. The result type is `Allocator.Error!Instruction.Index`.
    pub fn callMemCpy(self: *WipFunction, dst: Value, dst_align: Alignment, src: Value, src_align: Alignment, len: Value, kind: MemoryAccessKind, @"inline": bool) Allocator.Error!Instruction.Index { unreachable; }

    /// Call `std.zig.llvm.Builder.WipFunction.callMemMove(self: *WipFunction, dst: Value, dst_align: Alignment, src: Value, src_align: Alignment, len: Value, kind: MemoryAccessKind)`. The result type is `Allocator.Error!Instruction.Index`.
    pub fn callMemMove(self: *WipFunction, dst: Value, dst_align: Alignment, src: Value, src_align: Alignment, len: Value, kind: MemoryAccessKind) Allocator.Error!Instruction.Index { unreachable; }

    /// Call `std.zig.llvm.Builder.WipFunction.callMemSet(self: *WipFunction, dst: Value, dst_align: Alignment, val: Value, len: Value, kind: MemoryAccessKind, @"inline": bool)`. The result type is `Allocator.Error!Instruction.Index`.
    pub fn callMemSet(self: *WipFunction, dst: Value, dst_align: Alignment, val: Value, len: Value, kind: MemoryAccessKind, @"inline": bool) Allocator.Error!Instruction.Index { unreachable; }

    /// Call `std.zig.llvm.Builder.WipFunction.vaArg(self: *WipFunction, list: Value, ty: Type, name: []const u8)`. The result type is `Allocator.Error!Value`.
    pub fn vaArg(self: *WipFunction, list: Value, ty: Type, name: []const u8) Allocator.Error!Value { unreachable; }

    /// Call `std.zig.llvm.Builder.WipFunction.debugValue(self: *WipFunction, value: Value)`. The result type is `Allocator.Error!Metadata.Optional`.
    pub fn debugValue(self: *WipFunction, value: Value) Allocator.Error!Metadata.Optional { unreachable; }

    /// Call `std.zig.llvm.Builder.WipFunction.finish(self: *WipFunction)`. The result type is `Allocator.Error!void`.
    pub fn finish(self: *WipFunction) Allocator.Error!void { unreachable; }

    /// Call `std.zig.llvm.Builder.WipFunction.deinit(self: *WipFunction)`. The result type is `void`.
    pub fn deinit(self: *WipFunction) void { unreachable; }
  };

  /// The `std.zig.llvm.Builder.FloatCondition` enum in `std.zig.llvm.Builder`.
  pub const FloatCondition = enum {

    /// Use `.oeq` when a `std.zig.llvm.Builder.FloatCondition` value is expected.
    oeq,

    /// Use `.ogt` when a `std.zig.llvm.Builder.FloatCondition` value is expected.
    ogt,

    /// Use `.oge` when a `std.zig.llvm.Builder.FloatCondition` value is expected.
    oge,

    /// Use `.olt` when a `std.zig.llvm.Builder.FloatCondition` value is expected.
    olt,

    /// Use `.ole` when a `std.zig.llvm.Builder.FloatCondition` value is expected.
    ole,

    /// Use `.one` when a `std.zig.llvm.Builder.FloatCondition` value is expected.
    one,

    /// Use `.ord` when a `std.zig.llvm.Builder.FloatCondition` value is expected.
    ord,

    /// Use `.uno` when a `std.zig.llvm.Builder.FloatCondition` value is expected.
    uno,

    /// Use `.ueq` when a `std.zig.llvm.Builder.FloatCondition` value is expected.
    ueq,

    /// Use `.ugt` when a `std.zig.llvm.Builder.FloatCondition` value is expected.
    ugt,

    /// Use `.uge` when a `std.zig.llvm.Builder.FloatCondition` value is expected.
    uge,

    /// Use `.ult` when a `std.zig.llvm.Builder.FloatCondition` value is expected.
    ult,

    /// Use `.ule` when a `std.zig.llvm.Builder.FloatCondition` value is expected.
    ule,

    /// Use `.une` when a `std.zig.llvm.Builder.FloatCondition` value is expected.
    une,
  };

  /// The `std.zig.llvm.Builder.IntegerCondition` enum in `std.zig.llvm.Builder`.
  pub const IntegerCondition = enum {

    /// Use `.eq` when a `std.zig.llvm.Builder.IntegerCondition` value is expected.
    eq,

    /// Use `.ne` when a `std.zig.llvm.Builder.IntegerCondition` value is expected.
    ne,

    /// Use `.ugt` when a `std.zig.llvm.Builder.IntegerCondition` value is expected.
    ugt,

    /// Use `.uge` when a `std.zig.llvm.Builder.IntegerCondition` value is expected.
    uge,

    /// Use `.ult` when a `std.zig.llvm.Builder.IntegerCondition` value is expected.
    ult,

    /// Use `.ule` when a `std.zig.llvm.Builder.IntegerCondition` value is expected.
    ule,

    /// Use `.sgt` when a `std.zig.llvm.Builder.IntegerCondition` value is expected.
    sgt,

    /// Use `.sge` when a `std.zig.llvm.Builder.IntegerCondition` value is expected.
    sge,

    /// Use `.slt` when a `std.zig.llvm.Builder.IntegerCondition` value is expected.
    slt,

    /// Use `.sle` when a `std.zig.llvm.Builder.IntegerCondition` value is expected.
    sle,
  };

  /// The `std.zig.llvm.Builder.MemoryAccessKind` enum in `std.zig.llvm.Builder`.
  pub const MemoryAccessKind = enum {

    /// Use `.normal` when a `std.zig.llvm.Builder.MemoryAccessKind` value is expected.
    normal,

    /// Call `std.zig.llvm.Builder.MemoryAccessKind.format(memory_access_kind: MemoryAccessKind, w: *Writer)`. The result type is `Writer.Error!void`.
    pub fn format(memory_access_kind: MemoryAccessKind, w: *Writer) Writer.Error!void { unreachable; }

    /// The `std.zig.llvm.Builder.MemoryAccessKind.Prefixed` struct in `std.zig.llvm.Builder.MemoryAccessKind`.
    pub const Prefixed = struct {

      /// Field of `std.zig.llvm.Builder.MemoryAccessKind.Prefixed` with type `MemoryAccessKind`.
      memory_access_kind: MemoryAccessKind,

      /// Field of `std.zig.llvm.Builder.MemoryAccessKind.Prefixed` with type `[]const u8`.
      prefix: []const u8,

      /// Call `std.zig.llvm.Builder.MemoryAccessKind.Prefixed.format(p: Prefixed, w: *Writer)`. The result type is `Writer.Error!void`.
      pub fn format(p: Prefixed, w: *Writer) Writer.Error!void { unreachable; }
    };

    /// Call `std.zig.llvm.Builder.MemoryAccessKind.fmt(memory_access_kind: MemoryAccessKind, prefix: []const u8)`. The result type is `Prefixed`.
    pub fn fmt(memory_access_kind: MemoryAccessKind, prefix: []const u8) Prefixed { unreachable; }
  };

  /// The `std.zig.llvm.Builder.SyncScope` enum in `std.zig.llvm.Builder`.
  pub const SyncScope = enum {

    /// Use `.singlethread` when a `std.zig.llvm.Builder.SyncScope` value is expected.
    singlethread,

    /// Use `.system` when a `std.zig.llvm.Builder.SyncScope` value is expected.
    system,

    /// Call `std.zig.llvm.Builder.SyncScope.format(sync_scope: SyncScope, w: *Writer)`. The result type is `Writer.Error!void`.
    pub fn format(sync_scope: SyncScope, w: *Writer) Writer.Error!void { unreachable; }

    /// The `std.zig.llvm.Builder.SyncScope.Prefixed` struct in `std.zig.llvm.Builder.SyncScope`.
    pub const Prefixed = struct {

      /// Field of `std.zig.llvm.Builder.SyncScope.Prefixed` with type `SyncScope`.
      sync_scope: SyncScope,

      /// Field of `std.zig.llvm.Builder.SyncScope.Prefixed` with type `[]const u8`.
      prefix: []const u8,

      /// Call `std.zig.llvm.Builder.SyncScope.Prefixed.format(p: Prefixed, w: *Writer)`. The result type is `Writer.Error!void`.
      pub fn format(p: Prefixed, w: *Writer) Writer.Error!void { unreachable; }
    };

    /// Call `std.zig.llvm.Builder.SyncScope.fmt(sync_scope: SyncScope, prefix: []const u8)`. The result type is `Prefixed`.
    pub fn fmt(sync_scope: SyncScope, prefix: []const u8) Prefixed { unreachable; }
  };

  /// The `std.zig.llvm.Builder.AtomicOrdering` enum in `std.zig.llvm.Builder`.
  pub const AtomicOrdering = enum {

    /// Use `.none` when a `std.zig.llvm.Builder.AtomicOrdering` value is expected.
    none,

    /// Use `.unordered` when a `std.zig.llvm.Builder.AtomicOrdering` value is expected.
    unordered,

    /// Use `.monotonic` when a `std.zig.llvm.Builder.AtomicOrdering` value is expected.
    monotonic,

    /// Use `.acquire` when a `std.zig.llvm.Builder.AtomicOrdering` value is expected.
    acquire,

    /// Use `.release` when a `std.zig.llvm.Builder.AtomicOrdering` value is expected.
    release,

    /// Use `.acq_rel` when a `std.zig.llvm.Builder.AtomicOrdering` value is expected.
    acq_rel,

    /// Use `.seq_cst` when a `std.zig.llvm.Builder.AtomicOrdering` value is expected.
    seq_cst,

    /// Call `std.zig.llvm.Builder.AtomicOrdering.format(atomic_ordering: AtomicOrdering, w: *Writer)`. The result type is `Writer.Error!void`.
    pub fn format(atomic_ordering: AtomicOrdering, w: *Writer) Writer.Error!void { unreachable; }

    /// The `std.zig.llvm.Builder.AtomicOrdering.Prefixed` struct in `std.zig.llvm.Builder.AtomicOrdering`.
    pub const Prefixed = struct {

      /// Field of `std.zig.llvm.Builder.AtomicOrdering.Prefixed` with type `AtomicOrdering`.
      atomic_ordering: AtomicOrdering,

      /// Field of `std.zig.llvm.Builder.AtomicOrdering.Prefixed` with type `[]const u8`.
      prefix: []const u8,

      /// Call `std.zig.llvm.Builder.AtomicOrdering.Prefixed.format(p: Prefixed, w: *Writer)`. The result type is `Writer.Error!void`.
      pub fn format(p: Prefixed, w: *Writer) Writer.Error!void { unreachable; }
    };

    /// Call `std.zig.llvm.Builder.AtomicOrdering.fmt(atomic_ordering: AtomicOrdering, prefix: []const u8)`. The result type is `Prefixed`.
    pub fn fmt(atomic_ordering: AtomicOrdering, prefix: []const u8) Prefixed { unreachable; }
  };

  /// The `std.zig.llvm.Builder.FastMath` struct in `std.zig.llvm.Builder`.
  pub const FastMath = struct {

    /// Field of `std.zig.llvm.Builder.FastMath` with type `bool`. Defaults to `false`.
    nnan: bool,

    /// Field of `std.zig.llvm.Builder.FastMath` with type `bool`. Defaults to `false`.
    ninf: bool,

    /// Field of `std.zig.llvm.Builder.FastMath` with type `bool`. Defaults to `false`.
    nsz: bool,

    /// Field of `std.zig.llvm.Builder.FastMath` with type `bool`. Defaults to `false`.
    arcp: bool,

    /// Field of `std.zig.llvm.Builder.FastMath` with type `bool`. Defaults to `false`.
    contract: bool,

    /// Field of `std.zig.llvm.Builder.FastMath` with type `bool`. Defaults to `false`.
    afn: bool,

    /// Field of `std.zig.llvm.Builder.FastMath` with type `bool`. Defaults to `false`.
    reassoc: bool,

    /// Use `std.zig.llvm.Builder.FastMath.fast` from `std.zig.llvm.Builder.FastMath`. See `Builder.zig` for the target-specific definition.
    pub const fast = undefined;
  };

  /// The `std.zig.llvm.Builder.FastMathKind` enum in `std.zig.llvm.Builder`.
  pub const FastMathKind = enum {

    /// Use `.normal` when a `std.zig.llvm.Builder.FastMathKind` value is expected.
    normal,

    /// Use `.fast` when a `std.zig.llvm.Builder.FastMathKind` value is expected.
    fast,

    /// Call `std.zig.llvm.Builder.FastMathKind.toCallKind(self: FastMathKind)`. The result type is `Function.Instruction.Call.Kind`.
    pub fn toCallKind(self: FastMathKind) Function.Instruction.Call.Kind { unreachable; }
  };

  /// The `std.zig.llvm.Builder.Constant` enum in `std.zig.llvm.Builder`.
  pub const Constant = enum {

    /// Use `.false` when a `std.zig.llvm.Builder.Constant` value is expected.
    false,

    /// Use `.true` when a `std.zig.llvm.Builder.Constant` value is expected.
    true,

    /// Use `.none` when a `std.zig.llvm.Builder.Constant` value is expected.
    none,

    /// Use `.no_init` when a `std.zig.llvm.Builder.Constant` value is expected.
    no_init,

    /// The `std.zig.llvm.Builder.Constant.Tag` enum in `std.zig.llvm.Builder.Constant`.
    pub const Tag = enum {

      /// Use `.positive_integer` when a `std.zig.llvm.Builder.Constant.Tag` value is expected.
      positive_integer,

      /// Use `.negative_integer` when a `std.zig.llvm.Builder.Constant.Tag` value is expected.
      negative_integer,

      /// Use `.half` when a `std.zig.llvm.Builder.Constant.Tag` value is expected.
      half,

      /// Use `.bfloat` when a `std.zig.llvm.Builder.Constant.Tag` value is expected.
      bfloat,

      /// Use `.float` when a `std.zig.llvm.Builder.Constant.Tag` value is expected.
      float,

      /// Use `.double` when a `std.zig.llvm.Builder.Constant.Tag` value is expected.
      double,

      /// Use `.fp128` when a `std.zig.llvm.Builder.Constant.Tag` value is expected.
      fp128,

      /// Use `.x86_fp80` when a `std.zig.llvm.Builder.Constant.Tag` value is expected.
      x86_fp80,

      /// Use `.ppc_fp128` when a `std.zig.llvm.Builder.Constant.Tag` value is expected.
      ppc_fp128,

      /// Use `.null` when a `std.zig.llvm.Builder.Constant.Tag` value is expected.
      null,

      /// Use `.none` when a `std.zig.llvm.Builder.Constant.Tag` value is expected.
      none,

      /// Use `.structure` when a `std.zig.llvm.Builder.Constant.Tag` value is expected.
      structure,

      /// Use `.packed_structure` when a `std.zig.llvm.Builder.Constant.Tag` value is expected.
      packed_structure,

      /// Use `.array` when a `std.zig.llvm.Builder.Constant.Tag` value is expected.
      array,

      /// Use `.string` when a `std.zig.llvm.Builder.Constant.Tag` value is expected.
      string,

      /// Use `.vector` when a `std.zig.llvm.Builder.Constant.Tag` value is expected.
      vector,

      /// Use `.splat` when a `std.zig.llvm.Builder.Constant.Tag` value is expected.
      splat,

      /// Use `.zeroinitializer` when a `std.zig.llvm.Builder.Constant.Tag` value is expected.
      zeroinitializer,

      /// Use `.undef` when a `std.zig.llvm.Builder.Constant.Tag` value is expected.
      undef,

      /// Use `.poison` when a `std.zig.llvm.Builder.Constant.Tag` value is expected.
      poison,

      /// Use `.blockaddress` when a `std.zig.llvm.Builder.Constant.Tag` value is expected.
      blockaddress,

      /// Use `.dso_local_equivalent` when a `std.zig.llvm.Builder.Constant.Tag` value is expected.
      dso_local_equivalent,

      /// Use `.no_cfi` when a `std.zig.llvm.Builder.Constant.Tag` value is expected.
      no_cfi,

      /// Use `.trunc` when a `std.zig.llvm.Builder.Constant.Tag` value is expected.
      trunc,

      /// Use `.ptrtoint` when a `std.zig.llvm.Builder.Constant.Tag` value is expected.
      ptrtoint,

      /// Use `.inttoptr` when a `std.zig.llvm.Builder.Constant.Tag` value is expected.
      inttoptr,

      /// Use `.bitcast` when a `std.zig.llvm.Builder.Constant.Tag` value is expected.
      bitcast,

      /// Use `.addrspacecast` when a `std.zig.llvm.Builder.Constant.Tag` value is expected.
      addrspacecast,

      /// Use `.getelementptr` when a `std.zig.llvm.Builder.Constant.Tag` value is expected.
      getelementptr,

      /// Use `.add` when a `std.zig.llvm.Builder.Constant.Tag` value is expected.
      add,

      /// Use `.sub` when a `std.zig.llvm.Builder.Constant.Tag` value is expected.
      sub,

      /// Use `.shl` when a `std.zig.llvm.Builder.Constant.Tag` value is expected.
      shl,

      /// Use `.xor` when a `std.zig.llvm.Builder.Constant.Tag` value is expected.
      xor,

      /// Call `std.zig.llvm.Builder.Constant.Tag.toBinaryOpcode(self: Tag)`. The result type is `BinaryOpcode`.
      pub fn toBinaryOpcode(self: Tag) BinaryOpcode { unreachable; }

      /// Call `std.zig.llvm.Builder.Constant.Tag.toCastOpcode(self: Tag)`. The result type is `CastOpcode`.
      pub fn toCastOpcode(self: Tag) CastOpcode { unreachable; }
    };

    /// The `std.zig.llvm.Builder.Constant.Item` struct in `std.zig.llvm.Builder.Constant`.
    pub const Item = struct {

      /// Field of `std.zig.llvm.Builder.Constant.Item` with type `Tag`.
      tag: Tag,

      /// Field of `std.zig.llvm.Builder.Constant.Item` with type `ExtraIndex`.
      data: ExtraIndex,
    };

    /// The `std.zig.llvm.Builder.Constant.Integer` struct in `std.zig.llvm.Builder.Constant`.
    pub const Integer = struct {

      /// Field of `std.zig.llvm.Builder.Constant.Integer` with type `Type`.
      type: Type,

      /// Field of `std.zig.llvm.Builder.Constant.Integer` with type `u32`.
      limbs_len: u32,

      /// Use `std.zig.llvm.Builder.Constant.Integer.limbs` from `std.zig.llvm.Builder.Constant.Integer`. Defined as `@divExact(@bitSizeOf(Integer), @bitSizeOf(std.math.big.Limb))`.
      pub const limbs = @divExact(@bitSizeOf(Integer), @bitSizeOf(std.math.big.Limb));
    };

    /// The `std.zig.llvm.Builder.Constant.Double` struct in `std.zig.llvm.Builder.Constant`.
    pub const Double = struct {

      /// Field of `std.zig.llvm.Builder.Constant.Double` with type `u32`.
      lo: u32,

      /// Field of `std.zig.llvm.Builder.Constant.Double` with type `u32`.
      hi: u32,
    };

    /// The `std.zig.llvm.Builder.Constant.Fp80` struct in `std.zig.llvm.Builder.Constant`.
    pub const Fp80 = struct {

      /// Field of `std.zig.llvm.Builder.Constant.Fp80` with type `u32`.
      lo_lo: u32,

      /// Field of `std.zig.llvm.Builder.Constant.Fp80` with type `u32`.
      lo_hi: u32,

      /// Field of `std.zig.llvm.Builder.Constant.Fp80` with type `u32`.
      hi: u32,
    };

    /// The `std.zig.llvm.Builder.Constant.Fp128` struct in `std.zig.llvm.Builder.Constant`.
    pub const Fp128 = struct {

      /// Field of `std.zig.llvm.Builder.Constant.Fp128` with type `u32`.
      lo_lo: u32,

      /// Field of `std.zig.llvm.Builder.Constant.Fp128` with type `u32`.
      lo_hi: u32,

      /// Field of `std.zig.llvm.Builder.Constant.Fp128` with type `u32`.
      hi_lo: u32,

      /// Field of `std.zig.llvm.Builder.Constant.Fp128` with type `u32`.
      hi_hi: u32,
    };

    /// The `std.zig.llvm.Builder.Constant.Aggregate` struct in `std.zig.llvm.Builder.Constant`.
    pub const Aggregate = struct {

      /// Field of `std.zig.llvm.Builder.Constant.Aggregate` with type `Type`.
      type: Type,
    };

    /// The `std.zig.llvm.Builder.Constant.Splat` struct in `std.zig.llvm.Builder.Constant`.
    pub const Splat = struct {

      /// Field of `std.zig.llvm.Builder.Constant.Splat` with type `Type`.
      type: Type,

      /// Field of `std.zig.llvm.Builder.Constant.Splat` with type `Constant`.
      value: Constant,
    };

    /// The `std.zig.llvm.Builder.Constant.BlockAddress` struct in `std.zig.llvm.Builder.Constant`.
    pub const BlockAddress = struct {

      /// Field of `std.zig.llvm.Builder.Constant.BlockAddress` with type `Function.Index`.
      function: Function.Index,

      /// Field of `std.zig.llvm.Builder.Constant.BlockAddress` with type `Function.Block.Index`.
      block: Function.Block.Index,
    };

    /// The `std.zig.llvm.Builder.Constant.Cast` struct in `std.zig.llvm.Builder.Constant`.
    pub const Cast = struct {

      /// Field of `std.zig.llvm.Builder.Constant.Cast` with type `Constant`.
      val: Constant,

      /// Field of `std.zig.llvm.Builder.Constant.Cast` with type `Type`.
      type: Type,

      /// The `std.zig.llvm.Builder.Constant.Cast.Signedness` enum in `std.zig.llvm.Builder.Constant.Cast`.
      pub const Signedness = enum {

        /// Use `.unsigned` when a `std.zig.llvm.Builder.Constant.Cast.Signedness` value is expected.
        unsigned,

        /// Use `.signed` when a `std.zig.llvm.Builder.Constant.Cast.Signedness` value is expected.
        signed,

        /// Use `.unneeded` when a `std.zig.llvm.Builder.Constant.Cast.Signedness` value is expected.
        unneeded,

        /// Call `std.zig.llvm.Builder.Constant.Cast.Signedness.fromStdLang(signedness: std.lang.Signedness)`. The result type is `Signedness`.
        pub fn fromStdLang(signedness: std.lang.Signedness) Signedness { unreachable; }
      };
    };

    /// The `std.zig.llvm.Builder.Constant.GetElementPtr` struct in `std.zig.llvm.Builder.Constant`.
    pub const GetElementPtr = struct {

      /// Field of `std.zig.llvm.Builder.Constant.GetElementPtr` with type `Type`.
      type: Type,

      /// Field of `std.zig.llvm.Builder.Constant.GetElementPtr` with type `Constant`.
      base: Constant,

      /// Field of `std.zig.llvm.Builder.Constant.GetElementPtr` with type `Info`.
      info: Info,

      /// Use `std.zig.llvm.Builder.Constant.GetElementPtr.Kind` from `std.zig.llvm.Builder.Constant.GetElementPtr`. Defined as `enum { normal, inbounds }`.
      pub const Kind = enum { normal, inbounds };

      /// Use `std.zig.llvm.Builder.Constant.GetElementPtr.InRangeIndex` from `std.zig.llvm.Builder.Constant.GetElementPtr`. Defined as `enum(u16) { none = maxInt(u16), _ }`.
      pub const InRangeIndex = enum(u16) { none = maxInt(u16), _ };

      /// Use `std.zig.llvm.Builder.Constant.GetElementPtr.Info` from `std.zig.llvm.Builder.Constant.GetElementPtr`. Defined as `packed struct(u32) { indices_len: u16, inrange: InRangeIndex }`.
      pub const Info = packed struct(u32) { indices_len: u16, inrange: InRangeIndex };
    };

    /// The `std.zig.llvm.Builder.Constant.Binary` struct in `std.zig.llvm.Builder.Constant`.
    pub const Binary = struct {

      /// Field of `std.zig.llvm.Builder.Constant.Binary` with type `Constant`.
      lhs: Constant,

      /// Field of `std.zig.llvm.Builder.Constant.Binary` with type `Constant`.
      rhs: Constant,
    };

    /// The `std.zig.llvm.Builder.Constant.Assembly` struct in `std.zig.llvm.Builder.Constant`.
    pub const Assembly = struct {

      /// Field of `std.zig.llvm.Builder.Constant.Assembly` with type `Type`.
      type: Type,

      /// Field of `std.zig.llvm.Builder.Constant.Assembly` with type `String`.
      assembly: String,

      /// Field of `std.zig.llvm.Builder.Constant.Assembly` with type `String`.
      constraints: String,

      /// The `std.zig.llvm.Builder.Constant.Assembly.Info` struct in `std.zig.llvm.Builder.Constant.Assembly`.
      pub const Info = struct {

        /// Field of `std.zig.llvm.Builder.Constant.Assembly.Info` with type `bool`. Defaults to `false`.
        sideeffect: bool,

        /// Field of `std.zig.llvm.Builder.Constant.Assembly.Info` with type `bool`. Defaults to `false`.
        alignstack: bool,

        /// Field of `std.zig.llvm.Builder.Constant.Assembly.Info` with type `bool`. Defaults to `false`.
        inteldialect: bool,

        /// Field of `std.zig.llvm.Builder.Constant.Assembly.Info` with type `bool`. Defaults to `false`.
        unwind: bool,
      };
    };

    /// Call `std.zig.llvm.Builder.Constant.unwrap(self: Constant)`. The result type is `union(enum)`.
    pub fn unwrap(self: Constant) union(enum) { unreachable; }

    /// Call `std.zig.llvm.Builder.Constant.toValue(self: Constant)`. The result type is `Value`.
    pub fn toValue(self: Constant) Value { unreachable; }

    /// Call `std.zig.llvm.Builder.Constant.typeOf(self: Constant, builder: *Builder)`. The result type is `Type`.
    pub fn typeOf(self: Constant, builder: *Builder) Type { unreachable; }

    /// Call `std.zig.llvm.Builder.Constant.isZeroInit(self: Constant, builder: *const Builder)`. The result type is `bool`.
    pub fn isZeroInit(self: Constant, builder: *const Builder) bool { unreachable; }

    /// Call `std.zig.llvm.Builder.Constant.getBase(self: Constant, builder: *const Builder)`. The result type is `Global.Index`.
    pub fn getBase(self: Constant, builder: *const Builder) Global.Index { unreachable; }

    /// Call `std.zig.llvm.Builder.Constant.fmt(self: Constant, builder: *Builder, flags: FormatFlags)`. The result type is `std.fmt.Alt(FormatData, format)`.
    pub fn fmt(self: Constant, builder: *Builder, flags: FormatFlags) std.fmt.Alt(FormatData, format) { unreachable; }
  };

  /// The `std.zig.llvm.Builder.Value` enum in `std.zig.llvm.Builder`.
  pub const Value = enum {

    /// Use `.none` when a `std.zig.llvm.Builder.Value` value is expected.
    none,

    /// Use `.false` when a `std.zig.llvm.Builder.Value` value is expected.
    false,

    /// Use `.true` when a `std.zig.llvm.Builder.Value` value is expected.
    true,

    /// Call `std.zig.llvm.Builder.Value.unwrap(self: Value)`. The result type is `union(enum)`.
    pub fn unwrap(self: Value) union(enum) { unreachable; }

    /// Call `std.zig.llvm.Builder.Value.typeOfWip(self: Value, wip: *const WipFunction)`. The result type is `Type`.
    pub fn typeOfWip(self: Value, wip: *const WipFunction) Type { unreachable; }

    /// Call `std.zig.llvm.Builder.Value.typeOf(self: Value, function: Function.Index, builder: *Builder)`. The result type is `Type`.
    pub fn typeOf(self: Value, function: Function.Index, builder: *Builder) Type { unreachable; }

    /// Call `std.zig.llvm.Builder.Value.toConst(self: Value)`. The result type is `?Constant`.
    pub fn toConst(self: Value) ?Constant { unreachable; }

    /// Call `std.zig.llvm.Builder.Value.fmt(self: Value, function: Function.Index, builder: *Builder, flags: FormatFlags)`. The result type is `std.fmt.Alt(FormatData, format)`.
    pub fn fmt(self: Value, function: Function.Index, builder: *Builder, flags: FormatFlags) std.fmt.Alt(FormatData, format) { unreachable; }
  };

  /// The `std.zig.llvm.Builder.Metadata` struct in `std.zig.llvm.Builder`.
  pub const Metadata = struct {

    /// Field of `std.zig.llvm.Builder.Metadata` with type `u29`.
    index: u29,

    /// Field of `std.zig.llvm.Builder.Metadata` with type `Kind`.
    kind: Kind,

    /// Field of `std.zig.llvm.Builder.Metadata` with type `enum(u1) { unused`. Defaults to `0 } = .unused`.
    unused: enum(u1) { unused,

    /// The `std.zig.llvm.Builder.Metadata.Kind` enum in `std.zig.llvm.Builder.Metadata`.
    pub const Kind = enum {

      /// Use `.string` when a `std.zig.llvm.Builder.Metadata.Kind` value is expected.
      string,

      /// Use `.node` when a `std.zig.llvm.Builder.Metadata.Kind` value is expected.
      node,

      /// Use `.forward` when a `std.zig.llvm.Builder.Metadata.Kind` value is expected.
      forward,

      /// Use `.local` when a `std.zig.llvm.Builder.Metadata.Kind` value is expected.
      local,
    };

    /// Use `std.zig.llvm.Builder.Metadata.empty_tuple` from `std.zig.llvm.Builder.Metadata`. Defined as `.{ .kind = .node, .index = 0 }`.
    pub const empty_tuple: Metadata = .{ .kind = .node, .index = 0 };

    /// The `std.zig.llvm.Builder.Metadata.Optional` struct in `std.zig.llvm.Builder.Metadata`.
    pub const Optional = struct {

      /// Field of `std.zig.llvm.Builder.Metadata.Optional` with type `u29`.
      index: u29,

      /// Field of `std.zig.llvm.Builder.Metadata.Optional` with type `Metadata.Kind`.
      kind: Metadata.Kind,

      /// Field of `std.zig.llvm.Builder.Metadata.Optional` with type `bool`.
      is_none: bool,

      /// Use `std.zig.llvm.Builder.Metadata.Optional.none` from `std.zig.llvm.Builder.Metadata.Optional`. Defined as `.{ .index = 0, .kind = .string, .is_none = true }`.
      pub const none: Metadata.Optional = .{ .index = 0, .kind = .string, .is_none = true };

      /// Use `std.zig.llvm.Builder.Metadata.Optional.empty_tuple` from `std.zig.llvm.Builder.Metadata.Optional`. Defined as `Metadata.empty_tuple.toOptional()`.
      pub const empty_tuple: Metadata.Optional = Metadata.empty_tuple.toOptional();

      /// Call `std.zig.llvm.Builder.Metadata.Optional.wrap(metadata: ?Metadata)`. The result type is `Metadata.Optional`.
      pub fn wrap(metadata: ?Metadata) Metadata.Optional { unreachable; }

      /// Call `std.zig.llvm.Builder.Metadata.Optional.unwrap(metadata: Metadata.Optional)`. The result type is `?Metadata`.
      pub fn unwrap(metadata: Metadata.Optional) ?Metadata { unreachable; }

      /// Call `std.zig.llvm.Builder.Metadata.Optional.toValue(metadata: Metadata.Optional)`. The result type is `Value`.
      pub fn toValue(metadata: Metadata.Optional) Value { unreachable; }

      /// Call `std.zig.llvm.Builder.Metadata.Optional.toString(metadata: Metadata.Optional)`. The result type is `Metadata.String.Optional`.
      pub fn toString(metadata: Metadata.Optional) Metadata.String.Optional { unreachable; }
    };

    /// Call `std.zig.llvm.Builder.Metadata.toOptional(metadata: Metadata)`. The result type is `Metadata.Optional`.
    pub fn toOptional(metadata: Metadata) Metadata.Optional { unreachable; }

    /// Call `std.zig.llvm.Builder.Metadata.toValue(metadata: Metadata)`. The result type is `Value`.
    pub fn toValue(metadata: Metadata) Value { unreachable; }

    /// The `std.zig.llvm.Builder.Metadata.String` enum in `std.zig.llvm.Builder.Metadata`.
    pub const String = enum {

      /// The `std.zig.llvm.Builder.Metadata.String.Optional` enum in `std.zig.llvm.Builder.Metadata.String`.
      pub const Optional = enum {

        /// Use `.none` when a `std.zig.llvm.Builder.Metadata.String.Optional` value is expected.
        none,

        /// Call `std.zig.llvm.Builder.Metadata.String.Optional.wrap(metadata: ?Metadata.String)`. The result type is `Metadata.String.Optional`.
        pub fn wrap(metadata: ?Metadata.String) Metadata.String.Optional { unreachable; }

        /// Call `std.zig.llvm.Builder.Metadata.String.Optional.unwrap(metadata: Metadata.String.Optional)`. The result type is `?Metadata.String`.
        pub fn unwrap(metadata: Metadata.String.Optional) ?Metadata.String { unreachable; }

        /// Call `std.zig.llvm.Builder.Metadata.String.Optional.toMetadata(metadata: Metadata.String.Optional)`. The result type is `Metadata.Optional`.
        pub fn toMetadata(metadata: Metadata.String.Optional) Metadata.Optional { unreachable; }
      };

      /// Call `std.zig.llvm.Builder.Metadata.String.toOptional(metadata: Metadata.String)`. The result type is `Metadata.String.Optional`.
      pub fn toOptional(metadata: Metadata.String) Metadata.String.Optional { unreachable; }

      /// Call `std.zig.llvm.Builder.Metadata.String.toMetadata(metadata: Metadata.String)`. The result type is `Metadata`.
      pub fn toMetadata(metadata: Metadata.String) Metadata { unreachable; }

      /// Call `std.zig.llvm.Builder.Metadata.String.slice(metadata: Metadata.String, builder: *const Builder)`. The result type is `[]const u8`.
      pub fn slice(metadata: Metadata.String, builder: *const Builder) []const u8 { unreachable; }
    };

    /// Call `std.zig.llvm.Builder.Metadata.toString(metadata: Metadata)`. The result type is `Metadata.String`.
    pub fn toString(metadata: Metadata) Metadata.String { unreachable; }

    /// The `std.zig.llvm.Builder.Metadata.Tag` enum in `std.zig.llvm.Builder.Metadata`.
    pub const Tag = enum {

      /// Use `.file` when a `std.zig.llvm.Builder.Metadata.Tag` value is expected.
      file,

      /// Use `.compile_unit` when a `std.zig.llvm.Builder.Metadata.Tag` value is expected.
      compile_unit,

      /// Use `.subprogram` when a `std.zig.llvm.Builder.Metadata.Tag` value is expected.
      subprogram,

      /// Use `.lexical_block` when a `std.zig.llvm.Builder.Metadata.Tag` value is expected.
      lexical_block,

      /// Use `.location` when a `std.zig.llvm.Builder.Metadata.Tag` value is expected.
      location,

      /// Use `.basic_bool_type` when a `std.zig.llvm.Builder.Metadata.Tag` value is expected.
      basic_bool_type,

      /// Use `.basic_unsigned_type` when a `std.zig.llvm.Builder.Metadata.Tag` value is expected.
      basic_unsigned_type,

      /// Use `.basic_signed_type` when a `std.zig.llvm.Builder.Metadata.Tag` value is expected.
      basic_signed_type,

      /// Use `.basic_float_type` when a `std.zig.llvm.Builder.Metadata.Tag` value is expected.
      basic_float_type,

      /// Use `.composite_struct_type` when a `std.zig.llvm.Builder.Metadata.Tag` value is expected.
      composite_struct_type,

      /// Use `.composite_union_type` when a `std.zig.llvm.Builder.Metadata.Tag` value is expected.
      composite_union_type,

      /// Use `.composite_enumeration_type` when a `std.zig.llvm.Builder.Metadata.Tag` value is expected.
      composite_enumeration_type,

      /// Use `.composite_array_type` when a `std.zig.llvm.Builder.Metadata.Tag` value is expected.
      composite_array_type,

      /// Use `.composite_vector_type` when a `std.zig.llvm.Builder.Metadata.Tag` value is expected.
      composite_vector_type,

      /// Use `.derived_pointer_type` when a `std.zig.llvm.Builder.Metadata.Tag` value is expected.
      derived_pointer_type,

      /// Use `.derived_member_type` when a `std.zig.llvm.Builder.Metadata.Tag` value is expected.
      derived_member_type,

      /// Use `.derived_typedef_type` when a `std.zig.llvm.Builder.Metadata.Tag` value is expected.
      derived_typedef_type,

      /// Use `.subroutine_type` when a `std.zig.llvm.Builder.Metadata.Tag` value is expected.
      subroutine_type,

      /// Use `.enumerator_unsigned` when a `std.zig.llvm.Builder.Metadata.Tag` value is expected.
      enumerator_unsigned,

      /// Use `.enumerator_signed_positive` when a `std.zig.llvm.Builder.Metadata.Tag` value is expected.
      enumerator_signed_positive,

      /// Use `.enumerator_signed_negative` when a `std.zig.llvm.Builder.Metadata.Tag` value is expected.
      enumerator_signed_negative,

      /// Use `.subrange` when a `std.zig.llvm.Builder.Metadata.Tag` value is expected.
      subrange,

      /// Use `.tuple` when a `std.zig.llvm.Builder.Metadata.Tag` value is expected.
      tuple,

      /// Use `.expression` when a `std.zig.llvm.Builder.Metadata.Tag` value is expected.
      expression,

      /// Use `.local_var` when a `std.zig.llvm.Builder.Metadata.Tag` value is expected.
      local_var,

      /// Use `.parameter` when a `std.zig.llvm.Builder.Metadata.Tag` value is expected.
      parameter,

      /// Use `.global_var` when a `std.zig.llvm.Builder.Metadata.Tag` value is expected.
      global_var,

      /// Use `.global_var_expression` when a `std.zig.llvm.Builder.Metadata.Tag` value is expected.
      global_var_expression,

      /// Use `.constant` when a `std.zig.llvm.Builder.Metadata.Tag` value is expected.
      constant,

      /// Call `std.zig.llvm.Builder.Metadata.Tag.isInline(metadata_tag: Metadata.Tag)`. The result type is `bool`.
      pub fn isInline(metadata_tag: Metadata.Tag) bool { unreachable; }
    };

    /// Call `std.zig.llvm.Builder.Metadata.tag(metadata: Metadata, builder: *const Builder)`. The result type is `Tag`.
    pub fn tag(metadata: Metadata, builder: *const Builder) Tag { unreachable; }

    /// Call `std.zig.llvm.Builder.Metadata.item(metadata: Metadata, builder: *const Builder)`. The result type is `Item`.
    pub fn item(metadata: Metadata, builder: *const Builder) Item { unreachable; }

    /// Call `std.zig.llvm.Builder.Metadata.isInline(metadata: Metadata, builder: *const Builder)`. The result type is `bool`.
    pub fn isInline(metadata: Metadata, builder: *const Builder) bool { unreachable; }

    /// Call `std.zig.llvm.Builder.Metadata.unwrap(metadata: Metadata, builder: *const Builder)`. The result type is `Metadata`.
    pub fn unwrap(metadata: Metadata, builder: *const Builder) Metadata { unreachable; }

    /// The `std.zig.llvm.Builder.Metadata.Item` struct in `std.zig.llvm.Builder.Metadata`.
    pub const Item = struct {

      /// Field of `std.zig.llvm.Builder.Metadata.Item` with type `Tag`.
      tag: Tag,

      /// Field of `std.zig.llvm.Builder.Metadata.Item` with type `ExtraIndex`.
      data: ExtraIndex,
    };

    /// The `std.zig.llvm.Builder.Metadata.DIFlags` struct in `std.zig.llvm.Builder.Metadata`.
    pub const DIFlags = struct {

      /// Field of `std.zig.llvm.Builder.Metadata.DIFlags` with type `enum(u2) { Zero, Private, Protected, Public }`. Defaults to `.Zero`.
      Visibility: enum(u2) { Zero, Private, Protected, Public },

      /// Field of `std.zig.llvm.Builder.Metadata.DIFlags` with type `bool`. Defaults to `false`.
      FwdDecl: bool,

      /// Field of `std.zig.llvm.Builder.Metadata.DIFlags` with type `bool`. Defaults to `false`.
      AppleBlock: bool,

      /// Field of `std.zig.llvm.Builder.Metadata.DIFlags` with type `u1`. Defaults to `0`.
      ReservedBit4: u1,

      /// Field of `std.zig.llvm.Builder.Metadata.DIFlags` with type `bool`. Defaults to `false`.
      Virtual: bool,

      /// Field of `std.zig.llvm.Builder.Metadata.DIFlags` with type `bool`. Defaults to `false`.
      Artificial: bool,

      /// Field of `std.zig.llvm.Builder.Metadata.DIFlags` with type `bool`. Defaults to `false`.
      Explicit: bool,

      /// Field of `std.zig.llvm.Builder.Metadata.DIFlags` with type `bool`. Defaults to `false`.
      Prototyped: bool,

      /// Field of `std.zig.llvm.Builder.Metadata.DIFlags` with type `bool`. Defaults to `false`.
      ObjcClassComplete: bool,

      /// Field of `std.zig.llvm.Builder.Metadata.DIFlags` with type `bool`. Defaults to `false`.
      ObjectPointer: bool,

      /// Field of `std.zig.llvm.Builder.Metadata.DIFlags` with type `bool`. Defaults to `false`.
      Vector: bool,

      /// Field of `std.zig.llvm.Builder.Metadata.DIFlags` with type `bool`. Defaults to `false`.
      StaticMember: bool,

      /// Field of `std.zig.llvm.Builder.Metadata.DIFlags` with type `bool`. Defaults to `false`.
      LValueReference: bool,

      /// Field of `std.zig.llvm.Builder.Metadata.DIFlags` with type `bool`. Defaults to `false`.
      RValueReference: bool,

      /// Field of `std.zig.llvm.Builder.Metadata.DIFlags` with type `bool`. Defaults to `false`.
      ExportSymbols: bool,

      /// Field of `std.zig.llvm.Builder.Metadata.DIFlags` with type `bool`. Defaults to `false`.
      IntroducedVirtual: bool,

      /// Field of `std.zig.llvm.Builder.Metadata.DIFlags` with type `bool`. Defaults to `false`.
      BitField: bool,

      /// Field of `std.zig.llvm.Builder.Metadata.DIFlags` with type `bool`. Defaults to `false`.
      NoReturn: bool,

      /// Field of `std.zig.llvm.Builder.Metadata.DIFlags` with type `u1`. Defaults to `0`.
      ReservedBit21: u1,

      /// Field of `std.zig.llvm.Builder.Metadata.DIFlags` with type `bool`. Defaults to `false`.
      TypePassbyValue: bool,

      /// Field of `std.zig.llvm.Builder.Metadata.DIFlags` with type `bool`. Defaults to `false`.
      TypePassbyReference: bool,

      /// Field of `std.zig.llvm.Builder.Metadata.DIFlags` with type `bool`. Defaults to `false`.
      EnumClass: bool,

      /// Field of `std.zig.llvm.Builder.Metadata.DIFlags` with type `bool`. Defaults to `false`.
      Thunk: bool,

      /// Field of `std.zig.llvm.Builder.Metadata.DIFlags` with type `bool`. Defaults to `false`.
      NonTrivial: bool,

      /// Field of `std.zig.llvm.Builder.Metadata.DIFlags` with type `bool`. Defaults to `false`.
      BigEndian: bool,

      /// Field of `std.zig.llvm.Builder.Metadata.DIFlags` with type `bool`. Defaults to `false`.
      LittleEndian: bool,

      /// Field of `std.zig.llvm.Builder.Metadata.DIFlags` with type `bool`. Defaults to `false`.
      AllCallsDescribed: bool,

      /// Field of `std.zig.llvm.Builder.Metadata.DIFlags` with type `u2`. Defaults to `0`.
      Unused: u2,

      /// Call `std.zig.llvm.Builder.Metadata.DIFlags.format(self: DIFlags, w: *Writer)`. The result type is `Writer.Error!void`.
      pub fn format(self: DIFlags, w: *Writer) Writer.Error!void { unreachable; }
    };

    /// The `std.zig.llvm.Builder.Metadata.File` struct in `std.zig.llvm.Builder.Metadata`.
    pub const File = struct {

      /// Field of `std.zig.llvm.Builder.Metadata.File` with type `Metadata.String.Optional`.
      filename: Metadata.String.Optional,

      /// Field of `std.zig.llvm.Builder.Metadata.File` with type `Metadata.String.Optional`.
      directory: Metadata.String.Optional,
    };

    /// The `std.zig.llvm.Builder.Metadata.CompileUnit` struct in `std.zig.llvm.Builder.Metadata`.
    pub const CompileUnit = struct {

      /// The `std.zig.llvm.Builder.Metadata.CompileUnit.Options` struct in `std.zig.llvm.Builder.Metadata.CompileUnit`.
      pub const Options = struct {

        /// Field of `std.zig.llvm.Builder.Metadata.CompileUnit.Options` with type `bool`.
        optimized: bool,
      };

      /// Field of `std.zig.llvm.Builder.Metadata.CompileUnit` with type `Metadata.Optional`.
      file: Metadata.Optional,

      /// Field of `std.zig.llvm.Builder.Metadata.CompileUnit` with type `Metadata.String.Optional`.
      producer: Metadata.String.Optional,

      /// Field of `std.zig.llvm.Builder.Metadata.CompileUnit` with type `Metadata.Optional`.
      enums: Metadata.Optional,

      /// Field of `std.zig.llvm.Builder.Metadata.CompileUnit` with type `Metadata.Optional`.
      globals: Metadata.Optional,
    };

    /// The `std.zig.llvm.Builder.Metadata.Subprogram` struct in `std.zig.llvm.Builder.Metadata`.
    pub const Subprogram = struct {

      /// The `std.zig.llvm.Builder.Metadata.Subprogram.Options` struct in `std.zig.llvm.Builder.Metadata.Subprogram`.
      pub const Options = struct {

        /// Field of `std.zig.llvm.Builder.Metadata.Subprogram.Options` with type `DIFlags`.
        di_flags: DIFlags,

        /// Field of `std.zig.llvm.Builder.Metadata.Subprogram.Options` with type `DISPFlags`.
        sp_flags: DISPFlags,
      };

      /// The `std.zig.llvm.Builder.Metadata.Subprogram.DISPFlags` struct in `std.zig.llvm.Builder.Metadata.Subprogram`.
      pub const DISPFlags = struct {

        /// Field of `std.zig.llvm.Builder.Metadata.Subprogram.DISPFlags` with type `enum(u2) { Zero, Virtual, PureVirtual }`. Defaults to `.Zero`.
        Virtuality: enum(u2) { Zero, Virtual, PureVirtual },

        /// Field of `std.zig.llvm.Builder.Metadata.Subprogram.DISPFlags` with type `bool`. Defaults to `false`.
        LocalToUnit: bool,

        /// Field of `std.zig.llvm.Builder.Metadata.Subprogram.DISPFlags` with type `bool`. Defaults to `false`.
        Definition: bool,

        /// Field of `std.zig.llvm.Builder.Metadata.Subprogram.DISPFlags` with type `bool`. Defaults to `false`.
        Optimized: bool,

        /// Field of `std.zig.llvm.Builder.Metadata.Subprogram.DISPFlags` with type `bool`. Defaults to `false`.
        Pure: bool,

        /// Field of `std.zig.llvm.Builder.Metadata.Subprogram.DISPFlags` with type `bool`. Defaults to `false`.
        Elemental: bool,

        /// Field of `std.zig.llvm.Builder.Metadata.Subprogram.DISPFlags` with type `bool`. Defaults to `false`.
        Recursive: bool,

        /// Field of `std.zig.llvm.Builder.Metadata.Subprogram.DISPFlags` with type `bool`. Defaults to `false`.
        MainSubprogram: bool,

        /// Field of `std.zig.llvm.Builder.Metadata.Subprogram.DISPFlags` with type `bool`. Defaults to `false`.
        Deleted: bool,

        /// Field of `std.zig.llvm.Builder.Metadata.Subprogram.DISPFlags` with type `u1`. Defaults to `0`.
        ReservedBit10: u1,

        /// Field of `std.zig.llvm.Builder.Metadata.Subprogram.DISPFlags` with type `bool`. Defaults to `false`.
        ObjCDirect: bool,

        /// Field of `std.zig.llvm.Builder.Metadata.Subprogram.DISPFlags` with type `u20`. Defaults to `0`.
        Unused: u20,

        /// Call `std.zig.llvm.Builder.Metadata.Subprogram.DISPFlags.format(self: DISPFlags, w: *Writer)`. The result type is `Writer.Error!void`.
        pub fn format(self: DISPFlags, w: *Writer) Writer.Error!void { unreachable; }
      };

      /// Field of `std.zig.llvm.Builder.Metadata.Subprogram` with type `Metadata.Optional`.
      file: Metadata.Optional,

      /// Field of `std.zig.llvm.Builder.Metadata.Subprogram` with type `Metadata.String.Optional`.
      name: Metadata.String.Optional,

      /// Field of `std.zig.llvm.Builder.Metadata.Subprogram` with type `Metadata.String.Optional`.
      linkage_name: Metadata.String.Optional,

      /// Field of `std.zig.llvm.Builder.Metadata.Subprogram` with type `u32`.
      line: u32,

      /// Field of `std.zig.llvm.Builder.Metadata.Subprogram` with type `u32`.
      scope_line: u32,

      /// Field of `std.zig.llvm.Builder.Metadata.Subprogram` with type `Metadata.Optional`.
      ty: Metadata.Optional,

      /// Field of `std.zig.llvm.Builder.Metadata.Subprogram` with type `DIFlags`.
      di_flags: DIFlags,

      /// Field of `std.zig.llvm.Builder.Metadata.Subprogram` with type `Metadata.Optional`.
      compile_unit: Metadata.Optional,
    };

    /// Call `std.zig.llvm.Builder.Metadata.getSubprogram(metadata: Metadata, builder: *const Builder)`. The result type is `Subprogram`.
    pub fn getSubprogram(metadata: Metadata, builder: *const Builder) Subprogram { unreachable; }

    /// The `std.zig.llvm.Builder.Metadata.LexicalBlock` struct in `std.zig.llvm.Builder.Metadata`.
    pub const LexicalBlock = struct {

      /// Field of `std.zig.llvm.Builder.Metadata.LexicalBlock` with type `Metadata.Optional`.
      scope: Metadata.Optional,

      /// Field of `std.zig.llvm.Builder.Metadata.LexicalBlock` with type `Metadata.Optional`.
      file: Metadata.Optional,

      /// Field of `std.zig.llvm.Builder.Metadata.LexicalBlock` with type `u32`.
      line: u32,

      /// Field of `std.zig.llvm.Builder.Metadata.LexicalBlock` with type `u32`.
      column: u32,
    };

    /// The `std.zig.llvm.Builder.Metadata.Location` struct in `std.zig.llvm.Builder.Metadata`.
    pub const Location = struct {

      /// Field of `std.zig.llvm.Builder.Metadata.Location` with type `u32`.
      line: u32,

      /// Field of `std.zig.llvm.Builder.Metadata.Location` with type `u32`.
      column: u32,

      /// Field of `std.zig.llvm.Builder.Metadata.Location` with type `Metadata`.
      scope: Metadata,

      /// Field of `std.zig.llvm.Builder.Metadata.Location` with type `Metadata.Optional`.
      inlined_at: Metadata.Optional,
    };

    /// The `std.zig.llvm.Builder.Metadata.BasicType` struct in `std.zig.llvm.Builder.Metadata`.
    pub const BasicType = struct {

      /// Field of `std.zig.llvm.Builder.Metadata.BasicType` with type `Metadata.String.Optional`.
      name: Metadata.String.Optional,

      /// Field of `std.zig.llvm.Builder.Metadata.BasicType` with type `u32`.
      size_in_bits_lo: u32,

      /// Field of `std.zig.llvm.Builder.Metadata.BasicType` with type `u32`.
      size_in_bits_hi: u32,

      /// Call `std.zig.llvm.Builder.Metadata.BasicType.bitSize(self: BasicType)`. The result type is `u64`.
      pub fn bitSize(self: BasicType) u64 { unreachable; }
    };

    /// The `std.zig.llvm.Builder.Metadata.CompositeType` struct in `std.zig.llvm.Builder.Metadata`.
    pub const CompositeType = struct {

      /// Field of `std.zig.llvm.Builder.Metadata.CompositeType` with type `Metadata.String.Optional`.
      name: Metadata.String.Optional,

      /// Field of `std.zig.llvm.Builder.Metadata.CompositeType` with type `Metadata.Optional`.
      file: Metadata.Optional,

      /// Field of `std.zig.llvm.Builder.Metadata.CompositeType` with type `Metadata.Optional`.
      scope: Metadata.Optional,

      /// Field of `std.zig.llvm.Builder.Metadata.CompositeType` with type `u32`.
      line: u32,

      /// Field of `std.zig.llvm.Builder.Metadata.CompositeType` with type `Metadata.Optional`.
      underlying_type: Metadata.Optional,

      /// Field of `std.zig.llvm.Builder.Metadata.CompositeType` with type `u32`.
      size_in_bits_lo: u32,

      /// Field of `std.zig.llvm.Builder.Metadata.CompositeType` with type `u32`.
      size_in_bits_hi: u32,

      /// Field of `std.zig.llvm.Builder.Metadata.CompositeType` with type `u32`.
      align_in_bits_lo: u32,

      /// Field of `std.zig.llvm.Builder.Metadata.CompositeType` with type `u32`.
      align_in_bits_hi: u32,

      /// Field of `std.zig.llvm.Builder.Metadata.CompositeType` with type `Metadata.Optional`.
      fields_tuple: Metadata.Optional,

      /// Call `std.zig.llvm.Builder.Metadata.CompositeType.bitSize(self: CompositeType)`. The result type is `u64`.
      pub fn bitSize(self: CompositeType) u64 { unreachable; }

      /// Call `std.zig.llvm.Builder.Metadata.CompositeType.bitAlign(self: CompositeType)`. The result type is `u64`.
      pub fn bitAlign(self: CompositeType) u64 { unreachable; }
    };

    /// The `std.zig.llvm.Builder.Metadata.DerivedType` struct in `std.zig.llvm.Builder.Metadata`.
    pub const DerivedType = struct {

      /// Field of `std.zig.llvm.Builder.Metadata.DerivedType` with type `Metadata.String.Optional`.
      name: Metadata.String.Optional,

      /// Field of `std.zig.llvm.Builder.Metadata.DerivedType` with type `Metadata.Optional`.
      file: Metadata.Optional,

      /// Field of `std.zig.llvm.Builder.Metadata.DerivedType` with type `Metadata.Optional`.
      scope: Metadata.Optional,

      /// Field of `std.zig.llvm.Builder.Metadata.DerivedType` with type `u32`.
      line: u32,

      /// Field of `std.zig.llvm.Builder.Metadata.DerivedType` with type `Metadata.Optional`.
      underlying_type: Metadata.Optional,

      /// Field of `std.zig.llvm.Builder.Metadata.DerivedType` with type `u32`.
      size_in_bits_lo: u32,

      /// Field of `std.zig.llvm.Builder.Metadata.DerivedType` with type `u32`.
      size_in_bits_hi: u32,

      /// Field of `std.zig.llvm.Builder.Metadata.DerivedType` with type `u32`.
      align_in_bits_lo: u32,

      /// Field of `std.zig.llvm.Builder.Metadata.DerivedType` with type `u32`.
      align_in_bits_hi: u32,

      /// Field of `std.zig.llvm.Builder.Metadata.DerivedType` with type `u32`.
      offset_in_bits_lo: u32,

      /// Field of `std.zig.llvm.Builder.Metadata.DerivedType` with type `u32`.
      offset_in_bits_hi: u32,

      /// Call `std.zig.llvm.Builder.Metadata.DerivedType.bitSize(self: DerivedType)`. The result type is `u64`.
      pub fn bitSize(self: DerivedType) u64 { unreachable; }

      /// Call `std.zig.llvm.Builder.Metadata.DerivedType.bitAlign(self: DerivedType)`. The result type is `u64`.
      pub fn bitAlign(self: DerivedType) u64 { unreachable; }

      /// Call `std.zig.llvm.Builder.Metadata.DerivedType.bitOffset(self: DerivedType)`. The result type is `u64`.
      pub fn bitOffset(self: DerivedType) u64 { unreachable; }
    };

    /// The `std.zig.llvm.Builder.Metadata.SubroutineType` struct in `std.zig.llvm.Builder.Metadata`.
    pub const SubroutineType = struct {

      /// Field of `std.zig.llvm.Builder.Metadata.SubroutineType` with type `Metadata.Optional`.
      types_tuple: Metadata.Optional,
    };

    /// The `std.zig.llvm.Builder.Metadata.Enumerator` struct in `std.zig.llvm.Builder.Metadata`.
    pub const Enumerator = struct {

      /// Field of `std.zig.llvm.Builder.Metadata.Enumerator` with type `Metadata.String.Optional`.
      name: Metadata.String.Optional,

      /// Field of `std.zig.llvm.Builder.Metadata.Enumerator` with type `u32`.
      bit_width: u32,

      /// Field of `std.zig.llvm.Builder.Metadata.Enumerator` with type `u32`.
      limbs_index: u32,

      /// Field of `std.zig.llvm.Builder.Metadata.Enumerator` with type `u32`.
      limbs_len: u32,
    };

    /// The `std.zig.llvm.Builder.Metadata.Subrange` struct in `std.zig.llvm.Builder.Metadata`.
    pub const Subrange = struct {

      /// Field of `std.zig.llvm.Builder.Metadata.Subrange` with type `Metadata.Optional`.
      lower_bound: Metadata.Optional,

      /// Field of `std.zig.llvm.Builder.Metadata.Subrange` with type `Metadata.Optional`.
      count: Metadata.Optional,
    };

    /// The `std.zig.llvm.Builder.Metadata.Expression` struct in `std.zig.llvm.Builder.Metadata`.
    pub const Expression = struct {

      /// Field of `std.zig.llvm.Builder.Metadata.Expression` with type `u32`.
      elements_len: u32,
    };

    /// The `std.zig.llvm.Builder.Metadata.Tuple` struct in `std.zig.llvm.Builder.Metadata`.
    pub const Tuple = struct {

      /// Field of `std.zig.llvm.Builder.Metadata.Tuple` with type `u32`.
      elements_len: u32,
    };

    /// The `std.zig.llvm.Builder.Metadata.LocalVar` struct in `std.zig.llvm.Builder.Metadata`.
    pub const LocalVar = struct {

      /// Field of `std.zig.llvm.Builder.Metadata.LocalVar` with type `Metadata.String.Optional`.
      name: Metadata.String.Optional,

      /// Field of `std.zig.llvm.Builder.Metadata.LocalVar` with type `Metadata.Optional`.
      file: Metadata.Optional,

      /// Field of `std.zig.llvm.Builder.Metadata.LocalVar` with type `Metadata.Optional`.
      scope: Metadata.Optional,

      /// Field of `std.zig.llvm.Builder.Metadata.LocalVar` with type `u32`.
      line: u32,

      /// Field of `std.zig.llvm.Builder.Metadata.LocalVar` with type `Metadata.Optional`.
      ty: Metadata.Optional,
    };

    /// The `std.zig.llvm.Builder.Metadata.Parameter` struct in `std.zig.llvm.Builder.Metadata`.
    pub const Parameter = struct {

      /// Field of `std.zig.llvm.Builder.Metadata.Parameter` with type `Metadata.String.Optional`.
      name: Metadata.String.Optional,

      /// Field of `std.zig.llvm.Builder.Metadata.Parameter` with type `Metadata.Optional`.
      file: Metadata.Optional,

      /// Field of `std.zig.llvm.Builder.Metadata.Parameter` with type `Metadata.Optional`.
      scope: Metadata.Optional,

      /// Field of `std.zig.llvm.Builder.Metadata.Parameter` with type `u32`.
      line: u32,

      /// Field of `std.zig.llvm.Builder.Metadata.Parameter` with type `Metadata.Optional`.
      ty: Metadata.Optional,

      /// Field of `std.zig.llvm.Builder.Metadata.Parameter` with type `u32`.
      arg_no: u32,
    };

    /// The `std.zig.llvm.Builder.Metadata.GlobalVar` struct in `std.zig.llvm.Builder.Metadata`.
    pub const GlobalVar = struct {

      /// The `std.zig.llvm.Builder.Metadata.GlobalVar.Options` struct in `std.zig.llvm.Builder.Metadata.GlobalVar`.
      pub const Options = struct {

        /// Field of `std.zig.llvm.Builder.Metadata.GlobalVar.Options` with type `bool`.
        local: bool,
      };

      /// Field of `std.zig.llvm.Builder.Metadata.GlobalVar` with type `Metadata.String.Optional`.
      name: Metadata.String.Optional,

      /// Field of `std.zig.llvm.Builder.Metadata.GlobalVar` with type `Metadata.String.Optional`.
      linkage_name: Metadata.String.Optional,

      /// Field of `std.zig.llvm.Builder.Metadata.GlobalVar` with type `Metadata.Optional`.
      file: Metadata.Optional,

      /// Field of `std.zig.llvm.Builder.Metadata.GlobalVar` with type `Metadata.Optional`.
      scope: Metadata.Optional,

      /// Field of `std.zig.llvm.Builder.Metadata.GlobalVar` with type `u32`.
      line: u32,

      /// Field of `std.zig.llvm.Builder.Metadata.GlobalVar` with type `Metadata.Optional`.
      ty: Metadata.Optional,

      /// Field of `std.zig.llvm.Builder.Metadata.GlobalVar` with type `Variable.Index`.
      variable: Variable.Index,
    };

    /// The `std.zig.llvm.Builder.Metadata.GlobalVarExpression` struct in `std.zig.llvm.Builder.Metadata`.
    pub const GlobalVarExpression = struct {

      /// Field of `std.zig.llvm.Builder.Metadata.GlobalVarExpression` with type `Metadata.Optional`.
      variable: Metadata.Optional,

      /// Field of `std.zig.llvm.Builder.Metadata.GlobalVarExpression` with type `Metadata.Optional`.
      expression: Metadata.Optional,
    };
  };

  /// Call `std.zig.llvm.Builder.init(options: Options)`. The result type is `Allocator.Error!Builder`.
  pub fn init(options: Options) Allocator.Error!Builder { unreachable; }

  /// Call `std.zig.llvm.Builder.clearAndFree(self: *Builder)`. The result type is `void`.
  pub fn clearAndFree(self: *Builder) void { unreachable; }

  /// Call `std.zig.llvm.Builder.deinit(self: *Builder)`. The result type is `void`.
  pub fn deinit(self: *Builder) void { unreachable; }

  /// Call `std.zig.llvm.Builder.finishModuleAsm(self: *Builder, aw: *Writer.Allocating)`. The result type is `Allocator.Error!void`.
  pub fn finishModuleAsm(self: *Builder, aw: *Writer.Allocating) Allocator.Error!void { unreachable; }

  /// Call `std.zig.llvm.Builder.string(self: *Builder, bytes: []const u8)`. The result type is `Allocator.Error!String`.
  pub fn string(self: *Builder, bytes: []const u8) Allocator.Error!String { unreachable; }

  /// Call `std.zig.llvm.Builder.stringNull(self: *Builder, bytes: [:0]const u8)`. The result type is `Allocator.Error!String`.
  pub fn stringNull(self: *Builder, bytes: [:0]const u8) Allocator.Error!String { unreachable; }

  /// Call `std.zig.llvm.Builder.stringIfExists(self: *const Builder, bytes: []const u8)`. The result type is `?String`.
  pub fn stringIfExists(self: *const Builder, bytes: []const u8) ?String { unreachable; }

  /// Call `std.zig.llvm.Builder.fmt(self: *Builder, comptime fmt_str: []const u8, fmt_args: anytype)`. The result type is `Allocator.Error!String`.
  pub fn fmt(self: *Builder, comptime fmt_str: []const u8, fmt_args: anytype) Allocator.Error!String { unreachable; }

  /// Call `std.zig.llvm.Builder.fmtAssumeCapacity(self: *Builder, comptime fmt_str: []const u8, fmt_args: anytype)`. The result type is `String`.
  pub fn fmtAssumeCapacity(self: *Builder, comptime fmt_str: []const u8, fmt_args: anytype) String { unreachable; }

  /// Call `std.zig.llvm.Builder.trailingString(self: *Builder)`. The result type is `Allocator.Error!String`.
  pub fn trailingString(self: *Builder) Allocator.Error!String { unreachable; }

  /// Call `std.zig.llvm.Builder.trailingStringAssumeCapacity(self: *Builder)`. The result type is `String`.
  pub fn trailingStringAssumeCapacity(self: *Builder) String { unreachable; }

  /// Call `std.zig.llvm.Builder.fnType(self: *Builder, ret: Type, params: []const Type, kind: Type.Function.Kind)`. The result type is `Allocator.Error!Type`.
  pub fn fnType(self: *Builder, ret: Type, params: []const Type, kind: Type.Function.Kind) Allocator.Error!Type { unreachable; }

  /// Call `std.zig.llvm.Builder.intType(self: *Builder, bits: u24)`. The result type is `Allocator.Error!Type`.
  pub fn intType(self: *Builder, bits: u24) Allocator.Error!Type { unreachable; }

  /// Call `std.zig.llvm.Builder.ptrType(self: *Builder, addr_space: AddrSpace)`. The result type is `Allocator.Error!Type`.
  pub fn ptrType(self: *Builder, addr_space: AddrSpace) Allocator.Error!Type { unreachable; }

  /// Call `std.zig.llvm.Builder.vectorType(self: *Builder, kind: Type.Vector.Kind, len: u32, child: Type)`. The result type is `Allocator.Error!Type`.
  pub fn vectorType(self: *Builder, kind: Type.Vector.Kind, len: u32, child: Type) Allocator.Error!Type { unreachable; }

  /// Call `std.zig.llvm.Builder.arrayType(self: *Builder, len: u64, child: Type)`. The result type is `Allocator.Error!Type`.
  pub fn arrayType(self: *Builder, len: u64, child: Type) Allocator.Error!Type { unreachable; }

  /// Call `std.zig.llvm.Builder.structType(self: *Builder, kind: Type.Structure.Kind, fields: []const Type)`. The result type is `Allocator.Error!Type`.
  pub fn structType(self: *Builder, kind: Type.Structure.Kind, fields: []const Type) Allocator.Error!Type { unreachable; }

  /// Call `std.zig.llvm.Builder.opaqueType(self: *Builder, name: String)`. The result type is `Allocator.Error!Type`.
  pub fn opaqueType(self: *Builder, name: String) Allocator.Error!Type { unreachable; }

  /// Call `std.zig.llvm.Builder.namedTypeSetBody(self: *Builder, named_type: Type, body_type: Type)`. The result type is `void`.
  pub fn namedTypeSetBody(self: *Builder, named_type: Type, body_type: Type) void { unreachable; }

  /// Call `std.zig.llvm.Builder.attr(self: *Builder, attribute: Attribute)`. The result type is `Allocator.Error!Attribute.Index`.
  pub fn attr(self: *Builder, attribute: Attribute) Allocator.Error!Attribute.Index { unreachable; }

  /// Call `std.zig.llvm.Builder.attrs(self: *Builder, attributes: []Attribute.Index)`. The result type is `Allocator.Error!Attributes`.
  pub fn attrs(self: *Builder, attributes: []Attribute.Index) Allocator.Error!Attributes { unreachable; }

  /// Call `std.zig.llvm.Builder.fnAttrs(self: *Builder, fn_attributes: []const Attributes)`. The result type is `Allocator.Error!FunctionAttributes`.
  pub fn fnAttrs(self: *Builder, fn_attributes: []const Attributes) Allocator.Error!FunctionAttributes { unreachable; }

  /// Call `std.zig.llvm.Builder.addGlobal(self: *Builder, name: StrtabString, global: Global)`. The result type is `Allocator.Error!Global.Index`.
  pub fn addGlobal(self: *Builder, name: StrtabString, global: Global) Allocator.Error!Global.Index { unreachable; }

  /// Call `std.zig.llvm.Builder.addGlobalAssumeCapacity(self: *Builder, name: StrtabString, global: Global)`. The result type is `Global.Index`.
  pub fn addGlobalAssumeCapacity(self: *Builder, name: StrtabString, global: Global) Global.Index { unreachable; }

  /// Call `std.zig.llvm.Builder.getGlobal(self: *const Builder, name: StrtabString)`. The result type is `?Global.Index`.
  pub fn getGlobal(self: *const Builder, name: StrtabString) ?Global.Index { unreachable; }

  /// Call `std.zig.llvm.Builder.addAlias(self: *Builder, name: StrtabString, ty: Type, addr_space: AddrSpace, aliasee: Constant)`. The result type is `Allocator.Error!Alias.Index`.
  pub fn addAlias(self: *Builder, name: StrtabString, ty: Type, addr_space: AddrSpace, aliasee: Constant) Allocator.Error!Alias.Index { unreachable; }

  /// Call `std.zig.llvm.Builder.addAliasAssumeCapacity(self: *Builder, name: StrtabString, ty: Type, addr_space: AddrSpace, aliasee: Constant)`. The result type is `Alias.Index`.
  pub fn addAliasAssumeCapacity(self: *Builder, name: StrtabString, ty: Type, addr_space: AddrSpace, aliasee: Constant) Alias.Index { unreachable; }

  /// Call `std.zig.llvm.Builder.addVariable(self: *Builder, name: StrtabString, ty: Type, addr_space: AddrSpace)`. The result type is `Allocator.Error!Variable.Index`.
  pub fn addVariable(self: *Builder, name: StrtabString, ty: Type, addr_space: AddrSpace) Allocator.Error!Variable.Index { unreachable; }

  /// Call `std.zig.llvm.Builder.addVariableAssumeCapacity(self: *Builder, ty: Type, name: StrtabString, addr_space: AddrSpace)`. The result type is `Variable.Index`.
  pub fn addVariableAssumeCapacity(self: *Builder, ty: Type, name: StrtabString, addr_space: AddrSpace) Variable.Index { unreachable; }

  /// Call `std.zig.llvm.Builder.addFunction(self: *Builder, ty: Type, name: StrtabString, addr_space: AddrSpace)`. The result type is `Allocator.Error!Function.Index`.
  pub fn addFunction(self: *Builder, ty: Type, name: StrtabString, addr_space: AddrSpace) Allocator.Error!Function.Index { unreachable; }

  /// Call `std.zig.llvm.Builder.addFunctionAssumeCapacity(self: *Builder, ty: Type, name: StrtabString, addr_space: AddrSpace)`. The result type is `Function.Index`.
  pub fn addFunctionAssumeCapacity(self: *Builder, ty: Type, name: StrtabString, addr_space: AddrSpace) Function.Index { unreachable; }

  /// Call `std.zig.llvm.Builder.getIntrinsic(self: *Builder, id: Intrinsic, overload: []const Type)`. The result type is `Allocator.Error!Function.Index`.
  pub fn getIntrinsic(self: *Builder, id: Intrinsic, overload: []const Type) Allocator.Error!Function.Index { unreachable; }

  /// Call `std.zig.llvm.Builder.intConst(self: *Builder, ty: Type, value: anytype)`. The result type is `Allocator.Error!Constant`.
  pub fn intConst(self: *Builder, ty: Type, value: anytype) Allocator.Error!Constant { unreachable; }

  /// Call `std.zig.llvm.Builder.intValue(self: *Builder, ty: Type, value: anytype)`. The result type is `Allocator.Error!Value`.
  pub fn intValue(self: *Builder, ty: Type, value: anytype) Allocator.Error!Value { unreachable; }

  /// Call `std.zig.llvm.Builder.bigIntConst(self: *Builder, ty: Type, value: std.math.big.int.Const)`. The result type is `Allocator.Error!Constant`.
  pub fn bigIntConst(self: *Builder, ty: Type, value: std.math.big.int.Const) Allocator.Error!Constant { unreachable; }

  /// Call `std.zig.llvm.Builder.bigIntValue(self: *Builder, ty: Type, value: std.math.big.int.Const)`. The result type is `Allocator.Error!Value`.
  pub fn bigIntValue(self: *Builder, ty: Type, value: std.math.big.int.Const) Allocator.Error!Value { unreachable; }

  /// Call `std.zig.llvm.Builder.fpConst(self: *Builder, ty: Type, comptime val: comptime_float)`. The result type is `Allocator.Error!Constant`.
  pub fn fpConst(self: *Builder, ty: Type, comptime val: comptime_float) Allocator.Error!Constant { unreachable; }

  /// Call `std.zig.llvm.Builder.fpValue(self: *Builder, ty: Type, comptime value: comptime_float)`. The result type is `Allocator.Error!Value`.
  pub fn fpValue(self: *Builder, ty: Type, comptime value: comptime_float) Allocator.Error!Value { unreachable; }

  /// Call `std.zig.llvm.Builder.nanConst(self: *Builder, ty: Type)`. The result type is `Allocator.Error!Constant`.
  pub fn nanConst(self: *Builder, ty: Type) Allocator.Error!Constant { unreachable; }

  /// Call `std.zig.llvm.Builder.nanValue(self: *Builder, ty: Type)`. The result type is `Allocator.Error!Value`.
  pub fn nanValue(self: *Builder, ty: Type) Allocator.Error!Value { unreachable; }

  /// Call `std.zig.llvm.Builder.halfConst(self: *Builder, val: f16)`. The result type is `Allocator.Error!Constant`.
  pub fn halfConst(self: *Builder, val: f16) Allocator.Error!Constant { unreachable; }

  /// Call `std.zig.llvm.Builder.halfValue(self: *Builder, value: f16)`. The result type is `Allocator.Error!Value`.
  pub fn halfValue(self: *Builder, value: f16) Allocator.Error!Value { unreachable; }

  /// Call `std.zig.llvm.Builder.bfloatConst(self: *Builder, val: f32)`. The result type is `Allocator.Error!Constant`.
  pub fn bfloatConst(self: *Builder, val: f32) Allocator.Error!Constant { unreachable; }

  /// Call `std.zig.llvm.Builder.bfloatValue(self: *Builder, value: f32)`. The result type is `Allocator.Error!Value`.
  pub fn bfloatValue(self: *Builder, value: f32) Allocator.Error!Value { unreachable; }

  /// Call `std.zig.llvm.Builder.floatConst(self: *Builder, val: f32)`. The result type is `Allocator.Error!Constant`.
  pub fn floatConst(self: *Builder, val: f32) Allocator.Error!Constant { unreachable; }

  /// Call `std.zig.llvm.Builder.floatValue(self: *Builder, value: f32)`. The result type is `Allocator.Error!Value`.
  pub fn floatValue(self: *Builder, value: f32) Allocator.Error!Value { unreachable; }

  /// Call `std.zig.llvm.Builder.doubleConst(self: *Builder, val: f64)`. The result type is `Allocator.Error!Constant`.
  pub fn doubleConst(self: *Builder, val: f64) Allocator.Error!Constant { unreachable; }

  /// Call `std.zig.llvm.Builder.doubleValue(self: *Builder, value: f64)`. The result type is `Allocator.Error!Value`.
  pub fn doubleValue(self: *Builder, value: f64) Allocator.Error!Value { unreachable; }

  /// Call `std.zig.llvm.Builder.fp128Const(self: *Builder, val: f128)`. The result type is `Allocator.Error!Constant`.
  pub fn fp128Const(self: *Builder, val: f128) Allocator.Error!Constant { unreachable; }

  /// Call `std.zig.llvm.Builder.fp128Value(self: *Builder, value: f128)`. The result type is `Allocator.Error!Value`.
  pub fn fp128Value(self: *Builder, value: f128) Allocator.Error!Value { unreachable; }

  /// Call `std.zig.llvm.Builder.x86_fp80Const(self: *Builder, val: f80)`. The result type is `Allocator.Error!Constant`.
  pub fn x86_fp80Const(self: *Builder, val: f80) Allocator.Error!Constant { unreachable; }

  /// Call `std.zig.llvm.Builder.x86_fp80Value(self: *Builder, value: f80)`. The result type is `Allocator.Error!Value`.
  pub fn x86_fp80Value(self: *Builder, value: f80) Allocator.Error!Value { unreachable; }

  /// Call `std.zig.llvm.Builder.ppc_fp128Const(self: *Builder, val: [2]f64)`. The result type is `Allocator.Error!Constant`.
  pub fn ppc_fp128Const(self: *Builder, val: [2]f64) Allocator.Error!Constant { unreachable; }

  /// Call `std.zig.llvm.Builder.ppc_fp128Value(self: *Builder, value: [2]f64)`. The result type is `Allocator.Error!Value`.
  pub fn ppc_fp128Value(self: *Builder, value: [2]f64) Allocator.Error!Value { unreachable; }

  /// Call `std.zig.llvm.Builder.nullConst(self: *Builder, ty: Type)`. The result type is `Allocator.Error!Constant`.
  pub fn nullConst(self: *Builder, ty: Type) Allocator.Error!Constant { unreachable; }

  /// Call `std.zig.llvm.Builder.nullValue(self: *Builder, ty: Type)`. The result type is `Allocator.Error!Value`.
  pub fn nullValue(self: *Builder, ty: Type) Allocator.Error!Value { unreachable; }

  /// Call `std.zig.llvm.Builder.noneConst(self: *Builder, ty: Type)`. The result type is `Allocator.Error!Constant`.
  pub fn noneConst(self: *Builder, ty: Type) Allocator.Error!Constant { unreachable; }

  /// Call `std.zig.llvm.Builder.noneValue(self: *Builder, ty: Type)`. The result type is `Allocator.Error!Value`.
  pub fn noneValue(self: *Builder, ty: Type) Allocator.Error!Value { unreachable; }

  /// Call `std.zig.llvm.Builder.structConst(self: *Builder, ty: Type, vals: []const Constant)`. The result type is `Allocator.Error!Constant`.
  pub fn structConst(self: *Builder, ty: Type, vals: []const Constant) Allocator.Error!Constant { unreachable; }

  /// Call `std.zig.llvm.Builder.structValue(self: *Builder, ty: Type, vals: []const Constant)`. The result type is `Allocator.Error!Value`.
  pub fn structValue(self: *Builder, ty: Type, vals: []const Constant) Allocator.Error!Value { unreachable; }

  /// Call `std.zig.llvm.Builder.arrayConst(self: *Builder, ty: Type, vals: []const Constant)`. The result type is `Allocator.Error!Constant`.
  pub fn arrayConst(self: *Builder, ty: Type, vals: []const Constant) Allocator.Error!Constant { unreachable; }

  /// Call `std.zig.llvm.Builder.arrayValue(self: *Builder, ty: Type, vals: []const Constant)`. The result type is `Allocator.Error!Value`.
  pub fn arrayValue(self: *Builder, ty: Type, vals: []const Constant) Allocator.Error!Value { unreachable; }

  /// Call `std.zig.llvm.Builder.stringConst(self: *Builder, val: String)`. The result type is `Allocator.Error!Constant`.
  pub fn stringConst(self: *Builder, val: String) Allocator.Error!Constant { unreachable; }

  /// Call `std.zig.llvm.Builder.stringValue(self: *Builder, val: String)`. The result type is `Allocator.Error!Value`.
  pub fn stringValue(self: *Builder, val: String) Allocator.Error!Value { unreachable; }

  /// Call `std.zig.llvm.Builder.vectorConst(self: *Builder, ty: Type, vals: []const Constant)`. The result type is `Allocator.Error!Constant`.
  pub fn vectorConst(self: *Builder, ty: Type, vals: []const Constant) Allocator.Error!Constant { unreachable; }

  /// Call `std.zig.llvm.Builder.vectorValue(self: *Builder, ty: Type, vals: []const Constant)`. The result type is `Allocator.Error!Value`.
  pub fn vectorValue(self: *Builder, ty: Type, vals: []const Constant) Allocator.Error!Value { unreachable; }

  /// Call `std.zig.llvm.Builder.splatConst(self: *Builder, ty: Type, val: Constant)`. The result type is `Allocator.Error!Constant`.
  pub fn splatConst(self: *Builder, ty: Type, val: Constant) Allocator.Error!Constant { unreachable; }

  /// Call `std.zig.llvm.Builder.splatValue(self: *Builder, ty: Type, val: Constant)`. The result type is `Allocator.Error!Value`.
  pub fn splatValue(self: *Builder, ty: Type, val: Constant) Allocator.Error!Value { unreachable; }

  /// Call `std.zig.llvm.Builder.zeroInitConst(self: *Builder, ty: Type)`. The result type is `Allocator.Error!Constant`.
  pub fn zeroInitConst(self: *Builder, ty: Type) Allocator.Error!Constant { unreachable; }

  /// Call `std.zig.llvm.Builder.zeroInitValue(self: *Builder, ty: Type)`. The result type is `Allocator.Error!Value`.
  pub fn zeroInitValue(self: *Builder, ty: Type) Allocator.Error!Value { unreachable; }

  /// Call `std.zig.llvm.Builder.undefConst(self: *Builder, ty: Type)`. The result type is `Allocator.Error!Constant`.
  pub fn undefConst(self: *Builder, ty: Type) Allocator.Error!Constant { unreachable; }

  /// Call `std.zig.llvm.Builder.undefValue(self: *Builder, ty: Type)`. The result type is `Allocator.Error!Value`.
  pub fn undefValue(self: *Builder, ty: Type) Allocator.Error!Value { unreachable; }

  /// Call `std.zig.llvm.Builder.poisonConst(self: *Builder, ty: Type)`. The result type is `Allocator.Error!Constant`.
  pub fn poisonConst(self: *Builder, ty: Type) Allocator.Error!Constant { unreachable; }

  /// Call `std.zig.llvm.Builder.poisonValue(self: *Builder, ty: Type)`. The result type is `Allocator.Error!Value`.
  pub fn poisonValue(self: *Builder, ty: Type) Allocator.Error!Value { unreachable; }

  /// Call `std.zig.llvm.Builder.blockAddrConst(self: *Builder, function: Function.Index, block: Function.Block.Index)`. The result type is `Allocator.Error!Constant`.
  pub fn blockAddrConst(self: *Builder, function: Function.Index, block: Function.Block.Index) Allocator.Error!Constant { unreachable; }

  /// Call `std.zig.llvm.Builder.blockAddrValue(self: *Builder, function: Function.Index, block: Function.Block.Index)`. The result type is `Allocator.Error!Value`.
  pub fn blockAddrValue(self: *Builder, function: Function.Index, block: Function.Block.Index) Allocator.Error!Value { unreachable; }

  /// Call `std.zig.llvm.Builder.dsoLocalEquivalentConst(self: *Builder, function: Function.Index)`. The result type is `Allocator.Error!Constant`.
  pub fn dsoLocalEquivalentConst(self: *Builder, function: Function.Index) Allocator.Error!Constant { unreachable; }

  /// Call `std.zig.llvm.Builder.dsoLocalEquivalentValue(self: *Builder, function: Function.Index)`. The result type is `Allocator.Error!Value`.
  pub fn dsoLocalEquivalentValue(self: *Builder, function: Function.Index) Allocator.Error!Value { unreachable; }

  /// Call `std.zig.llvm.Builder.noCfiConst(self: *Builder, function: Function.Index)`. The result type is `Allocator.Error!Constant`.
  pub fn noCfiConst(self: *Builder, function: Function.Index) Allocator.Error!Constant { unreachable; }

  /// Call `std.zig.llvm.Builder.noCfiValue(self: *Builder, function: Function.Index)`. The result type is `Allocator.Error!Value`.
  pub fn noCfiValue(self: *Builder, function: Function.Index) Allocator.Error!Value { unreachable; }

  /// Call `std.zig.llvm.Builder.convConst(self: *Builder, val: Constant, ty: Type)`. The result type is `Allocator.Error!Constant`.
  pub fn convConst(self: *Builder, val: Constant, ty: Type) Allocator.Error!Constant { unreachable; }

  /// Call `std.zig.llvm.Builder.convValue(self: *Builder, val: Constant, ty: Type)`. The result type is `Allocator.Error!Value`.
  pub fn convValue(self: *Builder, val: Constant, ty: Type) Allocator.Error!Value { unreachable; }

  /// Call `std.zig.llvm.Builder.castConst(self: *Builder, tag: Constant.Tag, val: Constant, ty: Type)`. The result type is `Allocator.Error!Constant`.
  pub fn castConst(self: *Builder, tag: Constant.Tag, val: Constant, ty: Type) Allocator.Error!Constant { unreachable; }

  /// Call `std.zig.llvm.Builder.castValue(self: *Builder, tag: Constant.Tag, val: Constant, ty: Type)`. The result type is `Allocator.Error!Value`.
  pub fn castValue(self: *Builder, tag: Constant.Tag, val: Constant, ty: Type) Allocator.Error!Value { unreachable; }

  /// Call `std.zig.llvm.Builder.gepConst(self: *Builder, comptime kind: Constant.GetElementPtr.Kind, ty: Type, base: Constant, inrange: ?u16, indices: []const Constant)`. The result type is `Allocator.Error!Constant`.
  pub fn gepConst(self: *Builder, comptime kind: Constant.GetElementPtr.Kind, ty: Type, base: Constant, inrange: ?u16, indices: []const Constant) Allocator.Error!Constant { unreachable; }

  /// Call `std.zig.llvm.Builder.gepValue(self: *Builder, comptime kind: Constant.GetElementPtr.Kind, ty: Type, base: Constant, inrange: ?u16, indices: []const Constant)`. The result type is `Allocator.Error!Value`.
  pub fn gepValue(self: *Builder, comptime kind: Constant.GetElementPtr.Kind, ty: Type, base: Constant, inrange: ?u16, indices: []const Constant) Allocator.Error!Value { unreachable; }

  /// Call `std.zig.llvm.Builder.binConst(self: *Builder, tag: Constant.Tag, lhs: Constant, rhs: Constant)`. The result type is `Allocator.Error!Constant`.
  pub fn binConst(self: *Builder, tag: Constant.Tag, lhs: Constant, rhs: Constant) Allocator.Error!Constant { unreachable; }

  /// Call `std.zig.llvm.Builder.binValue(self: *Builder, tag: Constant.Tag, lhs: Constant, rhs: Constant)`. The result type is `Allocator.Error!Value`.
  pub fn binValue(self: *Builder, tag: Constant.Tag, lhs: Constant, rhs: Constant) Allocator.Error!Value { unreachable; }

  /// Call `std.zig.llvm.Builder.asmConst(self: *Builder, ty: Type, info: Constant.Assembly.Info, assembly: String, constraints: String)`. The result type is `Allocator.Error!Constant`.
  pub fn asmConst(self: *Builder, ty: Type, info: Constant.Assembly.Info, assembly: String, constraints: String) Allocator.Error!Constant { unreachable; }

  /// Call `std.zig.llvm.Builder.asmValue(self: *Builder, ty: Type, info: Constant.Assembly.Info, assembly: String, constraints: String)`. The result type is `Allocator.Error!Value`.
  pub fn asmValue(self: *Builder, ty: Type, info: Constant.Assembly.Info, assembly: String, constraints: String) Allocator.Error!Value { unreachable; }

  /// The initial "resolved" value of the forward reference is `Alignment.default`.
  pub fn alignmentForwardReference(b: *Builder) Allocator.Error!Alignment.Lazy { unreachable; }

  /// Updates the "resolved" value of the alignment forward reference `fwd_ref` to `value`.
  ///
  /// Asserts that `fwd_ref` is a forward reference, as opposed to a resolved alignment value.
  pub fn resolveAlignmentForwardReference(b: *Builder, fwd_ref: Alignment.Lazy, value: Alignment) void { unreachable; }

  /// Call `std.zig.llvm.Builder.dump(b: *Builder, io: Io)`. The result type is `void`.
  pub fn dump(b: *Builder, io: Io) void { unreachable; }

  /// Call `std.zig.llvm.Builder.printToFilePath(b: *Builder, io: Io, dir: Io.Dir, path: []const u8)`. The result type is `!void`.
  pub fn printToFilePath(b: *Builder, io: Io, dir: Io.Dir, path: []const u8) !void { unreachable; }

  /// Call `std.zig.llvm.Builder.printToFile(b: *Builder, io: Io, file: Io.File, buffer: []u8)`. The result type is `!void`.
  pub fn printToFile(b: *Builder, io: Io, file: Io.File, buffer: []u8) !void { unreachable; }

  /// Call `std.zig.llvm.Builder.print(self: *Builder, w: *Writer)`. The result type is `(Writer.Error || Allocator.Error)!void`.
  pub fn print(self: *Builder, w: *Writer) (Writer.Error || Allocator.Error)!void { unreachable; }

  /// Call `std.zig.llvm.Builder.metadataString(self: *Builder, bytes: []const u8)`. The result type is `Allocator.Error!Metadata.String`.
  pub fn metadataString(self: *Builder, bytes: []const u8) Allocator.Error!Metadata.String { unreachable; }

  /// Call `std.zig.llvm.Builder.metadataStringFromStrtabString(self: *Builder, str: StrtabString)`. The result type is `Allocator.Error!Metadata.String`.
  pub fn metadataStringFromStrtabString(self: *Builder, str: StrtabString) Allocator.Error!Metadata.String { unreachable; }

  /// Call `std.zig.llvm.Builder.metadataStringFmt(self: *Builder, comptime fmt_str: []const u8, fmt_args: anytype)`. The result type is `Allocator.Error!Metadata.String`.
  pub fn metadataStringFmt(self: *Builder, comptime fmt_str: []const u8, fmt_args: anytype) Allocator.Error!Metadata.String { unreachable; }

  /// Call `std.zig.llvm.Builder.metadataStringFmtAssumeCapacity(self: *Builder, comptime fmt_str: []const u8, fmt_args: anytype)`. The result type is `Metadata.String`.
  pub fn metadataStringFmtAssumeCapacity(self: *Builder, comptime fmt_str: []const u8, fmt_args: anytype) Metadata.String { unreachable; }

  /// Call `std.zig.llvm.Builder.trailingMetadataString(self: *Builder)`. The result type is `Allocator.Error!Metadata.String`.
  pub fn trailingMetadataString(self: *Builder) Allocator.Error!Metadata.String { unreachable; }

  /// Call `std.zig.llvm.Builder.trailingMetadataStringAssumeCapacity(self: *Builder)`. The result type is `Metadata.String`.
  pub fn trailingMetadataStringAssumeCapacity(self: *Builder) Metadata.String { unreachable; }

  /// Call `std.zig.llvm.Builder.addNamedMetadata(self: *Builder, name: String, operands: []const Metadata)`. The result type is `Allocator.Error!void`.
  pub fn addNamedMetadata(self: *Builder, name: String, operands: []const Metadata) Allocator.Error!void { unreachable; }

  /// Call `std.zig.llvm.Builder.debugFile(self: *Builder, filename: ?Metadata.String, directory: ?Metadata.String)`. The result type is `Allocator.Error!Metadata`.
  pub fn debugFile(self: *Builder, filename: ?Metadata.String, directory: ?Metadata.String) Allocator.Error!Metadata { unreachable; }

  /// Call `std.zig.llvm.Builder.debugCompileUnit(self: *Builder, file: ?Metadata, producer: ?Metadata.String, enums: ?Metadata, globals: ?Metadata, options: Metadata.CompileUnit.Options)`. The result type is `Allocator.Error!Metadata`.
  pub fn debugCompileUnit(self: *Builder, file: ?Metadata, producer: ?Metadata.String, enums: ?Metadata, globals: ?Metadata, options: Metadata.CompileUnit.Options) Allocator.Error!Metadata { unreachable; }

  /// Call `std.zig.llvm.Builder.debugSubprogram(self: *Builder, file: ?Metadata, name: ?Metadata.String, linkage_name: ?Metadata.String, line: u32, scope_line: u32, ty: ?Metadata, options: Metadata.Subprogram.Options, compile_unit: ?Metadata)`. The result type is `Allocator.Error!Metadata`.
  pub fn debugSubprogram(self: *Builder, file: ?Metadata, name: ?Metadata.String, linkage_name: ?Metadata.String, line: u32, scope_line: u32, ty: ?Metadata, options: Metadata.Subprogram.Options, compile_unit: ?Metadata) Allocator.Error!Metadata { unreachable; }

  /// Call `std.zig.llvm.Builder.debugLexicalBlock(self: *Builder, scope: ?Metadata, file: ?Metadata, line: u32, column: u32)`. The result type is `Allocator.Error!Metadata`.
  pub fn debugLexicalBlock(self: *Builder, scope: ?Metadata, file: ?Metadata, line: u32, column: u32) Allocator.Error!Metadata { unreachable; }

  /// Call `std.zig.llvm.Builder.debugLocation(self: *Builder, line: u32, column: u32, scope: Metadata, inlined_at: ?Metadata)`. The result type is `Allocator.Error!Metadata`.
  pub fn debugLocation(self: *Builder, line: u32, column: u32, scope: Metadata, inlined_at: ?Metadata) Allocator.Error!Metadata { unreachable; }

  /// Call `std.zig.llvm.Builder.debugBoolType(self: *Builder, name: ?Metadata.String, size_in_bits: u64)`. The result type is `Allocator.Error!Metadata`.
  pub fn debugBoolType(self: *Builder, name: ?Metadata.String, size_in_bits: u64) Allocator.Error!Metadata { unreachable; }

  /// Call `std.zig.llvm.Builder.debugUnsignedType(self: *Builder, name: ?Metadata.String, size_in_bits: u64)`. The result type is `Allocator.Error!Metadata`.
  pub fn debugUnsignedType(self: *Builder, name: ?Metadata.String, size_in_bits: u64) Allocator.Error!Metadata { unreachable; }

  /// Call `std.zig.llvm.Builder.debugSignedType(self: *Builder, name: ?Metadata.String, size_in_bits: u64)`. The result type is `Allocator.Error!Metadata`.
  pub fn debugSignedType(self: *Builder, name: ?Metadata.String, size_in_bits: u64) Allocator.Error!Metadata { unreachable; }

  /// Call `std.zig.llvm.Builder.debugFloatType(self: *Builder, name: ?Metadata.String, size_in_bits: u64)`. The result type is `Allocator.Error!Metadata`.
  pub fn debugFloatType(self: *Builder, name: ?Metadata.String, size_in_bits: u64) Allocator.Error!Metadata { unreachable; }

  /// Call `std.zig.llvm.Builder.debugForwardReference(self: *Builder)`. The result type is `Allocator.Error!Metadata`.
  pub fn debugForwardReference(self: *Builder) Allocator.Error!Metadata { unreachable; }

  /// Call `std.zig.llvm.Builder.debugStructType(self: *Builder, name: ?Metadata.String, file: ?Metadata, scope: ?Metadata, line: u32, underlying_type: ?Metadata, size_in_bits: u64, align_in_bits: u64, fields_tuple: ?Metadata)`. The result type is `Allocator.Error!Metadata`.
  pub fn debugStructType(self: *Builder, name: ?Metadata.String, file: ?Metadata, scope: ?Metadata, line: u32, underlying_type: ?Metadata, size_in_bits: u64, align_in_bits: u64, fields_tuple: ?Metadata) Allocator.Error!Metadata { unreachable; }

  /// Call `std.zig.llvm.Builder.debugUnionType(self: *Builder, name: ?Metadata.String, file: ?Metadata, scope: ?Metadata, line: u32, underlying_type: ?Metadata, size_in_bits: u64, align_in_bits: u64, fields_tuple: ?Metadata)`. The result type is `Allocator.Error!Metadata`.
  pub fn debugUnionType(self: *Builder, name: ?Metadata.String, file: ?Metadata, scope: ?Metadata, line: u32, underlying_type: ?Metadata, size_in_bits: u64, align_in_bits: u64, fields_tuple: ?Metadata) Allocator.Error!Metadata { unreachable; }

  /// Call `std.zig.llvm.Builder.debugEnumerationType(self: *Builder, name: ?Metadata.String, file: ?Metadata, scope: ?Metadata, line: u32, underlying_type: ?Metadata, size_in_bits: u64, align_in_bits: u64, fields_tuple: ?Metadata)`. The result type is `Allocator.Error!Metadata`.
  pub fn debugEnumerationType(self: *Builder, name: ?Metadata.String, file: ?Metadata, scope: ?Metadata, line: u32, underlying_type: ?Metadata, size_in_bits: u64, align_in_bits: u64, fields_tuple: ?Metadata) Allocator.Error!Metadata { unreachable; }

  /// Call `std.zig.llvm.Builder.debugArrayType(self: *Builder, name: ?Metadata.String, file: ?Metadata, scope: ?Metadata, line: u32, underlying_type: ?Metadata, size_in_bits: u64, align_in_bits: u64, fields_tuple: ?Metadata)`. The result type is `Allocator.Error!Metadata`.
  pub fn debugArrayType(self: *Builder, name: ?Metadata.String, file: ?Metadata, scope: ?Metadata, line: u32, underlying_type: ?Metadata, size_in_bits: u64, align_in_bits: u64, fields_tuple: ?Metadata) Allocator.Error!Metadata { unreachable; }

  /// Call `std.zig.llvm.Builder.debugVectorType(self: *Builder, name: ?Metadata.String, file: ?Metadata, scope: ?Metadata, line: u32, underlying_type: ?Metadata, size_in_bits: u64, align_in_bits: u64, fields_tuple: ?Metadata)`. The result type is `Allocator.Error!Metadata`.
  pub fn debugVectorType(self: *Builder, name: ?Metadata.String, file: ?Metadata, scope: ?Metadata, line: u32, underlying_type: ?Metadata, size_in_bits: u64, align_in_bits: u64, fields_tuple: ?Metadata) Allocator.Error!Metadata { unreachable; }

  /// Call `std.zig.llvm.Builder.debugPointerType(self: *Builder, name: ?Metadata.String, file: ?Metadata, scope: ?Metadata, line: u32, underlying_type: ?Metadata, size_in_bits: u64, align_in_bits: u64, offset_in_bits: u64)`. The result type is `Allocator.Error!Metadata`.
  pub fn debugPointerType(self: *Builder, name: ?Metadata.String, file: ?Metadata, scope: ?Metadata, line: u32, underlying_type: ?Metadata, size_in_bits: u64, align_in_bits: u64, offset_in_bits: u64) Allocator.Error!Metadata { unreachable; }

  /// Call `std.zig.llvm.Builder.debugMemberType(self: *Builder, name: ?Metadata.String, file: ?Metadata, scope: ?Metadata, line: u32, underlying_type: ?Metadata, size_in_bits: u64, align_in_bits: u64, offset_in_bits: u64)`. The result type is `Allocator.Error!Metadata`.
  pub fn debugMemberType(self: *Builder, name: ?Metadata.String, file: ?Metadata, scope: ?Metadata, line: u32, underlying_type: ?Metadata, size_in_bits: u64, align_in_bits: u64, offset_in_bits: u64) Allocator.Error!Metadata { unreachable; }

  /// Call `std.zig.llvm.Builder.debugTypedefType(self: *Builder, name: ?Metadata.String, file: ?Metadata, scope: ?Metadata, line: u32, underlying_type: ?Metadata, size_in_bits: u64, align_in_bits: u64, offset_in_bits: u64)`. The result type is `Allocator.Error!Metadata`.
  pub fn debugTypedefType(self: *Builder, name: ?Metadata.String, file: ?Metadata, scope: ?Metadata, line: u32, underlying_type: ?Metadata, size_in_bits: u64, align_in_bits: u64, offset_in_bits: u64) Allocator.Error!Metadata { unreachable; }

  /// Call `std.zig.llvm.Builder.debugSubroutineType(self: *Builder, types_tuple: ?Metadata)`. The result type is `Allocator.Error!Metadata`.
  pub fn debugSubroutineType(self: *Builder, types_tuple: ?Metadata) Allocator.Error!Metadata { unreachable; }

  /// Call `std.zig.llvm.Builder.debugEnumerator(self: *Builder, name: ?Metadata.String, unsigned: bool, bit_width: u32, value: std.math.big.int.Const)`. The result type is `Allocator.Error!Metadata`.
  pub fn debugEnumerator(self: *Builder, name: ?Metadata.String, unsigned: bool, bit_width: u32, value: std.math.big.int.Const) Allocator.Error!Metadata { unreachable; }

  /// Call `std.zig.llvm.Builder.debugSubrange(self: *Builder, lower_bound: ?Metadata, count: ?Metadata)`. The result type is `Allocator.Error!Metadata`.
  pub fn debugSubrange(self: *Builder, lower_bound: ?Metadata, count: ?Metadata) Allocator.Error!Metadata { unreachable; }

  /// Call `std.zig.llvm.Builder.debugExpression(self: *Builder, elements: []const u32)`. The result type is `Allocator.Error!Metadata`.
  pub fn debugExpression(self: *Builder, elements: []const u32) Allocator.Error!Metadata { unreachable; }

  /// Call `std.zig.llvm.Builder.metadataTuple(self: *Builder, elements: []const Metadata)`. The result type is `Allocator.Error!Metadata`.
  pub fn metadataTuple(self: *Builder, elements: []const Metadata) Allocator.Error!Metadata { unreachable; }

  /// Call `std.zig.llvm.Builder.metadataTupleOptionals(self: *Builder, elements: []const Metadata.Optional)`. The result type is `Allocator.Error!Metadata`.
  pub fn metadataTupleOptionals(self: *Builder, elements: []const Metadata.Optional) Allocator.Error!Metadata { unreachable; }

  /// Call `std.zig.llvm.Builder.debugLocalVar(self: *Builder, name: ?Metadata.String, file: ?Metadata, scope: ?Metadata, line: u32, ty: ?Metadata)`. The result type is `Allocator.Error!Metadata`.
  pub fn debugLocalVar(self: *Builder, name: ?Metadata.String, file: ?Metadata, scope: ?Metadata, line: u32, ty: ?Metadata) Allocator.Error!Metadata { unreachable; }

  /// Call `std.zig.llvm.Builder.debugParameter(self: *Builder, name: ?Metadata.String, file: ?Metadata, scope: ?Metadata, line: u32, ty: ?Metadata, arg_no: u32)`. The result type is `Allocator.Error!Metadata`.
  pub fn debugParameter(self: *Builder, name: ?Metadata.String, file: ?Metadata, scope: ?Metadata, line: u32, ty: ?Metadata, arg_no: u32) Allocator.Error!Metadata { unreachable; }

  /// Call `std.zig.llvm.Builder.debugGlobalVar(self: *Builder, name: ?Metadata.String, linkage_name: ?Metadata.String, file: ?Metadata, scope: ?Metadata, line: u32, ty: ?Metadata, variable: Variable.Index, options: Metadata.GlobalVar.Options)`. The result type is `Allocator.Error!Metadata`.
  pub fn debugGlobalVar(self: *Builder, name: ?Metadata.String, linkage_name: ?Metadata.String, file: ?Metadata, scope: ?Metadata, line: u32, ty: ?Metadata, variable: Variable.Index, options: Metadata.GlobalVar.Options) Allocator.Error!Metadata { unreachable; }

  /// Call `std.zig.llvm.Builder.debugGlobalVarExpression(self: *Builder, variable: ?Metadata, expression: ?Metadata)`. The result type is `Allocator.Error!Metadata`.
  pub fn debugGlobalVarExpression(self: *Builder, variable: ?Metadata, expression: ?Metadata) Allocator.Error!Metadata { unreachable; }

  /// Call `std.zig.llvm.Builder.metadataConstant(self: *Builder, value: Constant)`. The result type is `Allocator.Error!Metadata`.
  pub fn metadataConstant(self: *Builder, value: Constant) Allocator.Error!Metadata { unreachable; }

  /// Resolves the given forward reference to the given value (which is not itself a forward
  /// reference). If the forward reference is already resolved, its target is replaced.
  pub fn resolveDebugForwardReference(self: *Builder, fwd_ref: Metadata, value: Metadata) void { unreachable; }

  /// Call `std.zig.llvm.Builder.debugCompileUnitAssumeCapacity(self: *Builder, file: ?Metadata, producer: ?Metadata.String, enums: ?Metadata, globals: ?Metadata, options: Metadata.CompileUnit.Options)`. The result type is `Metadata`.
  pub fn debugCompileUnitAssumeCapacity(self: *Builder, file: ?Metadata, producer: ?Metadata.String, enums: ?Metadata, globals: ?Metadata, options: Metadata.CompileUnit.Options) Metadata { unreachable; }

  /// The `std.zig.llvm.Builder.Producer` struct in `std.zig.llvm.Builder`.
  pub const Producer = struct {

    /// Field of `std.zig.llvm.Builder.Producer` with type `[]const u8`.
    name: []const u8,

    /// Field of `std.zig.llvm.Builder.Producer` with type `std.SemanticVersion`.
    version: std.SemanticVersion,
  };

  /// Call `std.zig.llvm.Builder.toBitcode(self: *Builder, allocator: Allocator, producer: Producer)`. The result type is `bitcode_writer.Error![]const u32`.
  pub fn toBitcode(self: *Builder, allocator: Allocator, producer: Producer) bitcode_writer.Error![]const u32 { unreachable; }
};

const std = @import("std");

/// Access `std.dwarf.TAG` after `const std = @import("std");`.
pub const TAG = struct {

  /// Use `std.dwarf.TAG.padding` from `std.dwarf.TAG`. Defined as `0x00`.
  pub const padding = 0x00;

  /// Use `std.dwarf.TAG.array_type` from `std.dwarf.TAG`. Defined as `0x01`.
  pub const array_type = 0x01;

  /// Use `std.dwarf.TAG.class_type` from `std.dwarf.TAG`. Defined as `0x02`.
  pub const class_type = 0x02;

  /// Use `std.dwarf.TAG.entry_point` from `std.dwarf.TAG`. Defined as `0x03`.
  pub const entry_point = 0x03;

  /// Use `std.dwarf.TAG.enumeration_type` from `std.dwarf.TAG`. Defined as `0x04`.
  pub const enumeration_type = 0x04;

  /// Use `std.dwarf.TAG.formal_parameter` from `std.dwarf.TAG`. Defined as `0x05`.
  pub const formal_parameter = 0x05;

  /// Use `std.dwarf.TAG.imported_declaration` from `std.dwarf.TAG`. Defined as `0x08`.
  pub const imported_declaration = 0x08;

  /// Use `std.dwarf.TAG.label` from `std.dwarf.TAG`. Defined as `0x0a`.
  pub const label = 0x0a;

  /// Use `std.dwarf.TAG.lexical_block` from `std.dwarf.TAG`. Defined as `0x0b`.
  pub const lexical_block = 0x0b;

  /// Use `std.dwarf.TAG.member` from `std.dwarf.TAG`. Defined as `0x0d`.
  pub const member = 0x0d;

  /// Use `std.dwarf.TAG.pointer_type` from `std.dwarf.TAG`. Defined as `0x0f`.
  pub const pointer_type = 0x0f;

  /// Use `std.dwarf.TAG.reference_type` from `std.dwarf.TAG`. Defined as `0x10`.
  pub const reference_type = 0x10;

  /// Use `std.dwarf.TAG.compile_unit` from `std.dwarf.TAG`. Defined as `0x11`.
  pub const compile_unit = 0x11;

  /// Use `std.dwarf.TAG.string_type` from `std.dwarf.TAG`. Defined as `0x12`.
  pub const string_type = 0x12;

  /// Use `std.dwarf.TAG.structure_type` from `std.dwarf.TAG`. Defined as `0x13`.
  pub const structure_type = 0x13;

  /// Use `std.dwarf.TAG.subroutine` from `std.dwarf.TAG`. Defined as `0x14`.
  pub const subroutine = 0x14;

  /// Use `std.dwarf.TAG.subroutine_type` from `std.dwarf.TAG`. Defined as `0x15`.
  pub const subroutine_type = 0x15;

  /// Use `std.dwarf.TAG.typedef` from `std.dwarf.TAG`. Defined as `0x16`.
  pub const typedef = 0x16;

  /// Use `std.dwarf.TAG.union_type` from `std.dwarf.TAG`. Defined as `0x17`.
  pub const union_type = 0x17;

  /// Use `std.dwarf.TAG.unspecified_parameters` from `std.dwarf.TAG`. Defined as `0x18`.
  pub const unspecified_parameters = 0x18;

  /// Use `std.dwarf.TAG.variant` from `std.dwarf.TAG`. Defined as `0x19`.
  pub const variant = 0x19;

  /// Use `std.dwarf.TAG.common_block` from `std.dwarf.TAG`. Defined as `0x1a`.
  pub const common_block = 0x1a;

  /// Use `std.dwarf.TAG.common_inclusion` from `std.dwarf.TAG`. Defined as `0x1b`.
  pub const common_inclusion = 0x1b;

  /// Use `std.dwarf.TAG.inheritance` from `std.dwarf.TAG`. Defined as `0x1c`.
  pub const inheritance = 0x1c;

  /// Use `std.dwarf.TAG.inlined_subroutine` from `std.dwarf.TAG`. Defined as `0x1d`.
  pub const inlined_subroutine = 0x1d;

  /// Use `std.dwarf.TAG.module` from `std.dwarf.TAG`. Defined as `0x1e`.
  pub const module = 0x1e;

  /// Use `std.dwarf.TAG.ptr_to_member_type` from `std.dwarf.TAG`. Defined as `0x1f`.
  pub const ptr_to_member_type = 0x1f;

  /// Use `std.dwarf.TAG.set_type` from `std.dwarf.TAG`. Defined as `0x20`.
  pub const set_type = 0x20;

  /// Use `std.dwarf.TAG.subrange_type` from `std.dwarf.TAG`. Defined as `0x21`.
  pub const subrange_type = 0x21;

  /// Use `std.dwarf.TAG.with_stmt` from `std.dwarf.TAG`. Defined as `0x22`.
  pub const with_stmt = 0x22;

  /// Use `std.dwarf.TAG.access_declaration` from `std.dwarf.TAG`. Defined as `0x23`.
  pub const access_declaration = 0x23;

  /// Use `std.dwarf.TAG.base_type` from `std.dwarf.TAG`. Defined as `0x24`.
  pub const base_type = 0x24;

  /// Use `std.dwarf.TAG.catch_block` from `std.dwarf.TAG`. Defined as `0x25`.
  pub const catch_block = 0x25;

  /// Use `std.dwarf.TAG.const_type` from `std.dwarf.TAG`. Defined as `0x26`.
  pub const const_type = 0x26;

  /// Use `std.dwarf.TAG.constant` from `std.dwarf.TAG`. Defined as `0x27`.
  pub const constant = 0x27;

  /// Use `std.dwarf.TAG.enumerator` from `std.dwarf.TAG`. Defined as `0x28`.
  pub const enumerator = 0x28;

  /// Use `std.dwarf.TAG.file_type` from `std.dwarf.TAG`. Defined as `0x29`.
  pub const file_type = 0x29;

  /// Use `std.dwarf.TAG.friend` from `std.dwarf.TAG`. Defined as `0x2a`.
  pub const friend = 0x2a;

  /// Use `std.dwarf.TAG.namelist` from `std.dwarf.TAG`. Defined as `0x2b`.
  pub const namelist = 0x2b;

  /// Use `std.dwarf.TAG.namelist_item` from `std.dwarf.TAG`. Defined as `0x2c`.
  pub const namelist_item = 0x2c;

  /// Use `std.dwarf.TAG.packed_type` from `std.dwarf.TAG`. Defined as `0x2d`.
  pub const packed_type = 0x2d;

  /// Use `std.dwarf.TAG.subprogram` from `std.dwarf.TAG`. Defined as `0x2e`.
  pub const subprogram = 0x2e;

  /// Use `std.dwarf.TAG.template_type_parameter` from `std.dwarf.TAG`. Defined as `0x2f`.
  pub const template_type_parameter = 0x2f;

  /// Use `std.dwarf.TAG.template_value_parameter` from `std.dwarf.TAG`. Defined as `0x30`.
  pub const template_value_parameter = 0x30;

  /// Use `std.dwarf.TAG.thrown_type` from `std.dwarf.TAG`. Defined as `0x31`.
  pub const thrown_type = 0x31;

  /// Use `std.dwarf.TAG.try_block` from `std.dwarf.TAG`. Defined as `0x32`.
  pub const try_block = 0x32;

  /// Use `std.dwarf.TAG.variant_part` from `std.dwarf.TAG`. Defined as `0x33`.
  pub const variant_part = 0x33;

  /// Use `std.dwarf.TAG.variable` from `std.dwarf.TAG`. Defined as `0x34`.
  pub const variable = 0x34;

  /// Use `std.dwarf.TAG.volatile_type` from `std.dwarf.TAG`. Defined as `0x35`.
  pub const volatile_type = 0x35;

  /// Use `std.dwarf.TAG.dwarf_procedure` from `std.dwarf.TAG`. Defined as `0x36`.
  pub const dwarf_procedure = 0x36;

  /// Use `std.dwarf.TAG.restrict_type` from `std.dwarf.TAG`. Defined as `0x37`.
  pub const restrict_type = 0x37;

  /// Use `std.dwarf.TAG.interface_type` from `std.dwarf.TAG`. Defined as `0x38`.
  pub const interface_type = 0x38;

  /// Use `std.dwarf.TAG.namespace` from `std.dwarf.TAG`. Defined as `0x39`.
  pub const namespace = 0x39;

  /// Use `std.dwarf.TAG.imported_module` from `std.dwarf.TAG`. Defined as `0x3a`.
  pub const imported_module = 0x3a;

  /// Use `std.dwarf.TAG.unspecified_type` from `std.dwarf.TAG`. Defined as `0x3b`.
  pub const unspecified_type = 0x3b;

  /// Use `std.dwarf.TAG.partial_unit` from `std.dwarf.TAG`. Defined as `0x3c`.
  pub const partial_unit = 0x3c;

  /// Use `std.dwarf.TAG.imported_unit` from `std.dwarf.TAG`. Defined as `0x3d`.
  pub const imported_unit = 0x3d;

  /// Use `std.dwarf.TAG.condition` from `std.dwarf.TAG`. Defined as `0x3f`.
  pub const condition = 0x3f;

  /// Use `std.dwarf.TAG.shared_type` from `std.dwarf.TAG`. Defined as `0x40`.
  pub const shared_type = 0x40;

  /// Use `std.dwarf.TAG.type_unit` from `std.dwarf.TAG`. Defined as `0x41`.
  pub const type_unit = 0x41;

  /// Use `std.dwarf.TAG.rvalue_reference_type` from `std.dwarf.TAG`. Defined as `0x42`.
  pub const rvalue_reference_type = 0x42;

  /// Use `std.dwarf.TAG.template_alias` from `std.dwarf.TAG`. Defined as `0x43`.
  pub const template_alias = 0x43;

  /// Use `std.dwarf.TAG.coarray_type` from `std.dwarf.TAG`. Defined as `0x44`.
  pub const coarray_type = 0x44;

  /// Use `std.dwarf.TAG.generic_subrange` from `std.dwarf.TAG`. Defined as `0x45`.
  pub const generic_subrange = 0x45;

  /// Use `std.dwarf.TAG.dynamic_type` from `std.dwarf.TAG`. Defined as `0x46`.
  pub const dynamic_type = 0x46;

  /// Use `std.dwarf.TAG.atomic_type` from `std.dwarf.TAG`. Defined as `0x47`.
  pub const atomic_type = 0x47;

  /// Use `std.dwarf.TAG.call_site` from `std.dwarf.TAG`. Defined as `0x48`.
  pub const call_site = 0x48;

  /// Use `std.dwarf.TAG.call_site_parameter` from `std.dwarf.TAG`. Defined as `0x49`.
  pub const call_site_parameter = 0x49;

  /// Use `std.dwarf.TAG.skeleton_unit` from `std.dwarf.TAG`. Defined as `0x4a`.
  pub const skeleton_unit = 0x4a;

  /// Use `std.dwarf.TAG.immutable_type` from `std.dwarf.TAG`. Defined as `0x4b`.
  pub const immutable_type = 0x4b;

  /// Use `std.dwarf.TAG.lo_user` from `std.dwarf.TAG`. Defined as `0x4080`.
  pub const lo_user = 0x4080;

  /// Use `std.dwarf.TAG.hi_user` from `std.dwarf.TAG`. Defined as `0xffff`.
  pub const hi_user = 0xffff;

  /// Use `std.dwarf.TAG.MIPS_loop` from `std.dwarf.TAG`. Defined as `0x4081`.
  pub const MIPS_loop = 0x4081;

  /// Use `std.dwarf.TAG.HP_array_descriptor` from `std.dwarf.TAG`. Defined as `0x4090`.
  pub const HP_array_descriptor = 0x4090;

  /// Use `std.dwarf.TAG.HP_Bliss_field` from `std.dwarf.TAG`. Defined as `0x4091`.
  pub const HP_Bliss_field = 0x4091;

  /// Use `std.dwarf.TAG.HP_Bliss_field_set` from `std.dwarf.TAG`. Defined as `0x4092`.
  pub const HP_Bliss_field_set = 0x4092;

  /// Use `std.dwarf.TAG.format_label` from `std.dwarf.TAG`. See `TAG.zig` for the target-specific definition.
  pub const format_label = undefined;

  /// Use `std.dwarf.TAG.function_template` from `std.dwarf.TAG`. See `TAG.zig` for the target-specific definition.
  pub const function_template = undefined;

  /// Use `std.dwarf.TAG.class_template` from `std.dwarf.TAG`. See `TAG.zig` for the target-specific definition.
  pub const class_template = undefined;

  /// Use `std.dwarf.TAG.GNU_BINCL` from `std.dwarf.TAG`. Defined as `0x4104`.
  pub const GNU_BINCL = 0x4104;

  /// Use `std.dwarf.TAG.GNU_EINCL` from `std.dwarf.TAG`. Defined as `0x4105`.
  pub const GNU_EINCL = 0x4105;

  /// Use `std.dwarf.TAG.GNU_template_template_param` from `std.dwarf.TAG`. Defined as `0x4106`.
  pub const GNU_template_template_param = 0x4106;

  /// Use `std.dwarf.TAG.GNU_template_parameter_pack` from `std.dwarf.TAG`. Defined as `0x4107`.
  pub const GNU_template_parameter_pack = 0x4107;

  /// Use `std.dwarf.TAG.GNU_formal_parameter_pack` from `std.dwarf.TAG`. Defined as `0x4108`.
  pub const GNU_formal_parameter_pack = 0x4108;

  /// Use `std.dwarf.TAG.GNU_call_site` from `std.dwarf.TAG`. Defined as `0x4109`.
  pub const GNU_call_site = 0x4109;

  /// Use `std.dwarf.TAG.GNU_call_site_parameter` from `std.dwarf.TAG`. Defined as `0x410a`.
  pub const GNU_call_site_parameter = 0x410a;

  /// Use `std.dwarf.TAG.upc_shared_type` from `std.dwarf.TAG`. Defined as `0x8765`.
  pub const upc_shared_type = 0x8765;

  /// Use `std.dwarf.TAG.upc_strict_type` from `std.dwarf.TAG`. Defined as `0x8766`.
  pub const upc_strict_type = 0x8766;

  /// Use `std.dwarf.TAG.upc_relaxed_type` from `std.dwarf.TAG`. Defined as `0x8767`.
  pub const upc_relaxed_type = 0x8767;

  /// Use `std.dwarf.TAG.PGI_kanji_type` from `std.dwarf.TAG`. Defined as `0xA000`.
  pub const PGI_kanji_type = 0xA000;

  /// Use `std.dwarf.TAG.PGI_interface_block` from `std.dwarf.TAG`. Defined as `0xA020`.
  pub const PGI_interface_block = 0xA020;

  /// Use `std.dwarf.TAG.ZIG_padding` from `std.dwarf.TAG`. Defined as `0xfdb1`.
  pub const ZIG_padding = 0xfdb1;

  /// Use `std.dwarf.TAG.ZIG_comptime_value` from `std.dwarf.TAG`. Defined as `0xfdb2`.
  pub const ZIG_comptime_value = 0xfdb2;

  /// Use `std.dwarf.TAG.ZIG_lost_declaration` from `std.dwarf.TAG`. Defined as `0xfdb3`.
  pub const ZIG_lost_declaration = 0xfdb3;
};

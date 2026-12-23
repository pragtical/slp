const std = @import("std");

/// Access `std.dwarf.AT` after `const std = @import("std");`.
pub const AT = struct {

  /// Use `std.dwarf.AT.sibling` from `std.dwarf.AT`. Defined as `0x01`.
  pub const sibling = 0x01;

  /// Use `std.dwarf.AT.location` from `std.dwarf.AT`. Defined as `0x02`.
  pub const location = 0x02;

  /// Use `std.dwarf.AT.name` from `std.dwarf.AT`. Defined as `0x03`.
  pub const name = 0x03;

  /// Use `std.dwarf.AT.ordering` from `std.dwarf.AT`. Defined as `0x09`.
  pub const ordering = 0x09;

  /// Use `std.dwarf.AT.subscr_data` from `std.dwarf.AT`. Defined as `0x0a`.
  pub const subscr_data = 0x0a;

  /// Use `std.dwarf.AT.byte_size` from `std.dwarf.AT`. Defined as `0x0b`.
  pub const byte_size = 0x0b;

  /// Use `std.dwarf.AT.bit_offset` from `std.dwarf.AT`. Defined as `0x0c`.
  pub const bit_offset = 0x0c;

  /// Use `std.dwarf.AT.bit_size` from `std.dwarf.AT`. Defined as `0x0d`.
  pub const bit_size = 0x0d;

  /// Use `std.dwarf.AT.element_list` from `std.dwarf.AT`. Defined as `0x0f`.
  pub const element_list = 0x0f;

  /// Use `std.dwarf.AT.stmt_list` from `std.dwarf.AT`. Defined as `0x10`.
  pub const stmt_list = 0x10;

  /// Use `std.dwarf.AT.low_pc` from `std.dwarf.AT`. Defined as `0x11`.
  pub const low_pc = 0x11;

  /// Use `std.dwarf.AT.high_pc` from `std.dwarf.AT`. Defined as `0x12`.
  pub const high_pc = 0x12;

  /// Use `std.dwarf.AT.language` from `std.dwarf.AT`. Defined as `0x13`.
  pub const language = 0x13;

  /// Use `std.dwarf.AT.member` from `std.dwarf.AT`. Defined as `0x14`.
  pub const member = 0x14;

  /// Use `std.dwarf.AT.discr` from `std.dwarf.AT`. Defined as `0x15`.
  pub const discr = 0x15;

  /// Use `std.dwarf.AT.discr_value` from `std.dwarf.AT`. Defined as `0x16`.
  pub const discr_value = 0x16;

  /// Use `std.dwarf.AT.visibility` from `std.dwarf.AT`. Defined as `0x17`.
  pub const visibility = 0x17;

  /// Use `std.dwarf.AT.import` from `std.dwarf.AT`. Defined as `0x18`.
  pub const import = 0x18;

  /// Use `std.dwarf.AT.string_length` from `std.dwarf.AT`. Defined as `0x19`.
  pub const string_length = 0x19;

  /// Use `std.dwarf.AT.common_reference` from `std.dwarf.AT`. Defined as `0x1a`.
  pub const common_reference = 0x1a;

  /// Use `std.dwarf.AT.comp_dir` from `std.dwarf.AT`. Defined as `0x1b`.
  pub const comp_dir = 0x1b;

  /// Use `std.dwarf.AT.const_value` from `std.dwarf.AT`. Defined as `0x1c`.
  pub const const_value = 0x1c;

  /// Use `std.dwarf.AT.containing_type` from `std.dwarf.AT`. Defined as `0x1d`.
  pub const containing_type = 0x1d;

  /// Use `std.dwarf.AT.default_value` from `std.dwarf.AT`. Defined as `0x1e`.
  pub const default_value = 0x1e;

  /// Use `std.dwarf.AT.is_optional` from `std.dwarf.AT`. Defined as `0x21`.
  pub const is_optional = 0x21;

  /// Use `std.dwarf.AT.lower_bound` from `std.dwarf.AT`. Defined as `0x22`.
  pub const lower_bound = 0x22;

  /// Use `std.dwarf.AT.producer` from `std.dwarf.AT`. Defined as `0x25`.
  pub const producer = 0x25;

  /// Use `std.dwarf.AT.prototyped` from `std.dwarf.AT`. Defined as `0x27`.
  pub const prototyped = 0x27;

  /// Use `std.dwarf.AT.return_addr` from `std.dwarf.AT`. Defined as `0x2a`.
  pub const return_addr = 0x2a;

  /// Use `std.dwarf.AT.start_scope` from `std.dwarf.AT`. Defined as `0x2c`.
  pub const start_scope = 0x2c;

  /// Use `std.dwarf.AT.bit_stride` from `std.dwarf.AT`. Defined as `0x2e`.
  pub const bit_stride = 0x2e;

  /// Use `std.dwarf.AT.upper_bound` from `std.dwarf.AT`. Defined as `0x2f`.
  pub const upper_bound = 0x2f;

  /// Use `std.dwarf.AT.abstract_origin` from `std.dwarf.AT`. Defined as `0x31`.
  pub const abstract_origin = 0x31;

  /// Use `std.dwarf.AT.accessibility` from `std.dwarf.AT`. Defined as `0x32`.
  pub const accessibility = 0x32;

  /// Use `std.dwarf.AT.address_class` from `std.dwarf.AT`. Defined as `0x33`.
  pub const address_class = 0x33;

  /// Use `std.dwarf.AT.artificial` from `std.dwarf.AT`. Defined as `0x34`.
  pub const artificial = 0x34;

  /// Use `std.dwarf.AT.base_types` from `std.dwarf.AT`. Defined as `0x35`.
  pub const base_types = 0x35;

  /// Use `std.dwarf.AT.calling_convention` from `std.dwarf.AT`. Defined as `0x36`.
  pub const calling_convention = 0x36;

  /// Use `std.dwarf.AT.count` from `std.dwarf.AT`. Defined as `0x37`.
  pub const count = 0x37;

  /// Use `std.dwarf.AT.data_member_location` from `std.dwarf.AT`. Defined as `0x38`.
  pub const data_member_location = 0x38;

  /// Use `std.dwarf.AT.decl_column` from `std.dwarf.AT`. Defined as `0x39`.
  pub const decl_column = 0x39;

  /// Use `std.dwarf.AT.decl_file` from `std.dwarf.AT`. Defined as `0x3a`.
  pub const decl_file = 0x3a;

  /// Use `std.dwarf.AT.decl_line` from `std.dwarf.AT`. Defined as `0x3b`.
  pub const decl_line = 0x3b;

  /// Use `std.dwarf.AT.declaration` from `std.dwarf.AT`. Defined as `0x3c`.
  pub const declaration = 0x3c;

  /// Use `std.dwarf.AT.discr_list` from `std.dwarf.AT`. Defined as `0x3d`.
  pub const discr_list = 0x3d;

  /// Use `std.dwarf.AT.encoding` from `std.dwarf.AT`. Defined as `0x3e`.
  pub const encoding = 0x3e;

  /// Use `std.dwarf.AT.external` from `std.dwarf.AT`. Defined as `0x3f`.
  pub const external = 0x3f;

  /// Use `std.dwarf.AT.frame_base` from `std.dwarf.AT`. Defined as `0x40`.
  pub const frame_base = 0x40;

  /// Use `std.dwarf.AT.friend` from `std.dwarf.AT`. Defined as `0x41`.
  pub const friend = 0x41;

  /// Use `std.dwarf.AT.identifier_case` from `std.dwarf.AT`. Defined as `0x42`.
  pub const identifier_case = 0x42;

  /// Use `std.dwarf.AT.macro_info` from `std.dwarf.AT`. Defined as `0x43`.
  pub const macro_info = 0x43;

  /// Use `std.dwarf.AT.namelist_items` from `std.dwarf.AT`. Defined as `0x44`.
  pub const namelist_items = 0x44;

  /// Use `std.dwarf.AT.priority` from `std.dwarf.AT`. Defined as `0x45`.
  pub const priority = 0x45;

  /// Use `std.dwarf.AT.segment` from `std.dwarf.AT`. Defined as `0x46`.
  pub const segment = 0x46;

  /// Use `std.dwarf.AT.specification` from `std.dwarf.AT`. Defined as `0x47`.
  pub const specification = 0x47;

  /// Use `std.dwarf.AT.static_link` from `std.dwarf.AT`. Defined as `0x48`.
  pub const static_link = 0x48;

  /// Use `std.dwarf.AT.use_location` from `std.dwarf.AT`. Defined as `0x4a`.
  pub const use_location = 0x4a;

  /// Use `std.dwarf.AT.variable_parameter` from `std.dwarf.AT`. Defined as `0x4b`.
  pub const variable_parameter = 0x4b;

  /// Use `std.dwarf.AT.virtuality` from `std.dwarf.AT`. Defined as `0x4c`.
  pub const virtuality = 0x4c;

  /// Use `std.dwarf.AT.vtable_elem_location` from `std.dwarf.AT`. Defined as `0x4d`.
  pub const vtable_elem_location = 0x4d;

  /// Use `std.dwarf.AT.allocated` from `std.dwarf.AT`. Defined as `0x4e`.
  pub const allocated = 0x4e;

  /// Use `std.dwarf.AT.associated` from `std.dwarf.AT`. Defined as `0x4f`.
  pub const associated = 0x4f;

  /// Use `std.dwarf.AT.data_location` from `std.dwarf.AT`. Defined as `0x50`.
  pub const data_location = 0x50;

  /// Use `std.dwarf.AT.byte_stride` from `std.dwarf.AT`. Defined as `0x51`.
  pub const byte_stride = 0x51;

  /// Use `std.dwarf.AT.entry_pc` from `std.dwarf.AT`. Defined as `0x52`.
  pub const entry_pc = 0x52;

  /// Use `std.dwarf.AT.use_UTF8` from `std.dwarf.AT`. Defined as `0x53`.
  pub const use_UTF8 = 0x53;

  /// Use `std.dwarf.AT.extension` from `std.dwarf.AT`. Defined as `0x54`.
  pub const extension = 0x54;

  /// Use `std.dwarf.AT.ranges` from `std.dwarf.AT`. Defined as `0x55`.
  pub const ranges = 0x55;

  /// Use `std.dwarf.AT.trampoline` from `std.dwarf.AT`. Defined as `0x56`.
  pub const trampoline = 0x56;

  /// Use `std.dwarf.AT.call_column` from `std.dwarf.AT`. Defined as `0x57`.
  pub const call_column = 0x57;

  /// Use `std.dwarf.AT.call_file` from `std.dwarf.AT`. Defined as `0x58`.
  pub const call_file = 0x58;

  /// Use `std.dwarf.AT.call_line` from `std.dwarf.AT`. Defined as `0x59`.
  pub const call_line = 0x59;

  /// Use `std.dwarf.AT.description` from `std.dwarf.AT`. Defined as `0x5a`.
  pub const description = 0x5a;

  /// Use `std.dwarf.AT.binary_scale` from `std.dwarf.AT`. Defined as `0x5b`.
  pub const binary_scale = 0x5b;

  /// Use `std.dwarf.AT.decimal_scale` from `std.dwarf.AT`. Defined as `0x5c`.
  pub const decimal_scale = 0x5c;

  /// Use `std.dwarf.AT.small` from `std.dwarf.AT`. Defined as `0x5d`.
  pub const small = 0x5d;

  /// Use `std.dwarf.AT.decimal_sign` from `std.dwarf.AT`. Defined as `0x5e`.
  pub const decimal_sign = 0x5e;

  /// Use `std.dwarf.AT.digit_count` from `std.dwarf.AT`. Defined as `0x5f`.
  pub const digit_count = 0x5f;

  /// Use `std.dwarf.AT.picture_string` from `std.dwarf.AT`. Defined as `0x60`.
  pub const picture_string = 0x60;

  /// Use `std.dwarf.AT.mutable` from `std.dwarf.AT`. Defined as `0x61`.
  pub const mutable = 0x61;

  /// Use `std.dwarf.AT.threads_scaled` from `std.dwarf.AT`. Defined as `0x62`.
  pub const threads_scaled = 0x62;

  /// Use `std.dwarf.AT.explicit` from `std.dwarf.AT`. Defined as `0x63`.
  pub const explicit = 0x63;

  /// Use `std.dwarf.AT.object_pointer` from `std.dwarf.AT`. Defined as `0x64`.
  pub const object_pointer = 0x64;

  /// Use `std.dwarf.AT.endianity` from `std.dwarf.AT`. Defined as `0x65`.
  pub const endianity = 0x65;

  /// Use `std.dwarf.AT.elemental` from `std.dwarf.AT`. Defined as `0x66`.
  pub const elemental = 0x66;

  /// Use `std.dwarf.AT.pure` from `std.dwarf.AT`. Defined as `0x67`.
  pub const pure = 0x67;

  /// Use `std.dwarf.AT.recursive` from `std.dwarf.AT`. Defined as `0x68`.
  pub const recursive = 0x68;

  /// Use `std.dwarf.AT.signature` from `std.dwarf.AT`. Defined as `0x69`.
  pub const signature = 0x69;

  /// Use `std.dwarf.AT.main_subprogram` from `std.dwarf.AT`. Defined as `0x6a`.
  pub const main_subprogram = 0x6a;

  /// Use `std.dwarf.AT.data_bit_offset` from `std.dwarf.AT`. Defined as `0x6b`.
  pub const data_bit_offset = 0x6b;

  /// Use `std.dwarf.AT.const_expr` from `std.dwarf.AT`. Defined as `0x6c`.
  pub const const_expr = 0x6c;

  /// Use `std.dwarf.AT.enum_class` from `std.dwarf.AT`. Defined as `0x6d`.
  pub const enum_class = 0x6d;

  /// Use `std.dwarf.AT.linkage_name` from `std.dwarf.AT`. Defined as `0x6e`.
  pub const linkage_name = 0x6e;

  /// Use `std.dwarf.AT.string_length_bit_size` from `std.dwarf.AT`. Defined as `0x6f`.
  pub const string_length_bit_size = 0x6f;

  /// Use `std.dwarf.AT.string_length_byte_size` from `std.dwarf.AT`. Defined as `0x70`.
  pub const string_length_byte_size = 0x70;

  /// Use `std.dwarf.AT.rank` from `std.dwarf.AT`. Defined as `0x71`.
  pub const rank = 0x71;

  /// Use `std.dwarf.AT.str_offsets_base` from `std.dwarf.AT`. Defined as `0x72`.
  pub const str_offsets_base = 0x72;

  /// Use `std.dwarf.AT.addr_base` from `std.dwarf.AT`. Defined as `0x73`.
  pub const addr_base = 0x73;

  /// Use `std.dwarf.AT.rnglists_base` from `std.dwarf.AT`. Defined as `0x74`.
  pub const rnglists_base = 0x74;

  /// Use `std.dwarf.AT.dwo_name` from `std.dwarf.AT`. Defined as `0x76`.
  pub const dwo_name = 0x76;

  /// Use `std.dwarf.AT.reference` from `std.dwarf.AT`. Defined as `0x77`.
  pub const reference = 0x77;

  /// Use `std.dwarf.AT.rvalue_reference` from `std.dwarf.AT`. Defined as `0x78`.
  pub const rvalue_reference = 0x78;

  /// Use `std.dwarf.AT.macros` from `std.dwarf.AT`. Defined as `0x79`.
  pub const macros = 0x79;

  /// Use `std.dwarf.AT.call_all_calls` from `std.dwarf.AT`. Defined as `0x7a`.
  pub const call_all_calls = 0x7a;

  /// Use `std.dwarf.AT.call_all_source_calls` from `std.dwarf.AT`. Defined as `0x7b`.
  pub const call_all_source_calls = 0x7b;

  /// Use `std.dwarf.AT.call_all_tail_calls` from `std.dwarf.AT`. Defined as `0x7c`.
  pub const call_all_tail_calls = 0x7c;

  /// Use `std.dwarf.AT.call_return_pc` from `std.dwarf.AT`. Defined as `0x7d`.
  pub const call_return_pc = 0x7d;

  /// Use `std.dwarf.AT.call_value` from `std.dwarf.AT`. Defined as `0x7e`.
  pub const call_value = 0x7e;

  /// Use `std.dwarf.AT.call_origin` from `std.dwarf.AT`. Defined as `0x7f`.
  pub const call_origin = 0x7f;

  /// Use `std.dwarf.AT.call_parameter` from `std.dwarf.AT`. Defined as `0x80`.
  pub const call_parameter = 0x80;

  /// Use `std.dwarf.AT.call_pc` from `std.dwarf.AT`. Defined as `0x81`.
  pub const call_pc = 0x81;

  /// Use `std.dwarf.AT.call_tail_call` from `std.dwarf.AT`. Defined as `0x82`.
  pub const call_tail_call = 0x82;

  /// Use `std.dwarf.AT.call_target` from `std.dwarf.AT`. Defined as `0x83`.
  pub const call_target = 0x83;

  /// Use `std.dwarf.AT.call_target_clobbered` from `std.dwarf.AT`. Defined as `0x84`.
  pub const call_target_clobbered = 0x84;

  /// Use `std.dwarf.AT.call_data_location` from `std.dwarf.AT`. Defined as `0x85`.
  pub const call_data_location = 0x85;

  /// Use `std.dwarf.AT.call_data_value` from `std.dwarf.AT`. Defined as `0x86`.
  pub const call_data_value = 0x86;

  /// Use `std.dwarf.AT.alignment` from `std.dwarf.AT`. Defined as `0x88`.
  pub const alignment = 0x88;

  /// Use `std.dwarf.AT.export_symbols` from `std.dwarf.AT`. Defined as `0x89`.
  pub const export_symbols = 0x89;

  /// Use `std.dwarf.AT.deleted` from `std.dwarf.AT`. Defined as `0x8a`.
  pub const deleted = 0x8a;

  /// Use `std.dwarf.AT.defaulted` from `std.dwarf.AT`. Defined as `0x8b`.
  pub const defaulted = 0x8b;

  /// Use `std.dwarf.AT.loclists_base` from `std.dwarf.AT`. Defined as `0x8c`.
  pub const loclists_base = 0x8c;

  /// Use `std.dwarf.AT.lo_user` from `std.dwarf.AT`. See `AT.zig` for the target-specific definition.
  pub const lo_user = undefined;

  /// Use `std.dwarf.AT.hi_user` from `std.dwarf.AT`. See `AT.zig` for the target-specific definition.
  pub const hi_user = undefined;

  /// Use `std.dwarf.AT.MIPS_fde` from `std.dwarf.AT`. Defined as `0x2001`.
  pub const MIPS_fde = 0x2001;

  /// Use `std.dwarf.AT.MIPS_loop_begin` from `std.dwarf.AT`. Defined as `0x2002`.
  pub const MIPS_loop_begin = 0x2002;

  /// Use `std.dwarf.AT.MIPS_tail_loop_begin` from `std.dwarf.AT`. Defined as `0x2003`.
  pub const MIPS_tail_loop_begin = 0x2003;

  /// Use `std.dwarf.AT.MIPS_epilog_begin` from `std.dwarf.AT`. Defined as `0x2004`.
  pub const MIPS_epilog_begin = 0x2004;

  /// Use `std.dwarf.AT.MIPS_loop_unroll_factor` from `std.dwarf.AT`. Defined as `0x2005`.
  pub const MIPS_loop_unroll_factor = 0x2005;

  /// Use `std.dwarf.AT.MIPS_software_pipeline_depth` from `std.dwarf.AT`. Defined as `0x2006`.
  pub const MIPS_software_pipeline_depth = 0x2006;

  /// Use `std.dwarf.AT.MIPS_linkage_name` from `std.dwarf.AT`. Defined as `0x2007`.
  pub const MIPS_linkage_name = 0x2007;

  /// Use `std.dwarf.AT.MIPS_stride` from `std.dwarf.AT`. Defined as `0x2008`.
  pub const MIPS_stride = 0x2008;

  /// Use `std.dwarf.AT.MIPS_abstract_name` from `std.dwarf.AT`. Defined as `0x2009`.
  pub const MIPS_abstract_name = 0x2009;

  /// Use `std.dwarf.AT.MIPS_clone_origin` from `std.dwarf.AT`. Defined as `0x200a`.
  pub const MIPS_clone_origin = 0x200a;

  /// Use `std.dwarf.AT.MIPS_has_inlines` from `std.dwarf.AT`. Defined as `0x200b`.
  pub const MIPS_has_inlines = 0x200b;

  /// Use `std.dwarf.AT.HP_block_index` from `std.dwarf.AT`. Defined as `0x2000`.
  pub const HP_block_index = 0x2000;

  /// Use `std.dwarf.AT.HP_unmodifiable` from `std.dwarf.AT`. See `AT.zig` for the target-specific definition.
  pub const HP_unmodifiable = undefined;

  /// Use `std.dwarf.AT.HP_prologue` from `std.dwarf.AT`. See `AT.zig` for the target-specific definition.
  pub const HP_prologue = undefined;

  /// Use `std.dwarf.AT.HP_epilogue` from `std.dwarf.AT`. See `AT.zig` for the target-specific definition.
  pub const HP_epilogue = undefined;

  /// Use `std.dwarf.AT.HP_actuals_stmt_list` from `std.dwarf.AT`. Defined as `0x2010`.
  pub const HP_actuals_stmt_list = 0x2010;

  /// Use `std.dwarf.AT.HP_proc_per_section` from `std.dwarf.AT`. Defined as `0x2011`.
  pub const HP_proc_per_section = 0x2011;

  /// Use `std.dwarf.AT.HP_raw_data_ptr` from `std.dwarf.AT`. Defined as `0x2012`.
  pub const HP_raw_data_ptr = 0x2012;

  /// Use `std.dwarf.AT.HP_pass_by_reference` from `std.dwarf.AT`. Defined as `0x2013`.
  pub const HP_pass_by_reference = 0x2013;

  /// Use `std.dwarf.AT.HP_opt_level` from `std.dwarf.AT`. Defined as `0x2014`.
  pub const HP_opt_level = 0x2014;

  /// Use `std.dwarf.AT.HP_prof_version_id` from `std.dwarf.AT`. Defined as `0x2015`.
  pub const HP_prof_version_id = 0x2015;

  /// Use `std.dwarf.AT.HP_opt_flags` from `std.dwarf.AT`. Defined as `0x2016`.
  pub const HP_opt_flags = 0x2016;

  /// Use `std.dwarf.AT.HP_cold_region_low_pc` from `std.dwarf.AT`. Defined as `0x2017`.
  pub const HP_cold_region_low_pc = 0x2017;

  /// Use `std.dwarf.AT.HP_cold_region_high_pc` from `std.dwarf.AT`. Defined as `0x2018`.
  pub const HP_cold_region_high_pc = 0x2018;

  /// Use `std.dwarf.AT.HP_all_variables_modifiable` from `std.dwarf.AT`. Defined as `0x2019`.
  pub const HP_all_variables_modifiable = 0x2019;

  /// Use `std.dwarf.AT.HP_linkage_name` from `std.dwarf.AT`. Defined as `0x201a`.
  pub const HP_linkage_name = 0x201a;

  /// Use `std.dwarf.AT.HP_prof_flags` from `std.dwarf.AT`. See `AT.zig` for the target-specific definition.
  pub const HP_prof_flags = undefined;

  /// Use `std.dwarf.AT.HP_unit_name` from `std.dwarf.AT`. Defined as `0x201f`.
  pub const HP_unit_name = 0x201f;

  /// Use `std.dwarf.AT.HP_unit_size` from `std.dwarf.AT`. Defined as `0x2020`.
  pub const HP_unit_size = 0x2020;

  /// Use `std.dwarf.AT.HP_widened_byte_size` from `std.dwarf.AT`. Defined as `0x2021`.
  pub const HP_widened_byte_size = 0x2021;

  /// Use `std.dwarf.AT.HP_definition_points` from `std.dwarf.AT`. Defined as `0x2022`.
  pub const HP_definition_points = 0x2022;

  /// Use `std.dwarf.AT.HP_default_location` from `std.dwarf.AT`. Defined as `0x2023`.
  pub const HP_default_location = 0x2023;

  /// Use `std.dwarf.AT.HP_is_result_param` from `std.dwarf.AT`. Defined as `0x2029`.
  pub const HP_is_result_param = 0x2029;

  /// Use `std.dwarf.AT.sf_names` from `std.dwarf.AT`. Defined as `0x2101`.
  pub const sf_names = 0x2101;

  /// Use `std.dwarf.AT.src_info` from `std.dwarf.AT`. Defined as `0x2102`.
  pub const src_info = 0x2102;

  /// Use `std.dwarf.AT.mac_info` from `std.dwarf.AT`. Defined as `0x2103`.
  pub const mac_info = 0x2103;

  /// Use `std.dwarf.AT.src_coords` from `std.dwarf.AT`. Defined as `0x2104`.
  pub const src_coords = 0x2104;

  /// Use `std.dwarf.AT.body_begin` from `std.dwarf.AT`. Defined as `0x2105`.
  pub const body_begin = 0x2105;

  /// Use `std.dwarf.AT.body_end` from `std.dwarf.AT`. Defined as `0x2106`.
  pub const body_end = 0x2106;

  /// Use `std.dwarf.AT.GNU_vector` from `std.dwarf.AT`. Defined as `0x2107`.
  pub const GNU_vector = 0x2107;

  /// Use `std.dwarf.AT.GNU_guarded_by` from `std.dwarf.AT`. Defined as `0x2108`.
  pub const GNU_guarded_by = 0x2108;

  /// Use `std.dwarf.AT.GNU_pt_guarded_by` from `std.dwarf.AT`. Defined as `0x2109`.
  pub const GNU_pt_guarded_by = 0x2109;

  /// Use `std.dwarf.AT.GNU_guarded` from `std.dwarf.AT`. Defined as `0x210a`.
  pub const GNU_guarded = 0x210a;

  /// Use `std.dwarf.AT.GNU_pt_guarded` from `std.dwarf.AT`. Defined as `0x210b`.
  pub const GNU_pt_guarded = 0x210b;

  /// Use `std.dwarf.AT.GNU_locks_excluded` from `std.dwarf.AT`. Defined as `0x210c`.
  pub const GNU_locks_excluded = 0x210c;

  /// Use `std.dwarf.AT.GNU_exclusive_locks_required` from `std.dwarf.AT`. Defined as `0x210d`.
  pub const GNU_exclusive_locks_required = 0x210d;

  /// Use `std.dwarf.AT.GNU_shared_locks_required` from `std.dwarf.AT`. Defined as `0x210e`.
  pub const GNU_shared_locks_required = 0x210e;

  /// Use `std.dwarf.AT.GNU_odr_signature` from `std.dwarf.AT`. Defined as `0x210f`.
  pub const GNU_odr_signature = 0x210f;

  /// Use `std.dwarf.AT.GNU_template_name` from `std.dwarf.AT`. Defined as `0x2110`.
  pub const GNU_template_name = 0x2110;

  /// Use `std.dwarf.AT.GNU_call_site_value` from `std.dwarf.AT`. Defined as `0x2111`.
  pub const GNU_call_site_value = 0x2111;

  /// Use `std.dwarf.AT.GNU_call_site_data_value` from `std.dwarf.AT`. Defined as `0x2112`.
  pub const GNU_call_site_data_value = 0x2112;

  /// Use `std.dwarf.AT.GNU_call_site_target` from `std.dwarf.AT`. Defined as `0x2113`.
  pub const GNU_call_site_target = 0x2113;

  /// Use `std.dwarf.AT.GNU_call_site_target_clobbered` from `std.dwarf.AT`. Defined as `0x2114`.
  pub const GNU_call_site_target_clobbered = 0x2114;

  /// Use `std.dwarf.AT.GNU_tail_call` from `std.dwarf.AT`. Defined as `0x2115`.
  pub const GNU_tail_call = 0x2115;

  /// Use `std.dwarf.AT.GNU_all_tail_call_sites` from `std.dwarf.AT`. Defined as `0x2116`.
  pub const GNU_all_tail_call_sites = 0x2116;

  /// Use `std.dwarf.AT.GNU_all_call_sites` from `std.dwarf.AT`. Defined as `0x2117`.
  pub const GNU_all_call_sites = 0x2117;

  /// Use `std.dwarf.AT.GNU_all_source_call_sites` from `std.dwarf.AT`. Defined as `0x2118`.
  pub const GNU_all_source_call_sites = 0x2118;

  /// Use `std.dwarf.AT.GNU_macros` from `std.dwarf.AT`. Defined as `0x2119`.
  pub const GNU_macros = 0x2119;

  /// Use `std.dwarf.AT.GNU_dwo_name` from `std.dwarf.AT`. Defined as `0x2130`.
  pub const GNU_dwo_name = 0x2130;

  /// Use `std.dwarf.AT.GNU_dwo_id` from `std.dwarf.AT`. Defined as `0x2131`.
  pub const GNU_dwo_id = 0x2131;

  /// Use `std.dwarf.AT.GNU_ranges_base` from `std.dwarf.AT`. Defined as `0x2132`.
  pub const GNU_ranges_base = 0x2132;

  /// Use `std.dwarf.AT.GNU_addr_base` from `std.dwarf.AT`. Defined as `0x2133`.
  pub const GNU_addr_base = 0x2133;

  /// Use `std.dwarf.AT.GNU_pubnames` from `std.dwarf.AT`. Defined as `0x2134`.
  pub const GNU_pubnames = 0x2134;

  /// Use `std.dwarf.AT.GNU_pubtypes` from `std.dwarf.AT`. Defined as `0x2135`.
  pub const GNU_pubtypes = 0x2135;

  /// Use `std.dwarf.AT.VMS_rtnbeg_pd_address` from `std.dwarf.AT`. Defined as `0x2201`.
  pub const VMS_rtnbeg_pd_address = 0x2201;

  /// Use `std.dwarf.AT.use_GNAT_descriptive_type` from `std.dwarf.AT`. Defined as `0x2301`.
  pub const use_GNAT_descriptive_type = 0x2301;

  /// Use `std.dwarf.AT.GNAT_descriptive_type` from `std.dwarf.AT`. Defined as `0x2302`.
  pub const GNAT_descriptive_type = 0x2302;

  /// Use `std.dwarf.AT.ZIG_parent` from `std.dwarf.AT`. Defined as `0x2ccd`.
  pub const ZIG_parent = 0x2ccd;

  /// Use `std.dwarf.AT.ZIG_padding` from `std.dwarf.AT`. Defined as `0x2cce`.
  pub const ZIG_padding = 0x2cce;

  /// Use `std.dwarf.AT.ZIG_relative_decl` from `std.dwarf.AT`. Defined as `0x2cd0`.
  pub const ZIG_relative_decl = 0x2cd0;

  /// Use `std.dwarf.AT.ZIG_decl_line_relative` from `std.dwarf.AT`. Defined as `0x2cd1`.
  pub const ZIG_decl_line_relative = 0x2cd1;

  /// Use `std.dwarf.AT.ZIG_comptime_value` from `std.dwarf.AT`. Defined as `0x2cd2`.
  pub const ZIG_comptime_value = 0x2cd2;

  /// Use `std.dwarf.AT.ZIG_call_line_relative` from `std.dwarf.AT`. Defined as `0x2cd3`.
  pub const ZIG_call_line_relative = 0x2cd3;

  /// Use `std.dwarf.AT.ZIG_sentinel` from `std.dwarf.AT`. Defined as `0x2ce2`.
  pub const ZIG_sentinel = 0x2ce2;

  /// Use `std.dwarf.AT.upc_threads_scaled` from `std.dwarf.AT`. Defined as `0x3210`.
  pub const upc_threads_scaled = 0x3210;

  /// Use `std.dwarf.AT.PGI_lbase` from `std.dwarf.AT`. Defined as `0x3a00`.
  pub const PGI_lbase = 0x3a00;

  /// Use `std.dwarf.AT.PGI_soffset` from `std.dwarf.AT`. Defined as `0x3a01`.
  pub const PGI_soffset = 0x3a01;

  /// Use `std.dwarf.AT.PGI_lstride` from `std.dwarf.AT`. Defined as `0x3a02`.
  pub const PGI_lstride = 0x3a02;
};

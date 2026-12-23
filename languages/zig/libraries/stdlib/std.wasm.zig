const std = @import("std");

/// Access `std.wasm` after `const std = @import("std");`.
pub const wasm = struct {

  /// Wasm instruction opcodes
  ///
  /// All instructions are defined as per spec:
  /// https://webassembly.github.io/spec/core/appendix/index-instructions.html
  pub const Opcode = enum {

    /// Use `.nop` when a `std.wasm.Opcode` value is expected.
    nop,

    /// Use `.block` when a `std.wasm.Opcode` value is expected.
    block,

    /// Use `.loop` when a `std.wasm.Opcode` value is expected.
    loop,

    /// Use `.end` when a `std.wasm.Opcode` value is expected.
    end,

    /// Use `.br` when a `std.wasm.Opcode` value is expected.
    br,

    /// Use `.br_if` when a `std.wasm.Opcode` value is expected.
    br_if,

    /// Use `.br_table` when a `std.wasm.Opcode` value is expected.
    br_table,

    /// Use `.call` when a `std.wasm.Opcode` value is expected.
    call,

    /// Use `.call_indirect` when a `std.wasm.Opcode` value is expected.
    call_indirect,

    /// Use `.drop` when a `std.wasm.Opcode` value is expected.
    drop,

    /// Use `.select` when a `std.wasm.Opcode` value is expected.
    select,

    /// Use `.local_get` when a `std.wasm.Opcode` value is expected.
    local_get,

    /// Use `.local_set` when a `std.wasm.Opcode` value is expected.
    local_set,

    /// Use `.local_tee` when a `std.wasm.Opcode` value is expected.
    local_tee,

    /// Use `.global_get` when a `std.wasm.Opcode` value is expected.
    global_get,

    /// Use `.global_set` when a `std.wasm.Opcode` value is expected.
    global_set,

    /// Use `.i32_load` when a `std.wasm.Opcode` value is expected.
    i32_load,

    /// Use `.i64_load` when a `std.wasm.Opcode` value is expected.
    i64_load,

    /// Use `.f32_load` when a `std.wasm.Opcode` value is expected.
    f32_load,

    /// Use `.f64_load` when a `std.wasm.Opcode` value is expected.
    f64_load,

    /// Use `.i32_load8_s` when a `std.wasm.Opcode` value is expected.
    i32_load8_s,

    /// Use `.i32_load8_u` when a `std.wasm.Opcode` value is expected.
    i32_load8_u,

    /// Use `.i32_load16_s` when a `std.wasm.Opcode` value is expected.
    i32_load16_s,

    /// Use `.i32_load16_u` when a `std.wasm.Opcode` value is expected.
    i32_load16_u,

    /// Use `.i64_load8_s` when a `std.wasm.Opcode` value is expected.
    i64_load8_s,

    /// Use `.i64_load8_u` when a `std.wasm.Opcode` value is expected.
    i64_load8_u,

    /// Use `.i64_load16_s` when a `std.wasm.Opcode` value is expected.
    i64_load16_s,

    /// Use `.i64_load16_u` when a `std.wasm.Opcode` value is expected.
    i64_load16_u,

    /// Use `.i64_load32_s` when a `std.wasm.Opcode` value is expected.
    i64_load32_s,

    /// Use `.i64_load32_u` when a `std.wasm.Opcode` value is expected.
    i64_load32_u,

    /// Use `.i32_store` when a `std.wasm.Opcode` value is expected.
    i32_store,

    /// Use `.i64_store` when a `std.wasm.Opcode` value is expected.
    i64_store,

    /// Use `.f32_store` when a `std.wasm.Opcode` value is expected.
    f32_store,

    /// Use `.f64_store` when a `std.wasm.Opcode` value is expected.
    f64_store,

    /// Use `.i32_store8` when a `std.wasm.Opcode` value is expected.
    i32_store8,

    /// Use `.i32_store16` when a `std.wasm.Opcode` value is expected.
    i32_store16,

    /// Use `.i64_store8` when a `std.wasm.Opcode` value is expected.
    i64_store8,

    /// Use `.i64_store16` when a `std.wasm.Opcode` value is expected.
    i64_store16,

    /// Use `.i64_store32` when a `std.wasm.Opcode` value is expected.
    i64_store32,

    /// Use `.memory_size` when a `std.wasm.Opcode` value is expected.
    memory_size,

    /// Use `.memory_grow` when a `std.wasm.Opcode` value is expected.
    memory_grow,

    /// Use `.i32_const` when a `std.wasm.Opcode` value is expected.
    i32_const,

    /// Use `.i64_const` when a `std.wasm.Opcode` value is expected.
    i64_const,

    /// Use `.f32_const` when a `std.wasm.Opcode` value is expected.
    f32_const,

    /// Use `.f64_const` when a `std.wasm.Opcode` value is expected.
    f64_const,

    /// Use `.i32_eqz` when a `std.wasm.Opcode` value is expected.
    i32_eqz,

    /// Use `.i32_eq` when a `std.wasm.Opcode` value is expected.
    i32_eq,

    /// Use `.i32_ne` when a `std.wasm.Opcode` value is expected.
    i32_ne,

    /// Use `.i32_lt_s` when a `std.wasm.Opcode` value is expected.
    i32_lt_s,

    /// Use `.i32_lt_u` when a `std.wasm.Opcode` value is expected.
    i32_lt_u,

    /// Use `.i32_gt_s` when a `std.wasm.Opcode` value is expected.
    i32_gt_s,

    /// Use `.i32_gt_u` when a `std.wasm.Opcode` value is expected.
    i32_gt_u,

    /// Use `.i32_le_s` when a `std.wasm.Opcode` value is expected.
    i32_le_s,

    /// Use `.i32_le_u` when a `std.wasm.Opcode` value is expected.
    i32_le_u,

    /// Use `.i32_ge_s` when a `std.wasm.Opcode` value is expected.
    i32_ge_s,

    /// Use `.i32_ge_u` when a `std.wasm.Opcode` value is expected.
    i32_ge_u,

    /// Use `.i64_eqz` when a `std.wasm.Opcode` value is expected.
    i64_eqz,

    /// Use `.i64_eq` when a `std.wasm.Opcode` value is expected.
    i64_eq,

    /// Use `.i64_ne` when a `std.wasm.Opcode` value is expected.
    i64_ne,

    /// Use `.i64_lt_s` when a `std.wasm.Opcode` value is expected.
    i64_lt_s,

    /// Use `.i64_lt_u` when a `std.wasm.Opcode` value is expected.
    i64_lt_u,

    /// Use `.i64_gt_s` when a `std.wasm.Opcode` value is expected.
    i64_gt_s,

    /// Use `.i64_gt_u` when a `std.wasm.Opcode` value is expected.
    i64_gt_u,

    /// Use `.i64_le_s` when a `std.wasm.Opcode` value is expected.
    i64_le_s,

    /// Use `.i64_le_u` when a `std.wasm.Opcode` value is expected.
    i64_le_u,

    /// Use `.i64_ge_s` when a `std.wasm.Opcode` value is expected.
    i64_ge_s,

    /// Use `.i64_ge_u` when a `std.wasm.Opcode` value is expected.
    i64_ge_u,

    /// Use `.f32_eq` when a `std.wasm.Opcode` value is expected.
    f32_eq,

    /// Use `.f32_ne` when a `std.wasm.Opcode` value is expected.
    f32_ne,

    /// Use `.f32_lt` when a `std.wasm.Opcode` value is expected.
    f32_lt,

    /// Use `.f32_gt` when a `std.wasm.Opcode` value is expected.
    f32_gt,

    /// Use `.f32_le` when a `std.wasm.Opcode` value is expected.
    f32_le,

    /// Use `.f32_ge` when a `std.wasm.Opcode` value is expected.
    f32_ge,

    /// Use `.f64_eq` when a `std.wasm.Opcode` value is expected.
    f64_eq,

    /// Use `.f64_ne` when a `std.wasm.Opcode` value is expected.
    f64_ne,

    /// Use `.f64_lt` when a `std.wasm.Opcode` value is expected.
    f64_lt,

    /// Use `.f64_gt` when a `std.wasm.Opcode` value is expected.
    f64_gt,

    /// Use `.f64_le` when a `std.wasm.Opcode` value is expected.
    f64_le,

    /// Use `.f64_ge` when a `std.wasm.Opcode` value is expected.
    f64_ge,

    /// Use `.i32_clz` when a `std.wasm.Opcode` value is expected.
    i32_clz,

    /// Use `.i32_ctz` when a `std.wasm.Opcode` value is expected.
    i32_ctz,

    /// Use `.i32_popcnt` when a `std.wasm.Opcode` value is expected.
    i32_popcnt,

    /// Use `.i32_add` when a `std.wasm.Opcode` value is expected.
    i32_add,

    /// Use `.i32_sub` when a `std.wasm.Opcode` value is expected.
    i32_sub,

    /// Use `.i32_mul` when a `std.wasm.Opcode` value is expected.
    i32_mul,

    /// Use `.i32_div_s` when a `std.wasm.Opcode` value is expected.
    i32_div_s,

    /// Use `.i32_div_u` when a `std.wasm.Opcode` value is expected.
    i32_div_u,

    /// Use `.i32_rem_s` when a `std.wasm.Opcode` value is expected.
    i32_rem_s,

    /// Use `.i32_rem_u` when a `std.wasm.Opcode` value is expected.
    i32_rem_u,

    /// Use `.i32_and` when a `std.wasm.Opcode` value is expected.
    i32_and,

    /// Use `.i32_or` when a `std.wasm.Opcode` value is expected.
    i32_or,

    /// Use `.i32_xor` when a `std.wasm.Opcode` value is expected.
    i32_xor,

    /// Use `.i32_shl` when a `std.wasm.Opcode` value is expected.
    i32_shl,

    /// Use `.i32_shr_s` when a `std.wasm.Opcode` value is expected.
    i32_shr_s,

    /// Use `.i32_shr_u` when a `std.wasm.Opcode` value is expected.
    i32_shr_u,

    /// Use `.i32_rotl` when a `std.wasm.Opcode` value is expected.
    i32_rotl,

    /// Use `.i32_rotr` when a `std.wasm.Opcode` value is expected.
    i32_rotr,

    /// Use `.i64_clz` when a `std.wasm.Opcode` value is expected.
    i64_clz,

    /// Use `.i64_ctz` when a `std.wasm.Opcode` value is expected.
    i64_ctz,

    /// Use `.i64_popcnt` when a `std.wasm.Opcode` value is expected.
    i64_popcnt,

    /// Use `.i64_add` when a `std.wasm.Opcode` value is expected.
    i64_add,

    /// Use `.i64_sub` when a `std.wasm.Opcode` value is expected.
    i64_sub,

    /// Use `.i64_mul` when a `std.wasm.Opcode` value is expected.
    i64_mul,

    /// Use `.i64_div_s` when a `std.wasm.Opcode` value is expected.
    i64_div_s,

    /// Use `.i64_div_u` when a `std.wasm.Opcode` value is expected.
    i64_div_u,

    /// Use `.i64_rem_s` when a `std.wasm.Opcode` value is expected.
    i64_rem_s,

    /// Use `.i64_rem_u` when a `std.wasm.Opcode` value is expected.
    i64_rem_u,

    /// Use `.i64_and` when a `std.wasm.Opcode` value is expected.
    i64_and,

    /// Use `.i64_or` when a `std.wasm.Opcode` value is expected.
    i64_or,

    /// Use `.i64_xor` when a `std.wasm.Opcode` value is expected.
    i64_xor,

    /// Use `.i64_shl` when a `std.wasm.Opcode` value is expected.
    i64_shl,

    /// Use `.i64_shr_s` when a `std.wasm.Opcode` value is expected.
    i64_shr_s,

    /// Use `.i64_shr_u` when a `std.wasm.Opcode` value is expected.
    i64_shr_u,

    /// Use `.i64_rotl` when a `std.wasm.Opcode` value is expected.
    i64_rotl,

    /// Use `.i64_rotr` when a `std.wasm.Opcode` value is expected.
    i64_rotr,

    /// Use `.f32_abs` when a `std.wasm.Opcode` value is expected.
    f32_abs,

    /// Use `.f32_neg` when a `std.wasm.Opcode` value is expected.
    f32_neg,

    /// Use `.f32_ceil` when a `std.wasm.Opcode` value is expected.
    f32_ceil,

    /// Use `.f32_floor` when a `std.wasm.Opcode` value is expected.
    f32_floor,

    /// Use `.f32_trunc` when a `std.wasm.Opcode` value is expected.
    f32_trunc,

    /// Use `.f32_nearest` when a `std.wasm.Opcode` value is expected.
    f32_nearest,

    /// Use `.f32_sqrt` when a `std.wasm.Opcode` value is expected.
    f32_sqrt,

    /// Use `.f32_add` when a `std.wasm.Opcode` value is expected.
    f32_add,

    /// Use `.f32_sub` when a `std.wasm.Opcode` value is expected.
    f32_sub,

    /// Use `.f32_mul` when a `std.wasm.Opcode` value is expected.
    f32_mul,

    /// Use `.f32_div` when a `std.wasm.Opcode` value is expected.
    f32_div,

    /// Use `.f32_min` when a `std.wasm.Opcode` value is expected.
    f32_min,

    /// Use `.f32_max` when a `std.wasm.Opcode` value is expected.
    f32_max,

    /// Use `.f32_copysign` when a `std.wasm.Opcode` value is expected.
    f32_copysign,

    /// Use `.f64_abs` when a `std.wasm.Opcode` value is expected.
    f64_abs,

    /// Use `.f64_neg` when a `std.wasm.Opcode` value is expected.
    f64_neg,

    /// Use `.f64_ceil` when a `std.wasm.Opcode` value is expected.
    f64_ceil,

    /// Use `.f64_floor` when a `std.wasm.Opcode` value is expected.
    f64_floor,

    /// Use `.f64_trunc` when a `std.wasm.Opcode` value is expected.
    f64_trunc,

    /// Use `.f64_nearest` when a `std.wasm.Opcode` value is expected.
    f64_nearest,

    /// Use `.f64_sqrt` when a `std.wasm.Opcode` value is expected.
    f64_sqrt,

    /// Use `.f64_add` when a `std.wasm.Opcode` value is expected.
    f64_add,

    /// Use `.f64_sub` when a `std.wasm.Opcode` value is expected.
    f64_sub,

    /// Use `.f64_mul` when a `std.wasm.Opcode` value is expected.
    f64_mul,

    /// Use `.f64_div` when a `std.wasm.Opcode` value is expected.
    f64_div,

    /// Use `.f64_min` when a `std.wasm.Opcode` value is expected.
    f64_min,

    /// Use `.f64_max` when a `std.wasm.Opcode` value is expected.
    f64_max,

    /// Use `.f64_copysign` when a `std.wasm.Opcode` value is expected.
    f64_copysign,

    /// Use `.i32_wrap_i64` when a `std.wasm.Opcode` value is expected.
    i32_wrap_i64,

    /// Use `.i32_trunc_f32_s` when a `std.wasm.Opcode` value is expected.
    i32_trunc_f32_s,

    /// Use `.i32_trunc_f32_u` when a `std.wasm.Opcode` value is expected.
    i32_trunc_f32_u,

    /// Use `.i32_trunc_f64_s` when a `std.wasm.Opcode` value is expected.
    i32_trunc_f64_s,

    /// Use `.i32_trunc_f64_u` when a `std.wasm.Opcode` value is expected.
    i32_trunc_f64_u,

    /// Use `.i64_extend_i32_s` when a `std.wasm.Opcode` value is expected.
    i64_extend_i32_s,

    /// Use `.i64_extend_i32_u` when a `std.wasm.Opcode` value is expected.
    i64_extend_i32_u,

    /// Use `.i64_trunc_f32_s` when a `std.wasm.Opcode` value is expected.
    i64_trunc_f32_s,

    /// Use `.i64_trunc_f32_u` when a `std.wasm.Opcode` value is expected.
    i64_trunc_f32_u,

    /// Use `.i64_trunc_f64_s` when a `std.wasm.Opcode` value is expected.
    i64_trunc_f64_s,

    /// Use `.i64_trunc_f64_u` when a `std.wasm.Opcode` value is expected.
    i64_trunc_f64_u,

    /// Use `.f32_convert_i32_s` when a `std.wasm.Opcode` value is expected.
    f32_convert_i32_s,

    /// Use `.f32_convert_i32_u` when a `std.wasm.Opcode` value is expected.
    f32_convert_i32_u,

    /// Use `.f32_convert_i64_s` when a `std.wasm.Opcode` value is expected.
    f32_convert_i64_s,

    /// Use `.f32_convert_i64_u` when a `std.wasm.Opcode` value is expected.
    f32_convert_i64_u,

    /// Use `.f32_demote_f64` when a `std.wasm.Opcode` value is expected.
    f32_demote_f64,

    /// Use `.f64_convert_i32_s` when a `std.wasm.Opcode` value is expected.
    f64_convert_i32_s,

    /// Use `.f64_convert_i32_u` when a `std.wasm.Opcode` value is expected.
    f64_convert_i32_u,

    /// Use `.f64_convert_i64_s` when a `std.wasm.Opcode` value is expected.
    f64_convert_i64_s,

    /// Use `.f64_convert_i64_u` when a `std.wasm.Opcode` value is expected.
    f64_convert_i64_u,

    /// Use `.f64_promote_f32` when a `std.wasm.Opcode` value is expected.
    f64_promote_f32,

    /// Use `.i32_reinterpret_f32` when a `std.wasm.Opcode` value is expected.
    i32_reinterpret_f32,

    /// Use `.i64_reinterpret_f64` when a `std.wasm.Opcode` value is expected.
    i64_reinterpret_f64,

    /// Use `.f32_reinterpret_i32` when a `std.wasm.Opcode` value is expected.
    f32_reinterpret_i32,

    /// Use `.f64_reinterpret_i64` when a `std.wasm.Opcode` value is expected.
    f64_reinterpret_i64,

    /// Use `.i32_extend8_s` when a `std.wasm.Opcode` value is expected.
    i32_extend8_s,

    /// Use `.i32_extend16_s` when a `std.wasm.Opcode` value is expected.
    i32_extend16_s,

    /// Use `.i64_extend8_s` when a `std.wasm.Opcode` value is expected.
    i64_extend8_s,

    /// Use `.i64_extend16_s` when a `std.wasm.Opcode` value is expected.
    i64_extend16_s,

    /// Use `.i64_extend32_s` when a `std.wasm.Opcode` value is expected.
    i64_extend32_s,

    /// Use `.misc_prefix` when a `std.wasm.Opcode` value is expected.
    misc_prefix,

    /// Use `.simd_prefix` when a `std.wasm.Opcode` value is expected.
    simd_prefix,

    /// Use `.atomics_prefix` when a `std.wasm.Opcode` value is expected.
    atomics_prefix,
  };

  /// Opcodes that require a prefix `0xFC`.
  /// Each opcode represents a varuint32, meaning
  /// they are encoded as leb128 in binary.
  pub const MiscOpcode = enum {

    /// Use `.i32_trunc_sat_f32_s` when a `std.wasm.MiscOpcode` value is expected.
    i32_trunc_sat_f32_s,

    /// Use `.i32_trunc_sat_f32_u` when a `std.wasm.MiscOpcode` value is expected.
    i32_trunc_sat_f32_u,

    /// Use `.i32_trunc_sat_f64_s` when a `std.wasm.MiscOpcode` value is expected.
    i32_trunc_sat_f64_s,

    /// Use `.i32_trunc_sat_f64_u` when a `std.wasm.MiscOpcode` value is expected.
    i32_trunc_sat_f64_u,

    /// Use `.i64_trunc_sat_f32_s` when a `std.wasm.MiscOpcode` value is expected.
    i64_trunc_sat_f32_s,

    /// Use `.i64_trunc_sat_f32_u` when a `std.wasm.MiscOpcode` value is expected.
    i64_trunc_sat_f32_u,

    /// Use `.i64_trunc_sat_f64_s` when a `std.wasm.MiscOpcode` value is expected.
    i64_trunc_sat_f64_s,

    /// Use `.i64_trunc_sat_f64_u` when a `std.wasm.MiscOpcode` value is expected.
    i64_trunc_sat_f64_u,

    /// Use `.memory_init` when a `std.wasm.MiscOpcode` value is expected.
    memory_init,

    /// Use `.data_drop` when a `std.wasm.MiscOpcode` value is expected.
    data_drop,

    /// Use `.memory_copy` when a `std.wasm.MiscOpcode` value is expected.
    memory_copy,

    /// Use `.memory_fill` when a `std.wasm.MiscOpcode` value is expected.
    memory_fill,

    /// Use `.table_init` when a `std.wasm.MiscOpcode` value is expected.
    table_init,

    /// Use `.elem_drop` when a `std.wasm.MiscOpcode` value is expected.
    elem_drop,

    /// Use `.table_copy` when a `std.wasm.MiscOpcode` value is expected.
    table_copy,

    /// Use `.table_grow` when a `std.wasm.MiscOpcode` value is expected.
    table_grow,

    /// Use `.table_size` when a `std.wasm.MiscOpcode` value is expected.
    table_size,

    /// Use `.table_fill` when a `std.wasm.MiscOpcode` value is expected.
    table_fill,
  };

  /// Simd opcodes that require a prefix `0xFD`.
  /// Each opcode represents a varuint32, meaning
  /// they are encoded as leb128 in binary.
  pub const SimdOpcode = enum {

    /// Use `.v128_load` when a `std.wasm.SimdOpcode` value is expected.
    v128_load,

    /// Use `.v128_load8x8_s` when a `std.wasm.SimdOpcode` value is expected.
    v128_load8x8_s,

    /// Use `.v128_load8x8_u` when a `std.wasm.SimdOpcode` value is expected.
    v128_load8x8_u,

    /// Use `.v128_load16x4_s` when a `std.wasm.SimdOpcode` value is expected.
    v128_load16x4_s,

    /// Use `.v128_load16x4_u` when a `std.wasm.SimdOpcode` value is expected.
    v128_load16x4_u,

    /// Use `.v128_load32x2_s` when a `std.wasm.SimdOpcode` value is expected.
    v128_load32x2_s,

    /// Use `.v128_load32x2_u` when a `std.wasm.SimdOpcode` value is expected.
    v128_load32x2_u,

    /// Use `.v128_load8_splat` when a `std.wasm.SimdOpcode` value is expected.
    v128_load8_splat,

    /// Use `.v128_load16_splat` when a `std.wasm.SimdOpcode` value is expected.
    v128_load16_splat,

    /// Use `.v128_load32_splat` when a `std.wasm.SimdOpcode` value is expected.
    v128_load32_splat,

    /// Use `.v128_load64_splat` when a `std.wasm.SimdOpcode` value is expected.
    v128_load64_splat,

    /// Use `.v128_store` when a `std.wasm.SimdOpcode` value is expected.
    v128_store,

    /// Use `.v128_const` when a `std.wasm.SimdOpcode` value is expected.
    v128_const,

    /// Use `.i8x16_shuffle` when a `std.wasm.SimdOpcode` value is expected.
    i8x16_shuffle,

    /// Use `.i8x16_swizzle` when a `std.wasm.SimdOpcode` value is expected.
    i8x16_swizzle,

    /// Use `.i8x16_splat` when a `std.wasm.SimdOpcode` value is expected.
    i8x16_splat,

    /// Use `.i16x8_splat` when a `std.wasm.SimdOpcode` value is expected.
    i16x8_splat,

    /// Use `.i32x4_splat` when a `std.wasm.SimdOpcode` value is expected.
    i32x4_splat,

    /// Use `.i64x2_splat` when a `std.wasm.SimdOpcode` value is expected.
    i64x2_splat,

    /// Use `.f32x4_splat` when a `std.wasm.SimdOpcode` value is expected.
    f32x4_splat,

    /// Use `.f64x2_splat` when a `std.wasm.SimdOpcode` value is expected.
    f64x2_splat,

    /// Use `.i8x16_extract_lane_s` when a `std.wasm.SimdOpcode` value is expected.
    i8x16_extract_lane_s,

    /// Use `.i8x16_extract_lane_u` when a `std.wasm.SimdOpcode` value is expected.
    i8x16_extract_lane_u,

    /// Use `.i8x16_replace_lane` when a `std.wasm.SimdOpcode` value is expected.
    i8x16_replace_lane,

    /// Use `.i16x8_extract_lane_s` when a `std.wasm.SimdOpcode` value is expected.
    i16x8_extract_lane_s,

    /// Use `.i16x8_extract_lane_u` when a `std.wasm.SimdOpcode` value is expected.
    i16x8_extract_lane_u,

    /// Use `.i16x8_replace_lane` when a `std.wasm.SimdOpcode` value is expected.
    i16x8_replace_lane,

    /// Use `.i32x4_extract_lane` when a `std.wasm.SimdOpcode` value is expected.
    i32x4_extract_lane,

    /// Use `.i32x4_replace_lane` when a `std.wasm.SimdOpcode` value is expected.
    i32x4_replace_lane,

    /// Use `.i64x2_extract_lane` when a `std.wasm.SimdOpcode` value is expected.
    i64x2_extract_lane,

    /// Use `.i64x2_replace_lane` when a `std.wasm.SimdOpcode` value is expected.
    i64x2_replace_lane,

    /// Use `.f32x4_extract_lane` when a `std.wasm.SimdOpcode` value is expected.
    f32x4_extract_lane,

    /// Use `.f32x4_replace_lane` when a `std.wasm.SimdOpcode` value is expected.
    f32x4_replace_lane,

    /// Use `.f64x2_extract_lane` when a `std.wasm.SimdOpcode` value is expected.
    f64x2_extract_lane,

    /// Use `.f64x2_replace_lane` when a `std.wasm.SimdOpcode` value is expected.
    f64x2_replace_lane,

    /// Use `.i8x16_eq` when a `std.wasm.SimdOpcode` value is expected.
    i8x16_eq,

    /// Use `.i16x8_eq` when a `std.wasm.SimdOpcode` value is expected.
    i16x8_eq,

    /// Use `.i32x4_eq` when a `std.wasm.SimdOpcode` value is expected.
    i32x4_eq,

    /// Use `.i8x16_ne` when a `std.wasm.SimdOpcode` value is expected.
    i8x16_ne,

    /// Use `.i16x8_ne` when a `std.wasm.SimdOpcode` value is expected.
    i16x8_ne,

    /// Use `.i32x4_ne` when a `std.wasm.SimdOpcode` value is expected.
    i32x4_ne,

    /// Use `.i8x16_lt_s` when a `std.wasm.SimdOpcode` value is expected.
    i8x16_lt_s,

    /// Use `.i16x8_lt_s` when a `std.wasm.SimdOpcode` value is expected.
    i16x8_lt_s,

    /// Use `.i32x4_lt_s` when a `std.wasm.SimdOpcode` value is expected.
    i32x4_lt_s,

    /// Use `.i8x16_lt_u` when a `std.wasm.SimdOpcode` value is expected.
    i8x16_lt_u,

    /// Use `.i16x8_lt_u` when a `std.wasm.SimdOpcode` value is expected.
    i16x8_lt_u,

    /// Use `.i32x4_lt_u` when a `std.wasm.SimdOpcode` value is expected.
    i32x4_lt_u,

    /// Use `.i8x16_gt_s` when a `std.wasm.SimdOpcode` value is expected.
    i8x16_gt_s,

    /// Use `.i16x8_gt_s` when a `std.wasm.SimdOpcode` value is expected.
    i16x8_gt_s,

    /// Use `.i32x4_gt_s` when a `std.wasm.SimdOpcode` value is expected.
    i32x4_gt_s,

    /// Use `.i8x16_gt_u` when a `std.wasm.SimdOpcode` value is expected.
    i8x16_gt_u,

    /// Use `.i16x8_gt_u` when a `std.wasm.SimdOpcode` value is expected.
    i16x8_gt_u,

    /// Use `.i32x4_gt_u` when a `std.wasm.SimdOpcode` value is expected.
    i32x4_gt_u,

    /// Use `.i8x16_le_s` when a `std.wasm.SimdOpcode` value is expected.
    i8x16_le_s,

    /// Use `.i16x8_le_s` when a `std.wasm.SimdOpcode` value is expected.
    i16x8_le_s,

    /// Use `.i32x4_le_s` when a `std.wasm.SimdOpcode` value is expected.
    i32x4_le_s,

    /// Use `.i8x16_le_u` when a `std.wasm.SimdOpcode` value is expected.
    i8x16_le_u,

    /// Use `.i16x8_le_u` when a `std.wasm.SimdOpcode` value is expected.
    i16x8_le_u,

    /// Use `.i32x4_le_u` when a `std.wasm.SimdOpcode` value is expected.
    i32x4_le_u,

    /// Use `.i8x16_ge_s` when a `std.wasm.SimdOpcode` value is expected.
    i8x16_ge_s,

    /// Use `.i16x8_ge_s` when a `std.wasm.SimdOpcode` value is expected.
    i16x8_ge_s,

    /// Use `.i32x4_ge_s` when a `std.wasm.SimdOpcode` value is expected.
    i32x4_ge_s,

    /// Use `.i8x16_ge_u` when a `std.wasm.SimdOpcode` value is expected.
    i8x16_ge_u,

    /// Use `.i16x8_ge_u` when a `std.wasm.SimdOpcode` value is expected.
    i16x8_ge_u,

    /// Use `.i32x4_ge_u` when a `std.wasm.SimdOpcode` value is expected.
    i32x4_ge_u,

    /// Use `.f32x4_eq` when a `std.wasm.SimdOpcode` value is expected.
    f32x4_eq,

    /// Use `.f64x2_eq` when a `std.wasm.SimdOpcode` value is expected.
    f64x2_eq,

    /// Use `.f32x4_ne` when a `std.wasm.SimdOpcode` value is expected.
    f32x4_ne,

    /// Use `.f64x2_ne` when a `std.wasm.SimdOpcode` value is expected.
    f64x2_ne,

    /// Use `.f32x4_lt` when a `std.wasm.SimdOpcode` value is expected.
    f32x4_lt,

    /// Use `.f64x2_lt` when a `std.wasm.SimdOpcode` value is expected.
    f64x2_lt,

    /// Use `.f32x4_gt` when a `std.wasm.SimdOpcode` value is expected.
    f32x4_gt,

    /// Use `.f64x2_gt` when a `std.wasm.SimdOpcode` value is expected.
    f64x2_gt,

    /// Use `.f32x4_le` when a `std.wasm.SimdOpcode` value is expected.
    f32x4_le,

    /// Use `.f64x2_le` when a `std.wasm.SimdOpcode` value is expected.
    f64x2_le,

    /// Use `.f32x4_ge` when a `std.wasm.SimdOpcode` value is expected.
    f32x4_ge,

    /// Use `.f64x2_ge` when a `std.wasm.SimdOpcode` value is expected.
    f64x2_ge,

    /// Use `.v128_not` when a `std.wasm.SimdOpcode` value is expected.
    v128_not,

    /// Use `.v128_and` when a `std.wasm.SimdOpcode` value is expected.
    v128_and,

    /// Use `.v128_andnot` when a `std.wasm.SimdOpcode` value is expected.
    v128_andnot,

    /// Use `.v128_or` when a `std.wasm.SimdOpcode` value is expected.
    v128_or,

    /// Use `.v128_xor` when a `std.wasm.SimdOpcode` value is expected.
    v128_xor,

    /// Use `.v128_bitselect` when a `std.wasm.SimdOpcode` value is expected.
    v128_bitselect,

    /// Use `.v128_any_true` when a `std.wasm.SimdOpcode` value is expected.
    v128_any_true,

    /// Use `.v128_load8_lane` when a `std.wasm.SimdOpcode` value is expected.
    v128_load8_lane,

    /// Use `.v128_load16_lane` when a `std.wasm.SimdOpcode` value is expected.
    v128_load16_lane,

    /// Use `.v128_load32_lane` when a `std.wasm.SimdOpcode` value is expected.
    v128_load32_lane,

    /// Use `.v128_load64_lane` when a `std.wasm.SimdOpcode` value is expected.
    v128_load64_lane,

    /// Use `.v128_store8_lane` when a `std.wasm.SimdOpcode` value is expected.
    v128_store8_lane,

    /// Use `.v128_store16_lane` when a `std.wasm.SimdOpcode` value is expected.
    v128_store16_lane,

    /// Use `.v128_store32_lane` when a `std.wasm.SimdOpcode` value is expected.
    v128_store32_lane,

    /// Use `.v128_store64_lane` when a `std.wasm.SimdOpcode` value is expected.
    v128_store64_lane,

    /// Use `.v128_load32_zero` when a `std.wasm.SimdOpcode` value is expected.
    v128_load32_zero,

    /// Use `.v128_load64_zero` when a `std.wasm.SimdOpcode` value is expected.
    v128_load64_zero,

    /// Use `.f32x4_demote_f64x2_zero` when a `std.wasm.SimdOpcode` value is expected.
    f32x4_demote_f64x2_zero,

    /// Use `.f64x2_promote_low_f32x4` when a `std.wasm.SimdOpcode` value is expected.
    f64x2_promote_low_f32x4,

    /// Use `.i8x16_abs` when a `std.wasm.SimdOpcode` value is expected.
    i8x16_abs,

    /// Use `.i16x8_abs` when a `std.wasm.SimdOpcode` value is expected.
    i16x8_abs,

    /// Use `.i32x4_abs` when a `std.wasm.SimdOpcode` value is expected.
    i32x4_abs,

    /// Use `.i64x2_abs` when a `std.wasm.SimdOpcode` value is expected.
    i64x2_abs,

    /// Use `.i8x16_neg` when a `std.wasm.SimdOpcode` value is expected.
    i8x16_neg,

    /// Use `.i16x8_neg` when a `std.wasm.SimdOpcode` value is expected.
    i16x8_neg,

    /// Use `.i32x4_neg` when a `std.wasm.SimdOpcode` value is expected.
    i32x4_neg,

    /// Use `.i64x2_neg` when a `std.wasm.SimdOpcode` value is expected.
    i64x2_neg,

    /// Use `.i8x16_popcnt` when a `std.wasm.SimdOpcode` value is expected.
    i8x16_popcnt,

    /// Use `.i16x8_q15mulr_sat_s` when a `std.wasm.SimdOpcode` value is expected.
    i16x8_q15mulr_sat_s,

    /// Use `.i8x16_all_true` when a `std.wasm.SimdOpcode` value is expected.
    i8x16_all_true,

    /// Use `.i16x8_all_true` when a `std.wasm.SimdOpcode` value is expected.
    i16x8_all_true,

    /// Use `.i32x4_all_true` when a `std.wasm.SimdOpcode` value is expected.
    i32x4_all_true,

    /// Use `.i64x2_all_true` when a `std.wasm.SimdOpcode` value is expected.
    i64x2_all_true,

    /// Use `.i8x16_bitmask` when a `std.wasm.SimdOpcode` value is expected.
    i8x16_bitmask,

    /// Use `.i16x8_bitmask` when a `std.wasm.SimdOpcode` value is expected.
    i16x8_bitmask,

    /// Use `.i32x4_bitmask` when a `std.wasm.SimdOpcode` value is expected.
    i32x4_bitmask,

    /// Use `.i64x2_bitmask` when a `std.wasm.SimdOpcode` value is expected.
    i64x2_bitmask,

    /// Use `.i8x16_narrow_i16x8_s` when a `std.wasm.SimdOpcode` value is expected.
    i8x16_narrow_i16x8_s,

    /// Use `.i16x8_narrow_i32x4_s` when a `std.wasm.SimdOpcode` value is expected.
    i16x8_narrow_i32x4_s,

    /// Use `.i8x16_narrow_i16x8_u` when a `std.wasm.SimdOpcode` value is expected.
    i8x16_narrow_i16x8_u,

    /// Use `.i16x8_narrow_i32x4_u` when a `std.wasm.SimdOpcode` value is expected.
    i16x8_narrow_i32x4_u,

    /// Use `.f32x4_ceil` when a `std.wasm.SimdOpcode` value is expected.
    f32x4_ceil,

    /// Use `.i16x8_extend_low_i8x16_s` when a `std.wasm.SimdOpcode` value is expected.
    i16x8_extend_low_i8x16_s,

    /// Use `.i32x4_extend_low_i16x8_s` when a `std.wasm.SimdOpcode` value is expected.
    i32x4_extend_low_i16x8_s,

    /// Use `.i64x2_extend_low_i32x4_s` when a `std.wasm.SimdOpcode` value is expected.
    i64x2_extend_low_i32x4_s,

    /// Use `.f32x4_floor` when a `std.wasm.SimdOpcode` value is expected.
    f32x4_floor,

    /// Use `.i16x8_extend_high_i8x16_s` when a `std.wasm.SimdOpcode` value is expected.
    i16x8_extend_high_i8x16_s,

    /// Use `.i32x4_extend_high_i16x8_s` when a `std.wasm.SimdOpcode` value is expected.
    i32x4_extend_high_i16x8_s,

    /// Use `.i64x2_extend_high_i32x4_s` when a `std.wasm.SimdOpcode` value is expected.
    i64x2_extend_high_i32x4_s,

    /// Use `.f32x4_trunc` when a `std.wasm.SimdOpcode` value is expected.
    f32x4_trunc,

    /// Use `.i16x8_extend_low_i8x16_u` when a `std.wasm.SimdOpcode` value is expected.
    i16x8_extend_low_i8x16_u,

    /// Use `.i32x4_extend_low_i16x8_u` when a `std.wasm.SimdOpcode` value is expected.
    i32x4_extend_low_i16x8_u,

    /// Use `.i64x2_extend_low_i32x4_u` when a `std.wasm.SimdOpcode` value is expected.
    i64x2_extend_low_i32x4_u,

    /// Use `.f32x4_nearest` when a `std.wasm.SimdOpcode` value is expected.
    f32x4_nearest,

    /// Use `.i16x8_extend_high_i8x16_u` when a `std.wasm.SimdOpcode` value is expected.
    i16x8_extend_high_i8x16_u,

    /// Use `.i32x4_extend_high_i16x8_u` when a `std.wasm.SimdOpcode` value is expected.
    i32x4_extend_high_i16x8_u,

    /// Use `.i64x2_extend_high_i32x4_u` when a `std.wasm.SimdOpcode` value is expected.
    i64x2_extend_high_i32x4_u,

    /// Use `.i8x16_shl` when a `std.wasm.SimdOpcode` value is expected.
    i8x16_shl,

    /// Use `.i16x8_shl` when a `std.wasm.SimdOpcode` value is expected.
    i16x8_shl,

    /// Use `.i32x4_shl` when a `std.wasm.SimdOpcode` value is expected.
    i32x4_shl,

    /// Use `.i64x2_shl` when a `std.wasm.SimdOpcode` value is expected.
    i64x2_shl,

    /// Use `.i8x16_shr_s` when a `std.wasm.SimdOpcode` value is expected.
    i8x16_shr_s,

    /// Use `.i16x8_shr_s` when a `std.wasm.SimdOpcode` value is expected.
    i16x8_shr_s,

    /// Use `.i32x4_shr_s` when a `std.wasm.SimdOpcode` value is expected.
    i32x4_shr_s,

    /// Use `.i64x2_shr_s` when a `std.wasm.SimdOpcode` value is expected.
    i64x2_shr_s,

    /// Use `.i8x16_shr_u` when a `std.wasm.SimdOpcode` value is expected.
    i8x16_shr_u,

    /// Use `.i16x8_shr_u` when a `std.wasm.SimdOpcode` value is expected.
    i16x8_shr_u,

    /// Use `.i32x4_shr_u` when a `std.wasm.SimdOpcode` value is expected.
    i32x4_shr_u,

    /// Use `.i64x2_shr_u` when a `std.wasm.SimdOpcode` value is expected.
    i64x2_shr_u,

    /// Use `.i8x16_add` when a `std.wasm.SimdOpcode` value is expected.
    i8x16_add,

    /// Use `.i16x8_add` when a `std.wasm.SimdOpcode` value is expected.
    i16x8_add,

    /// Use `.i32x4_add` when a `std.wasm.SimdOpcode` value is expected.
    i32x4_add,

    /// Use `.i64x2_add` when a `std.wasm.SimdOpcode` value is expected.
    i64x2_add,

    /// Use `.i8x16_add_sat_s` when a `std.wasm.SimdOpcode` value is expected.
    i8x16_add_sat_s,

    /// Use `.i16x8_add_sat_s` when a `std.wasm.SimdOpcode` value is expected.
    i16x8_add_sat_s,

    /// Use `.i8x16_add_sat_u` when a `std.wasm.SimdOpcode` value is expected.
    i8x16_add_sat_u,

    /// Use `.i16x8_add_sat_u` when a `std.wasm.SimdOpcode` value is expected.
    i16x8_add_sat_u,

    /// Use `.i8x16_sub` when a `std.wasm.SimdOpcode` value is expected.
    i8x16_sub,

    /// Use `.i16x8_sub` when a `std.wasm.SimdOpcode` value is expected.
    i16x8_sub,

    /// Use `.i32x4_sub` when a `std.wasm.SimdOpcode` value is expected.
    i32x4_sub,

    /// Use `.i64x2_sub` when a `std.wasm.SimdOpcode` value is expected.
    i64x2_sub,

    /// Use `.i8x16_sub_sat_s` when a `std.wasm.SimdOpcode` value is expected.
    i8x16_sub_sat_s,

    /// Use `.i16x8_sub_sat_s` when a `std.wasm.SimdOpcode` value is expected.
    i16x8_sub_sat_s,

    /// Use `.i8x16_sub_sat_u` when a `std.wasm.SimdOpcode` value is expected.
    i8x16_sub_sat_u,

    /// Use `.i16x8_sub_sat_u` when a `std.wasm.SimdOpcode` value is expected.
    i16x8_sub_sat_u,

    /// Use `.f64x2_ceil` when a `std.wasm.SimdOpcode` value is expected.
    f64x2_ceil,

    /// Use `.f64x2_nearest` when a `std.wasm.SimdOpcode` value is expected.
    f64x2_nearest,

    /// Use `.f64x2_floor` when a `std.wasm.SimdOpcode` value is expected.
    f64x2_floor,

    /// Use `.i16x8_mul` when a `std.wasm.SimdOpcode` value is expected.
    i16x8_mul,

    /// Use `.i32x4_mul` when a `std.wasm.SimdOpcode` value is expected.
    i32x4_mul,

    /// Use `.i64x2_mul` when a `std.wasm.SimdOpcode` value is expected.
    i64x2_mul,

    /// Use `.i8x16_min_s` when a `std.wasm.SimdOpcode` value is expected.
    i8x16_min_s,

    /// Use `.i16x8_min_s` when a `std.wasm.SimdOpcode` value is expected.
    i16x8_min_s,

    /// Use `.i32x4_min_s` when a `std.wasm.SimdOpcode` value is expected.
    i32x4_min_s,

    /// Use `.i64x2_eq` when a `std.wasm.SimdOpcode` value is expected.
    i64x2_eq,

    /// Use `.i8x16_min_u` when a `std.wasm.SimdOpcode` value is expected.
    i8x16_min_u,

    /// Use `.i16x8_min_u` when a `std.wasm.SimdOpcode` value is expected.
    i16x8_min_u,

    /// Use `.i32x4_min_u` when a `std.wasm.SimdOpcode` value is expected.
    i32x4_min_u,

    /// Use `.i64x2_ne` when a `std.wasm.SimdOpcode` value is expected.
    i64x2_ne,

    /// Use `.i8x16_max_s` when a `std.wasm.SimdOpcode` value is expected.
    i8x16_max_s,

    /// Use `.i16x8_max_s` when a `std.wasm.SimdOpcode` value is expected.
    i16x8_max_s,

    /// Use `.i32x4_max_s` when a `std.wasm.SimdOpcode` value is expected.
    i32x4_max_s,

    /// Use `.i64x2_lt_s` when a `std.wasm.SimdOpcode` value is expected.
    i64x2_lt_s,

    /// Use `.i8x16_max_u` when a `std.wasm.SimdOpcode` value is expected.
    i8x16_max_u,

    /// Use `.i16x8_max_u` when a `std.wasm.SimdOpcode` value is expected.
    i16x8_max_u,

    /// Use `.i32x4_max_u` when a `std.wasm.SimdOpcode` value is expected.
    i32x4_max_u,

    /// Use `.i64x2_gt_s` when a `std.wasm.SimdOpcode` value is expected.
    i64x2_gt_s,

    /// Use `.f64x2_trunc` when a `std.wasm.SimdOpcode` value is expected.
    f64x2_trunc,

    /// Use `.i32x4_dot_i16x8_s` when a `std.wasm.SimdOpcode` value is expected.
    i32x4_dot_i16x8_s,

    /// Use `.i64x2_le_s` when a `std.wasm.SimdOpcode` value is expected.
    i64x2_le_s,

    /// Use `.i8x16_avgr_u` when a `std.wasm.SimdOpcode` value is expected.
    i8x16_avgr_u,

    /// Use `.i16x8_avgr_u` when a `std.wasm.SimdOpcode` value is expected.
    i16x8_avgr_u,

    /// Use `.i64x2_ge_s` when a `std.wasm.SimdOpcode` value is expected.
    i64x2_ge_s,

    /// Use `.i16x8_extadd_pairwise_i8x16_s` when a `std.wasm.SimdOpcode` value is expected.
    i16x8_extadd_pairwise_i8x16_s,

    /// Use `.i16x8_extmul_low_i8x16_s` when a `std.wasm.SimdOpcode` value is expected.
    i16x8_extmul_low_i8x16_s,

    /// Use `.i32x4_extmul_low_i16x8_s` when a `std.wasm.SimdOpcode` value is expected.
    i32x4_extmul_low_i16x8_s,

    /// Use `.i64x2_extmul_low_i32x4_s` when a `std.wasm.SimdOpcode` value is expected.
    i64x2_extmul_low_i32x4_s,

    /// Use `.i16x8_extadd_pairwise_i8x16_u` when a `std.wasm.SimdOpcode` value is expected.
    i16x8_extadd_pairwise_i8x16_u,

    /// Use `.i16x8_extmul_high_i8x16_s` when a `std.wasm.SimdOpcode` value is expected.
    i16x8_extmul_high_i8x16_s,

    /// Use `.i32x4_extmul_high_i16x8_s` when a `std.wasm.SimdOpcode` value is expected.
    i32x4_extmul_high_i16x8_s,

    /// Use `.i64x2_extmul_high_i32x4_s` when a `std.wasm.SimdOpcode` value is expected.
    i64x2_extmul_high_i32x4_s,

    /// Use `.i32x4_extadd_pairwise_i16x8_s` when a `std.wasm.SimdOpcode` value is expected.
    i32x4_extadd_pairwise_i16x8_s,

    /// Use `.i16x8_extmul_low_i8x16_u` when a `std.wasm.SimdOpcode` value is expected.
    i16x8_extmul_low_i8x16_u,

    /// Use `.i32x4_extmul_low_i16x8_u` when a `std.wasm.SimdOpcode` value is expected.
    i32x4_extmul_low_i16x8_u,

    /// Use `.i64x2_extmul_low_i32x4_u` when a `std.wasm.SimdOpcode` value is expected.
    i64x2_extmul_low_i32x4_u,

    /// Use `.i32x4_extadd_pairwise_i16x8_u` when a `std.wasm.SimdOpcode` value is expected.
    i32x4_extadd_pairwise_i16x8_u,

    /// Use `.i16x8_extmul_high_i8x16_u` when a `std.wasm.SimdOpcode` value is expected.
    i16x8_extmul_high_i8x16_u,

    /// Use `.i32x4_extmul_high_i16x8_u` when a `std.wasm.SimdOpcode` value is expected.
    i32x4_extmul_high_i16x8_u,

    /// Use `.i64x2_extmul_high_i32x4_u` when a `std.wasm.SimdOpcode` value is expected.
    i64x2_extmul_high_i32x4_u,

    /// Use `.f32x4_abs` when a `std.wasm.SimdOpcode` value is expected.
    f32x4_abs,

    /// Use `.f64x2_abs` when a `std.wasm.SimdOpcode` value is expected.
    f64x2_abs,

    /// Use `.f32x4_neg` when a `std.wasm.SimdOpcode` value is expected.
    f32x4_neg,

    /// Use `.f64x2_neg` when a `std.wasm.SimdOpcode` value is expected.
    f64x2_neg,

    /// Use `.f32x4_sqrt` when a `std.wasm.SimdOpcode` value is expected.
    f32x4_sqrt,

    /// Use `.f64x2_sqrt` when a `std.wasm.SimdOpcode` value is expected.
    f64x2_sqrt,

    /// Use `.f32x4_add` when a `std.wasm.SimdOpcode` value is expected.
    f32x4_add,

    /// Use `.f64x2_add` when a `std.wasm.SimdOpcode` value is expected.
    f64x2_add,

    /// Use `.f32x4_sub` when a `std.wasm.SimdOpcode` value is expected.
    f32x4_sub,

    /// Use `.f64x2_sub` when a `std.wasm.SimdOpcode` value is expected.
    f64x2_sub,

    /// Use `.f32x4_mul` when a `std.wasm.SimdOpcode` value is expected.
    f32x4_mul,

    /// Use `.f64x2_mul` when a `std.wasm.SimdOpcode` value is expected.
    f64x2_mul,

    /// Use `.f32x4_div` when a `std.wasm.SimdOpcode` value is expected.
    f32x4_div,

    /// Use `.f64x2_div` when a `std.wasm.SimdOpcode` value is expected.
    f64x2_div,

    /// Use `.f32x4_min` when a `std.wasm.SimdOpcode` value is expected.
    f32x4_min,

    /// Use `.f64x2_min` when a `std.wasm.SimdOpcode` value is expected.
    f64x2_min,

    /// Use `.f32x4_max` when a `std.wasm.SimdOpcode` value is expected.
    f32x4_max,

    /// Use `.f64x2_max` when a `std.wasm.SimdOpcode` value is expected.
    f64x2_max,

    /// Use `.f32x4_pmin` when a `std.wasm.SimdOpcode` value is expected.
    f32x4_pmin,

    /// Use `.f64x2_pmin` when a `std.wasm.SimdOpcode` value is expected.
    f64x2_pmin,

    /// Use `.f32x4_pmax` when a `std.wasm.SimdOpcode` value is expected.
    f32x4_pmax,

    /// Use `.f64x2_pmax` when a `std.wasm.SimdOpcode` value is expected.
    f64x2_pmax,

    /// Use `.i32x4_trunc_sat_f32x4_s` when a `std.wasm.SimdOpcode` value is expected.
    i32x4_trunc_sat_f32x4_s,

    /// Use `.i32x4_trunc_sat_f32x4_u` when a `std.wasm.SimdOpcode` value is expected.
    i32x4_trunc_sat_f32x4_u,

    /// Use `.f32x4_convert_i32x4_s` when a `std.wasm.SimdOpcode` value is expected.
    f32x4_convert_i32x4_s,

    /// Use `.f32x4_convert_i32x4_u` when a `std.wasm.SimdOpcode` value is expected.
    f32x4_convert_i32x4_u,

    /// Use `.i32x4_trunc_sat_f64x2_s_zero` when a `std.wasm.SimdOpcode` value is expected.
    i32x4_trunc_sat_f64x2_s_zero,

    /// Use `.i32x4_trunc_sat_f64x2_u_zero` when a `std.wasm.SimdOpcode` value is expected.
    i32x4_trunc_sat_f64x2_u_zero,

    /// Use `.f64x2_convert_low_i32x4_s` when a `std.wasm.SimdOpcode` value is expected.
    f64x2_convert_low_i32x4_s,

    /// Use `.f64x2_convert_low_i32x4_u` when a `std.wasm.SimdOpcode` value is expected.
    f64x2_convert_low_i32x4_u,

    /// Use `.i8x16_relaxed_swizzle` when a `std.wasm.SimdOpcode` value is expected.
    i8x16_relaxed_swizzle,

    /// Use `.i32x4_relaxed_trunc_f32x4_s` when a `std.wasm.SimdOpcode` value is expected.
    i32x4_relaxed_trunc_f32x4_s,

    /// Use `.i32x4_relaxed_trunc_f32x4_u` when a `std.wasm.SimdOpcode` value is expected.
    i32x4_relaxed_trunc_f32x4_u,

    /// Use `.i32x4_relaxed_trunc_f64x2_s_zero` when a `std.wasm.SimdOpcode` value is expected.
    i32x4_relaxed_trunc_f64x2_s_zero,

    /// Use `.i32x4_relaxed_trunc_f64x2_u_zero` when a `std.wasm.SimdOpcode` value is expected.
    i32x4_relaxed_trunc_f64x2_u_zero,

    /// Use `.f32x4_relaxed_madd` when a `std.wasm.SimdOpcode` value is expected.
    f32x4_relaxed_madd,

    /// Use `.f32x4_relaxed_nmadd` when a `std.wasm.SimdOpcode` value is expected.
    f32x4_relaxed_nmadd,

    /// Use `.f64x2_relaxed_madd` when a `std.wasm.SimdOpcode` value is expected.
    f64x2_relaxed_madd,

    /// Use `.f64x2_relaxed_nmadd` when a `std.wasm.SimdOpcode` value is expected.
    f64x2_relaxed_nmadd,

    /// Use `.i8x16_relaxed_laneselect` when a `std.wasm.SimdOpcode` value is expected.
    i8x16_relaxed_laneselect,

    /// Use `.i16x8_relaxed_laneselect` when a `std.wasm.SimdOpcode` value is expected.
    i16x8_relaxed_laneselect,

    /// Use `.i32x4_relaxed_laneselect` when a `std.wasm.SimdOpcode` value is expected.
    i32x4_relaxed_laneselect,

    /// Use `.i64x2_relaxed_laneselect` when a `std.wasm.SimdOpcode` value is expected.
    i64x2_relaxed_laneselect,

    /// Use `.f32x4_relaxed_min` when a `std.wasm.SimdOpcode` value is expected.
    f32x4_relaxed_min,

    /// Use `.f32x4_relaxed_max` when a `std.wasm.SimdOpcode` value is expected.
    f32x4_relaxed_max,

    /// Use `.f64x2_relaxed_min` when a `std.wasm.SimdOpcode` value is expected.
    f64x2_relaxed_min,

    /// Use `.f64x2_relaxed_max` when a `std.wasm.SimdOpcode` value is expected.
    f64x2_relaxed_max,

    /// Use `.i16x8_relaxed_q15mulr_s` when a `std.wasm.SimdOpcode` value is expected.
    i16x8_relaxed_q15mulr_s,

    /// Use `.i16x8_relaxed_dot_i8x16_i7x16_s` when a `std.wasm.SimdOpcode` value is expected.
    i16x8_relaxed_dot_i8x16_i7x16_s,

    /// Use `.i32x4_relaxed_dot_i8x16_i7x16_add_s` when a `std.wasm.SimdOpcode` value is expected.
    i32x4_relaxed_dot_i8x16_i7x16_add_s,

    /// Use `.f32x4_relaxed_dot_bf16x8_add_f32x4` when a `std.wasm.SimdOpcode` value is expected.
    f32x4_relaxed_dot_bf16x8_add_f32x4,
  };

  /// Atomic opcodes that require a prefix `0xFE`.
  /// Each opcode represents a varuint32, meaning
  /// they are encoded as leb128 in binary.
  pub const AtomicsOpcode = enum {

    /// Use `.memory_atomic_notify` when a `std.wasm.AtomicsOpcode` value is expected.
    memory_atomic_notify,

    /// Use `.memory_atomic_wait32` when a `std.wasm.AtomicsOpcode` value is expected.
    memory_atomic_wait32,

    /// Use `.memory_atomic_wait64` when a `std.wasm.AtomicsOpcode` value is expected.
    memory_atomic_wait64,

    /// Use `.atomic_fence` when a `std.wasm.AtomicsOpcode` value is expected.
    atomic_fence,

    /// Use `.i32_atomic_load` when a `std.wasm.AtomicsOpcode` value is expected.
    i32_atomic_load,

    /// Use `.i64_atomic_load` when a `std.wasm.AtomicsOpcode` value is expected.
    i64_atomic_load,

    /// Use `.i32_atomic_load8_u` when a `std.wasm.AtomicsOpcode` value is expected.
    i32_atomic_load8_u,

    /// Use `.i32_atomic_load16_u` when a `std.wasm.AtomicsOpcode` value is expected.
    i32_atomic_load16_u,

    /// Use `.i64_atomic_load8_u` when a `std.wasm.AtomicsOpcode` value is expected.
    i64_atomic_load8_u,

    /// Use `.i64_atomic_load16_u` when a `std.wasm.AtomicsOpcode` value is expected.
    i64_atomic_load16_u,

    /// Use `.i64_atomic_load32_u` when a `std.wasm.AtomicsOpcode` value is expected.
    i64_atomic_load32_u,

    /// Use `.i32_atomic_store` when a `std.wasm.AtomicsOpcode` value is expected.
    i32_atomic_store,

    /// Use `.i64_atomic_store` when a `std.wasm.AtomicsOpcode` value is expected.
    i64_atomic_store,

    /// Use `.i32_atomic_store8` when a `std.wasm.AtomicsOpcode` value is expected.
    i32_atomic_store8,

    /// Use `.i32_atomic_store16` when a `std.wasm.AtomicsOpcode` value is expected.
    i32_atomic_store16,

    /// Use `.i64_atomic_store8` when a `std.wasm.AtomicsOpcode` value is expected.
    i64_atomic_store8,

    /// Use `.i64_atomic_store16` when a `std.wasm.AtomicsOpcode` value is expected.
    i64_atomic_store16,

    /// Use `.i64_atomic_store32` when a `std.wasm.AtomicsOpcode` value is expected.
    i64_atomic_store32,

    /// Use `.i32_atomic_rmw_add` when a `std.wasm.AtomicsOpcode` value is expected.
    i32_atomic_rmw_add,

    /// Use `.i64_atomic_rmw_add` when a `std.wasm.AtomicsOpcode` value is expected.
    i64_atomic_rmw_add,

    /// Use `.i32_atomic_rmw8_add_u` when a `std.wasm.AtomicsOpcode` value is expected.
    i32_atomic_rmw8_add_u,

    /// Use `.i32_atomic_rmw16_add_u` when a `std.wasm.AtomicsOpcode` value is expected.
    i32_atomic_rmw16_add_u,

    /// Use `.i64_atomic_rmw8_add_u` when a `std.wasm.AtomicsOpcode` value is expected.
    i64_atomic_rmw8_add_u,

    /// Use `.i64_atomic_rmw16_add_u` when a `std.wasm.AtomicsOpcode` value is expected.
    i64_atomic_rmw16_add_u,

    /// Use `.i64_atomic_rmw32_add_u` when a `std.wasm.AtomicsOpcode` value is expected.
    i64_atomic_rmw32_add_u,

    /// Use `.i32_atomic_rmw_sub` when a `std.wasm.AtomicsOpcode` value is expected.
    i32_atomic_rmw_sub,

    /// Use `.i64_atomic_rmw_sub` when a `std.wasm.AtomicsOpcode` value is expected.
    i64_atomic_rmw_sub,

    /// Use `.i32_atomic_rmw8_sub_u` when a `std.wasm.AtomicsOpcode` value is expected.
    i32_atomic_rmw8_sub_u,

    /// Use `.i32_atomic_rmw16_sub_u` when a `std.wasm.AtomicsOpcode` value is expected.
    i32_atomic_rmw16_sub_u,

    /// Use `.i64_atomic_rmw8_sub_u` when a `std.wasm.AtomicsOpcode` value is expected.
    i64_atomic_rmw8_sub_u,

    /// Use `.i64_atomic_rmw16_sub_u` when a `std.wasm.AtomicsOpcode` value is expected.
    i64_atomic_rmw16_sub_u,

    /// Use `.i64_atomic_rmw32_sub_u` when a `std.wasm.AtomicsOpcode` value is expected.
    i64_atomic_rmw32_sub_u,

    /// Use `.i32_atomic_rmw_and` when a `std.wasm.AtomicsOpcode` value is expected.
    i32_atomic_rmw_and,

    /// Use `.i64_atomic_rmw_and` when a `std.wasm.AtomicsOpcode` value is expected.
    i64_atomic_rmw_and,

    /// Use `.i32_atomic_rmw8_and_u` when a `std.wasm.AtomicsOpcode` value is expected.
    i32_atomic_rmw8_and_u,

    /// Use `.i32_atomic_rmw16_and_u` when a `std.wasm.AtomicsOpcode` value is expected.
    i32_atomic_rmw16_and_u,

    /// Use `.i64_atomic_rmw8_and_u` when a `std.wasm.AtomicsOpcode` value is expected.
    i64_atomic_rmw8_and_u,

    /// Use `.i64_atomic_rmw16_and_u` when a `std.wasm.AtomicsOpcode` value is expected.
    i64_atomic_rmw16_and_u,

    /// Use `.i64_atomic_rmw32_and_u` when a `std.wasm.AtomicsOpcode` value is expected.
    i64_atomic_rmw32_and_u,

    /// Use `.i32_atomic_rmw_or` when a `std.wasm.AtomicsOpcode` value is expected.
    i32_atomic_rmw_or,

    /// Use `.i64_atomic_rmw_or` when a `std.wasm.AtomicsOpcode` value is expected.
    i64_atomic_rmw_or,

    /// Use `.i32_atomic_rmw8_or_u` when a `std.wasm.AtomicsOpcode` value is expected.
    i32_atomic_rmw8_or_u,

    /// Use `.i32_atomic_rmw16_or_u` when a `std.wasm.AtomicsOpcode` value is expected.
    i32_atomic_rmw16_or_u,

    /// Use `.i64_atomic_rmw8_or_u` when a `std.wasm.AtomicsOpcode` value is expected.
    i64_atomic_rmw8_or_u,

    /// Use `.i64_atomic_rmw16_or_u` when a `std.wasm.AtomicsOpcode` value is expected.
    i64_atomic_rmw16_or_u,

    /// Use `.i64_atomic_rmw32_or_u` when a `std.wasm.AtomicsOpcode` value is expected.
    i64_atomic_rmw32_or_u,

    /// Use `.i32_atomic_rmw_xor` when a `std.wasm.AtomicsOpcode` value is expected.
    i32_atomic_rmw_xor,

    /// Use `.i64_atomic_rmw_xor` when a `std.wasm.AtomicsOpcode` value is expected.
    i64_atomic_rmw_xor,

    /// Use `.i32_atomic_rmw8_xor_u` when a `std.wasm.AtomicsOpcode` value is expected.
    i32_atomic_rmw8_xor_u,

    /// Use `.i32_atomic_rmw16_xor_u` when a `std.wasm.AtomicsOpcode` value is expected.
    i32_atomic_rmw16_xor_u,

    /// Use `.i64_atomic_rmw8_xor_u` when a `std.wasm.AtomicsOpcode` value is expected.
    i64_atomic_rmw8_xor_u,

    /// Use `.i64_atomic_rmw16_xor_u` when a `std.wasm.AtomicsOpcode` value is expected.
    i64_atomic_rmw16_xor_u,

    /// Use `.i64_atomic_rmw32_xor_u` when a `std.wasm.AtomicsOpcode` value is expected.
    i64_atomic_rmw32_xor_u,

    /// Use `.i32_atomic_rmw_xchg` when a `std.wasm.AtomicsOpcode` value is expected.
    i32_atomic_rmw_xchg,

    /// Use `.i64_atomic_rmw_xchg` when a `std.wasm.AtomicsOpcode` value is expected.
    i64_atomic_rmw_xchg,

    /// Use `.i32_atomic_rmw8_xchg_u` when a `std.wasm.AtomicsOpcode` value is expected.
    i32_atomic_rmw8_xchg_u,

    /// Use `.i32_atomic_rmw16_xchg_u` when a `std.wasm.AtomicsOpcode` value is expected.
    i32_atomic_rmw16_xchg_u,

    /// Use `.i64_atomic_rmw8_xchg_u` when a `std.wasm.AtomicsOpcode` value is expected.
    i64_atomic_rmw8_xchg_u,

    /// Use `.i64_atomic_rmw16_xchg_u` when a `std.wasm.AtomicsOpcode` value is expected.
    i64_atomic_rmw16_xchg_u,

    /// Use `.i64_atomic_rmw32_xchg_u` when a `std.wasm.AtomicsOpcode` value is expected.
    i64_atomic_rmw32_xchg_u,

    /// Use `.i32_atomic_rmw_cmpxchg` when a `std.wasm.AtomicsOpcode` value is expected.
    i32_atomic_rmw_cmpxchg,

    /// Use `.i64_atomic_rmw_cmpxchg` when a `std.wasm.AtomicsOpcode` value is expected.
    i64_atomic_rmw_cmpxchg,

    /// Use `.i32_atomic_rmw8_cmpxchg_u` when a `std.wasm.AtomicsOpcode` value is expected.
    i32_atomic_rmw8_cmpxchg_u,

    /// Use `.i32_atomic_rmw16_cmpxchg_u` when a `std.wasm.AtomicsOpcode` value is expected.
    i32_atomic_rmw16_cmpxchg_u,

    /// Use `.i64_atomic_rmw8_cmpxchg_u` when a `std.wasm.AtomicsOpcode` value is expected.
    i64_atomic_rmw8_cmpxchg_u,

    /// Use `.i64_atomic_rmw16_cmpxchg_u` when a `std.wasm.AtomicsOpcode` value is expected.
    i64_atomic_rmw16_cmpxchg_u,

    /// Use `.i64_atomic_rmw32_cmpxchg_u` when a `std.wasm.AtomicsOpcode` value is expected.
    i64_atomic_rmw32_cmpxchg_u,
  };

  /// Enum representing all Wasm value types as per spec:
  /// https://webassembly.github.io/spec/core/binary/types.html
  pub const Valtype = enum {

    /// Use `.i32` when a `std.wasm.Valtype` value is expected.
    i32,

    /// Use `.i64` when a `std.wasm.Valtype` value is expected.
    i64,

    /// Use `.f32` when a `std.wasm.Valtype` value is expected.
    f32,

    /// Use `.f64` when a `std.wasm.Valtype` value is expected.
    f64,

    /// Use `.v128` when a `std.wasm.Valtype` value is expected.
    v128,
  };

  /// Reference types, where the funcref references to a function regardless of its type
  /// and ref references an object from the embedder.
  pub const RefType = enum {

    /// Use `.funcref` when a `std.wasm.RefType` value is expected.
    funcref,

    /// Use `.externref` when a `std.wasm.RefType` value is expected.
    externref,
  };

  /// Limits classify the size range of resizeable storage associated with memory types and table types.
  pub const Limits = struct {

    /// Field of `std.wasm.Limits` with type `Flags`.
    flags: Flags,

    /// Field of `std.wasm.Limits` with type `u32`.
    min: u32,

    /// Field of `std.wasm.Limits` with type `u32`.
    max: u32,

    /// The `std.wasm.Limits.Flags` struct in `std.wasm.Limits`.
    pub const Flags = struct {

      /// Field of `std.wasm.Limits.Flags` with type `bool`.
      has_max: bool,

      /// Field of `std.wasm.Limits.Flags` with type `bool`.
      is_shared: bool,

      /// Field of `std.wasm.Limits.Flags` with type `u6`. Defaults to `0`.
      reserved: u6,
    };
  };

  /// Initialization expressions are used to set the initial value on an object
  /// when a wasm module is being loaded.
  pub const InitExpression = union {

    /// Use `.i32_const` when a `std.wasm.InitExpression` value is expected.
    i32_const,

    /// Use `.i64_const` when a `std.wasm.InitExpression` value is expected.
    i64_const,

    /// Use `.f32_const` when a `std.wasm.InitExpression` value is expected.
    f32_const,

    /// Use `.f64_const` when a `std.wasm.InitExpression` value is expected.
    f64_const,

    /// Use `.global_get` when a `std.wasm.InitExpression` value is expected.
    global_get,
  };

  /// Describes the layout of the memory where `min` represents
  /// the minimal amount of pages, and the optional `max` represents
  /// the max pages. When `null` will allow the host to determine the
  /// amount of pages.
  pub const Memory = struct {

    /// Field of `std.wasm.Memory` with type `Limits`.
    limits: Limits,
  };

  /// Wasm module sections as per spec:
  /// https://webassembly.github.io/spec/core/binary/modules.html
  pub const Section = enum {

    /// Use `.custom` when a `std.wasm.Section` value is expected.
    custom,

    /// Use `.type` when a `std.wasm.Section` value is expected.
    type,

    /// Use `.import` when a `std.wasm.Section` value is expected.
    import,

    /// Use `.function` when a `std.wasm.Section` value is expected.
    function,

    /// Use `.table` when a `std.wasm.Section` value is expected.
    table,

    /// Use `.memory` when a `std.wasm.Section` value is expected.
    memory,

    /// Use `.global` when a `std.wasm.Section` value is expected.
    global,

    /// Use `.start` when a `std.wasm.Section` value is expected.
    start,

    /// Use `.element` when a `std.wasm.Section` value is expected.
    element,

    /// Use `.code` when a `std.wasm.Section` value is expected.
    code,

    /// Use `.data` when a `std.wasm.Section` value is expected.
    data,

    /// Use `.data_count` when a `std.wasm.Section` value is expected.
    data_count,
  };

  /// The kind of the type when importing or exporting to/from the host environment.
  /// https://webassembly.github.io/spec/core/syntax/modules.html
  pub const ExternalKind = enum {

    /// Use `.function` when a `std.wasm.ExternalKind` value is expected.
    function,

    /// Use `.table` when a `std.wasm.ExternalKind` value is expected.
    table,

    /// Use `.memory` when a `std.wasm.ExternalKind` value is expected.
    memory,

    /// Use `.global` when a `std.wasm.ExternalKind` value is expected.
    global,
  };

  /// Defines the enum values for each subsection id for the "Names" custom section
  /// as described by:
  /// https://webassembly.github.io/spec/core/appendix/custom.html?highlight=name#name-section
  pub const NameSubsection = enum {

    /// Use `.module` when a `std.wasm.NameSubsection` value is expected.
    module,

    /// Use `.function` when a `std.wasm.NameSubsection` value is expected.
    function,

    /// Use `.local` when a `std.wasm.NameSubsection` value is expected.
    local,

    /// Use `.label` when a `std.wasm.NameSubsection` value is expected.
    label,

    /// Use `.type` when a `std.wasm.NameSubsection` value is expected.
    type,

    /// Use `.table` when a `std.wasm.NameSubsection` value is expected.
    table,

    /// Use `.memory` when a `std.wasm.NameSubsection` value is expected.
    memory,

    /// Use `.global` when a `std.wasm.NameSubsection` value is expected.
    global,

    /// Use `.elem_segment` when a `std.wasm.NameSubsection` value is expected.
    elem_segment,

    /// Use `.data_segment` when a `std.wasm.NameSubsection` value is expected.
    data_segment,
  };

  /// Use `std.wasm.element_type` from `std.wasm`. Defined as `0x70`.
  pub const element_type: u8 = 0x70;

  /// Use `std.wasm.function_type` from `std.wasm`. Defined as `0x60`.
  pub const function_type: u8 = 0x60;

  /// Use `std.wasm.result_type` from `std.wasm`. Defined as `0x40`.
  pub const result_type: u8 = 0x40;

  /// Represents a block which will not return a value
  pub const BlockType = enum {

    /// Use `.empty` when a `std.wasm.BlockType` value is expected.
    empty,

    /// Use `.i32` when a `std.wasm.BlockType` value is expected.
    i32,

    /// Use `.i64` when a `std.wasm.BlockType` value is expected.
    i64,

    /// Use `.f32` when a `std.wasm.BlockType` value is expected.
    f32,

    /// Use `.f64` when a `std.wasm.BlockType` value is expected.
    f64,

    /// Use `.v128` when a `std.wasm.BlockType` value is expected.
    v128,

    /// Call `std.wasm.BlockType.fromValtype(valtype: Valtype)`. The result type is `BlockType`.
    pub fn fromValtype(valtype: Valtype) BlockType { unreachable; }
  };

  /// Use `std.wasm.magic` from `std.wasm`. See `wasm.zig` for the target-specific definition.
  pub const magic = undefined;

  /// Use `std.wasm.version` from `std.wasm`. See `wasm.zig` for the target-specific definition.
  pub const version = undefined;

  /// Use `std.wasm.page_size` from `std.wasm`. Defined as `64 * 1024`.
  pub const page_size = 64 * 1024;
};

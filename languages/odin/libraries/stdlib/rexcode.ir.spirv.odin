import "core:rexcode/ir/spirv"

// Use `import "core:rexcode/ir/spirv"` for spirv support. The module provides `abort_khr`, `abs_i_sub_intel`, `abs_u_sub_intel` and `access_chain`.
package rexcode_spirv

  // Append the SPIR-V instruction `OpAbortKHR` to builder `b`.
  abort_khr :: proc(b: ^Builder, op1: Id, op2: Id)

  // Append the SPIR-V instruction `OpAbsISubINTEL` to builder `b`. Returns the new result ID for use as an operand in subsequent instructions.
  abs_i_sub_intel :: proc(b: ^Builder, result_type: Type_Ref, op1: Id, op2: Id) -> Id

  // Append the SPIR-V instruction `OpAbsUSubINTEL` to builder `b`. Returns the new result ID for use as an operand in subsequent instructions.
  abs_u_sub_intel :: proc(b: ^Builder, result_type: Type_Ref, op1: Id, op2: Id) -> Id

  // Append the SPIR-V instruction `OpAccessChain` to builder `b`. Returns the new result ID for use as an operand in subsequent instructions.
  access_chain :: proc(b: ^Builder, result_type: Type_Ref, op1: Id, op2: []Id) -> Id

  // Append the SPIR-V instruction `OpAliasDomainDeclINTEL` to builder `b`. Returns the new result ID for use as an operand in subsequent instructions.
  alias_domain_decl_intel :: proc(b: ^Builder, op1: Maybe(Id)) -> Id

  // Append the SPIR-V instruction `OpAliasScopeDeclINTEL` to builder `b`. Returns the new result ID for use as an operand in subsequent instructions.
  alias_scope_decl_intel :: proc(b: ^Builder, op1: Id, op2: Maybe(Id)) -> Id

  // Append the SPIR-V instruction `OpAliasScopeListDeclINTEL` to builder `b`. Returns the new result ID for use as an operand in subsequent instructions.
  alias_scope_list_decl_intel :: proc(b: ^Builder, op1: []Id) -> Id

  // Append the SPIR-V instruction `OpAll` to builder `b`. Returns the new result ID for use as an operand in subsequent instructions.
  all :: proc(b: ^Builder, result_type: Type_Ref, op1: Id) -> Id

  // Allocate a fresh result <id>.
  alloc_id :: proc(b: ^Builder) -> Id

  // Append the SPIR-V instruction `OpAllocateNodePayloadsAMDX` to builder `b`. Returns the new result ID for use as an operand in subsequent instructions.
  allocate_node_payloads_amdx :: proc(b: ^Builder, result_type: Type_Ref, op1: Id, op2: Id, op3: Id) -> Id

  // Append the SPIR-V instruction `OpAny` to builder `b`. Returns the new result ID for use as an operand in subsequent instructions.
  any_ :: proc(b: ^Builder, result_type: Type_Ref, op1: Id) -> Id

  // Append the SPIR-V instruction `OpArbitraryFloatACosINTEL` to builder `b`. Returns the new result ID for use as an operand in subsequent instructions.
  arbitrary_float_a_cos_intel :: proc(b: ^Builder, result_type: Type_Ref, op1: Id, op2: i64, op3: i64, op4: i64, op5: i64, op6: i64) -> Id

  // Append the SPIR-V instruction `OpArbitraryFloatACosPiINTEL` to builder `b`. Returns the new result ID for use as an operand in subsequent instructions.
  arbitrary_float_a_cos_pi_intel :: proc(b: ^Builder, result_type: Type_Ref, op1: Id, op2: i64, op3: i64, op4: i64, op5: i64, op6: i64) -> Id

  // Append the SPIR-V instruction `OpArbitraryFloatASinINTEL` to builder `b`. Returns the new result ID for use as an operand in subsequent instructions.
  arbitrary_float_a_sin_intel :: proc(b: ^Builder, result_type: Type_Ref, op1: Id, op2: i64, op3: i64, op4: i64, op5: i64, op6: i64) -> Id

  // Append the SPIR-V instruction `OpArbitraryFloatASinPiINTEL` to builder `b`. Returns the new result ID for use as an operand in subsequent instructions.
  arbitrary_float_a_sin_pi_intel :: proc(b: ^Builder, result_type: Type_Ref, op1: Id, op2: i64, op3: i64, op4: i64, op5: i64, op6: i64) -> Id

  // Append the SPIR-V instruction `OpArbitraryFloatATan2INTEL` to builder `b`. Returns the new result ID for use as an operand in subsequent instructions.
  arbitrary_float_a_tan2_intel :: proc(b: ^Builder, result_type: Type_Ref, op1: Id, op2: i64, op3: Id, op4: i64, op5: i64, op6: i64, op7: i64, op8: i64) -> Id

  // Append the SPIR-V instruction `OpArbitraryFloatATanINTEL` to builder `b`. Returns the new result ID for use as an operand in subsequent instructions.
  arbitrary_float_a_tan_intel :: proc(b: ^Builder, result_type: Type_Ref, op1: Id, op2: i64, op3: i64, op4: i64, op5: i64, op6: i64) -> Id

  // Append the SPIR-V instruction `OpArbitraryFloatATanPiINTEL` to builder `b`. Returns the new result ID for use as an operand in subsequent instructions.
  arbitrary_float_a_tan_pi_intel :: proc(b: ^Builder, result_type: Type_Ref, op1: Id, op2: i64, op3: i64, op4: i64, op5: i64, op6: i64) -> Id

  // Append the SPIR-V instruction `OpArbitraryFloatAddALTERA` to builder `b`. Returns the new result ID for use as an operand in subsequent instructions.
  arbitrary_float_add_altera :: proc(b: ^Builder, result_type: Type_Ref, op1: Id, op2: i64, op3: Id, op4: i64, op5: i64, op6: i64, op7: i64, op8: i64) -> Id

  // Append the SPIR-V instruction `OpArbitraryFloatCastALTERA` to builder `b`. Returns the new result ID for use as an operand in subsequent instructions.
  arbitrary_float_cast_altera :: proc(b: ^Builder, result_type: Type_Ref, op1: Id, op2: i64, op3: i64, op4: i64, op5: i64, op6: i64) -> Id

  // Append the SPIR-V instruction `OpArbitraryFloatCastFromIntALTERA` to builder `b`. Returns the new result ID for use as an operand in subsequent instructions.
  arbitrary_float_cast_from_int_altera :: proc(b: ^Builder, result_type: Type_Ref, op1: Id, op2: i64, op3: i64, op4: i64, op5: i64, op6: i64) -> Id

  // Append the SPIR-V instruction `OpArbitraryFloatCastToIntALTERA` to builder `b`. Returns the new result ID for use as an operand in subsequent instructions.
  arbitrary_float_cast_to_int_altera :: proc(b: ^Builder, result_type: Type_Ref, op1: Id, op2: i64, op3: i64, op4: i64, op5: i64, op6: i64) -> Id

  // Append the SPIR-V instruction `OpArbitraryFloatCbrtALTERA` to builder `b`. Returns the new result ID for use as an operand in subsequent instructions.
  arbitrary_float_cbrt_altera :: proc(b: ^Builder, result_type: Type_Ref, op1: Id, op2: i64, op3: i64, op4: i64, op5: i64, op6: i64) -> Id

  // Append the SPIR-V instruction `OpArbitraryFloatCosINTEL` to builder `b`. Returns the new result ID for use as an operand in subsequent instructions.
  arbitrary_float_cos_intel :: proc(b: ^Builder, result_type: Type_Ref, op1: Id, op2: i64, op3: i64, op4: i64, op5: i64, op6: i64) -> Id

  // Append the SPIR-V instruction `OpArbitraryFloatCosPiINTEL` to builder `b`. Returns the new result ID for use as an operand in subsequent instructions.
  arbitrary_float_cos_pi_intel :: proc(b: ^Builder, result_type: Type_Ref, op1: Id, op2: i64, op3: i64, op4: i64, op5: i64, op6: i64) -> Id

  // Append the SPIR-V instruction `OpArbitraryFloatDivALTERA` to builder `b`. Returns the new result ID for use as an operand in subsequent instructions.
  arbitrary_float_div_altera :: proc(b: ^Builder, result_type: Type_Ref, op1: Id, op2: i64, op3: Id, op4: i64, op5: i64, op6: i64, op7: i64, op8: i64) -> Id

  // Append the SPIR-V instruction `OpArbitraryFloatEQALTERA` to builder `b`. Returns the new result ID for use as an operand in subsequent instructions.
  arbitrary_float_eqaltera :: proc(b: ^Builder, result_type: Type_Ref, op1: Id, op2: i64, op3: Id, op4: i64) -> Id

  // Append the SPIR-V instruction `OpArbitraryFloatExp10INTEL` to builder `b`. Returns the new result ID for use as an operand in subsequent instructions.
  arbitrary_float_exp10_intel :: proc(b: ^Builder, result_type: Type_Ref, op1: Id, op2: i64, op3: i64, op4: i64, op5: i64, op6: i64) -> Id

  // Append the SPIR-V instruction `OpArbitraryFloatExp2INTEL` to builder `b`. Returns the new result ID for use as an operand in subsequent instructions.
  arbitrary_float_exp2_intel :: proc(b: ^Builder, result_type: Type_Ref, op1: Id, op2: i64, op3: i64, op4: i64, op5: i64, op6: i64) -> Id

  // Append the SPIR-V instruction `OpArbitraryFloatExpINTEL` to builder `b`. Returns the new result ID for use as an operand in subsequent instructions.
  arbitrary_float_exp_intel :: proc(b: ^Builder, result_type: Type_Ref, op1: Id, op2: i64, op3: i64, op4: i64, op5: i64, op6: i64) -> Id

  // Append the SPIR-V instruction `OpArbitraryFloatExpm1INTEL` to builder `b`. Returns the new result ID for use as an operand in subsequent instructions.
  arbitrary_float_expm1_intel :: proc(b: ^Builder, result_type: Type_Ref, op1: Id, op2: i64, op3: i64, op4: i64, op5: i64, op6: i64) -> Id

  // Append the SPIR-V instruction `OpArbitraryFloatGEALTERA` to builder `b`. Returns the new result ID for use as an operand in subsequent instructions.
  arbitrary_float_gealtera :: proc(b: ^Builder, result_type: Type_Ref, op1: Id, op2: i64, op3: Id, op4: i64) -> Id

  // Append the SPIR-V instruction `OpArbitraryFloatGTALTERA` to builder `b`. Returns the new result ID for use as an operand in subsequent instructions.
  arbitrary_float_gtaltera :: proc(b: ^Builder, result_type: Type_Ref, op1: Id, op2: i64, op3: Id, op4: i64) -> Id

  // Append the SPIR-V instruction `OpArbitraryFloatHypotALTERA` to builder `b`. Returns the new result ID for use as an operand in subsequent instructions.
  arbitrary_float_hypot_altera :: proc(b: ^Builder, result_type: Type_Ref, op1: Id, op2: i64, op3: Id, op4: i64, op5: i64, op6: i64, op7: i64, op8: i64) -> Id

  // Append the SPIR-V instruction `OpArbitraryFloatLEALTERA` to builder `b`. Returns the new result ID for use as an operand in subsequent instructions.
  arbitrary_float_lealtera :: proc(b: ^Builder, result_type: Type_Ref, op1: Id, op2: i64, op3: Id, op4: i64) -> Id

  // Append the SPIR-V instruction `OpArbitraryFloatLog10INTEL` to builder `b`. Returns the new result ID for use as an operand in subsequent instructions.
  arbitrary_float_log10_intel :: proc(b: ^Builder, result_type: Type_Ref, op1: Id, op2: i64, op3: i64, op4: i64, op5: i64, op6: i64) -> Id

  // Append the SPIR-V instruction `OpArbitraryFloatLog1pINTEL` to builder `b`. Returns the new result ID for use as an operand in subsequent instructions.
  arbitrary_float_log1p_intel :: proc(b: ^Builder, result_type: Type_Ref, op1: Id, op2: i64, op3: i64, op4: i64, op5: i64, op6: i64) -> Id

  // Append the SPIR-V instruction `OpArbitraryFloatLog2INTEL` to builder `b`. Returns the new result ID for use as an operand in subsequent instructions.
  arbitrary_float_log2_intel :: proc(b: ^Builder, result_type: Type_Ref, op1: Id, op2: i64, op3: i64, op4: i64, op5: i64, op6: i64) -> Id

  // Append the SPIR-V instruction `OpArbitraryFloatLogINTEL` to builder `b`. Returns the new result ID for use as an operand in subsequent instructions.
  arbitrary_float_log_intel :: proc(b: ^Builder, result_type: Type_Ref, op1: Id, op2: i64, op3: i64, op4: i64, op5: i64, op6: i64) -> Id

  // Append the SPIR-V instruction `OpArbitraryFloatLTALTERA` to builder `b`. Returns the new result ID for use as an operand in subsequent instructions.
  arbitrary_float_ltaltera :: proc(b: ^Builder, result_type: Type_Ref, op1: Id, op2: i64, op3: Id, op4: i64) -> Id

  // Append the SPIR-V instruction `OpArbitraryFloatMulALTERA` to builder `b`. Returns the new result ID for use as an operand in subsequent instructions.
  arbitrary_float_mul_altera :: proc(b: ^Builder, result_type: Type_Ref, op1: Id, op2: i64, op3: Id, op4: i64, op5: i64, op6: i64, op7: i64, op8: i64) -> Id

  // Append the SPIR-V instruction `OpArbitraryFloatPowINTEL` to builder `b`. Returns the new result ID for use as an operand in subsequent instructions.
  arbitrary_float_pow_intel :: proc(b: ^Builder, result_type: Type_Ref, op1: Id, op2: i64, op3: Id, op4: i64, op5: i64, op6: i64, op7: i64, op8: i64) -> Id

  // Append the SPIR-V instruction `OpArbitraryFloatPowNINTEL` to builder `b`. Returns the new result ID for use as an operand in subsequent instructions.
  arbitrary_float_pow_nintel :: proc(b: ^Builder, result_type: Type_Ref, op1: Id, op2: i64, op3: Id, op4: i64, op5: i64, op6: i64, op7: i64, op8: i64) -> Id

  // Append the SPIR-V instruction `OpArbitraryFloatPowRINTEL` to builder `b`. Returns the new result ID for use as an operand in subsequent instructions.
  arbitrary_float_pow_rintel :: proc(b: ^Builder, result_type: Type_Ref, op1: Id, op2: i64, op3: Id, op4: i64, op5: i64, op6: i64, op7: i64, op8: i64) -> Id

  // Append the SPIR-V instruction `OpArbitraryFloatRSqrtALTERA` to builder `b`. Returns the new result ID for use as an operand in subsequent instructions.
  arbitrary_float_r_sqrt_altera :: proc(b: ^Builder, result_type: Type_Ref, op1: Id, op2: i64, op3: i64, op4: i64, op5: i64, op6: i64) -> Id

  // Append the SPIR-V instruction `OpArbitraryFloatRecipALTERA` to builder `b`. Returns the new result ID for use as an operand in subsequent instructions.
  arbitrary_float_recip_altera :: proc(b: ^Builder, result_type: Type_Ref, op1: Id, op2: i64, op3: i64, op4: i64, op5: i64, op6: i64) -> Id

  // Append the SPIR-V instruction `OpArbitraryFloatSinCosINTEL` to builder `b`. Returns the new result ID for use as an operand in subsequent instructions.
  arbitrary_float_sin_cos_intel :: proc(b: ^Builder, result_type: Type_Ref, op1: Id, op2: i64, op3: i64, op4: i64, op5: i64, op6: i64) -> Id

  // Append the SPIR-V instruction `OpArbitraryFloatSinCosPiALTERA` to builder `b`. Returns the new result ID for use as an operand in subsequent instructions.
  arbitrary_float_sin_cos_pi_altera :: proc(b: ^Builder, result_type: Type_Ref, op1: Id, op2: i64, op3: i64, op4: i64, op5: i64, op6: i64) -> Id

  // Append the SPIR-V instruction `OpArbitraryFloatSinINTEL` to builder `b`. Returns the new result ID for use as an operand in subsequent instructions.
  arbitrary_float_sin_intel :: proc(b: ^Builder, result_type: Type_Ref, op1: Id, op2: i64, op3: i64, op4: i64, op5: i64, op6: i64) -> Id

  // Append the SPIR-V instruction `OpArbitraryFloatSinPiINTEL` to builder `b`. Returns the new result ID for use as an operand in subsequent instructions.
  arbitrary_float_sin_pi_intel :: proc(b: ^Builder, result_type: Type_Ref, op1: Id, op2: i64, op3: i64, op4: i64, op5: i64, op6: i64) -> Id

  // Append the SPIR-V instruction `OpArbitraryFloatSqrtALTERA` to builder `b`. Returns the new result ID for use as an operand in subsequent instructions.
  arbitrary_float_sqrt_altera :: proc(b: ^Builder, result_type: Type_Ref, op1: Id, op2: i64, op3: i64, op4: i64, op5: i64, op6: i64) -> Id

  // Append the SPIR-V instruction `OpArbitraryFloatSubALTERA` to builder `b`. Returns the new result ID for use as an operand in subsequent instructions.
  arbitrary_float_sub_altera :: proc(b: ^Builder, result_type: Type_Ref, op1: Id, op2: i64, op3: Id, op4: i64, op5: i64, op6: i64, op7: i64, op8: i64) -> Id

  // Append the SPIR-V instruction `OpArithmeticFenceEXT` to builder `b`. Returns the new result ID for use as an operand in subsequent instructions.
  arithmetic_fence_ext :: proc(b: ^Builder, result_type: Type_Ref, op1: Id) -> Id

  // Append the SPIR-V instruction `OpArrayLength` to builder `b`. Returns the new result ID for use as an operand in subsequent instructions.
  array_length :: proc(b: ^Builder, result_type: Type_Ref, op1: Id, op2: i64) -> Id

  // Append the SPIR-V instruction `OpAsmCallINTEL` to builder `b`. Returns the new result ID for use as an operand in subsequent instructions.
  asm_call_intel :: proc(b: ^Builder, result_type: Type_Ref, op1: Id, op2: []Id) -> Id

  // Append the SPIR-V instruction `OpAsmINTEL` to builder `b`. Returns the new result ID for use as an operand in subsequent instructions.
  asm_intel :: proc(b: ^Builder, result_type: Type_Ref, op1: Id, op2: Id, op3: string, op4: string) -> Id

  // Append the SPIR-V instruction `OpAsmTargetINTEL` to builder `b`. Returns the new result ID for use as an operand in subsequent instructions.
  asm_target_intel :: proc(b: ^Builder, op1: string) -> Id

  // Append the SPIR-V instruction `OpAssumeTrueKHR` to builder `b`.
  assume_true_khr :: proc(b: ^Builder, op1: Id)

  // Append the SPIR-V instruction `OpAtomicAnd` to builder `b`. Returns the new result ID for use as an operand in subsequent instructions.
  atomic_and :: proc(b: ^Builder, result_type: Type_Ref, op1: Id, op2: Id, op3: Id, op4: Id) -> Id

  // Append the SPIR-V instruction `OpAtomicCompareExchange` to builder `b`. Returns the new result ID for use as an operand in subsequent instructions.
  atomic_compare_exchange :: proc(b: ^Builder, result_type: Type_Ref, op1: Id, op2: Id, op3: Id, op4: Id, op5: Id, op6: Id) -> Id

  // Append the SPIR-V instruction `OpAtomicCompareExchangeWeak` to builder `b`. Returns the new result ID for use as an operand in subsequent instructions.
  atomic_compare_exchange_weak :: proc(b: ^Builder, result_type: Type_Ref, op1: Id, op2: Id, op3: Id, op4: Id, op5: Id, op6: Id) -> Id

  // Append the SPIR-V instruction `OpAtomicExchange` to builder `b`. Returns the new result ID for use as an operand in subsequent instructions.
  atomic_exchange :: proc(b: ^Builder, result_type: Type_Ref, op1: Id, op2: Id, op3: Id, op4: Id) -> Id

  // Append the SPIR-V instruction `OpAtomicFAddEXT` to builder `b`. Returns the new result ID for use as an operand in subsequent instructions.
  atomic_f_add_ext :: proc(b: ^Builder, result_type: Type_Ref, op1: Id, op2: Id, op3: Id, op4: Id) -> Id

  // Append the SPIR-V instruction `OpAtomicFMaxEXT` to builder `b`. Returns the new result ID for use as an operand in subsequent instructions.
  atomic_f_max_ext :: proc(b: ^Builder, result_type: Type_Ref, op1: Id, op2: Id, op3: Id, op4: Id) -> Id

  // Append the SPIR-V instruction `OpAtomicFMinEXT` to builder `b`. Returns the new result ID for use as an operand in subsequent instructions.
  atomic_f_min_ext :: proc(b: ^Builder, result_type: Type_Ref, op1: Id, op2: Id, op3: Id, op4: Id) -> Id

  // Append the SPIR-V instruction `OpAtomicFlagClear` to builder `b`.
  atomic_flag_clear :: proc(b: ^Builder, op1: Id, op2: Id, op3: Id)

  // Append the SPIR-V instruction `OpAtomicFlagTestAndSet` to builder `b`. Returns the new result ID for use as an operand in subsequent instructions.
  atomic_flag_test_and_set :: proc(b: ^Builder, result_type: Type_Ref, op1: Id, op2: Id, op3: Id) -> Id

  // Append the SPIR-V instruction `OpAtomicIAdd` to builder `b`. Returns the new result ID for use as an operand in subsequent instructions.
  atomic_i_add :: proc(b: ^Builder, result_type: Type_Ref, op1: Id, op2: Id, op3: Id, op4: Id) -> Id

  // Append the SPIR-V instruction `OpAtomicIDecrement` to builder `b`. Returns the new result ID for use as an operand in subsequent instructions.
  atomic_i_decrement :: proc(b: ^Builder, result_type: Type_Ref, op1: Id, op2: Id, op3: Id) -> Id

  // Append the SPIR-V instruction `OpAtomicIIncrement` to builder `b`. Returns the new result ID for use as an operand in subsequent instructions.
  atomic_i_increment :: proc(b: ^Builder, result_type: Type_Ref, op1: Id, op2: Id, op3: Id) -> Id

  // Append the SPIR-V instruction `OpAtomicISub` to builder `b`. Returns the new result ID for use as an operand in subsequent instructions.
  atomic_i_sub :: proc(b: ^Builder, result_type: Type_Ref, op1: Id, op2: Id, op3: Id, op4: Id) -> Id

  // Append the SPIR-V instruction `OpAtomicLoad` to builder `b`. Returns the new result ID for use as an operand in subsequent instructions.
  atomic_load :: proc(b: ^Builder, result_type: Type_Ref, op1: Id, op2: Id, op3: Id) -> Id

  // Append the SPIR-V instruction `OpAtomicOr` to builder `b`. Returns the new result ID for use as an operand in subsequent instructions.
  atomic_or :: proc(b: ^Builder, result_type: Type_Ref, op1: Id, op2: Id, op3: Id, op4: Id) -> Id

  // Append the SPIR-V instruction `OpAtomicSMax` to builder `b`. Returns the new result ID for use as an operand in subsequent instructions.
  atomic_s_max :: proc(b: ^Builder, result_type: Type_Ref, op1: Id, op2: Id, op3: Id, op4: Id) -> Id

  // Append the SPIR-V instruction `OpAtomicSMin` to builder `b`. Returns the new result ID for use as an operand in subsequent instructions.
  atomic_s_min :: proc(b: ^Builder, result_type: Type_Ref, op1: Id, op2: Id, op3: Id, op4: Id) -> Id

  // Append the SPIR-V instruction `OpAtomicStore` to builder `b`.
  atomic_store :: proc(b: ^Builder, op1: Id, op2: Id, op3: Id, op4: Id)

  // Append the SPIR-V instruction `OpAtomicUMax` to builder `b`. Returns the new result ID for use as an operand in subsequent instructions.
  atomic_u_max :: proc(b: ^Builder, result_type: Type_Ref, op1: Id, op2: Id, op3: Id, op4: Id) -> Id

  // Append the SPIR-V instruction `OpAtomicUMin` to builder `b`. Returns the new result ID for use as an operand in subsequent instructions.
  atomic_u_min :: proc(b: ^Builder, result_type: Type_Ref, op1: Id, op2: Id, op3: Id, op4: Id) -> Id

  // Append the SPIR-V instruction `OpAtomicXor` to builder `b`. Returns the new result ID for use as an operand in subsequent instructions.
  atomic_xor :: proc(b: ^Builder, result_type: Type_Ref, op1: Id, op2: Id, op3: Id, op4: Id) -> Id

  // Append the SPIR-V instruction `OpBeginInvocationInterlockEXT` to builder `b`.
  begin_invocation_interlock_ext :: proc(b: ^Builder)

  // Append the SPIR-V instruction `OpBitCastArrayQCOM` to builder `b`. Returns the new result ID for use as an operand in subsequent instructions.
  bit_cast_array_qcom :: proc(b: ^Builder, result_type: Type_Ref, op1: Id) -> Id

  // Append the SPIR-V instruction `OpBitCount` to builder `b`. Returns the new result ID for use as an operand in subsequent instructions.
  bit_count :: proc(b: ^Builder, result_type: Type_Ref, op1: Id) -> Id

  // Append the SPIR-V instruction `OpBitFieldInsert` to builder `b`. Returns the new result ID for use as an operand in subsequent instructions.
  bit_field_insert :: proc(b: ^Builder, result_type: Type_Ref, op1: Id, op2: Id, op3: Id, op4: Id) -> Id

  // Append the SPIR-V instruction `OpBitFieldSExtract` to builder `b`. Returns the new result ID for use as an operand in subsequent instructions.
  bit_field_s_extract :: proc(b: ^Builder, result_type: Type_Ref, op1: Id, op2: Id, op3: Id) -> Id

  // Append the SPIR-V instruction `OpBitFieldUExtract` to builder `b`. Returns the new result ID for use as an operand in subsequent instructions.
  bit_field_u_extract :: proc(b: ^Builder, result_type: Type_Ref, op1: Id, op2: Id, op3: Id) -> Id

  // Append the SPIR-V instruction `OpBitReverse` to builder `b`. Returns the new result ID for use as an operand in subsequent instructions.
  bit_reverse :: proc(b: ^Builder, result_type: Type_Ref, op1: Id) -> Id

  // Append the SPIR-V instruction `OpBitcast` to builder `b`. Returns the new result ID for use as an operand in subsequent instructions.
  bitcast :: proc(b: ^Builder, result_type: Type_Ref, op1: Id) -> Id

  // Append the SPIR-V instruction `OpBitwiseAnd` to builder `b`. Returns the new result ID for use as an operand in subsequent instructions.
  bitwise_and :: proc(b: ^Builder, result_type: Type_Ref, op1: Id, op2: Id) -> Id

  // Append the SPIR-V instruction `OpBitwiseFunctionINTEL` to builder `b`. Returns the new result ID for use as an operand in subsequent instructions.
  bitwise_function_intel :: proc(b: ^Builder, result_type: Type_Ref, op1: Id, op2: Id, op3: Id, op4: Id) -> Id

  // Append the SPIR-V instruction `OpBitwiseOr` to builder `b`. Returns the new result ID for use as an operand in subsequent instructions.
  bitwise_or :: proc(b: ^Builder, result_type: Type_Ref, op1: Id, op2: Id) -> Id

  // Append the SPIR-V instruction `OpBitwiseXor` to builder `b`. Returns the new result ID for use as an operand in subsequent instructions.
  bitwise_xor :: proc(b: ^Builder, result_type: Type_Ref, op1: Id, op2: Id) -> Id

  // Append the SPIR-V instruction `OpBranch` to builder `b`.
  branch :: proc(b: ^Builder, op1: Id)

  // Append the SPIR-V instruction `OpBranchConditional` to builder `b`.
  branch_conditional :: proc(b: ^Builder, op1: Id, op2: Id, op3: Id, op4: []i64)

  // Append the SPIR-V instruction `OpBufferPointerEXT` to builder `b`. Returns the new result ID for use as an operand in subsequent instructions.
  buffer_pointer_ext :: proc(b: ^Builder, result_type: Type_Ref, op1: Id) -> Id

  // Append the SPIR-V instruction `OpBuildNDRange` to builder `b`. Returns the new result ID for use as an operand in subsequent instructions.
  build_nd_range :: proc(b: ^Builder, result_type: Type_Ref, op1: Id, op2: Id, op3: Id) -> Id
  // Builder make for `rexcode.ir.spirv`. Updates `b.alloc` and `b.next_id`. The allocator determines the lifetime of the returned storage. [Source](https://github.com/odin-lang/Odin/blob/master/core/rexcode/ir/spirv/builder.odin#L37)
  builder_make :: proc(first_id: u32 = 1, allocator := context.allocator) -> Builder

  // Append the SPIR-V instruction `OpCapability` to builder `b`.
  capability :: proc(b: ^Builder, op1: Capability)

  // Append the SPIR-V instruction `OpCaptureEventProfilingInfo` to builder `b`.
  capture_event_profiling_info :: proc(b: ^Builder, op1: Id, op2: Id, op3: Id)

  // Append the SPIR-V instruction `OpColorAttachmentReadEXT` to builder `b`. Returns the new result ID for use as an operand in subsequent instructions.
  color_attachment_read_ext :: proc(b: ^Builder, result_type: Type_Ref, op1: Id, op2: Maybe(Id)) -> Id

  // Append the SPIR-V instruction `OpCommitReadPipe` to builder `b`.
  commit_read_pipe :: proc(b: ^Builder, op1: Id, op2: Id, op3: Id, op4: Id)

  // Append the SPIR-V instruction `OpCommitWritePipe` to builder `b`.
  commit_write_pipe :: proc(b: ^Builder, op1: Id, op2: Id, op3: Id, op4: Id)

  // Append the SPIR-V instruction `OpCompositeConstruct` to builder `b`. Returns the new result ID for use as an operand in subsequent instructions.
  composite_construct :: proc(b: ^Builder, result_type: Type_Ref, op1: []Id) -> Id

  // Append the SPIR-V instruction `OpCompositeConstructContinuedINTEL` to builder `b`.
  composite_construct_continued_intel :: proc(b: ^Builder, op1: []Id)

  // Append the SPIR-V instruction `OpCompositeConstructCoopMatQCOM` to builder `b`. Returns the new result ID for use as an operand in subsequent instructions.
  composite_construct_coop_mat_qcom :: proc(b: ^Builder, result_type: Type_Ref, op1: Id) -> Id

  // Append the SPIR-V instruction `OpCompositeConstructReplicateEXT` to builder `b`. Returns the new result ID for use as an operand in subsequent instructions.
  composite_construct_replicate_ext :: proc(b: ^Builder, result_type: Type_Ref, op1: Id) -> Id

  // Append the SPIR-V instruction `OpCompositeExtract` to builder `b`. Returns the new result ID for use as an operand in subsequent instructions.
  composite_extract :: proc(b: ^Builder, result_type: Type_Ref, op1: Id, op2: []i64) -> Id

  // Append the SPIR-V instruction `OpCompositeExtractCoopMatQCOM` to builder `b`. Returns the new result ID for use as an operand in subsequent instructions.
  composite_extract_coop_mat_qcom :: proc(b: ^Builder, result_type: Type_Ref, op1: Id) -> Id

  // Append the SPIR-V instruction `OpCompositeInsert` to builder `b`. Returns the new result ID for use as an operand in subsequent instructions.
  composite_insert :: proc(b: ^Builder, result_type: Type_Ref, op1: Id, op2: Id, op3: []i64) -> Id

  // Append the SPIR-V instruction `OpConditionalCapabilityINTEL` to builder `b`.
  conditional_capability_intel :: proc(b: ^Builder, op1: Id, op2: Capability)

  // Append the SPIR-V instruction `OpConditionalCopyObjectINTEL` to builder `b`. Returns the new result ID for use as an operand in subsequent instructions.
  conditional_copy_object_intel :: proc(b: ^Builder, result_type: Type_Ref, op1: []Id) -> Id

  // Append the SPIR-V instruction `OpConditionalEntryPointINTEL` to builder `b`.
  conditional_entry_point_intel :: proc(b: ^Builder, op1: Id, op2: Execution_Model, op3: Id, op4: string, op5: []Id)

  // Append the SPIR-V instruction `OpConditionalExtensionINTEL` to builder `b`.
  conditional_extension_intel :: proc(b: ^Builder, op1: Id, op2: string)

  // Append the SPIR-V instruction `OpConstant` to builder `b`. Returns the new result ID for use as an operand in subsequent instructions.
  constant :: proc(b: ^Builder, result_type: Type_Ref, op1: i64) -> Id

  // Append the SPIR-V instruction `OpConstantComposite` to builder `b`. Returns the new result ID for use as an operand in subsequent instructions.
  constant_composite :: proc(b: ^Builder, result_type: Type_Ref, op1: []Id) -> Id

  // Append the SPIR-V instruction `OpConstantCompositeContinuedINTEL` to builder `b`.
  constant_composite_continued_intel :: proc(b: ^Builder, op1: []Id)

  // Append the SPIR-V instruction `OpConstantCompositeReplicateEXT` to builder `b`. Returns the new result ID for use as an operand in subsequent instructions.
  constant_composite_replicate_ext :: proc(b: ^Builder, result_type: Type_Ref, op1: Id) -> Id

  // Append the SPIR-V instruction `OpConstantDataKHR` to builder `b`. Returns the new result ID for use as an operand in subsequent instructions.
  constant_data_khr :: proc(b: ^Builder, result_type: Type_Ref, op1: []i64) -> Id

  // Append the SPIR-V instruction `OpConstantFalse` to builder `b`. Returns the new result ID for use as an operand in subsequent instructions.
  constant_false :: proc(b: ^Builder, result_type: Type_Ref) -> Id

  // Append the SPIR-V instruction `OpConstantFunctionPointerINTEL` to builder `b`. Returns the new result ID for use as an operand in subsequent instructions.
  constant_function_pointer_intel :: proc(b: ^Builder, result_type: Type_Ref, op1: Id) -> Id

  // Append the SPIR-V instruction `OpConstantNull` to builder `b`. Returns the new result ID for use as an operand in subsequent instructions.
  constant_null :: proc(b: ^Builder, result_type: Type_Ref) -> Id

  // Append the SPIR-V instruction `OpConstantPipeStorage` to builder `b`. Returns the new result ID for use as an operand in subsequent instructions.
  constant_pipe_storage :: proc(b: ^Builder, result_type: Type_Ref, op1: i64, op2: i64, op3: i64) -> Id

  // Append the SPIR-V instruction `OpConstantSampler` to builder `b`. Returns the new result ID for use as an operand in subsequent instructions.
  constant_sampler :: proc(b: ^Builder, result_type: Type_Ref, op1: Sampler_Addressing_Mode, op2: i64, op3: Sampler_Filter_Mode) -> Id

  // Append the SPIR-V instruction `OpConstantSizeOfEXT` to builder `b`. Returns the new result ID for use as an operand in subsequent instructions.
  constant_size_of_ext :: proc(b: ^Builder, result_type: Type_Ref, op1: Id) -> Id

  // Append the SPIR-V instruction `OpConstantStringAMDX` to builder `b`. Returns the new result ID for use as an operand in subsequent instructions.
  constant_string_amdx :: proc(b: ^Builder, op1: string) -> Id

  // Append the SPIR-V instruction `OpConstantTrue` to builder `b`. Returns the new result ID for use as an operand in subsequent instructions.
  constant_true :: proc(b: ^Builder, result_type: Type_Ref) -> Id

  // Append the SPIR-V instruction `OpControlBarrier` to builder `b`.
  control_barrier :: proc(b: ^Builder, op1: Id, op2: Id, op3: Id)

  // Append the SPIR-V instruction `OpControlBarrierArriveEXT` to builder `b`.
  control_barrier_arrive_ext :: proc(b: ^Builder, op1: Id, op2: Id, op3: Id)

  // Append the SPIR-V instruction `OpControlBarrierWaitEXT` to builder `b`.
  control_barrier_wait_ext :: proc(b: ^Builder, op1: Id, op2: Id, op3: Id)

  // Append the SPIR-V instruction `OpConvertBF16ToFINTEL` to builder `b`. Returns the new result ID for use as an operand in subsequent instructions.
  convert_bf16_to_fintel :: proc(b: ^Builder, result_type: Type_Ref, op1: Id) -> Id

  // Append the SPIR-V instruction `OpConvertFToBF16INTEL` to builder `b`. Returns the new result ID for use as an operand in subsequent instructions.
  convert_f_to_bf16_intel :: proc(b: ^Builder, result_type: Type_Ref, op1: Id) -> Id

  // Append the SPIR-V instruction `OpConvertFToS` to builder `b`. Returns the new result ID for use as an operand in subsequent instructions.
  convert_f_to_s :: proc(b: ^Builder, result_type: Type_Ref, op1: Id) -> Id

  // Append the SPIR-V instruction `OpConvertFToU` to builder `b`. Returns the new result ID for use as an operand in subsequent instructions.
  convert_f_to_u :: proc(b: ^Builder, result_type: Type_Ref, op1: Id) -> Id

  // Append the SPIR-V instruction `OpConvertHandleToImageINTEL` to builder `b`. Returns the new result ID for use as an operand in subsequent instructions.
  convert_handle_to_image_intel :: proc(b: ^Builder, result_type: Type_Ref, op1: Id) -> Id

  // Append the SPIR-V instruction `OpConvertHandleToSampledImageINTEL` to builder `b`. Returns the new result ID for use as an operand in subsequent instructions.
  convert_handle_to_sampled_image_intel :: proc(b: ^Builder, result_type: Type_Ref, op1: Id) -> Id

  // Append the SPIR-V instruction `OpConvertHandleToSamplerINTEL` to builder `b`. Returns the new result ID for use as an operand in subsequent instructions.
  convert_handle_to_sampler_intel :: proc(b: ^Builder, result_type: Type_Ref, op1: Id) -> Id

  // Append the SPIR-V instruction `OpConvertImageToUNV` to builder `b`. Returns the new result ID for use as an operand in subsequent instructions.
  convert_image_to_unv :: proc(b: ^Builder, result_type: Type_Ref, op1: Id) -> Id

  // Append the SPIR-V instruction `OpConvertPtrToU` to builder `b`. Returns the new result ID for use as an operand in subsequent instructions.
  convert_ptr_to_u :: proc(b: ^Builder, result_type: Type_Ref, op1: Id) -> Id

  // Append the SPIR-V instruction `OpConvertSToF` to builder `b`. Returns the new result ID for use as an operand in subsequent instructions.
  convert_s_to_f :: proc(b: ^Builder, result_type: Type_Ref, op1: Id) -> Id

  // Append the SPIR-V instruction `OpConvertSampledImageToUNV` to builder `b`. Returns the new result ID for use as an operand in subsequent instructions.
  convert_sampled_image_to_unv :: proc(b: ^Builder, result_type: Type_Ref, op1: Id) -> Id

  // Append the SPIR-V instruction `OpConvertSamplerToUNV` to builder `b`. Returns the new result ID for use as an operand in subsequent instructions.
  convert_sampler_to_unv :: proc(b: ^Builder, result_type: Type_Ref, op1: Id) -> Id

  // Append the SPIR-V instruction `OpConvertUToAccelerationStructureKHR` to builder `b`. Returns the new result ID for use as an operand in subsequent instructions.
  convert_u_to_acceleration_structure_khr :: proc(b: ^Builder, result_type: Type_Ref, op1: Id) -> Id

  // Append the SPIR-V instruction `OpConvertUToF` to builder `b`. Returns the new result ID for use as an operand in subsequent instructions.
  convert_u_to_f :: proc(b: ^Builder, result_type: Type_Ref, op1: Id) -> Id

  // Append the SPIR-V instruction `OpConvertUToImageNV` to builder `b`. Returns the new result ID for use as an operand in subsequent instructions.
  convert_u_to_image_nv :: proc(b: ^Builder, result_type: Type_Ref, op1: Id) -> Id

  // Append the SPIR-V instruction `OpConvertUToPtr` to builder `b`. Returns the new result ID for use as an operand in subsequent instructions.
  convert_u_to_ptr :: proc(b: ^Builder, result_type: Type_Ref, op1: Id) -> Id

  // Append the SPIR-V instruction `OpConvertUToSampledImageNV` to builder `b`. Returns the new result ID for use as an operand in subsequent instructions.
  convert_u_to_sampled_image_nv :: proc(b: ^Builder, result_type: Type_Ref, op1: Id) -> Id

  // Append the SPIR-V instruction `OpConvertUToSamplerNV` to builder `b`. Returns the new result ID for use as an operand in subsequent instructions.
  convert_u_to_sampler_nv :: proc(b: ^Builder, result_type: Type_Ref, op1: Id) -> Id

  // Append the SPIR-V instruction `OpCooperativeMatrixConvertNV` to builder `b`. Returns the new result ID for use as an operand in subsequent instructions.
  cooperative_matrix_convert_nv :: proc(b: ^Builder, result_type: Type_Ref, op1: Id) -> Id

  // Append the SPIR-V instruction `OpCooperativeMatrixLengthKHR` to builder `b`. Returns the new result ID for use as an operand in subsequent instructions.
  cooperative_matrix_length_khr :: proc(b: ^Builder, result_type: Type_Ref, op1: Id) -> Id

  // Append the SPIR-V instruction `OpCooperativeMatrixLengthNV` to builder `b`. Returns the new result ID for use as an operand in subsequent instructions.
  cooperative_matrix_length_nv :: proc(b: ^Builder, result_type: Type_Ref, op1: Id) -> Id

  // Append the SPIR-V instruction `OpCooperativeMatrixLoadKHR` to builder `b`. Returns the new result ID for use as an operand in subsequent instructions.
  cooperative_matrix_load_khr :: proc(b: ^Builder, result_type: Type_Ref, op1: Id, op2: Id, op3: Maybe(Id), op4: Maybe(Memory_Access)) -> Id

  // Append the SPIR-V instruction `OpCooperativeMatrixLoadNV` to builder `b`. Returns the new result ID for use as an operand in subsequent instructions.
  cooperative_matrix_load_nv :: proc(b: ^Builder, result_type: Type_Ref, op1: Id, op2: Id, op3: Id, op4: Maybe(Memory_Access)) -> Id

  // Append the SPIR-V instruction `OpCooperativeMatrixLoadTensorNV` to builder `b`. Returns the new result ID for use as an operand in subsequent instructions.
  cooperative_matrix_load_tensor_nv :: proc(b: ^Builder, result_type: Type_Ref, op1: Id, op2: Id, op3: Id, op4: Memory_Access, op5: Tensor_Addressing_Operands) -> Id

  // Append the SPIR-V instruction `OpCooperativeMatrixMulAddKHR` to builder `b`. Returns the new result ID for use as an operand in subsequent instructions.
  cooperative_matrix_mul_add_khr :: proc(b: ^Builder, result_type: Type_Ref, op1: Id, op2: Id, op3: Id, op4: Maybe(Cooperative_Matrix_Operands)) -> Id

  // Append the SPIR-V instruction `OpCooperativeMatrixMulAddNV` to builder `b`. Returns the new result ID for use as an operand in subsequent instructions.
  cooperative_matrix_mul_add_nv :: proc(b: ^Builder, result_type: Type_Ref, op1: Id, op2: Id, op3: Id) -> Id

  // Append the SPIR-V instruction `OpCooperativeMatrixPerElementOpNV` to builder `b`. Returns the new result ID for use as an operand in subsequent instructions.
  cooperative_matrix_per_element_op_nv :: proc(b: ^Builder, result_type: Type_Ref, op1: Id, op2: Id, op3: []Id) -> Id

  // Append the SPIR-V instruction `OpCooperativeMatrixReduceNV` to builder `b`. Returns the new result ID for use as an operand in subsequent instructions.
  cooperative_matrix_reduce_nv :: proc(b: ^Builder, result_type: Type_Ref, op1: Id, op2: Cooperative_Matrix_Reduce, op3: Id) -> Id

  // Append the SPIR-V instruction `OpCooperativeMatrixStoreKHR` to builder `b`.
  cooperative_matrix_store_khr :: proc(b: ^Builder, op1: Id, op2: Id, op3: Id, op4: Maybe(Id), op5: Maybe(Memory_Access))

  // Append the SPIR-V instruction `OpCooperativeMatrixStoreNV` to builder `b`.
  cooperative_matrix_store_nv :: proc(b: ^Builder, op1: Id, op2: Id, op3: Id, op4: Id, op5: Maybe(Memory_Access))

  // Append the SPIR-V instruction `OpCooperativeMatrixStoreTensorNV` to builder `b`.
  cooperative_matrix_store_tensor_nv :: proc(b: ^Builder, op1: Id, op2: Id, op3: Id, op4: Memory_Access, op5: Tensor_Addressing_Operands)

  // Append the SPIR-V instruction `OpCooperativeMatrixTransposeNV` to builder `b`. Returns the new result ID for use as an operand in subsequent instructions.
  cooperative_matrix_transpose_nv :: proc(b: ^Builder, result_type: Type_Ref, op1: Id) -> Id

  // Append the SPIR-V instruction `OpCooperativeVectorLoadNV` to builder `b`. Returns the new result ID for use as an operand in subsequent instructions.
  cooperative_vector_load_nv :: proc(b: ^Builder, result_type: Type_Ref, op1: Id, op2: Id, op3: Maybe(Memory_Access)) -> Id

  // Append the SPIR-V instruction `OpCooperativeVectorMatrixMulAddNV` to builder `b`. Returns the new result ID for use as an operand in subsequent instructions.
  cooperative_vector_matrix_mul_add_nv :: proc(b: ^Builder, result_type: Type_Ref, op1: Id, op2: Id, op3: Id, op4: Id, op5: Id, op6: Id, op7: Id, op8: Id, op9: Id, op10: Id, op11: Id, op12: Id, op13: Maybe(Id), op14: Maybe(Cooperative_Matrix_Operands)) -> Id

  // Append the SPIR-V instruction `OpCooperativeVectorMatrixMulNV` to builder `b`. Returns the new result ID for use as an operand in subsequent instructions.
  cooperative_vector_matrix_mul_nv :: proc(b: ^Builder, result_type: Type_Ref, op1: Id, op2: Id, op3: Id, op4: Id, op5: Id, op6: Id, op7: Id, op8: Id, op9: Id, op10: Maybe(Id), op11: Maybe(Cooperative_Matrix_Operands)) -> Id

  // Append the SPIR-V instruction `OpCooperativeVectorOuterProductAccumulateNV` to builder `b`.
  cooperative_vector_outer_product_accumulate_nv :: proc(b: ^Builder, op1: Id, op2: Id, op3: Id, op4: Id, op5: Id, op6: Id, op7: Maybe(Id))

  // Append the SPIR-V instruction `OpCooperativeVectorReduceSumAccumulateNV` to builder `b`.
  cooperative_vector_reduce_sum_accumulate_nv :: proc(b: ^Builder, op1: Id, op2: Id, op3: Id)

  // Append the SPIR-V instruction `OpCooperativeVectorStoreNV` to builder `b`.
  cooperative_vector_store_nv :: proc(b: ^Builder, op1: Id, op2: Id, op3: Id, op4: Maybe(Memory_Access))

  // Append the SPIR-V instruction `OpCopyLogical` to builder `b`. Returns the new result ID for use as an operand in subsequent instructions.
  copy_logical :: proc(b: ^Builder, result_type: Type_Ref, op1: Id) -> Id

  // Append the SPIR-V instruction `OpCopyMemory` to builder `b`.
  copy_memory :: proc(b: ^Builder, op1: Id, op2: Id, op3: Maybe(Memory_Access), op4: Maybe(Memory_Access))

  // Append the SPIR-V instruction `OpCopyMemorySized` to builder `b`.
  copy_memory_sized :: proc(b: ^Builder, op1: Id, op2: Id, op3: Id, op4: Maybe(Memory_Access), op5: Maybe(Memory_Access))

  // Append the SPIR-V instruction `OpCopyObject` to builder `b`. Returns the new result ID for use as an operand in subsequent instructions.
  copy_object :: proc(b: ^Builder, result_type: Type_Ref, op1: Id) -> Id

  // Append the SPIR-V instruction `OpCreatePipeFromPipeStorage` to builder `b`. Returns the new result ID for use as an operand in subsequent instructions.
  create_pipe_from_pipe_storage :: proc(b: ^Builder, result_type: Type_Ref, op1: Id) -> Id

  // Append the SPIR-V instruction `OpCreateTensorLayoutNV` to builder `b`. Returns the new result ID for use as an operand in subsequent instructions.
  create_tensor_layout_nv :: proc(b: ^Builder, result_type: Type_Ref) -> Id

  // Append the SPIR-V instruction `OpCreateTensorViewNV` to builder `b`. Returns the new result ID for use as an operand in subsequent instructions.
  create_tensor_view_nv :: proc(b: ^Builder, result_type: Type_Ref) -> Id

  // Append the SPIR-V instruction `OpCreateUserEvent` to builder `b`. Returns the new result ID for use as an operand in subsequent instructions.
  create_user_event :: proc(b: ^Builder, result_type: Type_Ref) -> Id

  // Append the SPIR-V instruction `OpCrossWorkgroupCastToPtrALTERA` to builder `b`. Returns the new result ID for use as an operand in subsequent instructions.
  cross_workgroup_cast_to_ptr_altera :: proc(b: ^Builder, result_type: Type_Ref, op1: Id) -> Id

  // Append the SPIR-V instruction `OpDPdx` to builder `b`. Returns the new result ID for use as an operand in subsequent instructions.
  d_pdx :: proc(b: ^Builder, result_type: Type_Ref, op1: Id) -> Id

  // Append the SPIR-V instruction `OpDPdxCoarse` to builder `b`. Returns the new result ID for use as an operand in subsequent instructions.
  d_pdx_coarse :: proc(b: ^Builder, result_type: Type_Ref, op1: Id) -> Id

  // Append the SPIR-V instruction `OpDPdxFine` to builder `b`. Returns the new result ID for use as an operand in subsequent instructions.
  d_pdx_fine :: proc(b: ^Builder, result_type: Type_Ref, op1: Id) -> Id

  // Append the SPIR-V instruction `OpDPdy` to builder `b`. Returns the new result ID for use as an operand in subsequent instructions.
  d_pdy :: proc(b: ^Builder, result_type: Type_Ref, op1: Id) -> Id

  // Append the SPIR-V instruction `OpDPdyCoarse` to builder `b`. Returns the new result ID for use as an operand in subsequent instructions.
  d_pdy_coarse :: proc(b: ^Builder, result_type: Type_Ref, op1: Id) -> Id

  // Append the SPIR-V instruction `OpDPdyFine` to builder `b`. Returns the new result ID for use as an operand in subsequent instructions.
  d_pdy_fine :: proc(b: ^Builder, result_type: Type_Ref, op1: Id) -> Id
  // Decode for `rexcode.ir.spirv`. Updates `context.allocator`, `d.swap` and `m.addressing`. Check `ok` before reading the other returned values. [Source](https://github.com/odin-lang/Odin/blob/master/core/rexcode/ir/spirv/decoder.odin#L364)
  decode :: proc(data: []u8, m: ^Module, errors: ^[dynamic]Error, allocator := context.allocator) -> (byte_count: u32, ok: bool)

  // Append the SPIR-V instruction `OpDecorate` to builder `b`.
  decorate :: proc(b: ^Builder, op1: Id, op2: Decoration)

  // Append the SPIR-V instruction `OpDecorateId` to builder `b`.
  decorate_id :: proc(b: ^Builder, op1: Id, op2: Decoration)

  // Append the SPIR-V instruction `OpDecorateString` to builder `b`.
  decorate_string :: proc(b: ^Builder, op1: Id, op2: Decoration)

  // Append the SPIR-V instruction `OpDecorationGroup` to builder `b`. Returns the new result ID for use as an operand in subsequent instructions.
  decoration_group :: proc(b: ^Builder) -> Id

  // Append the SPIR-V instruction `OpDemoteToHelperInvocation` to builder `b`.
  demote_to_helper_invocation :: proc(b: ^Builder)

  // Append the SPIR-V instruction `OpDepthAttachmentReadEXT` to builder `b`. Returns the new result ID for use as an operand in subsequent instructions.
  depth_attachment_read_ext :: proc(b: ^Builder, result_type: Type_Ref, op1: Maybe(Id)) -> Id

  // Append the SPIR-V instruction `OpDot` to builder `b`. Returns the new result ID for use as an operand in subsequent instructions.
  dot :: proc(b: ^Builder, result_type: Type_Ref, op1: Id, op2: Id) -> Id

  // Append the SPIR-V instruction `OpEmitMeshTasksEXT` to builder `b`.
  emit_mesh_tasks_ext :: proc(b: ^Builder, op1: Id, op2: Id, op3: Id, op4: Maybe(Id))

  // Append the SPIR-V instruction `OpEmitStreamVertex` to builder `b`.
  emit_stream_vertex :: proc(b: ^Builder, op1: Id)

  // Append the SPIR-V instruction `OpEmitVertex` to builder `b`.
  emit_vertex :: proc(b: ^Builder)
  // Encode for `rexcode.ir.spirv`. Check `ok` before reading the other returned values. [Source](https://github.com/odin-lang/Odin/blob/master/core/rexcode/ir/spirv/encoder.odin#L373)
  encode :: proc(m: Module, code: []u8, relocs: ^[dynamic]Relocation, errors: ^[dynamic]Error) -> (byte_count: u32, ok: bool)

  // encoded_size: the exact number of bytes `encode` produces for `m` -- the module is walked in measure mode (no writes), so a caller can size the output buffer precisely. The SPIR-V analog of an ISA's encode_max_code_size (here exact, not an upper bound).
  encoded_size :: proc(m: Module) -> u32

  // Append the SPIR-V instruction `OpEndInvocationInterlockEXT` to builder `b`.
  end_invocation_interlock_ext :: proc(b: ^Builder)

  // Append the SPIR-V instruction `OpEndPrimitive` to builder `b`.
  end_primitive :: proc(b: ^Builder)

  // Append the SPIR-V instruction `OpEndStreamPrimitive` to builder `b`.
  end_stream_primitive :: proc(b: ^Builder, op1: Id)

  // Append the SPIR-V instruction `OpEnqueueKernel` to builder `b`. Returns the new result ID for use as an operand in subsequent instructions.
  enqueue_kernel :: proc(b: ^Builder, result_type: Type_Ref, op1: Id, op2: Id, op3: Id, op4: Id, op5: Id, op6: Id, op7: Id, op8: Id, op9: Id, op10: Id, op11: []Id) -> Id

  // Append the SPIR-V instruction `OpEnqueueMarker` to builder `b`. Returns the new result ID for use as an operand in subsequent instructions.
  enqueue_marker :: proc(b: ^Builder, result_type: Type_Ref, op1: Id, op2: Id, op3: Id, op4: Id) -> Id

  // Append the SPIR-V instruction `OpEnqueueNodePayloadsAMDX` to builder `b`.
  enqueue_node_payloads_amdx :: proc(b: ^Builder, op1: Id)

  // Append the SPIR-V instruction `OpEntryPoint` to builder `b`.
  entry_point :: proc(b: ^Builder, op1: Execution_Model, op2: Id, op3: string, op4: []Id)

  // Append the SPIR-V instruction `OpExecuteCallableKHR` to builder `b`.
  execute_callable_khr :: proc(b: ^Builder, op1: Id, op2: Id)

  // Append the SPIR-V instruction `OpExecuteCallableNV` to builder `b`.
  execute_callable_nv :: proc(b: ^Builder, op1: Id, op2: Id)

  // Append the SPIR-V instruction `OpExecutionMode` to builder `b`.
  execution_mode :: proc(b: ^Builder, op1: Id, op2: Execution_Mode)

  // Append the SPIR-V instruction `OpExecutionModeId` to builder `b`.
  execution_mode_id :: proc(b: ^Builder, op1: Id, op2: Execution_Mode)

  // Append the SPIR-V instruction `OpExpectKHR` to builder `b`. Returns the new result ID for use as an operand in subsequent instructions.
  expect_khr :: proc(b: ^Builder, result_type: Type_Ref, op1: Id, op2: Id) -> Id

  // Append the SPIR-V instruction `OpExtInst` to builder `b`. Returns the new result ID for use as an operand in subsequent instructions.
  ext_inst :: proc(b: ^Builder, result_type: Type_Ref, op1: Id, op2: i64, op3: []Id) -> Id

  // Append the SPIR-V instruction `OpExtInstImport` to builder `b`. Returns the new result ID for use as an operand in subsequent instructions.
  ext_inst_import :: proc(b: ^Builder, op1: string) -> Id

  // Append the SPIR-V instruction `OpExtInstWithForwardRefsKHR` to builder `b`. Returns the new result ID for use as an operand in subsequent instructions.
  ext_inst_with_forward_refs_khr :: proc(b: ^Builder, result_type: Type_Ref, op1: Id, op2: i64, op3: []Id) -> Id

  // Append the SPIR-V instruction `OpExtension` to builder `b`.
  extension :: proc(b: ^Builder, op1: string)

  // Append the SPIR-V instruction `OpExtractSubArrayQCOM` to builder `b`. Returns the new result ID for use as an operand in subsequent instructions.
  extract_sub_array_qcom :: proc(b: ^Builder, result_type: Type_Ref, op1: Id, op2: Id) -> Id

  // Append the SPIR-V instruction `OpFAdd` to builder `b`. Returns the new result ID for use as an operand in subsequent instructions.
  f_add :: proc(b: ^Builder, result_type: Type_Ref, op1: Id, op2: Id) -> Id

  // Append the SPIR-V instruction `OpFConvert` to builder `b`. Returns the new result ID for use as an operand in subsequent instructions.
  f_convert :: proc(b: ^Builder, result_type: Type_Ref, op1: Id) -> Id

  // Append the SPIR-V instruction `OpFDiv` to builder `b`. Returns the new result ID for use as an operand in subsequent instructions.
  f_div :: proc(b: ^Builder, result_type: Type_Ref, op1: Id, op2: Id) -> Id

  // Append the SPIR-V instruction `OpFDot2MixAcc16VALVE` to builder `b`. Returns the new result ID for use as an operand in subsequent instructions.
  f_dot2_mix_acc16_valve :: proc(b: ^Builder, result_type: Type_Ref, op1: Id, op2: Id, op3: Id) -> Id

  // Append the SPIR-V instruction `OpFDot2MixAcc32VALVE` to builder `b`. Returns the new result ID for use as an operand in subsequent instructions.
  f_dot2_mix_acc32_valve :: proc(b: ^Builder, result_type: Type_Ref, op1: Id, op2: Id, op3: Id) -> Id

  // Append the SPIR-V instruction `OpFDot4MixAcc32VALVE` to builder `b`. Returns the new result ID for use as an operand in subsequent instructions.
  f_dot4_mix_acc32_valve :: proc(b: ^Builder, result_type: Type_Ref, op1: Id, op2: Id, op3: Id) -> Id

  // Append the SPIR-V instruction `OpFMod` to builder `b`. Returns the new result ID for use as an operand in subsequent instructions.
  f_mod :: proc(b: ^Builder, result_type: Type_Ref, op1: Id, op2: Id) -> Id

  // Append the SPIR-V instruction `OpFMul` to builder `b`. Returns the new result ID for use as an operand in subsequent instructions.
  f_mul :: proc(b: ^Builder, result_type: Type_Ref, op1: Id, op2: Id) -> Id

  // Append the SPIR-V instruction `OpFNegate` to builder `b`. Returns the new result ID for use as an operand in subsequent instructions.
  f_negate :: proc(b: ^Builder, result_type: Type_Ref, op1: Id) -> Id

  // Append the SPIR-V instruction `OpFOrdEqual` to builder `b`. Returns the new result ID for use as an operand in subsequent instructions.
  f_ord_equal :: proc(b: ^Builder, result_type: Type_Ref, op1: Id, op2: Id) -> Id

  // Append the SPIR-V instruction `OpFOrdGreaterThan` to builder `b`. Returns the new result ID for use as an operand in subsequent instructions.
  f_ord_greater_than :: proc(b: ^Builder, result_type: Type_Ref, op1: Id, op2: Id) -> Id

  // Append the SPIR-V instruction `OpFOrdGreaterThanEqual` to builder `b`. Returns the new result ID for use as an operand in subsequent instructions.
  f_ord_greater_than_equal :: proc(b: ^Builder, result_type: Type_Ref, op1: Id, op2: Id) -> Id

  // Append the SPIR-V instruction `OpFOrdLessThan` to builder `b`. Returns the new result ID for use as an operand in subsequent instructions.
  f_ord_less_than :: proc(b: ^Builder, result_type: Type_Ref, op1: Id, op2: Id) -> Id

  // Append the SPIR-V instruction `OpFOrdLessThanEqual` to builder `b`. Returns the new result ID for use as an operand in subsequent instructions.
  f_ord_less_than_equal :: proc(b: ^Builder, result_type: Type_Ref, op1: Id, op2: Id) -> Id

  // Append the SPIR-V instruction `OpFOrdNotEqual` to builder `b`. Returns the new result ID for use as an operand in subsequent instructions.
  f_ord_not_equal :: proc(b: ^Builder, result_type: Type_Ref, op1: Id, op2: Id) -> Id

  // Append the SPIR-V instruction `OpFRem` to builder `b`. Returns the new result ID for use as an operand in subsequent instructions.
  f_rem :: proc(b: ^Builder, result_type: Type_Ref, op1: Id, op2: Id) -> Id

  // Append the SPIR-V instruction `OpFSub` to builder `b`. Returns the new result ID for use as an operand in subsequent instructions.
  f_sub :: proc(b: ^Builder, result_type: Type_Ref, op1: Id, op2: Id) -> Id

  // Append the SPIR-V instruction `OpFUnordEqual` to builder `b`. Returns the new result ID for use as an operand in subsequent instructions.
  f_unord_equal :: proc(b: ^Builder, result_type: Type_Ref, op1: Id, op2: Id) -> Id

  // Append the SPIR-V instruction `OpFUnordGreaterThan` to builder `b`. Returns the new result ID for use as an operand in subsequent instructions.
  f_unord_greater_than :: proc(b: ^Builder, result_type: Type_Ref, op1: Id, op2: Id) -> Id

  // Append the SPIR-V instruction `OpFUnordGreaterThanEqual` to builder `b`. Returns the new result ID for use as an operand in subsequent instructions.
  f_unord_greater_than_equal :: proc(b: ^Builder, result_type: Type_Ref, op1: Id, op2: Id) -> Id

  // Append the SPIR-V instruction `OpFUnordLessThan` to builder `b`. Returns the new result ID for use as an operand in subsequent instructions.
  f_unord_less_than :: proc(b: ^Builder, result_type: Type_Ref, op1: Id, op2: Id) -> Id

  // Append the SPIR-V instruction `OpFUnordLessThanEqual` to builder `b`. Returns the new result ID for use as an operand in subsequent instructions.
  f_unord_less_than_equal :: proc(b: ^Builder, result_type: Type_Ref, op1: Id, op2: Id) -> Id

  // Append the SPIR-V instruction `OpFUnordNotEqual` to builder `b`. Returns the new result ID for use as an operand in subsequent instructions.
  f_unord_not_equal :: proc(b: ^Builder, result_type: Type_Ref, op1: Id, op2: Id) -> Id

  // Append the SPIR-V instruction `OpFetchMicroTriangleVertexBarycentricNV` to builder `b`. Returns the new result ID for use as an operand in subsequent instructions.
  fetch_micro_triangle_vertex_barycentric_nv :: proc(b: ^Builder, result_type: Type_Ref, op1: Id, op2: Id, op3: Id, op4: Id, op5: Id) -> Id

  // Append the SPIR-V instruction `OpFetchMicroTriangleVertexPositionNV` to builder `b`. Returns the new result ID for use as an operand in subsequent instructions.
  fetch_micro_triangle_vertex_position_nv :: proc(b: ^Builder, result_type: Type_Ref, op1: Id, op2: Id, op3: Id, op4: Id, op5: Id) -> Id

  // Append the SPIR-V instruction `OpFinishWritingNodePayloadAMDX` to builder `b`. Returns the new result ID for use as an operand in subsequent instructions.
  finish_writing_node_payload_amdx :: proc(b: ^Builder, result_type: Type_Ref, op1: Id) -> Id

  // Append the SPIR-V instruction `OpFixedCosALTERA` to builder `b`. Returns the new result ID for use as an operand in subsequent instructions.
  fixed_cos_altera :: proc(b: ^Builder, result_type: Type_Ref, op1: Id, op2: i64, op3: i64, op4: i64, op5: i64, op6: i64) -> Id

  // Append the SPIR-V instruction `OpFixedCosPiALTERA` to builder `b`. Returns the new result ID for use as an operand in subsequent instructions.
  fixed_cos_pi_altera :: proc(b: ^Builder, result_type: Type_Ref, op1: Id, op2: i64, op3: i64, op4: i64, op5: i64, op6: i64) -> Id

  // Append the SPIR-V instruction `OpFixedExpALTERA` to builder `b`. Returns the new result ID for use as an operand in subsequent instructions.
  fixed_exp_altera :: proc(b: ^Builder, result_type: Type_Ref, op1: Id, op2: i64, op3: i64, op4: i64, op5: i64, op6: i64) -> Id

  // Append the SPIR-V instruction `OpFixedLogALTERA` to builder `b`. Returns the new result ID for use as an operand in subsequent instructions.
  fixed_log_altera :: proc(b: ^Builder, result_type: Type_Ref, op1: Id, op2: i64, op3: i64, op4: i64, op5: i64, op6: i64) -> Id

  // Append the SPIR-V instruction `OpFixedRecipALTERA` to builder `b`. Returns the new result ID for use as an operand in subsequent instructions.
  fixed_recip_altera :: proc(b: ^Builder, result_type: Type_Ref, op1: Id, op2: i64, op3: i64, op4: i64, op5: i64, op6: i64) -> Id

  // Append the SPIR-V instruction `OpFixedRsqrtALTERA` to builder `b`. Returns the new result ID for use as an operand in subsequent instructions.
  fixed_rsqrt_altera :: proc(b: ^Builder, result_type: Type_Ref, op1: Id, op2: i64, op3: i64, op4: i64, op5: i64, op6: i64) -> Id

  // Append the SPIR-V instruction `OpFixedSinALTERA` to builder `b`. Returns the new result ID for use as an operand in subsequent instructions.
  fixed_sin_altera :: proc(b: ^Builder, result_type: Type_Ref, op1: Id, op2: i64, op3: i64, op4: i64, op5: i64, op6: i64) -> Id

  // Append the SPIR-V instruction `OpFixedSinCosALTERA` to builder `b`. Returns the new result ID for use as an operand in subsequent instructions.
  fixed_sin_cos_altera :: proc(b: ^Builder, result_type: Type_Ref, op1: Id, op2: i64, op3: i64, op4: i64, op5: i64, op6: i64) -> Id

  // Append the SPIR-V instruction `OpFixedSinCosPiALTERA` to builder `b`. Returns the new result ID for use as an operand in subsequent instructions.
  fixed_sin_cos_pi_altera :: proc(b: ^Builder, result_type: Type_Ref, op1: Id, op2: i64, op3: i64, op4: i64, op5: i64, op6: i64) -> Id

  // Append the SPIR-V instruction `OpFixedSinPiALTERA` to builder `b`. Returns the new result ID for use as an operand in subsequent instructions.
  fixed_sin_pi_altera :: proc(b: ^Builder, result_type: Type_Ref, op1: Id, op2: i64, op3: i64, op4: i64, op5: i64, op6: i64) -> Id

  // Append the SPIR-V instruction `OpFixedSqrtALTERA` to builder `b`. Returns the new result ID for use as an operand in subsequent instructions.
  fixed_sqrt_altera :: proc(b: ^Builder, result_type: Type_Ref, op1: Id, op2: i64, op3: i64, op4: i64, op5: i64, op6: i64) -> Id

  // Append the SPIR-V instruction `OpFmaKHR` to builder `b`. Returns the new result ID for use as an operand in subsequent instructions.
  fma_khr :: proc(b: ^Builder, result_type: Type_Ref, op1: Id, op2: Id, op3: Id) -> Id

  // Append the SPIR-V instruction `OpFPGARegALTERA` to builder `b`. Returns the new result ID for use as an operand in subsequent instructions.
  fpga_reg_altera :: proc(b: ^Builder, result_type: Type_Ref, op1: Id) -> Id

  // Append the SPIR-V instruction `OpFragmentFetchAMD` to builder `b`. Returns the new result ID for use as an operand in subsequent instructions.
  fragment_fetch_amd :: proc(b: ^Builder, result_type: Type_Ref, op1: Id, op2: Id, op3: Id) -> Id

  // Append the SPIR-V instruction `OpFragmentMaskFetchAMD` to builder `b`. Returns the new result ID for use as an operand in subsequent instructions.
  fragment_mask_fetch_amd :: proc(b: ^Builder, result_type: Type_Ref, op1: Id, op2: Id) -> Id

  // Append the SPIR-V instruction `OpFreezeKHR` to builder `b`. Returns the new result ID for use as an operand in subsequent instructions.
  freeze_khr :: proc(b: ^Builder, result_type: Type_Ref, op1: Id) -> Id

  // Append the SPIR-V instruction `OpFunction` to builder `b`. Returns the new result ID for use as an operand in subsequent instructions.
  function :: proc(b: ^Builder, result_type: Type_Ref, op1: Function_Control, op2: Id) -> Id

  // Append the SPIR-V instruction `OpFunctionCall` to builder `b`. Returns the new result ID for use as an operand in subsequent instructions.
  function_call :: proc(b: ^Builder, result_type: Type_Ref, op1: Id, op2: []Id) -> Id

  // Append the SPIR-V instruction `OpFunctionEnd` to builder `b`.
  function_end :: proc(b: ^Builder)

  // Append the SPIR-V instruction `OpFunctionParameter` to builder `b`. Returns the new result ID for use as an operand in subsequent instructions.
  function_parameter :: proc(b: ^Builder, result_type: Type_Ref) -> Id

  // Append the SPIR-V instruction `OpFunctionPointerCallINTEL` to builder `b`. Returns the new result ID for use as an operand in subsequent instructions.
  function_pointer_call_intel :: proc(b: ^Builder, result_type: Type_Ref, op1: []Id) -> Id

  // Append the SPIR-V instruction `OpFwidth` to builder `b`. Returns the new result ID for use as an operand in subsequent instructions.
  fwidth :: proc(b: ^Builder, result_type: Type_Ref, op1: Id) -> Id

  // Append the SPIR-V instruction `OpFwidthCoarse` to builder `b`. Returns the new result ID for use as an operand in subsequent instructions.
  fwidth_coarse :: proc(b: ^Builder, result_type: Type_Ref, op1: Id) -> Id

  // Append the SPIR-V instruction `OpFwidthFine` to builder `b`. Returns the new result ID for use as an operand in subsequent instructions.
  fwidth_fine :: proc(b: ^Builder, result_type: Type_Ref, op1: Id) -> Id

  // Append the SPIR-V instruction `OpGenericCastToPtr` to builder `b`. Returns the new result ID for use as an operand in subsequent instructions.
  generic_cast_to_ptr :: proc(b: ^Builder, result_type: Type_Ref, op1: Id) -> Id

  // Append the SPIR-V instruction `OpGenericCastToPtrExplicit` to builder `b`. Returns the new result ID for use as an operand in subsequent instructions.
  generic_cast_to_ptr_explicit :: proc(b: ^Builder, result_type: Type_Ref, op1: Id, op2: Storage_Class) -> Id

  // Append the SPIR-V instruction `OpGenericPtrMemSemantics` to builder `b`. Returns the new result ID for use as an operand in subsequent instructions.
  generic_ptr_mem_semantics :: proc(b: ^Builder, result_type: Type_Ref, op1: Id) -> Id

  // Append the SPIR-V instruction `OpGetDefaultQueue` to builder `b`. Returns the new result ID for use as an operand in subsequent instructions.
  get_default_queue :: proc(b: ^Builder, result_type: Type_Ref) -> Id

  // Append the SPIR-V instruction `OpGetKernelLocalSizeForSubgroupCount` to builder `b`. Returns the new result ID for use as an operand in subsequent instructions.
  get_kernel_local_size_for_subgroup_count :: proc(b: ^Builder, result_type: Type_Ref, op1: Id, op2: Id, op3: Id, op4: Id, op5: Id) -> Id

  // Append the SPIR-V instruction `OpGetKernelMaxNumSubgroups` to builder `b`. Returns the new result ID for use as an operand in subsequent instructions.
  get_kernel_max_num_subgroups :: proc(b: ^Builder, result_type: Type_Ref, op1: Id, op2: Id, op3: Id, op4: Id) -> Id

  // Append the SPIR-V instruction `OpGetKernelNDrangeMaxSubGroupSize` to builder `b`. Returns the new result ID for use as an operand in subsequent instructions.
  get_kernel_n_drange_max_sub_group_size :: proc(b: ^Builder, result_type: Type_Ref, op1: Id, op2: Id, op3: Id, op4: Id, op5: Id) -> Id

  // Append the SPIR-V instruction `OpGetKernelNDrangeSubGroupCount` to builder `b`. Returns the new result ID for use as an operand in subsequent instructions.
  get_kernel_n_drange_sub_group_count :: proc(b: ^Builder, result_type: Type_Ref, op1: Id, op2: Id, op3: Id, op4: Id, op5: Id) -> Id

  // Append the SPIR-V instruction `OpGetKernelPreferredWorkGroupSizeMultiple` to builder `b`. Returns the new result ID for use as an operand in subsequent instructions.
  get_kernel_preferred_work_group_size_multiple :: proc(b: ^Builder, result_type: Type_Ref, op1: Id, op2: Id, op3: Id, op4: Id) -> Id

  // Append the SPIR-V instruction `OpGetKernelWorkGroupSize` to builder `b`. Returns the new result ID for use as an operand in subsequent instructions.
  get_kernel_work_group_size :: proc(b: ^Builder, result_type: Type_Ref, op1: Id, op2: Id, op3: Id, op4: Id) -> Id

  // Append the SPIR-V instruction `OpGetMaxPipePackets` to builder `b`. Returns the new result ID for use as an operand in subsequent instructions.
  get_max_pipe_packets :: proc(b: ^Builder, result_type: Type_Ref, op1: Id, op2: Id, op3: Id) -> Id

  // Append the SPIR-V instruction `OpGetNumPipePackets` to builder `b`. Returns the new result ID for use as an operand in subsequent instructions.
  get_num_pipe_packets :: proc(b: ^Builder, result_type: Type_Ref, op1: Id, op2: Id, op3: Id) -> Id

  // Append the SPIR-V instruction `OpGraphARM` to builder `b`. Returns the new result ID for use as an operand in subsequent instructions.
  graph_arm :: proc(b: ^Builder, result_type: Type_Ref) -> Id

  // Append the SPIR-V instruction `OpGraphConstantARM` to builder `b`. Returns the new result ID for use as an operand in subsequent instructions.
  graph_constant_arm :: proc(b: ^Builder, result_type: Type_Ref, op1: i64) -> Id

  // Append the SPIR-V instruction `OpGraphEndARM` to builder `b`.
  graph_end_arm :: proc(b: ^Builder)

  // Append the SPIR-V instruction `OpGraphEntryPointARM` to builder `b`.
  graph_entry_point_arm :: proc(b: ^Builder, op1: Id, op2: string, op3: []Id)

  // Append the SPIR-V instruction `OpGraphInputARM` to builder `b`. Returns the new result ID for use as an operand in subsequent instructions.
  graph_input_arm :: proc(b: ^Builder, result_type: Type_Ref, op1: Id, op2: []Id) -> Id

  // Append the SPIR-V instruction `OpGraphSetOutputARM` to builder `b`.
  graph_set_output_arm :: proc(b: ^Builder, op1: Id, op2: Id, op3: []Id)

  // Append the SPIR-V instruction `OpGroupAll` to builder `b`. Returns the new result ID for use as an operand in subsequent instructions.
  group_all :: proc(b: ^Builder, result_type: Type_Ref, op1: Id, op2: Id) -> Id

  // Append the SPIR-V instruction `OpGroupAny` to builder `b`. Returns the new result ID for use as an operand in subsequent instructions.
  group_any :: proc(b: ^Builder, result_type: Type_Ref, op1: Id, op2: Id) -> Id

  // Append the SPIR-V instruction `OpGroupAsyncCopy` to builder `b`. Returns the new result ID for use as an operand in subsequent instructions.
  group_async_copy :: proc(b: ^Builder, result_type: Type_Ref, op1: Id, op2: Id, op3: Id, op4: Id, op5: Id, op6: Id) -> Id

  // Append the SPIR-V instruction `OpGroupBitwiseAndKHR` to builder `b`. Returns the new result ID for use as an operand in subsequent instructions.
  group_bitwise_and_khr :: proc(b: ^Builder, result_type: Type_Ref, op1: Id, op2: Group_Operation, op3: Id) -> Id

  // Append the SPIR-V instruction `OpGroupBitwiseOrKHR` to builder `b`. Returns the new result ID for use as an operand in subsequent instructions.
  group_bitwise_or_khr :: proc(b: ^Builder, result_type: Type_Ref, op1: Id, op2: Group_Operation, op3: Id) -> Id

  // Append the SPIR-V instruction `OpGroupBitwiseXorKHR` to builder `b`. Returns the new result ID for use as an operand in subsequent instructions.
  group_bitwise_xor_khr :: proc(b: ^Builder, result_type: Type_Ref, op1: Id, op2: Group_Operation, op3: Id) -> Id

  // Append the SPIR-V instruction `OpGroupBroadcast` to builder `b`. Returns the new result ID for use as an operand in subsequent instructions.
  group_broadcast :: proc(b: ^Builder, result_type: Type_Ref, op1: Id, op2: Id, op3: Id) -> Id

  // Append the SPIR-V instruction `OpGroupCommitReadPipe` to builder `b`.
  group_commit_read_pipe :: proc(b: ^Builder, op1: Id, op2: Id, op3: Id, op4: Id, op5: Id)

  // Append the SPIR-V instruction `OpGroupCommitWritePipe` to builder `b`.
  group_commit_write_pipe :: proc(b: ^Builder, op1: Id, op2: Id, op3: Id, op4: Id, op5: Id)

  // Append the SPIR-V instruction `OpGroupDecorate` to builder `b`.
  group_decorate :: proc(b: ^Builder, op1: Id, op2: []Id)

  // Append the SPIR-V instruction `OpGroupFAdd` to builder `b`. Returns the new result ID for use as an operand in subsequent instructions.
  group_f_add :: proc(b: ^Builder, result_type: Type_Ref, op1: Id, op2: Group_Operation, op3: Id) -> Id

  // Append the SPIR-V instruction `OpGroupFAddNonUniformAMD` to builder `b`. Returns the new result ID for use as an operand in subsequent instructions.
  group_f_add_non_uniform_amd :: proc(b: ^Builder, result_type: Type_Ref, op1: Id, op2: Group_Operation, op3: Id) -> Id

  // Append the SPIR-V instruction `OpGroupFMax` to builder `b`. Returns the new result ID for use as an operand in subsequent instructions.
  group_f_max :: proc(b: ^Builder, result_type: Type_Ref, op1: Id, op2: Group_Operation, op3: Id) -> Id

  // Append the SPIR-V instruction `OpGroupFMaxNonUniformAMD` to builder `b`. Returns the new result ID for use as an operand in subsequent instructions.
  group_f_max_non_uniform_amd :: proc(b: ^Builder, result_type: Type_Ref, op1: Id, op2: Group_Operation, op3: Id) -> Id

  // Append the SPIR-V instruction `OpGroupFMin` to builder `b`. Returns the new result ID for use as an operand in subsequent instructions.
  group_f_min :: proc(b: ^Builder, result_type: Type_Ref, op1: Id, op2: Group_Operation, op3: Id) -> Id

  // Append the SPIR-V instruction `OpGroupFMinNonUniformAMD` to builder `b`. Returns the new result ID for use as an operand in subsequent instructions.
  group_f_min_non_uniform_amd :: proc(b: ^Builder, result_type: Type_Ref, op1: Id, op2: Group_Operation, op3: Id) -> Id

  // Append the SPIR-V instruction `OpGroupFMulKHR` to builder `b`. Returns the new result ID for use as an operand in subsequent instructions.
  group_f_mul_khr :: proc(b: ^Builder, result_type: Type_Ref, op1: Id, op2: Group_Operation, op3: Id) -> Id

  // Append the SPIR-V instruction `OpGroupIAdd` to builder `b`. Returns the new result ID for use as an operand in subsequent instructions.
  group_i_add :: proc(b: ^Builder, result_type: Type_Ref, op1: Id, op2: Group_Operation, op3: Id) -> Id

  // Append the SPIR-V instruction `OpGroupIAddNonUniformAMD` to builder `b`. Returns the new result ID for use as an operand in subsequent instructions.
  group_i_add_non_uniform_amd :: proc(b: ^Builder, result_type: Type_Ref, op1: Id, op2: Group_Operation, op3: Id) -> Id

  // Append the SPIR-V instruction `OpGroupIMulKHR` to builder `b`. Returns the new result ID for use as an operand in subsequent instructions.
  group_i_mul_khr :: proc(b: ^Builder, result_type: Type_Ref, op1: Id, op2: Group_Operation, op3: Id) -> Id

  // Append the SPIR-V instruction `OpGroupLogicalAndKHR` to builder `b`. Returns the new result ID for use as an operand in subsequent instructions.
  group_logical_and_khr :: proc(b: ^Builder, result_type: Type_Ref, op1: Id, op2: Group_Operation, op3: Id) -> Id

  // Append the SPIR-V instruction `OpGroupLogicalOrKHR` to builder `b`. Returns the new result ID for use as an operand in subsequent instructions.
  group_logical_or_khr :: proc(b: ^Builder, result_type: Type_Ref, op1: Id, op2: Group_Operation, op3: Id) -> Id

  // Append the SPIR-V instruction `OpGroupLogicalXorKHR` to builder `b`. Returns the new result ID for use as an operand in subsequent instructions.
  group_logical_xor_khr :: proc(b: ^Builder, result_type: Type_Ref, op1: Id, op2: Group_Operation, op3: Id) -> Id

  // Append the SPIR-V instruction `OpGroupMemberDecorate` to builder `b`.
  group_member_decorate :: proc(b: ^Builder, op1: Id, op2: []Pair_Id_Lit)

  // Append the SPIR-V instruction `OpGroupNonUniformAll` to builder `b`. Returns the new result ID for use as an operand in subsequent instructions.
  group_non_uniform_all :: proc(b: ^Builder, result_type: Type_Ref, op1: Id, op2: Id) -> Id

  // Append the SPIR-V instruction `OpGroupNonUniformAllEqual` to builder `b`. Returns the new result ID for use as an operand in subsequent instructions.
  group_non_uniform_all_equal :: proc(b: ^Builder, result_type: Type_Ref, op1: Id, op2: Id) -> Id

  // Append the SPIR-V instruction `OpGroupNonUniformAny` to builder `b`. Returns the new result ID for use as an operand in subsequent instructions.
  group_non_uniform_any :: proc(b: ^Builder, result_type: Type_Ref, op1: Id, op2: Id) -> Id

  // Append the SPIR-V instruction `OpGroupNonUniformBallot` to builder `b`. Returns the new result ID for use as an operand in subsequent instructions.
  group_non_uniform_ballot :: proc(b: ^Builder, result_type: Type_Ref, op1: Id, op2: Id) -> Id

  // Append the SPIR-V instruction `OpGroupNonUniformBallotBitCount` to builder `b`. Returns the new result ID for use as an operand in subsequent instructions.
  group_non_uniform_ballot_bit_count :: proc(b: ^Builder, result_type: Type_Ref, op1: Id, op2: Group_Operation, op3: Id) -> Id

  // Append the SPIR-V instruction `OpGroupNonUniformBallotBitExtract` to builder `b`. Returns the new result ID for use as an operand in subsequent instructions.
  group_non_uniform_ballot_bit_extract :: proc(b: ^Builder, result_type: Type_Ref, op1: Id, op2: Id, op3: Id) -> Id

  // Append the SPIR-V instruction `OpGroupNonUniformBallotFindLSB` to builder `b`. Returns the new result ID for use as an operand in subsequent instructions.
  group_non_uniform_ballot_find_lsb :: proc(b: ^Builder, result_type: Type_Ref, op1: Id, op2: Id) -> Id

  // Append the SPIR-V instruction `OpGroupNonUniformBallotFindMSB` to builder `b`. Returns the new result ID for use as an operand in subsequent instructions.
  group_non_uniform_ballot_find_msb :: proc(b: ^Builder, result_type: Type_Ref, op1: Id, op2: Id) -> Id

  // Append the SPIR-V instruction `OpGroupNonUniformBitwiseAnd` to builder `b`. Returns the new result ID for use as an operand in subsequent instructions.
  group_non_uniform_bitwise_and :: proc(b: ^Builder, result_type: Type_Ref, op1: Id, op2: Group_Operation, op3: Id, op4: Maybe(Id)) -> Id

  // Append the SPIR-V instruction `OpGroupNonUniformBitwiseOr` to builder `b`. Returns the new result ID for use as an operand in subsequent instructions.
  group_non_uniform_bitwise_or :: proc(b: ^Builder, result_type: Type_Ref, op1: Id, op2: Group_Operation, op3: Id, op4: Maybe(Id)) -> Id

  // Append the SPIR-V instruction `OpGroupNonUniformBitwiseXor` to builder `b`. Returns the new result ID for use as an operand in subsequent instructions.
  group_non_uniform_bitwise_xor :: proc(b: ^Builder, result_type: Type_Ref, op1: Id, op2: Group_Operation, op3: Id, op4: Maybe(Id)) -> Id

  // Append the SPIR-V instruction `OpGroupNonUniformBroadcast` to builder `b`. Returns the new result ID for use as an operand in subsequent instructions.
  group_non_uniform_broadcast :: proc(b: ^Builder, result_type: Type_Ref, op1: Id, op2: Id, op3: Id) -> Id

  // Append the SPIR-V instruction `OpGroupNonUniformBroadcastFirst` to builder `b`. Returns the new result ID for use as an operand in subsequent instructions.
  group_non_uniform_broadcast_first :: proc(b: ^Builder, result_type: Type_Ref, op1: Id, op2: Id) -> Id

  // Append the SPIR-V instruction `OpGroupNonUniformElect` to builder `b`. Returns the new result ID for use as an operand in subsequent instructions.
  group_non_uniform_elect :: proc(b: ^Builder, result_type: Type_Ref, op1: Id) -> Id

  // Append the SPIR-V instruction `OpGroupNonUniformFAdd` to builder `b`. Returns the new result ID for use as an operand in subsequent instructions.
  group_non_uniform_f_add :: proc(b: ^Builder, result_type: Type_Ref, op1: Id, op2: Group_Operation, op3: Id, op4: Maybe(Id)) -> Id

  // Append the SPIR-V instruction `OpGroupNonUniformFMax` to builder `b`. Returns the new result ID for use as an operand in subsequent instructions.
  group_non_uniform_f_max :: proc(b: ^Builder, result_type: Type_Ref, op1: Id, op2: Group_Operation, op3: Id, op4: Maybe(Id)) -> Id

  // Append the SPIR-V instruction `OpGroupNonUniformFMin` to builder `b`. Returns the new result ID for use as an operand in subsequent instructions.
  group_non_uniform_f_min :: proc(b: ^Builder, result_type: Type_Ref, op1: Id, op2: Group_Operation, op3: Id, op4: Maybe(Id)) -> Id

  // Append the SPIR-V instruction `OpGroupNonUniformFMul` to builder `b`. Returns the new result ID for use as an operand in subsequent instructions.
  group_non_uniform_f_mul :: proc(b: ^Builder, result_type: Type_Ref, op1: Id, op2: Group_Operation, op3: Id, op4: Maybe(Id)) -> Id

  // Append the SPIR-V instruction `OpGroupNonUniformIAdd` to builder `b`. Returns the new result ID for use as an operand in subsequent instructions.
  group_non_uniform_i_add :: proc(b: ^Builder, result_type: Type_Ref, op1: Id, op2: Group_Operation, op3: Id, op4: Maybe(Id)) -> Id

  // Append the SPIR-V instruction `OpGroupNonUniformIMul` to builder `b`. Returns the new result ID for use as an operand in subsequent instructions.
  group_non_uniform_i_mul :: proc(b: ^Builder, result_type: Type_Ref, op1: Id, op2: Group_Operation, op3: Id, op4: Maybe(Id)) -> Id

  // Append the SPIR-V instruction `OpGroupNonUniformInverseBallot` to builder `b`. Returns the new result ID for use as an operand in subsequent instructions.
  group_non_uniform_inverse_ballot :: proc(b: ^Builder, result_type: Type_Ref, op1: Id, op2: Id) -> Id

  // Append the SPIR-V instruction `OpGroupNonUniformLogicalAnd` to builder `b`. Returns the new result ID for use as an operand in subsequent instructions.
  group_non_uniform_logical_and :: proc(b: ^Builder, result_type: Type_Ref, op1: Id, op2: Group_Operation, op3: Id, op4: Maybe(Id)) -> Id

  // Append the SPIR-V instruction `OpGroupNonUniformLogicalOr` to builder `b`. Returns the new result ID for use as an operand in subsequent instructions.
  group_non_uniform_logical_or :: proc(b: ^Builder, result_type: Type_Ref, op1: Id, op2: Group_Operation, op3: Id, op4: Maybe(Id)) -> Id

  // Append the SPIR-V instruction `OpGroupNonUniformLogicalXor` to builder `b`. Returns the new result ID for use as an operand in subsequent instructions.
  group_non_uniform_logical_xor :: proc(b: ^Builder, result_type: Type_Ref, op1: Id, op2: Group_Operation, op3: Id, op4: Maybe(Id)) -> Id

  // Append the SPIR-V instruction `OpGroupNonUniformPartitionEXT` to builder `b`. Returns the new result ID for use as an operand in subsequent instructions.
  group_non_uniform_partition_ext :: proc(b: ^Builder, result_type: Type_Ref, op1: Id) -> Id

  // Append the SPIR-V instruction `OpGroupNonUniformQuadAllKHR` to builder `b`. Returns the new result ID for use as an operand in subsequent instructions.
  group_non_uniform_quad_all_khr :: proc(b: ^Builder, result_type: Type_Ref, op1: Id) -> Id

  // Append the SPIR-V instruction `OpGroupNonUniformQuadAnyKHR` to builder `b`. Returns the new result ID for use as an operand in subsequent instructions.
  group_non_uniform_quad_any_khr :: proc(b: ^Builder, result_type: Type_Ref, op1: Id) -> Id

  // Append the SPIR-V instruction `OpGroupNonUniformQuadBroadcast` to builder `b`. Returns the new result ID for use as an operand in subsequent instructions.
  group_non_uniform_quad_broadcast :: proc(b: ^Builder, result_type: Type_Ref, op1: Id, op2: Id, op3: Id) -> Id

  // Append the SPIR-V instruction `OpGroupNonUniformQuadSwap` to builder `b`. Returns the new result ID for use as an operand in subsequent instructions.
  group_non_uniform_quad_swap :: proc(b: ^Builder, result_type: Type_Ref, op1: Id, op2: Id, op3: Id) -> Id

  // Append the SPIR-V instruction `OpGroupNonUniformRotateKHR` to builder `b`. Returns the new result ID for use as an operand in subsequent instructions.
  group_non_uniform_rotate_khr :: proc(b: ^Builder, result_type: Type_Ref, op1: Id, op2: Id, op3: Id, op4: Maybe(Id)) -> Id

  // Append the SPIR-V instruction `OpGroupNonUniformSMax` to builder `b`. Returns the new result ID for use as an operand in subsequent instructions.
  group_non_uniform_s_max :: proc(b: ^Builder, result_type: Type_Ref, op1: Id, op2: Group_Operation, op3: Id, op4: Maybe(Id)) -> Id

  // Append the SPIR-V instruction `OpGroupNonUniformSMin` to builder `b`. Returns the new result ID for use as an operand in subsequent instructions.
  group_non_uniform_s_min :: proc(b: ^Builder, result_type: Type_Ref, op1: Id, op2: Group_Operation, op3: Id, op4: Maybe(Id)) -> Id

  // Append the SPIR-V instruction `OpGroupNonUniformShuffle` to builder `b`. Returns the new result ID for use as an operand in subsequent instructions.
  group_non_uniform_shuffle :: proc(b: ^Builder, result_type: Type_Ref, op1: Id, op2: Id, op3: Id) -> Id

  // Append the SPIR-V instruction `OpGroupNonUniformShuffleDown` to builder `b`. Returns the new result ID for use as an operand in subsequent instructions.
  group_non_uniform_shuffle_down :: proc(b: ^Builder, result_type: Type_Ref, op1: Id, op2: Id, op3: Id) -> Id

  // Append the SPIR-V instruction `OpGroupNonUniformShuffleUp` to builder `b`. Returns the new result ID for use as an operand in subsequent instructions.
  group_non_uniform_shuffle_up :: proc(b: ^Builder, result_type: Type_Ref, op1: Id, op2: Id, op3: Id) -> Id

  // Append the SPIR-V instruction `OpGroupNonUniformShuffleXor` to builder `b`. Returns the new result ID for use as an operand in subsequent instructions.
  group_non_uniform_shuffle_xor :: proc(b: ^Builder, result_type: Type_Ref, op1: Id, op2: Id, op3: Id) -> Id

  // Append the SPIR-V instruction `OpGroupNonUniformUMax` to builder `b`. Returns the new result ID for use as an operand in subsequent instructions.
  group_non_uniform_u_max :: proc(b: ^Builder, result_type: Type_Ref, op1: Id, op2: Group_Operation, op3: Id, op4: Maybe(Id)) -> Id

  // Append the SPIR-V instruction `OpGroupNonUniformUMin` to builder `b`. Returns the new result ID for use as an operand in subsequent instructions.
  group_non_uniform_u_min :: proc(b: ^Builder, result_type: Type_Ref, op1: Id, op2: Group_Operation, op3: Id, op4: Maybe(Id)) -> Id

  // Append the SPIR-V instruction `OpGroupReserveReadPipePackets` to builder `b`. Returns the new result ID for use as an operand in subsequent instructions.
  group_reserve_read_pipe_packets :: proc(b: ^Builder, result_type: Type_Ref, op1: Id, op2: Id, op3: Id, op4: Id, op5: Id) -> Id

  // Append the SPIR-V instruction `OpGroupReserveWritePipePackets` to builder `b`. Returns the new result ID for use as an operand in subsequent instructions.
  group_reserve_write_pipe_packets :: proc(b: ^Builder, result_type: Type_Ref, op1: Id, op2: Id, op3: Id, op4: Id, op5: Id) -> Id

  // Append the SPIR-V instruction `OpGroupSMax` to builder `b`. Returns the new result ID for use as an operand in subsequent instructions.
  group_s_max :: proc(b: ^Builder, result_type: Type_Ref, op1: Id, op2: Group_Operation, op3: Id) -> Id

  // Append the SPIR-V instruction `OpGroupSMaxNonUniformAMD` to builder `b`. Returns the new result ID for use as an operand in subsequent instructions.
  group_s_max_non_uniform_amd :: proc(b: ^Builder, result_type: Type_Ref, op1: Id, op2: Group_Operation, op3: Id) -> Id

  // Append the SPIR-V instruction `OpGroupSMin` to builder `b`. Returns the new result ID for use as an operand in subsequent instructions.
  group_s_min :: proc(b: ^Builder, result_type: Type_Ref, op1: Id, op2: Group_Operation, op3: Id) -> Id

  // Append the SPIR-V instruction `OpGroupSMinNonUniformAMD` to builder `b`. Returns the new result ID for use as an operand in subsequent instructions.
  group_s_min_non_uniform_amd :: proc(b: ^Builder, result_type: Type_Ref, op1: Id, op2: Group_Operation, op3: Id) -> Id

  // Append the SPIR-V instruction `OpGroupUMax` to builder `b`. Returns the new result ID for use as an operand in subsequent instructions.
  group_u_max :: proc(b: ^Builder, result_type: Type_Ref, op1: Id, op2: Group_Operation, op3: Id) -> Id

  // Append the SPIR-V instruction `OpGroupUMaxNonUniformAMD` to builder `b`. Returns the new result ID for use as an operand in subsequent instructions.
  group_u_max_non_uniform_amd :: proc(b: ^Builder, result_type: Type_Ref, op1: Id, op2: Group_Operation, op3: Id) -> Id

  // Append the SPIR-V instruction `OpGroupUMin` to builder `b`. Returns the new result ID for use as an operand in subsequent instructions.
  group_u_min :: proc(b: ^Builder, result_type: Type_Ref, op1: Id, op2: Group_Operation, op3: Id) -> Id

  // Append the SPIR-V instruction `OpGroupUMinNonUniformAMD` to builder `b`. Returns the new result ID for use as an operand in subsequent instructions.
  group_u_min_non_uniform_amd :: proc(b: ^Builder, result_type: Type_Ref, op1: Id, op2: Group_Operation, op3: Id) -> Id

  // Append the SPIR-V instruction `OpGroupWaitEvents` to builder `b`.
  group_wait_events :: proc(b: ^Builder, op1: Id, op2: Id, op3: Id)

  // Append the SPIR-V instruction `OpHitObjectExecuteShaderEXT` to builder `b`.
  hit_object_execute_shader_ext :: proc(b: ^Builder, op1: Id, op2: Id)

  // Append the SPIR-V instruction `OpHitObjectExecuteShaderNV` to builder `b`.
  hit_object_execute_shader_nv :: proc(b: ^Builder, op1: Id, op2: Id)

  // Append the SPIR-V instruction `OpHitObjectGetAttributesEXT` to builder `b`.
  hit_object_get_attributes_ext :: proc(b: ^Builder, op1: Id, op2: Id)

  // Append the SPIR-V instruction `OpHitObjectGetAttributesNV` to builder `b`.
  hit_object_get_attributes_nv :: proc(b: ^Builder, op1: Id, op2: Id)

  // Append the SPIR-V instruction `OpHitObjectGetClusterIdNV` to builder `b`. Returns the new result ID for use as an operand in subsequent instructions.
  hit_object_get_cluster_id_nv :: proc(b: ^Builder, result_type: Type_Ref, op1: Id) -> Id

  // Append the SPIR-V instruction `OpHitObjectGetCurrentTimeEXT` to builder `b`. Returns the new result ID for use as an operand in subsequent instructions.
  hit_object_get_current_time_ext :: proc(b: ^Builder, result_type: Type_Ref, op1: Id) -> Id

  // Append the SPIR-V instruction `OpHitObjectGetCurrentTimeNV` to builder `b`. Returns the new result ID for use as an operand in subsequent instructions.
  hit_object_get_current_time_nv :: proc(b: ^Builder, result_type: Type_Ref, op1: Id) -> Id

  // Append the SPIR-V instruction `OpHitObjectGetGeometryIndexEXT` to builder `b`. Returns the new result ID for use as an operand in subsequent instructions.
  hit_object_get_geometry_index_ext :: proc(b: ^Builder, result_type: Type_Ref, op1: Id) -> Id

  // Append the SPIR-V instruction `OpHitObjectGetGeometryIndexNV` to builder `b`. Returns the new result ID for use as an operand in subsequent instructions.
  hit_object_get_geometry_index_nv :: proc(b: ^Builder, result_type: Type_Ref, op1: Id) -> Id

  // Append the SPIR-V instruction `OpHitObjectGetHitKindEXT` to builder `b`. Returns the new result ID for use as an operand in subsequent instructions.
  hit_object_get_hit_kind_ext :: proc(b: ^Builder, result_type: Type_Ref, op1: Id) -> Id

  // Append the SPIR-V instruction `OpHitObjectGetHitKindNV` to builder `b`. Returns the new result ID for use as an operand in subsequent instructions.
  hit_object_get_hit_kind_nv :: proc(b: ^Builder, result_type: Type_Ref, op1: Id) -> Id

  // Append the SPIR-V instruction `OpHitObjectGetInstanceCustomIndexEXT` to builder `b`. Returns the new result ID for use as an operand in subsequent instructions.
  hit_object_get_instance_custom_index_ext :: proc(b: ^Builder, result_type: Type_Ref, op1: Id) -> Id

  // Append the SPIR-V instruction `OpHitObjectGetInstanceCustomIndexNV` to builder `b`. Returns the new result ID for use as an operand in subsequent instructions.
  hit_object_get_instance_custom_index_nv :: proc(b: ^Builder, result_type: Type_Ref, op1: Id) -> Id

  // Append the SPIR-V instruction `OpHitObjectGetInstanceIdEXT` to builder `b`. Returns the new result ID for use as an operand in subsequent instructions.
  hit_object_get_instance_id_ext :: proc(b: ^Builder, result_type: Type_Ref, op1: Id) -> Id

  // Append the SPIR-V instruction `OpHitObjectGetInstanceIdNV` to builder `b`. Returns the new result ID for use as an operand in subsequent instructions.
  hit_object_get_instance_id_nv :: proc(b: ^Builder, result_type: Type_Ref, op1: Id) -> Id

  // Append the SPIR-V instruction `OpHitObjectGetIntersectionTriangleVertexPositionsEXT` to builder `b`. Returns the new result ID for use as an operand in subsequent instructions.
  hit_object_get_intersection_triangle_vertex_positions_ext :: proc(b: ^Builder, result_type: Type_Ref, op1: Id) -> Id

  // Append the SPIR-V instruction `OpHitObjectGetLSSPositionsNV` to builder `b`. Returns the new result ID for use as an operand in subsequent instructions.
  hit_object_get_lss_positions_nv :: proc(b: ^Builder, result_type: Type_Ref, op1: Id) -> Id

  // Append the SPIR-V instruction `OpHitObjectGetLSSRadiiNV` to builder `b`. Returns the new result ID for use as an operand in subsequent instructions.
  hit_object_get_lss_radii_nv :: proc(b: ^Builder, result_type: Type_Ref, op1: Id) -> Id

  // Append the SPIR-V instruction `OpHitObjectGetObjectRayDirectionEXT` to builder `b`. Returns the new result ID for use as an operand in subsequent instructions.
  hit_object_get_object_ray_direction_ext :: proc(b: ^Builder, result_type: Type_Ref, op1: Id) -> Id

  // Append the SPIR-V instruction `OpHitObjectGetObjectRayDirectionNV` to builder `b`. Returns the new result ID for use as an operand in subsequent instructions.
  hit_object_get_object_ray_direction_nv :: proc(b: ^Builder, result_type: Type_Ref, op1: Id) -> Id

  // Append the SPIR-V instruction `OpHitObjectGetObjectRayOriginEXT` to builder `b`. Returns the new result ID for use as an operand in subsequent instructions.
  hit_object_get_object_ray_origin_ext :: proc(b: ^Builder, result_type: Type_Ref, op1: Id) -> Id

  // Append the SPIR-V instruction `OpHitObjectGetObjectRayOriginNV` to builder `b`. Returns the new result ID for use as an operand in subsequent instructions.
  hit_object_get_object_ray_origin_nv :: proc(b: ^Builder, result_type: Type_Ref, op1: Id) -> Id

  // Append the SPIR-V instruction `OpHitObjectGetObjectToWorldEXT` to builder `b`. Returns the new result ID for use as an operand in subsequent instructions.
  hit_object_get_object_to_world_ext :: proc(b: ^Builder, result_type: Type_Ref, op1: Id) -> Id

  // Append the SPIR-V instruction `OpHitObjectGetObjectToWorldNV` to builder `b`. Returns the new result ID for use as an operand in subsequent instructions.
  hit_object_get_object_to_world_nv :: proc(b: ^Builder, result_type: Type_Ref, op1: Id) -> Id

  // Append the SPIR-V instruction `OpHitObjectGetPrimitiveIndexEXT` to builder `b`. Returns the new result ID for use as an operand in subsequent instructions.
  hit_object_get_primitive_index_ext :: proc(b: ^Builder, result_type: Type_Ref, op1: Id) -> Id

  // Append the SPIR-V instruction `OpHitObjectGetPrimitiveIndexNV` to builder `b`. Returns the new result ID for use as an operand in subsequent instructions.
  hit_object_get_primitive_index_nv :: proc(b: ^Builder, result_type: Type_Ref, op1: Id) -> Id

  // Append the SPIR-V instruction `OpHitObjectGetRayFlagsEXT` to builder `b`. Returns the new result ID for use as an operand in subsequent instructions.
  hit_object_get_ray_flags_ext :: proc(b: ^Builder, result_type: Type_Ref, op1: Id) -> Id

  // Append the SPIR-V instruction `OpHitObjectGetRayTMaxEXT` to builder `b`. Returns the new result ID for use as an operand in subsequent instructions.
  hit_object_get_ray_t_max_ext :: proc(b: ^Builder, result_type: Type_Ref, op1: Id) -> Id

  // Append the SPIR-V instruction `OpHitObjectGetRayTMaxNV` to builder `b`. Returns the new result ID for use as an operand in subsequent instructions.
  hit_object_get_ray_t_max_nv :: proc(b: ^Builder, result_type: Type_Ref, op1: Id) -> Id

  // Append the SPIR-V instruction `OpHitObjectGetRayTMinEXT` to builder `b`. Returns the new result ID for use as an operand in subsequent instructions.
  hit_object_get_ray_t_min_ext :: proc(b: ^Builder, result_type: Type_Ref, op1: Id) -> Id

  // Append the SPIR-V instruction `OpHitObjectGetRayTMinNV` to builder `b`. Returns the new result ID for use as an operand in subsequent instructions.
  hit_object_get_ray_t_min_nv :: proc(b: ^Builder, result_type: Type_Ref, op1: Id) -> Id

  // Append the SPIR-V instruction `OpHitObjectGetShaderBindingTableRecordIndexEXT` to builder `b`. Returns the new result ID for use as an operand in subsequent instructions.
  hit_object_get_shader_binding_table_record_index_ext :: proc(b: ^Builder, result_type: Type_Ref, op1: Id) -> Id

  // Append the SPIR-V instruction `OpHitObjectGetShaderBindingTableRecordIndexNV` to builder `b`. Returns the new result ID for use as an operand in subsequent instructions.
  hit_object_get_shader_binding_table_record_index_nv :: proc(b: ^Builder, result_type: Type_Ref, op1: Id) -> Id

  // Append the SPIR-V instruction `OpHitObjectGetShaderRecordBufferHandleEXT` to builder `b`. Returns the new result ID for use as an operand in subsequent instructions.
  hit_object_get_shader_record_buffer_handle_ext :: proc(b: ^Builder, result_type: Type_Ref, op1: Id) -> Id

  // Append the SPIR-V instruction `OpHitObjectGetShaderRecordBufferHandleNV` to builder `b`. Returns the new result ID for use as an operand in subsequent instructions.
  hit_object_get_shader_record_buffer_handle_nv :: proc(b: ^Builder, result_type: Type_Ref, op1: Id) -> Id

  // Append the SPIR-V instruction `OpHitObjectGetSpherePositionNV` to builder `b`. Returns the new result ID for use as an operand in subsequent instructions.
  hit_object_get_sphere_position_nv :: proc(b: ^Builder, result_type: Type_Ref, op1: Id) -> Id

  // Append the SPIR-V instruction `OpHitObjectGetSphereRadiusNV` to builder `b`. Returns the new result ID for use as an operand in subsequent instructions.
  hit_object_get_sphere_radius_nv :: proc(b: ^Builder, result_type: Type_Ref, op1: Id) -> Id

  // Append the SPIR-V instruction `OpHitObjectGetWorldRayDirectionEXT` to builder `b`. Returns the new result ID for use as an operand in subsequent instructions.
  hit_object_get_world_ray_direction_ext :: proc(b: ^Builder, result_type: Type_Ref, op1: Id) -> Id

  // Append the SPIR-V instruction `OpHitObjectGetWorldRayDirectionNV` to builder `b`. Returns the new result ID for use as an operand in subsequent instructions.
  hit_object_get_world_ray_direction_nv :: proc(b: ^Builder, result_type: Type_Ref, op1: Id) -> Id

  // Append the SPIR-V instruction `OpHitObjectGetWorldRayOriginEXT` to builder `b`. Returns the new result ID for use as an operand in subsequent instructions.
  hit_object_get_world_ray_origin_ext :: proc(b: ^Builder, result_type: Type_Ref, op1: Id) -> Id

  // Append the SPIR-V instruction `OpHitObjectGetWorldRayOriginNV` to builder `b`. Returns the new result ID for use as an operand in subsequent instructions.
  hit_object_get_world_ray_origin_nv :: proc(b: ^Builder, result_type: Type_Ref, op1: Id) -> Id

  // Append the SPIR-V instruction `OpHitObjectGetWorldToObjectEXT` to builder `b`. Returns the new result ID for use as an operand in subsequent instructions.
  hit_object_get_world_to_object_ext :: proc(b: ^Builder, result_type: Type_Ref, op1: Id) -> Id

  // Append the SPIR-V instruction `OpHitObjectGetWorldToObjectNV` to builder `b`. Returns the new result ID for use as an operand in subsequent instructions.
  hit_object_get_world_to_object_nv :: proc(b: ^Builder, result_type: Type_Ref, op1: Id) -> Id

  // Append the SPIR-V instruction `OpHitObjectIsEmptyEXT` to builder `b`. Returns the new result ID for use as an operand in subsequent instructions.
  hit_object_is_empty_ext :: proc(b: ^Builder, result_type: Type_Ref, op1: Id) -> Id

  // Append the SPIR-V instruction `OpHitObjectIsEmptyNV` to builder `b`. Returns the new result ID for use as an operand in subsequent instructions.
  hit_object_is_empty_nv :: proc(b: ^Builder, result_type: Type_Ref, op1: Id) -> Id

  // Append the SPIR-V instruction `OpHitObjectIsHitEXT` to builder `b`. Returns the new result ID for use as an operand in subsequent instructions.
  hit_object_is_hit_ext :: proc(b: ^Builder, result_type: Type_Ref, op1: Id) -> Id

  // Append the SPIR-V instruction `OpHitObjectIsHitNV` to builder `b`. Returns the new result ID for use as an operand in subsequent instructions.
  hit_object_is_hit_nv :: proc(b: ^Builder, result_type: Type_Ref, op1: Id) -> Id

  // Append the SPIR-V instruction `OpHitObjectIsLSSHitNV` to builder `b`. Returns the new result ID for use as an operand in subsequent instructions.
  hit_object_is_lss_hit_nv :: proc(b: ^Builder, result_type: Type_Ref, op1: Id) -> Id

  // Append the SPIR-V instruction `OpHitObjectIsMissEXT` to builder `b`. Returns the new result ID for use as an operand in subsequent instructions.
  hit_object_is_miss_ext :: proc(b: ^Builder, result_type: Type_Ref, op1: Id) -> Id

  // Append the SPIR-V instruction `OpHitObjectIsMissNV` to builder `b`. Returns the new result ID for use as an operand in subsequent instructions.
  hit_object_is_miss_nv :: proc(b: ^Builder, result_type: Type_Ref, op1: Id) -> Id

  // Append the SPIR-V instruction `OpHitObjectIsSphereHitNV` to builder `b`. Returns the new result ID for use as an operand in subsequent instructions.
  hit_object_is_sphere_hit_nv :: proc(b: ^Builder, result_type: Type_Ref, op1: Id) -> Id

  // Append the SPIR-V instruction `OpHitObjectRecordEmptyEXT` to builder `b`.
  hit_object_record_empty_ext :: proc(b: ^Builder, op1: Id)

  // Append the SPIR-V instruction `OpHitObjectRecordEmptyNV` to builder `b`.
  hit_object_record_empty_nv :: proc(b: ^Builder, op1: Id)

  // Append the SPIR-V instruction `OpHitObjectRecordFromQueryEXT` to builder `b`.
  hit_object_record_from_query_ext :: proc(b: ^Builder, op1: Id, op2: Id, op3: Id, op4: Id, op5: Maybe(Id))

  // Append the SPIR-V instruction `OpHitObjectRecordHitMotionNV` to builder `b`.
  hit_object_record_hit_motion_nv :: proc(b: ^Builder, op1: Id, op2: Id, op3: Id, op4: Id, op5: Id, op6: Id, op7: Id, op8: Id, op9: Id, op10: Id, op11: Id, op12: Id, op13: Id, op14: Id)

  // Append the SPIR-V instruction `OpHitObjectRecordHitNV` to builder `b`.
  hit_object_record_hit_nv :: proc(b: ^Builder, op1: Id, op2: Id, op3: Id, op4: Id, op5: Id, op6: Id, op7: Id, op8: Id, op9: Id, op10: Id, op11: Id, op12: Id, op13: Id)

  // Append the SPIR-V instruction `OpHitObjectRecordHitWithIndexMotionNV` to builder `b`.
  hit_object_record_hit_with_index_motion_nv :: proc(b: ^Builder, op1: Id, op2: Id, op3: Id, op4: Id, op5: Id, op6: Id, op7: Id, op8: Id, op9: Id, op10: Id, op11: Id, op12: Id, op13: Id)

  // Append the SPIR-V instruction `OpHitObjectRecordHitWithIndexNV` to builder `b`.
  hit_object_record_hit_with_index_nv :: proc(b: ^Builder, op1: Id, op2: Id, op3: Id, op4: Id, op5: Id, op6: Id, op7: Id, op8: Id, op9: Id, op10: Id, op11: Id, op12: Id)

  // Append the SPIR-V instruction `OpHitObjectRecordMissEXT` to builder `b`.
  hit_object_record_miss_ext :: proc(b: ^Builder, op1: Id, op2: Id, op3: Id, op4: Id, op5: Id, op6: Id, op7: Id)

  // Append the SPIR-V instruction `OpHitObjectRecordMissMotionEXT` to builder `b`.
  hit_object_record_miss_motion_ext :: proc(b: ^Builder, op1: Id, op2: Id, op3: Id, op4: Id, op5: Id, op6: Id, op7: Id, op8: Id)

  // Append the SPIR-V instruction `OpHitObjectRecordMissMotionNV` to builder `b`.
  hit_object_record_miss_motion_nv :: proc(b: ^Builder, op1: Id, op2: Id, op3: Id, op4: Id, op5: Id, op6: Id, op7: Id)

  // Append the SPIR-V instruction `OpHitObjectRecordMissNV` to builder `b`.
  hit_object_record_miss_nv :: proc(b: ^Builder, op1: Id, op2: Id, op3: Id, op4: Id, op5: Id, op6: Id)

  // Append the SPIR-V instruction `OpHitObjectReorderExecuteShaderEXT` to builder `b`.
  hit_object_reorder_execute_shader_ext :: proc(b: ^Builder, op1: Id, op2: Id, op3: Maybe(Id), op4: Maybe(Id))

  // Append the SPIR-V instruction `OpHitObjectSetShaderBindingTableRecordIndexEXT` to builder `b`.
  hit_object_set_shader_binding_table_record_index_ext :: proc(b: ^Builder, op1: Id, op2: Id)

  // Append the SPIR-V instruction `OpHitObjectTraceMotionReorderExecuteEXT` to builder `b`.
  hit_object_trace_motion_reorder_execute_ext :: proc(b: ^Builder, op1: Id, op2: Id, op3: Id, op4: Id, op5: Id, op6: Id, op7: Id, op8: Id, op9: Id, op10: Id, op11: Id, op12: Id, op13: Id, op14: Maybe(Id), op15: Maybe(Id))

  // Append the SPIR-V instruction `OpHitObjectTraceRayEXT` to builder `b`.
  hit_object_trace_ray_ext :: proc(b: ^Builder, op1: Id, op2: Id, op3: Id, op4: Id, op5: Id, op6: Id, op7: Id, op8: Id, op9: Id, op10: Id, op11: Id, op12: Id)

  // Append the SPIR-V instruction `OpHitObjectTraceRayMotionEXT` to builder `b`.
  hit_object_trace_ray_motion_ext :: proc(b: ^Builder, op1: Id, op2: Id, op3: Id, op4: Id, op5: Id, op6: Id, op7: Id, op8: Id, op9: Id, op10: Id, op11: Id, op12: Id, op13: Id)

  // Append the SPIR-V instruction `OpHitObjectTraceRayMotionNV` to builder `b`.
  hit_object_trace_ray_motion_nv :: proc(b: ^Builder, op1: Id, op2: Id, op3: Id, op4: Id, op5: Id, op6: Id, op7: Id, op8: Id, op9: Id, op10: Id, op11: Id, op12: Id, op13: Id)

  // Append the SPIR-V instruction `OpHitObjectTraceRayNV` to builder `b`.
  hit_object_trace_ray_nv :: proc(b: ^Builder, op1: Id, op2: Id, op3: Id, op4: Id, op5: Id, op6: Id, op7: Id, op8: Id, op9: Id, op10: Id, op11: Id, op12: Id)

  // Append the SPIR-V instruction `OpHitObjectTraceReorderExecuteEXT` to builder `b`.
  hit_object_trace_reorder_execute_ext :: proc(b: ^Builder, op1: Id, op2: Id, op3: Id, op4: Id, op5: Id, op6: Id, op7: Id, op8: Id, op9: Id, op10: Id, op11: Id, op12: Id, op13: Maybe(Id), op14: Maybe(Id))

  // Append the SPIR-V instruction `OpIAdd` to builder `b`. Returns the new result ID for use as an operand in subsequent instructions.
  i_add :: proc(b: ^Builder, result_type: Type_Ref, op1: Id, op2: Id) -> Id

  // Append the SPIR-V instruction `OpIAddCarry` to builder `b`. Returns the new result ID for use as an operand in subsequent instructions.
  i_add_carry :: proc(b: ^Builder, result_type: Type_Ref, op1: Id, op2: Id) -> Id

  // Append the SPIR-V instruction `OpIAddSatINTEL` to builder `b`. Returns the new result ID for use as an operand in subsequent instructions.
  i_add_sat_intel :: proc(b: ^Builder, result_type: Type_Ref, op1: Id, op2: Id) -> Id

  // Append the SPIR-V instruction `OpIAverageINTEL` to builder `b`. Returns the new result ID for use as an operand in subsequent instructions.
  i_average_intel :: proc(b: ^Builder, result_type: Type_Ref, op1: Id, op2: Id) -> Id

  // Append the SPIR-V instruction `OpIAverageRoundedINTEL` to builder `b`. Returns the new result ID for use as an operand in subsequent instructions.
  i_average_rounded_intel :: proc(b: ^Builder, result_type: Type_Ref, op1: Id, op2: Id) -> Id

  // Append the SPIR-V instruction `OpIEqual` to builder `b`. Returns the new result ID for use as an operand in subsequent instructions.
  i_equal :: proc(b: ^Builder, result_type: Type_Ref, op1: Id, op2: Id) -> Id

  // Append the SPIR-V instruction `OpIMul` to builder `b`. Returns the new result ID for use as an operand in subsequent instructions.
  i_mul :: proc(b: ^Builder, result_type: Type_Ref, op1: Id, op2: Id) -> Id

  // Append the SPIR-V instruction `OpIMul32x16INTEL` to builder `b`. Returns the new result ID for use as an operand in subsequent instructions.
  i_mul32x16_intel :: proc(b: ^Builder, result_type: Type_Ref, op1: Id, op2: Id) -> Id

  // Append the SPIR-V instruction `OpINotEqual` to builder `b`. Returns the new result ID for use as an operand in subsequent instructions.
  i_not_equal :: proc(b: ^Builder, result_type: Type_Ref, op1: Id, op2: Id) -> Id

  // Append the SPIR-V instruction `OpISub` to builder `b`. Returns the new result ID for use as an operand in subsequent instructions.
  i_sub :: proc(b: ^Builder, result_type: Type_Ref, op1: Id, op2: Id) -> Id

  // Append the SPIR-V instruction `OpISubBorrow` to builder `b`. Returns the new result ID for use as an operand in subsequent instructions.
  i_sub_borrow :: proc(b: ^Builder, result_type: Type_Ref, op1: Id, op2: Id) -> Id

  // Append the SPIR-V instruction `OpISubSatINTEL` to builder `b`. Returns the new result ID for use as an operand in subsequent instructions.
  i_sub_sat_intel :: proc(b: ^Builder, result_type: Type_Ref, op1: Id, op2: Id) -> Id

  // Append the SPIR-V instruction `OpIgnoreIntersectionKHR` to builder `b`.
  ignore_intersection_khr :: proc(b: ^Builder)

  // Append the SPIR-V instruction `OpIgnoreIntersectionNV` to builder `b`.
  ignore_intersection_nv :: proc(b: ^Builder)

  // Append the SPIR-V instruction `OpImage` to builder `b`. Returns the new result ID for use as an operand in subsequent instructions.
  image :: proc(b: ^Builder, result_type: Type_Ref, op1: Id) -> Id

  // Append the SPIR-V instruction `OpImageBlockMatchGatherSADQCOM` to builder `b`. Returns the new result ID for use as an operand in subsequent instructions.
  image_block_match_gather_sadqcom :: proc(b: ^Builder, result_type: Type_Ref, op1: Id, op2: Id, op3: Id, op4: Id, op5: Id) -> Id

  // Append the SPIR-V instruction `OpImageBlockMatchGatherSSDQCOM` to builder `b`. Returns the new result ID for use as an operand in subsequent instructions.
  image_block_match_gather_ssdqcom :: proc(b: ^Builder, result_type: Type_Ref, op1: Id, op2: Id, op3: Id, op4: Id, op5: Id) -> Id

  // Append the SPIR-V instruction `OpImageBlockMatchSADQCOM` to builder `b`. Returns the new result ID for use as an operand in subsequent instructions.
  image_block_match_sadqcom :: proc(b: ^Builder, result_type: Type_Ref, op1: Id, op2: Id, op3: Id, op4: Id, op5: Id) -> Id

  // Append the SPIR-V instruction `OpImageBlockMatchSSDQCOM` to builder `b`. Returns the new result ID for use as an operand in subsequent instructions.
  image_block_match_ssdqcom :: proc(b: ^Builder, result_type: Type_Ref, op1: Id, op2: Id, op3: Id, op4: Id, op5: Id) -> Id

  // Append the SPIR-V instruction `OpImageBlockMatchWindowSADQCOM` to builder `b`. Returns the new result ID for use as an operand in subsequent instructions.
  image_block_match_window_sadqcom :: proc(b: ^Builder, result_type: Type_Ref, op1: Id, op2: Id, op3: Id, op4: Id, op5: Id) -> Id

  // Append the SPIR-V instruction `OpImageBlockMatchWindowSSDQCOM` to builder `b`. Returns the new result ID for use as an operand in subsequent instructions.
  image_block_match_window_ssdqcom :: proc(b: ^Builder, result_type: Type_Ref, op1: Id, op2: Id, op3: Id, op4: Id, op5: Id) -> Id

  // Append the SPIR-V instruction `OpImageBoxFilterQCOM` to builder `b`. Returns the new result ID for use as an operand in subsequent instructions.
  image_box_filter_qcom :: proc(b: ^Builder, result_type: Type_Ref, op1: Id, op2: Id, op3: Id) -> Id

  // Append the SPIR-V instruction `OpImageDrefGather` to builder `b`. Returns the new result ID for use as an operand in subsequent instructions.
  image_dref_gather :: proc(b: ^Builder, result_type: Type_Ref, op1: Id, op2: Id, op3: Id, op4: Maybe(Image_Operands)) -> Id

  // Append the SPIR-V instruction `OpImageFetch` to builder `b`. Returns the new result ID for use as an operand in subsequent instructions.
  image_fetch :: proc(b: ^Builder, result_type: Type_Ref, op1: Id, op2: Id, op3: Maybe(Image_Operands)) -> Id

  // Append the SPIR-V instruction `OpImageGather` to builder `b`. Returns the new result ID for use as an operand in subsequent instructions.
  image_gather :: proc(b: ^Builder, result_type: Type_Ref, op1: Id, op2: Id, op3: Id, op4: Maybe(Image_Operands)) -> Id

  // Append the SPIR-V instruction `OpImageQueryFormat` to builder `b`. Returns the new result ID for use as an operand in subsequent instructions.
  image_query_format :: proc(b: ^Builder, result_type: Type_Ref, op1: Id) -> Id

  // Append the SPIR-V instruction `OpImageQueryLevels` to builder `b`. Returns the new result ID for use as an operand in subsequent instructions.
  image_query_levels :: proc(b: ^Builder, result_type: Type_Ref, op1: Id) -> Id

  // Append the SPIR-V instruction `OpImageQueryLod` to builder `b`. Returns the new result ID for use as an operand in subsequent instructions.
  image_query_lod :: proc(b: ^Builder, result_type: Type_Ref, op1: Id, op2: Id) -> Id

  // Append the SPIR-V instruction `OpImageQueryOrder` to builder `b`. Returns the new result ID for use as an operand in subsequent instructions.
  image_query_order :: proc(b: ^Builder, result_type: Type_Ref, op1: Id) -> Id

  // Append the SPIR-V instruction `OpImageQuerySamples` to builder `b`. Returns the new result ID for use as an operand in subsequent instructions.
  image_query_samples :: proc(b: ^Builder, result_type: Type_Ref, op1: Id) -> Id

  // Append the SPIR-V instruction `OpImageQuerySize` to builder `b`. Returns the new result ID for use as an operand in subsequent instructions.
  image_query_size :: proc(b: ^Builder, result_type: Type_Ref, op1: Id) -> Id

  // Append the SPIR-V instruction `OpImageQuerySizeLod` to builder `b`. Returns the new result ID for use as an operand in subsequent instructions.
  image_query_size_lod :: proc(b: ^Builder, result_type: Type_Ref, op1: Id, op2: Id) -> Id

  // Append the SPIR-V instruction `OpImageRead` to builder `b`. Returns the new result ID for use as an operand in subsequent instructions.
  image_read :: proc(b: ^Builder, result_type: Type_Ref, op1: Id, op2: Id, op3: Maybe(Image_Operands)) -> Id

  // Append the SPIR-V instruction `OpImageSampleDrefExplicitLod` to builder `b`. Returns the new result ID for use as an operand in subsequent instructions.
  image_sample_dref_explicit_lod :: proc(b: ^Builder, result_type: Type_Ref, op1: Id, op2: Id, op3: Id, op4: Image_Operands) -> Id

  // Append the SPIR-V instruction `OpImageSampleDrefImplicitLod` to builder `b`. Returns the new result ID for use as an operand in subsequent instructions.
  image_sample_dref_implicit_lod :: proc(b: ^Builder, result_type: Type_Ref, op1: Id, op2: Id, op3: Id, op4: Maybe(Image_Operands)) -> Id

  // Append the SPIR-V instruction `OpImageSampleExplicitLod` to builder `b`. Returns the new result ID for use as an operand in subsequent instructions.
  image_sample_explicit_lod :: proc(b: ^Builder, result_type: Type_Ref, op1: Id, op2: Id, op3: Image_Operands) -> Id

  // Append the SPIR-V instruction `OpImageSampleFootprintNV` to builder `b`. Returns the new result ID for use as an operand in subsequent instructions.
  image_sample_footprint_nv :: proc(b: ^Builder, result_type: Type_Ref, op1: Id, op2: Id, op3: Id, op4: Id, op5: Maybe(Image_Operands)) -> Id

  // Append the SPIR-V instruction `OpImageSampleImplicitLod` to builder `b`. Returns the new result ID for use as an operand in subsequent instructions.
  image_sample_implicit_lod :: proc(b: ^Builder, result_type: Type_Ref, op1: Id, op2: Id, op3: Maybe(Image_Operands)) -> Id

  // Append the SPIR-V instruction `OpImageSampleProjDrefExplicitLod` to builder `b`. Returns the new result ID for use as an operand in subsequent instructions.
  image_sample_proj_dref_explicit_lod :: proc(b: ^Builder, result_type: Type_Ref, op1: Id, op2: Id, op3: Id, op4: Image_Operands) -> Id

  // Append the SPIR-V instruction `OpImageSampleProjDrefImplicitLod` to builder `b`. Returns the new result ID for use as an operand in subsequent instructions.
  image_sample_proj_dref_implicit_lod :: proc(b: ^Builder, result_type: Type_Ref, op1: Id, op2: Id, op3: Id, op4: Maybe(Image_Operands)) -> Id

  // Append the SPIR-V instruction `OpImageSampleProjExplicitLod` to builder `b`. Returns the new result ID for use as an operand in subsequent instructions.
  image_sample_proj_explicit_lod :: proc(b: ^Builder, result_type: Type_Ref, op1: Id, op2: Id, op3: Image_Operands) -> Id

  // Append the SPIR-V instruction `OpImageSampleProjImplicitLod` to builder `b`. Returns the new result ID for use as an operand in subsequent instructions.
  image_sample_proj_implicit_lod :: proc(b: ^Builder, result_type: Type_Ref, op1: Id, op2: Id, op3: Maybe(Image_Operands)) -> Id

  // Append the SPIR-V instruction `OpImageSampleWeightedQCOM` to builder `b`. Returns the new result ID for use as an operand in subsequent instructions.
  image_sample_weighted_qcom :: proc(b: ^Builder, result_type: Type_Ref, op1: Id, op2: Id, op3: Id) -> Id

  // Append the SPIR-V instruction `OpImageSparseDrefGather` to builder `b`. Returns the new result ID for use as an operand in subsequent instructions.
  image_sparse_dref_gather :: proc(b: ^Builder, result_type: Type_Ref, op1: Id, op2: Id, op3: Id, op4: Maybe(Image_Operands)) -> Id

  // Append the SPIR-V instruction `OpImageSparseFetch` to builder `b`. Returns the new result ID for use as an operand in subsequent instructions.
  image_sparse_fetch :: proc(b: ^Builder, result_type: Type_Ref, op1: Id, op2: Id, op3: Maybe(Image_Operands)) -> Id

  // Append the SPIR-V instruction `OpImageSparseGather` to builder `b`. Returns the new result ID for use as an operand in subsequent instructions.
  image_sparse_gather :: proc(b: ^Builder, result_type: Type_Ref, op1: Id, op2: Id, op3: Id, op4: Maybe(Image_Operands)) -> Id

  // Append the SPIR-V instruction `OpImageSparseRead` to builder `b`. Returns the new result ID for use as an operand in subsequent instructions.
  image_sparse_read :: proc(b: ^Builder, result_type: Type_Ref, op1: Id, op2: Id, op3: Maybe(Image_Operands)) -> Id

  // Append the SPIR-V instruction `OpImageSparseSampleDrefExplicitLod` to builder `b`. Returns the new result ID for use as an operand in subsequent instructions.
  image_sparse_sample_dref_explicit_lod :: proc(b: ^Builder, result_type: Type_Ref, op1: Id, op2: Id, op3: Id, op4: Image_Operands) -> Id

  // Append the SPIR-V instruction `OpImageSparseSampleDrefImplicitLod` to builder `b`. Returns the new result ID for use as an operand in subsequent instructions.
  image_sparse_sample_dref_implicit_lod :: proc(b: ^Builder, result_type: Type_Ref, op1: Id, op2: Id, op3: Id, op4: Maybe(Image_Operands)) -> Id

  // Append the SPIR-V instruction `OpImageSparseSampleExplicitLod` to builder `b`. Returns the new result ID for use as an operand in subsequent instructions.
  image_sparse_sample_explicit_lod :: proc(b: ^Builder, result_type: Type_Ref, op1: Id, op2: Id, op3: Image_Operands) -> Id

  // Append the SPIR-V instruction `OpImageSparseSampleImplicitLod` to builder `b`. Returns the new result ID for use as an operand in subsequent instructions.
  image_sparse_sample_implicit_lod :: proc(b: ^Builder, result_type: Type_Ref, op1: Id, op2: Id, op3: Maybe(Image_Operands)) -> Id

  // Append the SPIR-V instruction `OpImageSparseSampleProjDrefExplicitLod` to builder `b`. Returns the new result ID for use as an operand in subsequent instructions.
  image_sparse_sample_proj_dref_explicit_lod :: proc(b: ^Builder, result_type: Type_Ref, op1: Id, op2: Id, op3: Id, op4: Image_Operands) -> Id

  // Append the SPIR-V instruction `OpImageSparseSampleProjDrefImplicitLod` to builder `b`. Returns the new result ID for use as an operand in subsequent instructions.
  image_sparse_sample_proj_dref_implicit_lod :: proc(b: ^Builder, result_type: Type_Ref, op1: Id, op2: Id, op3: Id, op4: Maybe(Image_Operands)) -> Id

  // Append the SPIR-V instruction `OpImageSparseSampleProjExplicitLod` to builder `b`. Returns the new result ID for use as an operand in subsequent instructions.
  image_sparse_sample_proj_explicit_lod :: proc(b: ^Builder, result_type: Type_Ref, op1: Id, op2: Id, op3: Image_Operands) -> Id

  // Append the SPIR-V instruction `OpImageSparseSampleProjImplicitLod` to builder `b`. Returns the new result ID for use as an operand in subsequent instructions.
  image_sparse_sample_proj_implicit_lod :: proc(b: ^Builder, result_type: Type_Ref, op1: Id, op2: Id, op3: Maybe(Image_Operands)) -> Id

  // Append the SPIR-V instruction `OpImageSparseTexelsResident` to builder `b`. Returns the new result ID for use as an operand in subsequent instructions.
  image_sparse_texels_resident :: proc(b: ^Builder, result_type: Type_Ref, op1: Id) -> Id

  // Append the SPIR-V instruction `OpImageTexelPointer` to builder `b`. Returns the new result ID for use as an operand in subsequent instructions.
  image_texel_pointer :: proc(b: ^Builder, result_type: Type_Ref, op1: Id, op2: Id, op3: Id) -> Id

  // Append the SPIR-V instruction `OpImageWrite` to builder `b`.
  image_write :: proc(b: ^Builder, op1: Id, op2: Id, op3: Id, op4: Maybe(Image_Operands))

  // Append the SPIR-V instruction `OpInBoundsAccessChain` to builder `b`. Returns the new result ID for use as an operand in subsequent instructions.
  in_bounds_access_chain :: proc(b: ^Builder, result_type: Type_Ref, op1: Id, op2: []Id) -> Id

  // Append the SPIR-V instruction `OpInBoundsPtrAccessChain` to builder `b`. Returns the new result ID for use as an operand in subsequent instructions.
  in_bounds_ptr_access_chain :: proc(b: ^Builder, result_type: Type_Ref, op1: Id, op2: Id, op3: []Id) -> Id

  // Append the SPIR-V instruction `OpIsFinite` to builder `b`. Returns the new result ID for use as an operand in subsequent instructions.
  is_finite :: proc(b: ^Builder, result_type: Type_Ref, op1: Id) -> Id

  // Append the SPIR-V instruction `OpIsHelperInvocationEXT` to builder `b`. Returns the new result ID for use as an operand in subsequent instructions.
  is_helper_invocation_ext :: proc(b: ^Builder, result_type: Type_Ref) -> Id

  // Append the SPIR-V instruction `OpIsInf` to builder `b`. Returns the new result ID for use as an operand in subsequent instructions.
  is_inf :: proc(b: ^Builder, result_type: Type_Ref, op1: Id) -> Id

  // Append the SPIR-V instruction `OpIsNan` to builder `b`. Returns the new result ID for use as an operand in subsequent instructions.
  is_nan :: proc(b: ^Builder, result_type: Type_Ref, op1: Id) -> Id

  // Append the SPIR-V instruction `OpIsNodePayloadValidAMDX` to builder `b`. Returns the new result ID for use as an operand in subsequent instructions.
  is_node_payload_valid_amdx :: proc(b: ^Builder, result_type: Type_Ref, op1: Id, op2: Id) -> Id

  // Append the SPIR-V instruction `OpIsNormal` to builder `b`. Returns the new result ID for use as an operand in subsequent instructions.
  is_normal :: proc(b: ^Builder, result_type: Type_Ref, op1: Id) -> Id

  // Append the SPIR-V instruction `OpIsValidEvent` to builder `b`. Returns the new result ID for use as an operand in subsequent instructions.
  is_valid_event :: proc(b: ^Builder, result_type: Type_Ref, op1: Id) -> Id

  // Append the SPIR-V instruction `OpIsValidReserveId` to builder `b`. Returns the new result ID for use as an operand in subsequent instructions.
  is_valid_reserve_id :: proc(b: ^Builder, result_type: Type_Ref, op1: Id) -> Id

  // Append the SPIR-V instruction `OpKill` to builder `b`.
  kill :: proc(b: ^Builder)

  // Append the SPIR-V instruction `OpLabel` to builder `b`. Returns the new result ID for use as an operand in subsequent instructions.
  label :: proc(b: ^Builder) -> Id

  // Append the SPIR-V instruction `OpLessOrGreater` to builder `b`. Returns the new result ID for use as an operand in subsequent instructions.
  less_or_greater :: proc(b: ^Builder, result_type: Type_Ref, op1: Id, op2: Id) -> Id

  // Append the SPIR-V instruction `OpLifetimeStart` to builder `b`.
  lifetime_start :: proc(b: ^Builder, op1: Id, op2: i64)

  // Append the SPIR-V instruction `OpLifetimeStop` to builder `b`.
  lifetime_stop :: proc(b: ^Builder, op1: Id, op2: i64)

  // Append the SPIR-V instruction `OpLine` to builder `b`.
  line :: proc(b: ^Builder, op1: Id, op2: i64, op3: i64)

  // Append the SPIR-V instruction `OpLoad` to builder `b`. Returns the new result ID for use as an operand in subsequent instructions.
  load :: proc(b: ^Builder, result_type: Type_Ref, op1: Id, op2: Maybe(Memory_Access)) -> Id

  // Append the SPIR-V instruction `OpLogicalAnd` to builder `b`. Returns the new result ID for use as an operand in subsequent instructions.
  logical_and :: proc(b: ^Builder, result_type: Type_Ref, op1: Id, op2: Id) -> Id

  // Append the SPIR-V instruction `OpLogicalEqual` to builder `b`. Returns the new result ID for use as an operand in subsequent instructions.
  logical_equal :: proc(b: ^Builder, result_type: Type_Ref, op1: Id, op2: Id) -> Id

  // Append the SPIR-V instruction `OpLogicalNot` to builder `b`. Returns the new result ID for use as an operand in subsequent instructions.
  logical_not :: proc(b: ^Builder, result_type: Type_Ref, op1: Id) -> Id

  // Append the SPIR-V instruction `OpLogicalNotEqual` to builder `b`. Returns the new result ID for use as an operand in subsequent instructions.
  logical_not_equal :: proc(b: ^Builder, result_type: Type_Ref, op1: Id, op2: Id) -> Id

  // Append the SPIR-V instruction `OpLogicalOr` to builder `b`. Returns the new result ID for use as an operand in subsequent instructions.
  logical_or :: proc(b: ^Builder, result_type: Type_Ref, op1: Id, op2: Id) -> Id

  // Append the SPIR-V instruction `OpLoopControlINTEL` to builder `b`.
  loop_control_intel :: proc(b: ^Builder, op1: []i64)

  // Append the SPIR-V instruction `OpLoopMerge` to builder `b`.
  loop_merge :: proc(b: ^Builder, op1: Id, op2: Id, op3: Loop_Control)

  // SPIR-V is always SSA; a freshly-made module declares it so the shared verbs and printer pick the SSA path.
  make_module :: proc() -> Module

  // Append the SPIR-V instruction `OpMaskedGatherINTEL` to builder `b`. Returns the new result ID for use as an operand in subsequent instructions.
  masked_gather_intel :: proc(b: ^Builder, result_type: Type_Ref, op1: Id, op2: i64, op3: Id, op4: Id) -> Id

  // Append the SPIR-V instruction `OpMaskedScatterINTEL` to builder `b`.
  masked_scatter_intel :: proc(b: ^Builder, op1: Id, op2: Id, op3: i64, op4: Id)

  // Append the SPIR-V instruction `OpMatrixTimesMatrix` to builder `b`. Returns the new result ID for use as an operand in subsequent instructions.
  matrix_times_matrix :: proc(b: ^Builder, result_type: Type_Ref, op1: Id, op2: Id) -> Id

  // Append the SPIR-V instruction `OpMatrixTimesScalar` to builder `b`. Returns the new result ID for use as an operand in subsequent instructions.
  matrix_times_scalar :: proc(b: ^Builder, result_type: Type_Ref, op1: Id, op2: Id) -> Id

  // Append the SPIR-V instruction `OpMatrixTimesVector` to builder `b`. Returns the new result ID for use as an operand in subsequent instructions.
  matrix_times_vector :: proc(b: ^Builder, result_type: Type_Ref, op1: Id, op2: Id) -> Id

  // Append the SPIR-V instruction `OpMemberDecorate` to builder `b`.
  member_decorate :: proc(b: ^Builder, op1: Id, op2: i64, op3: Decoration)

  // Append the SPIR-V instruction `OpMemberDecorateIdEXT` to builder `b`.
  member_decorate_id_ext :: proc(b: ^Builder, op1: Id, op2: i64, op3: Decoration)

  // Append the SPIR-V instruction `OpMemberDecorateString` to builder `b`.
  member_decorate_string :: proc(b: ^Builder, op1: Id, op2: i64, op3: Decoration)

  // Append the SPIR-V instruction `OpMemberName` to builder `b`.
  member_name :: proc(b: ^Builder, op1: Id, op2: i64, op3: string)

  // Append the SPIR-V instruction `OpMemoryBarrier` to builder `b`.
  memory_barrier :: proc(b: ^Builder, op1: Id, op2: Id)

  // Append the SPIR-V instruction `OpMemoryModel` to builder `b`.
  memory_model :: proc(b: ^Builder, op1: Addressing_Model, op2: Memory_Model)

  // Append the SPIR-V instruction `OpMemoryNamedBarrier` to builder `b`.
  memory_named_barrier :: proc(b: ^Builder, op1: Id, op2: Id, op3: Id)

  // Append the SPIR-V instruction `OpModuleProcessed` to builder `b`.
  module_processed :: proc(b: ^Builder, op1: string)

  // Append the SPIR-V instruction `OpName` to builder `b`.
  name :: proc(b: ^Builder, op1: Id, op2: string)

  // Append the SPIR-V instruction `OpNamedBarrierInitialize` to builder `b`. Returns the new result ID for use as an operand in subsequent instructions.
  named_barrier_initialize :: proc(b: ^Builder, result_type: Type_Ref, op1: Id) -> Id

  // Append the SPIR-V instruction `OpNoLine` to builder `b`.
  no_line :: proc(b: ^Builder)

  // Append the SPIR-V instruction `OpNodePayloadArrayLengthAMDX` to builder `b`. Returns the new result ID for use as an operand in subsequent instructions.
  node_payload_array_length_amdx :: proc(b: ^Builder, result_type: Type_Ref, op1: Id) -> Id

  // Append the SPIR-V instruction `OpNop` to builder `b`.
  nop :: proc(b: ^Builder)

  // Append the SPIR-V instruction `OpNot` to builder `b`. Returns the new result ID for use as an operand in subsequent instructions.
  not :: proc(b: ^Builder, result_type: Type_Ref, op1: Id) -> Id

  // Append the SPIR-V instruction `OpOrdered` to builder `b`. Returns the new result ID for use as an operand in subsequent instructions.
  ordered :: proc(b: ^Builder, result_type: Type_Ref, op1: Id, op2: Id) -> Id

  // Append the SPIR-V instruction `OpOuterProduct` to builder `b`. Returns the new result ID for use as an operand in subsequent instructions.
  outer_product :: proc(b: ^Builder, result_type: Type_Ref, op1: Id, op2: Id) -> Id

  // Pack a LiteralString operand into `buf` as op_int word operands (the UTF-8 bytes, NUL-terminated, little-endian, word-padded). Returns the count written.
  pack_string_operands :: proc(buf: []Operand, s: string) -> int

  // Append the SPIR-V instruction `OpPhi` to builder `b`. Returns the new result ID for use as an operand in subsequent instructions.
  phi :: proc(b: ^Builder, result_type: Type_Ref, op1: []Pair_Id_Id) -> Id

  // Append the SPIR-V instruction `OpPoisonKHR` to builder `b`. Returns the new result ID for use as an operand in subsequent instructions.
  poison_khr :: proc(b: ^Builder, result_type: Type_Ref) -> Id

  // Append the SPIR-V instruction `OpPredicatedLoadINTEL` to builder `b`. Returns the new result ID for use as an operand in subsequent instructions.
  predicated_load_intel :: proc(b: ^Builder, result_type: Type_Ref, op1: Id, op2: Id, op3: Id, op4: Maybe(Memory_Access)) -> Id

  // Append the SPIR-V instruction `OpPredicatedStoreINTEL` to builder `b`.
  predicated_store_intel :: proc(b: ^Builder, op1: Id, op2: Id, op3: Id, op4: Maybe(Memory_Access))

  // print: disassemble `m` into the caller-owned builder `sb`.
  print :: proc(m: Module, sb: ^strings.Builder, options: ^Print_Options = nil)

  // Append the SPIR-V instruction `OpPtrAccessChain` to builder `b`. Returns the new result ID for use as an operand in subsequent instructions.
  ptr_access_chain :: proc(b: ^Builder, result_type: Type_Ref, op1: Id, op2: Id, op3: []Id) -> Id

  // Append the SPIR-V instruction `OpPtrCastToCrossWorkgroupALTERA` to builder `b`. Returns the new result ID for use as an operand in subsequent instructions.
  ptr_cast_to_cross_workgroup_altera :: proc(b: ^Builder, result_type: Type_Ref, op1: Id) -> Id

  // Append the SPIR-V instruction `OpPtrCastToGeneric` to builder `b`. Returns the new result ID for use as an operand in subsequent instructions.
  ptr_cast_to_generic :: proc(b: ^Builder, result_type: Type_Ref, op1: Id) -> Id

  // Append the SPIR-V instruction `OpPtrDiff` to builder `b`. Returns the new result ID for use as an operand in subsequent instructions.
  ptr_diff :: proc(b: ^Builder, result_type: Type_Ref, op1: Id, op2: Id) -> Id

  // Append the SPIR-V instruction `OpPtrEqual` to builder `b`. Returns the new result ID for use as an operand in subsequent instructions.
  ptr_equal :: proc(b: ^Builder, result_type: Type_Ref, op1: Id, op2: Id) -> Id

  // Append the SPIR-V instruction `OpPtrNotEqual` to builder `b`. Returns the new result ID for use as an operand in subsequent instructions.
  ptr_not_equal :: proc(b: ^Builder, result_type: Type_Ref, op1: Id, op2: Id) -> Id

  // Append the SPIR-V instruction `OpQuantizeToF16` to builder `b`. Returns the new result ID for use as an operand in subsequent instructions.
  quantize_to_f16 :: proc(b: ^Builder, result_type: Type_Ref, op1: Id) -> Id

  // Append the SPIR-V instruction `OpRawAccessChainNV` to builder `b`. Returns the new result ID for use as an operand in subsequent instructions.
  raw_access_chain_nv :: proc(b: ^Builder, result_type: Type_Ref, op1: Id, op2: Id, op3: Id, op4: Id, op5: Maybe(Raw_Access_Chain_Operands)) -> Id

  // Append the SPIR-V instruction `OpRayQueryConfirmIntersectionKHR` to builder `b`.
  ray_query_confirm_intersection_khr :: proc(b: ^Builder, op1: Id)

  // Append the SPIR-V instruction `OpRayQueryGenerateIntersectionKHR` to builder `b`.
  ray_query_generate_intersection_khr :: proc(b: ^Builder, op1: Id, op2: Id)

  // Append the SPIR-V instruction `OpRayQueryGetIntersectionBarycentricsKHR` to builder `b`. Returns the new result ID for use as an operand in subsequent instructions.
  ray_query_get_intersection_barycentrics_khr :: proc(b: ^Builder, result_type: Type_Ref, op1: Id, op2: Id) -> Id

  // Append the SPIR-V instruction `OpRayQueryGetIntersectionCandidateAABBOpaqueKHR` to builder `b`. Returns the new result ID for use as an operand in subsequent instructions.
  ray_query_get_intersection_candidate_aabb_opaque_khr :: proc(b: ^Builder, result_type: Type_Ref, op1: Id) -> Id

  // Append the SPIR-V instruction `OpRayQueryGetIntersectionClusterIdNV` to builder `b`. Returns the new result ID for use as an operand in subsequent instructions.
  ray_query_get_intersection_cluster_id_nv :: proc(b: ^Builder, result_type: Type_Ref, op1: Id, op2: Id) -> Id

  // Append the SPIR-V instruction `OpRayQueryGetIntersectionFrontFaceKHR` to builder `b`. Returns the new result ID for use as an operand in subsequent instructions.
  ray_query_get_intersection_front_face_khr :: proc(b: ^Builder, result_type: Type_Ref, op1: Id, op2: Id) -> Id

  // Append the SPIR-V instruction `OpRayQueryGetIntersectionGeometryIndexKHR` to builder `b`. Returns the new result ID for use as an operand in subsequent instructions.
  ray_query_get_intersection_geometry_index_khr :: proc(b: ^Builder, result_type: Type_Ref, op1: Id, op2: Id) -> Id

  // Append the SPIR-V instruction `OpRayQueryGetIntersectionInstanceCustomIndexKHR` to builder `b`. Returns the new result ID for use as an operand in subsequent instructions.
  ray_query_get_intersection_instance_custom_index_khr :: proc(b: ^Builder, result_type: Type_Ref, op1: Id, op2: Id) -> Id

  // Append the SPIR-V instruction `OpRayQueryGetIntersectionInstanceIdKHR` to builder `b`. Returns the new result ID for use as an operand in subsequent instructions.
  ray_query_get_intersection_instance_id_khr :: proc(b: ^Builder, result_type: Type_Ref, op1: Id, op2: Id) -> Id

  // Append the SPIR-V instruction `OpRayQueryGetIntersectionInstanceShaderBindingTableRecordOffsetKHR` to builder `b`. Returns the new result ID for use as an operand in subsequent instructions.
  ray_query_get_intersection_instance_shader_binding_table_record_offset_khr :: proc(b: ^Builder, result_type: Type_Ref, op1: Id, op2: Id) -> Id

  // Append the SPIR-V instruction `OpRayQueryGetIntersectionLSSHitValueNV` to builder `b`. Returns the new result ID for use as an operand in subsequent instructions.
  ray_query_get_intersection_lss_hit_value_nv :: proc(b: ^Builder, result_type: Type_Ref, op1: Id, op2: Id) -> Id

  // Append the SPIR-V instruction `OpRayQueryGetIntersectionLSSPositionsNV` to builder `b`. Returns the new result ID for use as an operand in subsequent instructions.
  ray_query_get_intersection_lss_positions_nv :: proc(b: ^Builder, result_type: Type_Ref, op1: Id, op2: Id) -> Id

  // Append the SPIR-V instruction `OpRayQueryGetIntersectionLSSRadiiNV` to builder `b`. Returns the new result ID for use as an operand in subsequent instructions.
  ray_query_get_intersection_lss_radii_nv :: proc(b: ^Builder, result_type: Type_Ref, op1: Id, op2: Id) -> Id

  // Append the SPIR-V instruction `OpRayQueryGetIntersectionObjectRayDirectionKHR` to builder `b`. Returns the new result ID for use as an operand in subsequent instructions.
  ray_query_get_intersection_object_ray_direction_khr :: proc(b: ^Builder, result_type: Type_Ref, op1: Id, op2: Id) -> Id

  // Append the SPIR-V instruction `OpRayQueryGetIntersectionObjectRayOriginKHR` to builder `b`. Returns the new result ID for use as an operand in subsequent instructions.
  ray_query_get_intersection_object_ray_origin_khr :: proc(b: ^Builder, result_type: Type_Ref, op1: Id, op2: Id) -> Id

  // Append the SPIR-V instruction `OpRayQueryGetIntersectionObjectToWorldKHR` to builder `b`. Returns the new result ID for use as an operand in subsequent instructions.
  ray_query_get_intersection_object_to_world_khr :: proc(b: ^Builder, result_type: Type_Ref, op1: Id, op2: Id) -> Id

  // Append the SPIR-V instruction `OpRayQueryGetIntersectionPrimitiveIndexKHR` to builder `b`. Returns the new result ID for use as an operand in subsequent instructions.
  ray_query_get_intersection_primitive_index_khr :: proc(b: ^Builder, result_type: Type_Ref, op1: Id, op2: Id) -> Id

  // Append the SPIR-V instruction `OpRayQueryGetIntersectionSpherePositionNV` to builder `b`. Returns the new result ID for use as an operand in subsequent instructions.
  ray_query_get_intersection_sphere_position_nv :: proc(b: ^Builder, result_type: Type_Ref, op1: Id, op2: Id) -> Id

  // Append the SPIR-V instruction `OpRayQueryGetIntersectionSphereRadiusNV` to builder `b`. Returns the new result ID for use as an operand in subsequent instructions.
  ray_query_get_intersection_sphere_radius_nv :: proc(b: ^Builder, result_type: Type_Ref, op1: Id, op2: Id) -> Id

  // Append the SPIR-V instruction `OpRayQueryGetIntersectionTKHR` to builder `b`. Returns the new result ID for use as an operand in subsequent instructions.
  ray_query_get_intersection_tkhr :: proc(b: ^Builder, result_type: Type_Ref, op1: Id, op2: Id) -> Id

  // Append the SPIR-V instruction `OpRayQueryGetIntersectionTriangleVertexPositionsKHR` to builder `b`. Returns the new result ID for use as an operand in subsequent instructions.
  ray_query_get_intersection_triangle_vertex_positions_khr :: proc(b: ^Builder, result_type: Type_Ref, op1: Id, op2: Id) -> Id

  // Append the SPIR-V instruction `OpRayQueryGetIntersectionTypeKHR` to builder `b`. Returns the new result ID for use as an operand in subsequent instructions.
  ray_query_get_intersection_type_khr :: proc(b: ^Builder, result_type: Type_Ref, op1: Id, op2: Id) -> Id

  // Append the SPIR-V instruction `OpRayQueryGetIntersectionWorldToObjectKHR` to builder `b`. Returns the new result ID for use as an operand in subsequent instructions.
  ray_query_get_intersection_world_to_object_khr :: proc(b: ^Builder, result_type: Type_Ref, op1: Id, op2: Id) -> Id

  // Append the SPIR-V instruction `OpRayQueryGetRayFlagsKHR` to builder `b`. Returns the new result ID for use as an operand in subsequent instructions.
  ray_query_get_ray_flags_khr :: proc(b: ^Builder, result_type: Type_Ref, op1: Id) -> Id

  // Append the SPIR-V instruction `OpRayQueryGetRayTMinKHR` to builder `b`. Returns the new result ID for use as an operand in subsequent instructions.
  ray_query_get_ray_t_min_khr :: proc(b: ^Builder, result_type: Type_Ref, op1: Id) -> Id

  // Append the SPIR-V instruction `OpRayQueryGetWorldRayDirectionKHR` to builder `b`. Returns the new result ID for use as an operand in subsequent instructions.
  ray_query_get_world_ray_direction_khr :: proc(b: ^Builder, result_type: Type_Ref, op1: Id) -> Id

  // Append the SPIR-V instruction `OpRayQueryGetWorldRayOriginKHR` to builder `b`. Returns the new result ID for use as an operand in subsequent instructions.
  ray_query_get_world_ray_origin_khr :: proc(b: ^Builder, result_type: Type_Ref, op1: Id) -> Id

  // Append the SPIR-V instruction `OpRayQueryInitializeKHR` to builder `b`.
  ray_query_initialize_khr :: proc(b: ^Builder, op1: Id, op2: Id, op3: Id, op4: Id, op5: Id, op6: Id, op7: Id, op8: Id)

  // Append the SPIR-V instruction `OpRayQueryIsLSSHitNV` to builder `b`. Returns the new result ID for use as an operand in subsequent instructions.
  ray_query_is_lss_hit_nv :: proc(b: ^Builder, result_type: Type_Ref, op1: Id, op2: Id) -> Id

  // Append the SPIR-V instruction `OpRayQueryIsSphereHitNV` to builder `b`. Returns the new result ID for use as an operand in subsequent instructions.
  ray_query_is_sphere_hit_nv :: proc(b: ^Builder, result_type: Type_Ref, op1: Id, op2: Id) -> Id

  // Append the SPIR-V instruction `OpRayQueryProceedKHR` to builder `b`. Returns the new result ID for use as an operand in subsequent instructions.
  ray_query_proceed_khr :: proc(b: ^Builder, result_type: Type_Ref, op1: Id) -> Id

  // Append the SPIR-V instruction `OpRayQueryTerminateKHR` to builder `b`.
  ray_query_terminate_khr :: proc(b: ^Builder, op1: Id)

  // Append the SPIR-V instruction `OpReadClockKHR` to builder `b`. Returns the new result ID for use as an operand in subsequent instructions.
  read_clock_khr :: proc(b: ^Builder, result_type: Type_Ref, op1: Id) -> Id

  // Append the SPIR-V instruction `OpReadPipe` to builder `b`. Returns the new result ID for use as an operand in subsequent instructions.
  read_pipe :: proc(b: ^Builder, result_type: Type_Ref, op1: Id, op2: Id, op3: Id, op4: Id) -> Id

  // Append the SPIR-V instruction `OpReadPipeBlockingALTERA` to builder `b`.
  read_pipe_blocking_altera :: proc(b: ^Builder, op1: Id, op2: Id, op3: Id, op4: Id)

  // Append the SPIR-V instruction `OpReleaseEvent` to builder `b`.
  release_event :: proc(b: ^Builder, op1: Id)

  // Append the SPIR-V instruction `OpReorderThreadWithHintEXT` to builder `b`.
  reorder_thread_with_hint_ext :: proc(b: ^Builder, op1: Id, op2: Id)

  // Append the SPIR-V instruction `OpReorderThreadWithHintNV` to builder `b`.
  reorder_thread_with_hint_nv :: proc(b: ^Builder, op1: Id, op2: Id)

  // Append the SPIR-V instruction `OpReorderThreadWithHitObjectEXT` to builder `b`.
  reorder_thread_with_hit_object_ext :: proc(b: ^Builder, op1: Id, op2: Maybe(Id), op3: Maybe(Id))

  // Append the SPIR-V instruction `OpReorderThreadWithHitObjectNV` to builder `b`.
  reorder_thread_with_hit_object_nv :: proc(b: ^Builder, op1: Id, op2: Maybe(Id), op3: Maybe(Id))

  // Append the SPIR-V instruction `OpReportIntersectionKHR` to builder `b`. Returns the new result ID for use as an operand in subsequent instructions.
  report_intersection_khr :: proc(b: ^Builder, result_type: Type_Ref, op1: Id, op2: Id) -> Id

  // Append the SPIR-V instruction `OpReserveReadPipePackets` to builder `b`. Returns the new result ID for use as an operand in subsequent instructions.
  reserve_read_pipe_packets :: proc(b: ^Builder, result_type: Type_Ref, op1: Id, op2: Id, op3: Id, op4: Id) -> Id

  // Append the SPIR-V instruction `OpReserveWritePipePackets` to builder `b`. Returns the new result ID for use as an operand in subsequent instructions.
  reserve_write_pipe_packets :: proc(b: ^Builder, result_type: Type_Ref, op1: Id, op2: Id, op3: Id, op4: Id) -> Id

  // Append the SPIR-V instruction `OpReservedReadPipe` to builder `b`. Returns the new result ID for use as an operand in subsequent instructions.
  reserved_read_pipe :: proc(b: ^Builder, result_type: Type_Ref, op1: Id, op2: Id, op3: Id, op4: Id, op5: Id, op6: Id) -> Id

  // Append the SPIR-V instruction `OpReservedWritePipe` to builder `b`. Returns the new result ID for use as an operand in subsequent instructions.
  reserved_write_pipe :: proc(b: ^Builder, result_type: Type_Ref, op1: Id, op2: Id, op3: Id, op4: Id, op5: Id, op6: Id) -> Id

  // Append the SPIR-V instruction `OpRestoreMemoryINTEL` to builder `b`.
  restore_memory_intel :: proc(b: ^Builder, op1: Id)

  // Append the SPIR-V instruction `OpRetainEvent` to builder `b`.
  retain_event :: proc(b: ^Builder, op1: Id)

  // Append the SPIR-V instruction `OpReturn` to builder `b`.
  return_ :: proc(b: ^Builder)

  // Append the SPIR-V instruction `OpReturnValue` to builder `b`.
  return_value :: proc(b: ^Builder, op1: Id)

  // Append the SPIR-V instruction `OpRoundFToTF32INTEL` to builder `b`. Returns the new result ID for use as an operand in subsequent instructions.
  round_f_to_tf32_intel :: proc(b: ^Builder, result_type: Type_Ref, op1: Id) -> Id

  // Append the SPIR-V instruction `OpSConvert` to builder `b`. Returns the new result ID for use as an operand in subsequent instructions.
  s_convert :: proc(b: ^Builder, result_type: Type_Ref, op1: Id) -> Id

  // Append the SPIR-V instruction `OpSDiv` to builder `b`. Returns the new result ID for use as an operand in subsequent instructions.
  s_div :: proc(b: ^Builder, result_type: Type_Ref, op1: Id, op2: Id) -> Id

  // Append the SPIR-V instruction `OpSDot` to builder `b`. Returns the new result ID for use as an operand in subsequent instructions.
  s_dot :: proc(b: ^Builder, result_type: Type_Ref, op1: Id, op2: Id, op3: Maybe(Packed_Vector_Format)) -> Id

  // Append the SPIR-V instruction `OpSDotAccSat` to builder `b`. Returns the new result ID for use as an operand in subsequent instructions.
  s_dot_acc_sat :: proc(b: ^Builder, result_type: Type_Ref, op1: Id, op2: Id, op3: Id, op4: Maybe(Packed_Vector_Format)) -> Id

  // Append the SPIR-V instruction `OpSGreaterThan` to builder `b`. Returns the new result ID for use as an operand in subsequent instructions.
  s_greater_than :: proc(b: ^Builder, result_type: Type_Ref, op1: Id, op2: Id) -> Id

  // Append the SPIR-V instruction `OpSGreaterThanEqual` to builder `b`. Returns the new result ID for use as an operand in subsequent instructions.
  s_greater_than_equal :: proc(b: ^Builder, result_type: Type_Ref, op1: Id, op2: Id) -> Id

  // Append the SPIR-V instruction `OpSLessThan` to builder `b`. Returns the new result ID for use as an operand in subsequent instructions.
  s_less_than :: proc(b: ^Builder, result_type: Type_Ref, op1: Id, op2: Id) -> Id

  // Append the SPIR-V instruction `OpSLessThanEqual` to builder `b`. Returns the new result ID for use as an operand in subsequent instructions.
  s_less_than_equal :: proc(b: ^Builder, result_type: Type_Ref, op1: Id, op2: Id) -> Id

  // Append the SPIR-V instruction `OpSMod` to builder `b`. Returns the new result ID for use as an operand in subsequent instructions.
  s_mod :: proc(b: ^Builder, result_type: Type_Ref, op1: Id, op2: Id) -> Id

  // Append the SPIR-V instruction `OpSMulExtended` to builder `b`. Returns the new result ID for use as an operand in subsequent instructions.
  s_mul_extended :: proc(b: ^Builder, result_type: Type_Ref, op1: Id, op2: Id) -> Id

  // Append the SPIR-V instruction `OpSNegate` to builder `b`. Returns the new result ID for use as an operand in subsequent instructions.
  s_negate :: proc(b: ^Builder, result_type: Type_Ref, op1: Id) -> Id

  // Append the SPIR-V instruction `OpSRem` to builder `b`. Returns the new result ID for use as an operand in subsequent instructions.
  s_rem :: proc(b: ^Builder, result_type: Type_Ref, op1: Id, op2: Id) -> Id

  // Append the SPIR-V instruction `OpSampledImage` to builder `b`. Returns the new result ID for use as an operand in subsequent instructions.
  sampled_image :: proc(b: ^Builder, result_type: Type_Ref, op1: Id, op2: Id) -> Id

  // Append the SPIR-V instruction `OpSamplerImageAddressingModeNV` to builder `b`.
  sampler_image_addressing_mode_nv :: proc(b: ^Builder, op1: i64)

  // Append the SPIR-V instruction `OpSatConvertSToU` to builder `b`. Returns the new result ID for use as an operand in subsequent instructions.
  sat_convert_s_to_u :: proc(b: ^Builder, result_type: Type_Ref, op1: Id) -> Id

  // Append the SPIR-V instruction `OpSatConvertUToS` to builder `b`. Returns the new result ID for use as an operand in subsequent instructions.
  sat_convert_u_to_s :: proc(b: ^Builder, result_type: Type_Ref, op1: Id) -> Id

  // Append the SPIR-V instruction `OpSaveMemoryINTEL` to builder `b`. Returns the new result ID for use as an operand in subsequent instructions.
  save_memory_intel :: proc(b: ^Builder, result_type: Type_Ref) -> Id

  // Append the SPIR-V instruction `OpSelect` to builder `b`. Returns the new result ID for use as an operand in subsequent instructions.
  select :: proc(b: ^Builder, result_type: Type_Ref, op1: Id, op2: Id, op3: Id) -> Id

  // Append the SPIR-V instruction `OpSelectionMerge` to builder `b`.
  selection_merge :: proc(b: ^Builder, op1: Id, op2: Selection_Control)

  // Append the SPIR-V instruction `OpSetMeshOutputsEXT` to builder `b`.
  set_mesh_outputs_ext :: proc(b: ^Builder, op1: Id, op2: Id)

  // Append the SPIR-V instruction `OpSetUserEventStatus` to builder `b`.
  set_user_event_status :: proc(b: ^Builder, op1: Id, op2: Id)

  // Append the SPIR-V instruction `OpShiftLeftLogical` to builder `b`. Returns the new result ID for use as an operand in subsequent instructions.
  shift_left_logical :: proc(b: ^Builder, result_type: Type_Ref, op1: Id, op2: Id) -> Id

  // Append the SPIR-V instruction `OpShiftRightArithmetic` to builder `b`. Returns the new result ID for use as an operand in subsequent instructions.
  shift_right_arithmetic :: proc(b: ^Builder, result_type: Type_Ref, op1: Id, op2: Id) -> Id

  // Append the SPIR-V instruction `OpShiftRightLogical` to builder `b`. Returns the new result ID for use as an operand in subsequent instructions.
  shift_right_logical :: proc(b: ^Builder, result_type: Type_Ref, op1: Id, op2: Id) -> Id

  // Append the SPIR-V instruction `OpSignBitSet` to builder `b`. Returns the new result ID for use as an operand in subsequent instructions.
  sign_bit_set :: proc(b: ^Builder, result_type: Type_Ref, op1: Id) -> Id

  // Append the SPIR-V instruction `OpSizeOf` to builder `b`. Returns the new result ID for use as an operand in subsequent instructions.
  size_of_ :: proc(b: ^Builder, result_type: Type_Ref, op1: Id) -> Id

  // Append the SPIR-V instruction `OpSource` to builder `b`.
  source :: proc(b: ^Builder, op1: Source_Language, op2: i64, op3: Maybe(Id), op4: Maybe(string))

  // Append the SPIR-V instruction `OpSourceContinued` to builder `b`.
  source_continued :: proc(b: ^Builder, op1: string)

  // Append the SPIR-V instruction `OpSourceExtension` to builder `b`.
  source_extension :: proc(b: ^Builder, op1: string)

  // Append the SPIR-V instruction `OpSpecConstant` to builder `b`. Returns the new result ID for use as an operand in subsequent instructions.
  spec_constant :: proc(b: ^Builder, result_type: Type_Ref, op1: i64) -> Id

  // Append the SPIR-V instruction `OpSpecConstantArchitectureINTEL` to builder `b`. Returns the new result ID for use as an operand in subsequent instructions.
  spec_constant_architecture_intel :: proc(b: ^Builder, result_type: Type_Ref, op1: i64, op2: i64, op3: i64, op4: i64) -> Id

  // Append the SPIR-V instruction `OpSpecConstantCapabilitiesINTEL` to builder `b`. Returns the new result ID for use as an operand in subsequent instructions.
  spec_constant_capabilities_intel :: proc(b: ^Builder, result_type: Type_Ref, op1: []Capability) -> Id

  // Append the SPIR-V instruction `OpSpecConstantComposite` to builder `b`. Returns the new result ID for use as an operand in subsequent instructions.
  spec_constant_composite :: proc(b: ^Builder, result_type: Type_Ref, op1: []Id) -> Id

  // Append the SPIR-V instruction `OpSpecConstantCompositeContinuedINTEL` to builder `b`.
  spec_constant_composite_continued_intel :: proc(b: ^Builder, op1: []Id)

  // Append the SPIR-V instruction `OpSpecConstantCompositeReplicateEXT` to builder `b`. Returns the new result ID for use as an operand in subsequent instructions.
  spec_constant_composite_replicate_ext :: proc(b: ^Builder, result_type: Type_Ref, op1: Id) -> Id

  // Append the SPIR-V instruction `OpSpecConstantDataKHR` to builder `b`. Returns the new result ID for use as an operand in subsequent instructions.
  spec_constant_data_khr :: proc(b: ^Builder, result_type: Type_Ref, op1: []i64) -> Id

  // Append the SPIR-V instruction `OpSpecConstantFalse` to builder `b`. Returns the new result ID for use as an operand in subsequent instructions.
  spec_constant_false :: proc(b: ^Builder, result_type: Type_Ref) -> Id

  // Append the SPIR-V instruction `OpSpecConstantOp` to builder `b`. Returns the new result ID for use as an operand in subsequent instructions.
  spec_constant_op :: proc(b: ^Builder, result_type: Type_Ref, op1: i64) -> Id

  // Append the SPIR-V instruction `OpSpecConstantStringAMDX` to builder `b`. Returns the new result ID for use as an operand in subsequent instructions.
  spec_constant_string_amdx :: proc(b: ^Builder, op1: string) -> Id

  // Append the SPIR-V instruction `OpSpecConstantTargetINTEL` to builder `b`. Returns the new result ID for use as an operand in subsequent instructions.
  spec_constant_target_intel :: proc(b: ^Builder, result_type: Type_Ref, op1: i64, op2: []i64) -> Id

  // Append the SPIR-V instruction `OpSpecConstantTrue` to builder `b`. Returns the new result ID for use as an operand in subsequent instructions.
  spec_constant_true :: proc(b: ^Builder, result_type: Type_Ref) -> Id

  // Append the SPIR-V instruction `OpStencilAttachmentReadEXT` to builder `b`. Returns the new result ID for use as an operand in subsequent instructions.
  stencil_attachment_read_ext :: proc(b: ^Builder, result_type: Type_Ref, op1: Maybe(Id)) -> Id

  // Append the SPIR-V instruction `OpStore` to builder `b`.
  store :: proc(b: ^Builder, op1: Id, op2: Id, op3: Maybe(Memory_Access))

  // Append the SPIR-V instruction `OpString` to builder `b`. Returns the new result ID for use as an operand in subsequent instructions.
  string_ :: proc(b: ^Builder, op1: string) -> Id

  // Append the SPIR-V instruction `OpSUDot` to builder `b`. Returns the new result ID for use as an operand in subsequent instructions.
  su_dot :: proc(b: ^Builder, result_type: Type_Ref, op1: Id, op2: Id, op3: Maybe(Packed_Vector_Format)) -> Id

  // Append the SPIR-V instruction `OpSUDotAccSat` to builder `b`. Returns the new result ID for use as an operand in subsequent instructions.
  su_dot_acc_sat :: proc(b: ^Builder, result_type: Type_Ref, op1: Id, op2: Id, op3: Id, op4: Maybe(Packed_Vector_Format)) -> Id

  // Append the SPIR-V instruction `OpSubgroup2DBlockLoadINTEL` to builder `b`.
  subgroup2_d_block_load_intel :: proc(b: ^Builder, op1: Id, op2: Id, op3: Id, op4: Id, op5: Id, op6: Id, op7: Id, op8: Id, op9: Id, op10: Id)

  // Append the SPIR-V instruction `OpSubgroup2DBlockLoadTransformINTEL` to builder `b`.
  subgroup2_d_block_load_transform_intel :: proc(b: ^Builder, op1: Id, op2: Id, op3: Id, op4: Id, op5: Id, op6: Id, op7: Id, op8: Id, op9: Id, op10: Id)

  // Append the SPIR-V instruction `OpSubgroup2DBlockLoadTransposeINTEL` to builder `b`.
  subgroup2_d_block_load_transpose_intel :: proc(b: ^Builder, op1: Id, op2: Id, op3: Id, op4: Id, op5: Id, op6: Id, op7: Id, op8: Id, op9: Id, op10: Id)

  // Append the SPIR-V instruction `OpSubgroup2DBlockPrefetchINTEL` to builder `b`.
  subgroup2_d_block_prefetch_intel :: proc(b: ^Builder, op1: Id, op2: Id, op3: Id, op4: Id, op5: Id, op6: Id, op7: Id, op8: Id, op9: Id)

  // Append the SPIR-V instruction `OpSubgroup2DBlockStoreINTEL` to builder `b`.
  subgroup2_d_block_store_intel :: proc(b: ^Builder, op1: Id, op2: Id, op3: Id, op4: Id, op5: Id, op6: Id, op7: Id, op8: Id, op9: Id, op10: Id)

  // Append the SPIR-V instruction `OpSubgroupAllEqualKHR` to builder `b`. Returns the new result ID for use as an operand in subsequent instructions.
  subgroup_all_equal_khr :: proc(b: ^Builder, result_type: Type_Ref, op1: Id) -> Id

  // Append the SPIR-V instruction `OpSubgroupAllKHR` to builder `b`. Returns the new result ID for use as an operand in subsequent instructions.
  subgroup_all_khr :: proc(b: ^Builder, result_type: Type_Ref, op1: Id) -> Id

  // Append the SPIR-V instruction `OpSubgroupAnyKHR` to builder `b`. Returns the new result ID for use as an operand in subsequent instructions.
  subgroup_any_khr :: proc(b: ^Builder, result_type: Type_Ref, op1: Id) -> Id

  // Append the SPIR-V instruction `OpSubgroupAvcBmeInitializeINTEL` to builder `b`. Returns the new result ID for use as an operand in subsequent instructions.
  subgroup_avc_bme_initialize_intel :: proc(b: ^Builder, result_type: Type_Ref, op1: Id, op2: Id, op3: Id, op4: Id, op5: Id, op6: Id, op7: Id, op8: Id) -> Id

  // Append the SPIR-V instruction `OpSubgroupAvcFmeInitializeINTEL` to builder `b`. Returns the new result ID for use as an operand in subsequent instructions.
  subgroup_avc_fme_initialize_intel :: proc(b: ^Builder, result_type: Type_Ref, op1: Id, op2: Id, op3: Id, op4: Id, op5: Id, op6: Id, op7: Id) -> Id

  // Append the SPIR-V instruction `OpSubgroupAvcImeAdjustRefOffsetINTEL` to builder `b`. Returns the new result ID for use as an operand in subsequent instructions.
  subgroup_avc_ime_adjust_ref_offset_intel :: proc(b: ^Builder, result_type: Type_Ref, op1: Id, op2: Id, op3: Id, op4: Id) -> Id

  // Append the SPIR-V instruction `OpSubgroupAvcImeConvertToMcePayloadINTEL` to builder `b`. Returns the new result ID for use as an operand in subsequent instructions.
  subgroup_avc_ime_convert_to_mce_payload_intel :: proc(b: ^Builder, result_type: Type_Ref, op1: Id) -> Id

  // Append the SPIR-V instruction `OpSubgroupAvcImeConvertToMceResultINTEL` to builder `b`. Returns the new result ID for use as an operand in subsequent instructions.
  subgroup_avc_ime_convert_to_mce_result_intel :: proc(b: ^Builder, result_type: Type_Ref, op1: Id) -> Id

  // Append the SPIR-V instruction `OpSubgroupAvcImeEvaluateWithDualReferenceINTEL` to builder `b`. Returns the new result ID for use as an operand in subsequent instructions.
  subgroup_avc_ime_evaluate_with_dual_reference_intel :: proc(b: ^Builder, result_type: Type_Ref, op1: Id, op2: Id, op3: Id, op4: Id) -> Id

  // Append the SPIR-V instruction `OpSubgroupAvcImeEvaluateWithDualReferenceStreaminINTEL` to builder `b`. Returns the new result ID for use as an operand in subsequent instructions.
  subgroup_avc_ime_evaluate_with_dual_reference_streamin_intel :: proc(b: ^Builder, result_type: Type_Ref, op1: Id, op2: Id, op3: Id, op4: Id, op5: Id) -> Id

  // Append the SPIR-V instruction `OpSubgroupAvcImeEvaluateWithDualReferenceStreaminoutINTEL` to builder `b`. Returns the new result ID for use as an operand in subsequent instructions.
  subgroup_avc_ime_evaluate_with_dual_reference_streaminout_intel :: proc(b: ^Builder, result_type: Type_Ref, op1: Id, op2: Id, op3: Id, op4: Id, op5: Id) -> Id

  // Append the SPIR-V instruction `OpSubgroupAvcImeEvaluateWithDualReferenceStreamoutINTEL` to builder `b`. Returns the new result ID for use as an operand in subsequent instructions.
  subgroup_avc_ime_evaluate_with_dual_reference_streamout_intel :: proc(b: ^Builder, result_type: Type_Ref, op1: Id, op2: Id, op3: Id, op4: Id) -> Id

  // Append the SPIR-V instruction `OpSubgroupAvcImeEvaluateWithSingleReferenceINTEL` to builder `b`. Returns the new result ID for use as an operand in subsequent instructions.
  subgroup_avc_ime_evaluate_with_single_reference_intel :: proc(b: ^Builder, result_type: Type_Ref, op1: Id, op2: Id, op3: Id) -> Id

  // Append the SPIR-V instruction `OpSubgroupAvcImeEvaluateWithSingleReferenceStreaminINTEL` to builder `b`. Returns the new result ID for use as an operand in subsequent instructions.
  subgroup_avc_ime_evaluate_with_single_reference_streamin_intel :: proc(b: ^Builder, result_type: Type_Ref, op1: Id, op2: Id, op3: Id, op4: Id) -> Id

  // Append the SPIR-V instruction `OpSubgroupAvcImeEvaluateWithSingleReferenceStreaminoutINTEL` to builder `b`. Returns the new result ID for use as an operand in subsequent instructions.
  subgroup_avc_ime_evaluate_with_single_reference_streaminout_intel :: proc(b: ^Builder, result_type: Type_Ref, op1: Id, op2: Id, op3: Id, op4: Id) -> Id

  // Append the SPIR-V instruction `OpSubgroupAvcImeEvaluateWithSingleReferenceStreamoutINTEL` to builder `b`. Returns the new result ID for use as an operand in subsequent instructions.
  subgroup_avc_ime_evaluate_with_single_reference_streamout_intel :: proc(b: ^Builder, result_type: Type_Ref, op1: Id, op2: Id, op3: Id) -> Id

  // Append the SPIR-V instruction `OpSubgroupAvcImeGetBorderReachedINTEL` to builder `b`. Returns the new result ID for use as an operand in subsequent instructions.
  subgroup_avc_ime_get_border_reached_intel :: proc(b: ^Builder, result_type: Type_Ref, op1: Id, op2: Id) -> Id

  // Append the SPIR-V instruction `OpSubgroupAvcImeGetDualReferenceStreaminINTEL` to builder `b`. Returns the new result ID for use as an operand in subsequent instructions.
  subgroup_avc_ime_get_dual_reference_streamin_intel :: proc(b: ^Builder, result_type: Type_Ref, op1: Id) -> Id

  // Append the SPIR-V instruction `OpSubgroupAvcImeGetSingleReferenceStreaminINTEL` to builder `b`. Returns the new result ID for use as an operand in subsequent instructions.
  subgroup_avc_ime_get_single_reference_streamin_intel :: proc(b: ^Builder, result_type: Type_Ref, op1: Id) -> Id

  // Append the SPIR-V instruction `OpSubgroupAvcImeGetStreamoutDualReferenceMajorShapeDistortionsINTEL` to builder `b`. Returns the new result ID for use as an operand in subsequent instructions.
  subgroup_avc_ime_get_streamout_dual_reference_major_shape_distortions_intel :: proc(b: ^Builder, result_type: Type_Ref, op1: Id, op2: Id, op3: Id) -> Id

  // Append the SPIR-V instruction `OpSubgroupAvcImeGetStreamoutDualReferenceMajorShapeMotionVectorsINTEL` to builder `b`. Returns the new result ID for use as an operand in subsequent instructions.
  subgroup_avc_ime_get_streamout_dual_reference_major_shape_motion_vectors_intel :: proc(b: ^Builder, result_type: Type_Ref, op1: Id, op2: Id, op3: Id) -> Id

  // Append the SPIR-V instruction `OpSubgroupAvcImeGetStreamoutDualReferenceMajorShapeReferenceIdsINTEL` to builder `b`. Returns the new result ID for use as an operand in subsequent instructions.
  subgroup_avc_ime_get_streamout_dual_reference_major_shape_reference_ids_intel :: proc(b: ^Builder, result_type: Type_Ref, op1: Id, op2: Id, op3: Id) -> Id

  // Append the SPIR-V instruction `OpSubgroupAvcImeGetStreamoutSingleReferenceMajorShapeDistortionsINTEL` to builder `b`. Returns the new result ID for use as an operand in subsequent instructions.
  subgroup_avc_ime_get_streamout_single_reference_major_shape_distortions_intel :: proc(b: ^Builder, result_type: Type_Ref, op1: Id, op2: Id) -> Id

  // Append the SPIR-V instruction `OpSubgroupAvcImeGetStreamoutSingleReferenceMajorShapeMotionVectorsINTEL` to builder `b`. Returns the new result ID for use as an operand in subsequent instructions.
  subgroup_avc_ime_get_streamout_single_reference_major_shape_motion_vectors_intel :: proc(b: ^Builder, result_type: Type_Ref, op1: Id, op2: Id) -> Id

  // Append the SPIR-V instruction `OpSubgroupAvcImeGetStreamoutSingleReferenceMajorShapeReferenceIdsINTEL` to builder `b`. Returns the new result ID for use as an operand in subsequent instructions.
  subgroup_avc_ime_get_streamout_single_reference_major_shape_reference_ids_intel :: proc(b: ^Builder, result_type: Type_Ref, op1: Id, op2: Id) -> Id

  // Append the SPIR-V instruction `OpSubgroupAvcImeGetTruncatedSearchIndicationINTEL` to builder `b`. Returns the new result ID for use as an operand in subsequent instructions.
  subgroup_avc_ime_get_truncated_search_indication_intel :: proc(b: ^Builder, result_type: Type_Ref, op1: Id) -> Id

  // Append the SPIR-V instruction `OpSubgroupAvcImeGetUnidirectionalEarlySearchTerminationINTEL` to builder `b`. Returns the new result ID for use as an operand in subsequent instructions.
  subgroup_avc_ime_get_unidirectional_early_search_termination_intel :: proc(b: ^Builder, result_type: Type_Ref, op1: Id) -> Id

  // Append the SPIR-V instruction `OpSubgroupAvcImeGetWeightingPatternMinimumDistortionINTEL` to builder `b`. Returns the new result ID for use as an operand in subsequent instructions.
  subgroup_avc_ime_get_weighting_pattern_minimum_distortion_intel :: proc(b: ^Builder, result_type: Type_Ref, op1: Id) -> Id

  // Append the SPIR-V instruction `OpSubgroupAvcImeGetWeightingPatternMinimumMotionVectorINTEL` to builder `b`. Returns the new result ID for use as an operand in subsequent instructions.
  subgroup_avc_ime_get_weighting_pattern_minimum_motion_vector_intel :: proc(b: ^Builder, result_type: Type_Ref, op1: Id) -> Id

  // Append the SPIR-V instruction `OpSubgroupAvcImeInitializeINTEL` to builder `b`. Returns the new result ID for use as an operand in subsequent instructions.
  subgroup_avc_ime_initialize_intel :: proc(b: ^Builder, result_type: Type_Ref, op1: Id, op2: Id, op3: Id) -> Id

  // Append the SPIR-V instruction `OpSubgroupAvcImeRefWindowSizeINTEL` to builder `b`. Returns the new result ID for use as an operand in subsequent instructions.
  subgroup_avc_ime_ref_window_size_intel :: proc(b: ^Builder, result_type: Type_Ref, op1: Id, op2: Id) -> Id

  // Append the SPIR-V instruction `OpSubgroupAvcImeSetDualReferenceINTEL` to builder `b`. Returns the new result ID for use as an operand in subsequent instructions.
  subgroup_avc_ime_set_dual_reference_intel :: proc(b: ^Builder, result_type: Type_Ref, op1: Id, op2: Id, op3: Id, op4: Id) -> Id

  // Append the SPIR-V instruction `OpSubgroupAvcImeSetEarlySearchTerminationThresholdINTEL` to builder `b`. Returns the new result ID for use as an operand in subsequent instructions.
  subgroup_avc_ime_set_early_search_termination_threshold_intel :: proc(b: ^Builder, result_type: Type_Ref, op1: Id, op2: Id) -> Id

  // Append the SPIR-V instruction `OpSubgroupAvcImeSetMaxMotionVectorCountINTEL` to builder `b`. Returns the new result ID for use as an operand in subsequent instructions.
  subgroup_avc_ime_set_max_motion_vector_count_intel :: proc(b: ^Builder, result_type: Type_Ref, op1: Id, op2: Id) -> Id

  // Append the SPIR-V instruction `OpSubgroupAvcImeSetSingleReferenceINTEL` to builder `b`. Returns the new result ID for use as an operand in subsequent instructions.
  subgroup_avc_ime_set_single_reference_intel :: proc(b: ^Builder, result_type: Type_Ref, op1: Id, op2: Id, op3: Id) -> Id

  // Append the SPIR-V instruction `OpSubgroupAvcImeSetUnidirectionalMixDisableINTEL` to builder `b`. Returns the new result ID for use as an operand in subsequent instructions.
  subgroup_avc_ime_set_unidirectional_mix_disable_intel :: proc(b: ^Builder, result_type: Type_Ref, op1: Id) -> Id

  // Append the SPIR-V instruction `OpSubgroupAvcImeSetWeightedSadINTEL` to builder `b`. Returns the new result ID for use as an operand in subsequent instructions.
  subgroup_avc_ime_set_weighted_sad_intel :: proc(b: ^Builder, result_type: Type_Ref, op1: Id, op2: Id) -> Id

  // Append the SPIR-V instruction `OpSubgroupAvcImeStripDualReferenceStreamoutINTEL` to builder `b`. Returns the new result ID for use as an operand in subsequent instructions.
  subgroup_avc_ime_strip_dual_reference_streamout_intel :: proc(b: ^Builder, result_type: Type_Ref, op1: Id) -> Id

  // Append the SPIR-V instruction `OpSubgroupAvcImeStripSingleReferenceStreamoutINTEL` to builder `b`. Returns the new result ID for use as an operand in subsequent instructions.
  subgroup_avc_ime_strip_single_reference_streamout_intel :: proc(b: ^Builder, result_type: Type_Ref, op1: Id) -> Id

  // Append the SPIR-V instruction `OpSubgroupAvcMceConvertToImePayloadINTEL` to builder `b`. Returns the new result ID for use as an operand in subsequent instructions.
  subgroup_avc_mce_convert_to_ime_payload_intel :: proc(b: ^Builder, result_type: Type_Ref, op1: Id) -> Id

  // Append the SPIR-V instruction `OpSubgroupAvcMceConvertToImeResultINTEL` to builder `b`. Returns the new result ID for use as an operand in subsequent instructions.
  subgroup_avc_mce_convert_to_ime_result_intel :: proc(b: ^Builder, result_type: Type_Ref, op1: Id) -> Id

  // Append the SPIR-V instruction `OpSubgroupAvcMceConvertToRefPayloadINTEL` to builder `b`. Returns the new result ID for use as an operand in subsequent instructions.
  subgroup_avc_mce_convert_to_ref_payload_intel :: proc(b: ^Builder, result_type: Type_Ref, op1: Id) -> Id

  // Append the SPIR-V instruction `OpSubgroupAvcMceConvertToRefResultINTEL` to builder `b`. Returns the new result ID for use as an operand in subsequent instructions.
  subgroup_avc_mce_convert_to_ref_result_intel :: proc(b: ^Builder, result_type: Type_Ref, op1: Id) -> Id

  // Append the SPIR-V instruction `OpSubgroupAvcMceConvertToSicPayloadINTEL` to builder `b`. Returns the new result ID for use as an operand in subsequent instructions.
  subgroup_avc_mce_convert_to_sic_payload_intel :: proc(b: ^Builder, result_type: Type_Ref, op1: Id) -> Id

  // Append the SPIR-V instruction `OpSubgroupAvcMceConvertToSicResultINTEL` to builder `b`. Returns the new result ID for use as an operand in subsequent instructions.
  subgroup_avc_mce_convert_to_sic_result_intel :: proc(b: ^Builder, result_type: Type_Ref, op1: Id) -> Id

  // Append the SPIR-V instruction `OpSubgroupAvcMceGetBestInterDistortionsINTEL` to builder `b`. Returns the new result ID for use as an operand in subsequent instructions.
  subgroup_avc_mce_get_best_inter_distortions_intel :: proc(b: ^Builder, result_type: Type_Ref, op1: Id) -> Id

  // Append the SPIR-V instruction `OpSubgroupAvcMceGetDefaultHighPenaltyCostTableINTEL` to builder `b`. Returns the new result ID for use as an operand in subsequent instructions.
  subgroup_avc_mce_get_default_high_penalty_cost_table_intel :: proc(b: ^Builder, result_type: Type_Ref) -> Id

  // Append the SPIR-V instruction `OpSubgroupAvcMceGetDefaultInterBaseMultiReferencePenaltyINTEL` to builder `b`. Returns the new result ID for use as an operand in subsequent instructions.
  subgroup_avc_mce_get_default_inter_base_multi_reference_penalty_intel :: proc(b: ^Builder, result_type: Type_Ref, op1: Id, op2: Id) -> Id

  // Append the SPIR-V instruction `OpSubgroupAvcMceGetDefaultInterDirectionPenaltyINTEL` to builder `b`. Returns the new result ID for use as an operand in subsequent instructions.
  subgroup_avc_mce_get_default_inter_direction_penalty_intel :: proc(b: ^Builder, result_type: Type_Ref, op1: Id, op2: Id) -> Id

  // Append the SPIR-V instruction `OpSubgroupAvcMceGetDefaultInterMotionVectorCostTableINTEL` to builder `b`. Returns the new result ID for use as an operand in subsequent instructions.
  subgroup_avc_mce_get_default_inter_motion_vector_cost_table_intel :: proc(b: ^Builder, result_type: Type_Ref, op1: Id, op2: Id) -> Id

  // Append the SPIR-V instruction `OpSubgroupAvcMceGetDefaultInterShapePenaltyINTEL` to builder `b`. Returns the new result ID for use as an operand in subsequent instructions.
  subgroup_avc_mce_get_default_inter_shape_penalty_intel :: proc(b: ^Builder, result_type: Type_Ref, op1: Id, op2: Id) -> Id

  // Append the SPIR-V instruction `OpSubgroupAvcMceGetDefaultIntraChromaModeBasePenaltyINTEL` to builder `b`. Returns the new result ID for use as an operand in subsequent instructions.
  subgroup_avc_mce_get_default_intra_chroma_mode_base_penalty_intel :: proc(b: ^Builder, result_type: Type_Ref) -> Id

  // Append the SPIR-V instruction `OpSubgroupAvcMceGetDefaultIntraLumaModePenaltyINTEL` to builder `b`. Returns the new result ID for use as an operand in subsequent instructions.
  subgroup_avc_mce_get_default_intra_luma_mode_penalty_intel :: proc(b: ^Builder, result_type: Type_Ref, op1: Id, op2: Id) -> Id

  // Append the SPIR-V instruction `OpSubgroupAvcMceGetDefaultIntraLumaShapePenaltyINTEL` to builder `b`. Returns the new result ID for use as an operand in subsequent instructions.
  subgroup_avc_mce_get_default_intra_luma_shape_penalty_intel :: proc(b: ^Builder, result_type: Type_Ref, op1: Id, op2: Id) -> Id

  // Append the SPIR-V instruction `OpSubgroupAvcMceGetDefaultLowPenaltyCostTableINTEL` to builder `b`. Returns the new result ID for use as an operand in subsequent instructions.
  subgroup_avc_mce_get_default_low_penalty_cost_table_intel :: proc(b: ^Builder, result_type: Type_Ref) -> Id

  // Append the SPIR-V instruction `OpSubgroupAvcMceGetDefaultMediumPenaltyCostTableINTEL` to builder `b`. Returns the new result ID for use as an operand in subsequent instructions.
  subgroup_avc_mce_get_default_medium_penalty_cost_table_intel :: proc(b: ^Builder, result_type: Type_Ref) -> Id

  // Append the SPIR-V instruction `OpSubgroupAvcMceGetDefaultNonDcLumaIntraPenaltyINTEL` to builder `b`. Returns the new result ID for use as an operand in subsequent instructions.
  subgroup_avc_mce_get_default_non_dc_luma_intra_penalty_intel :: proc(b: ^Builder, result_type: Type_Ref) -> Id

  // Append the SPIR-V instruction `OpSubgroupAvcMceGetInterDirectionsINTEL` to builder `b`. Returns the new result ID for use as an operand in subsequent instructions.
  subgroup_avc_mce_get_inter_directions_intel :: proc(b: ^Builder, result_type: Type_Ref, op1: Id) -> Id

  // Append the SPIR-V instruction `OpSubgroupAvcMceGetInterDistortionsINTEL` to builder `b`. Returns the new result ID for use as an operand in subsequent instructions.
  subgroup_avc_mce_get_inter_distortions_intel :: proc(b: ^Builder, result_type: Type_Ref, op1: Id) -> Id

  // Append the SPIR-V instruction `OpSubgroupAvcMceGetInterMajorShapeINTEL` to builder `b`. Returns the new result ID for use as an operand in subsequent instructions.
  subgroup_avc_mce_get_inter_major_shape_intel :: proc(b: ^Builder, result_type: Type_Ref, op1: Id) -> Id

  // Append the SPIR-V instruction `OpSubgroupAvcMceGetInterMinorShapeINTEL` to builder `b`. Returns the new result ID for use as an operand in subsequent instructions.
  subgroup_avc_mce_get_inter_minor_shape_intel :: proc(b: ^Builder, result_type: Type_Ref, op1: Id) -> Id

  // Append the SPIR-V instruction `OpSubgroupAvcMceGetInterMotionVectorCountINTEL` to builder `b`. Returns the new result ID for use as an operand in subsequent instructions.
  subgroup_avc_mce_get_inter_motion_vector_count_intel :: proc(b: ^Builder, result_type: Type_Ref, op1: Id) -> Id

  // Append the SPIR-V instruction `OpSubgroupAvcMceGetInterReferenceIdsINTEL` to builder `b`. Returns the new result ID for use as an operand in subsequent instructions.
  subgroup_avc_mce_get_inter_reference_ids_intel :: proc(b: ^Builder, result_type: Type_Ref, op1: Id) -> Id

  // Append the SPIR-V instruction `OpSubgroupAvcMceGetInterReferenceInterlacedFieldPolaritiesINTEL` to builder `b`. Returns the new result ID for use as an operand in subsequent instructions.
  subgroup_avc_mce_get_inter_reference_interlaced_field_polarities_intel :: proc(b: ^Builder, result_type: Type_Ref, op1: Id, op2: Id, op3: Id) -> Id

  // Append the SPIR-V instruction `OpSubgroupAvcMceGetMotionVectorsINTEL` to builder `b`. Returns the new result ID for use as an operand in subsequent instructions.
  subgroup_avc_mce_get_motion_vectors_intel :: proc(b: ^Builder, result_type: Type_Ref, op1: Id) -> Id

  // Append the SPIR-V instruction `OpSubgroupAvcMceSetAcOnlyHaarINTEL` to builder `b`. Returns the new result ID for use as an operand in subsequent instructions.
  subgroup_avc_mce_set_ac_only_haar_intel :: proc(b: ^Builder, result_type: Type_Ref, op1: Id) -> Id

  // Append the SPIR-V instruction `OpSubgroupAvcMceSetDualReferenceInterlacedFieldPolaritiesINTEL` to builder `b`. Returns the new result ID for use as an operand in subsequent instructions.
  subgroup_avc_mce_set_dual_reference_interlaced_field_polarities_intel :: proc(b: ^Builder, result_type: Type_Ref, op1: Id, op2: Id, op3: Id) -> Id

  // Append the SPIR-V instruction `OpSubgroupAvcMceSetInterBaseMultiReferencePenaltyINTEL` to builder `b`. Returns the new result ID for use as an operand in subsequent instructions.
  subgroup_avc_mce_set_inter_base_multi_reference_penalty_intel :: proc(b: ^Builder, result_type: Type_Ref, op1: Id, op2: Id) -> Id

  // Append the SPIR-V instruction `OpSubgroupAvcMceSetInterDirectionPenaltyINTEL` to builder `b`. Returns the new result ID for use as an operand in subsequent instructions.
  subgroup_avc_mce_set_inter_direction_penalty_intel :: proc(b: ^Builder, result_type: Type_Ref, op1: Id, op2: Id) -> Id

  // Append the SPIR-V instruction `OpSubgroupAvcMceSetInterShapePenaltyINTEL` to builder `b`. Returns the new result ID for use as an operand in subsequent instructions.
  subgroup_avc_mce_set_inter_shape_penalty_intel :: proc(b: ^Builder, result_type: Type_Ref, op1: Id, op2: Id) -> Id

  // Append the SPIR-V instruction `OpSubgroupAvcMceSetMotionVectorCostFunctionINTEL` to builder `b`. Returns the new result ID for use as an operand in subsequent instructions.
  subgroup_avc_mce_set_motion_vector_cost_function_intel :: proc(b: ^Builder, result_type: Type_Ref, op1: Id, op2: Id, op3: Id, op4: Id) -> Id

  // Append the SPIR-V instruction `OpSubgroupAvcMceSetSingleReferenceInterlacedFieldPolarityINTEL` to builder `b`. Returns the new result ID for use as an operand in subsequent instructions.
  subgroup_avc_mce_set_single_reference_interlaced_field_polarity_intel :: proc(b: ^Builder, result_type: Type_Ref, op1: Id, op2: Id) -> Id

  // Append the SPIR-V instruction `OpSubgroupAvcMceSetSourceInterlacedFieldPolarityINTEL` to builder `b`. Returns the new result ID for use as an operand in subsequent instructions.
  subgroup_avc_mce_set_source_interlaced_field_polarity_intel :: proc(b: ^Builder, result_type: Type_Ref, op1: Id, op2: Id) -> Id

  // Append the SPIR-V instruction `OpSubgroupAvcRefConvertToMcePayloadINTEL` to builder `b`. Returns the new result ID for use as an operand in subsequent instructions.
  subgroup_avc_ref_convert_to_mce_payload_intel :: proc(b: ^Builder, result_type: Type_Ref, op1: Id) -> Id

  // Append the SPIR-V instruction `OpSubgroupAvcRefConvertToMceResultINTEL` to builder `b`. Returns the new result ID for use as an operand in subsequent instructions.
  subgroup_avc_ref_convert_to_mce_result_intel :: proc(b: ^Builder, result_type: Type_Ref, op1: Id) -> Id

  // Append the SPIR-V instruction `OpSubgroupAvcRefEvaluateWithDualReferenceINTEL` to builder `b`. Returns the new result ID for use as an operand in subsequent instructions.
  subgroup_avc_ref_evaluate_with_dual_reference_intel :: proc(b: ^Builder, result_type: Type_Ref, op1: Id, op2: Id, op3: Id, op4: Id) -> Id

  // Append the SPIR-V instruction `OpSubgroupAvcRefEvaluateWithMultiReferenceINTEL` to builder `b`. Returns the new result ID for use as an operand in subsequent instructions.
  subgroup_avc_ref_evaluate_with_multi_reference_intel :: proc(b: ^Builder, result_type: Type_Ref, op1: Id, op2: Id, op3: Id) -> Id

  // Append the SPIR-V instruction `OpSubgroupAvcRefEvaluateWithMultiReferenceInterlacedINTEL` to builder `b`. Returns the new result ID for use as an operand in subsequent instructions.
  subgroup_avc_ref_evaluate_with_multi_reference_interlaced_intel :: proc(b: ^Builder, result_type: Type_Ref, op1: Id, op2: Id, op3: Id, op4: Id) -> Id

  // Append the SPIR-V instruction `OpSubgroupAvcRefEvaluateWithSingleReferenceINTEL` to builder `b`. Returns the new result ID for use as an operand in subsequent instructions.
  subgroup_avc_ref_evaluate_with_single_reference_intel :: proc(b: ^Builder, result_type: Type_Ref, op1: Id, op2: Id, op3: Id) -> Id

  // Append the SPIR-V instruction `OpSubgroupAvcRefSetBidirectionalMixDisableINTEL` to builder `b`. Returns the new result ID for use as an operand in subsequent instructions.
  subgroup_avc_ref_set_bidirectional_mix_disable_intel :: proc(b: ^Builder, result_type: Type_Ref, op1: Id) -> Id

  // Append the SPIR-V instruction `OpSubgroupAvcRefSetBilinearFilterEnableINTEL` to builder `b`. Returns the new result ID for use as an operand in subsequent instructions.
  subgroup_avc_ref_set_bilinear_filter_enable_intel :: proc(b: ^Builder, result_type: Type_Ref, op1: Id) -> Id

  // Append the SPIR-V instruction `OpSubgroupAvcSicConfigureIpeLumaChromaINTEL` to builder `b`. Returns the new result ID for use as an operand in subsequent instructions.
  subgroup_avc_sic_configure_ipe_luma_chroma_intel :: proc(b: ^Builder, result_type: Type_Ref, op1: Id, op2: Id, op3: Id, op4: Id, op5: Id, op6: Id, op7: Id, op8: Id, op9: Id, op10: Id, op11: Id) -> Id

  // Append the SPIR-V instruction `OpSubgroupAvcSicConfigureIpeLumaINTEL` to builder `b`. Returns the new result ID for use as an operand in subsequent instructions.
  subgroup_avc_sic_configure_ipe_luma_intel :: proc(b: ^Builder, result_type: Type_Ref, op1: Id, op2: Id, op3: Id, op4: Id, op5: Id, op6: Id, op7: Id, op8: Id) -> Id

  // Append the SPIR-V instruction `OpSubgroupAvcSicConfigureSkcINTEL` to builder `b`. Returns the new result ID for use as an operand in subsequent instructions.
  subgroup_avc_sic_configure_skc_intel :: proc(b: ^Builder, result_type: Type_Ref, op1: Id, op2: Id, op3: Id, op4: Id, op5: Id, op6: Id) -> Id

  // Append the SPIR-V instruction `OpSubgroupAvcSicConvertToMcePayloadINTEL` to builder `b`. Returns the new result ID for use as an operand in subsequent instructions.
  subgroup_avc_sic_convert_to_mce_payload_intel :: proc(b: ^Builder, result_type: Type_Ref, op1: Id) -> Id

  // Append the SPIR-V instruction `OpSubgroupAvcSicConvertToMceResultINTEL` to builder `b`. Returns the new result ID for use as an operand in subsequent instructions.
  subgroup_avc_sic_convert_to_mce_result_intel :: proc(b: ^Builder, result_type: Type_Ref, op1: Id) -> Id

  // Append the SPIR-V instruction `OpSubgroupAvcSicEvaluateIpeINTEL` to builder `b`. Returns the new result ID for use as an operand in subsequent instructions.
  subgroup_avc_sic_evaluate_ipe_intel :: proc(b: ^Builder, result_type: Type_Ref, op1: Id, op2: Id) -> Id

  // Append the SPIR-V instruction `OpSubgroupAvcSicEvaluateWithDualReferenceINTEL` to builder `b`. Returns the new result ID for use as an operand in subsequent instructions.
  subgroup_avc_sic_evaluate_with_dual_reference_intel :: proc(b: ^Builder, result_type: Type_Ref, op1: Id, op2: Id, op3: Id, op4: Id) -> Id

  // Append the SPIR-V instruction `OpSubgroupAvcSicEvaluateWithMultiReferenceINTEL` to builder `b`. Returns the new result ID for use as an operand in subsequent instructions.
  subgroup_avc_sic_evaluate_with_multi_reference_intel :: proc(b: ^Builder, result_type: Type_Ref, op1: Id, op2: Id, op3: Id) -> Id

  // Append the SPIR-V instruction `OpSubgroupAvcSicEvaluateWithMultiReferenceInterlacedINTEL` to builder `b`. Returns the new result ID for use as an operand in subsequent instructions.
  subgroup_avc_sic_evaluate_with_multi_reference_interlaced_intel :: proc(b: ^Builder, result_type: Type_Ref, op1: Id, op2: Id, op3: Id, op4: Id) -> Id

  // Append the SPIR-V instruction `OpSubgroupAvcSicEvaluateWithSingleReferenceINTEL` to builder `b`. Returns the new result ID for use as an operand in subsequent instructions.
  subgroup_avc_sic_evaluate_with_single_reference_intel :: proc(b: ^Builder, result_type: Type_Ref, op1: Id, op2: Id, op3: Id) -> Id

  // Append the SPIR-V instruction `OpSubgroupAvcSicGetBestIpeChromaDistortionINTEL` to builder `b`. Returns the new result ID for use as an operand in subsequent instructions.
  subgroup_avc_sic_get_best_ipe_chroma_distortion_intel :: proc(b: ^Builder, result_type: Type_Ref, op1: Id) -> Id

  // Append the SPIR-V instruction `OpSubgroupAvcSicGetBestIpeLumaDistortionINTEL` to builder `b`. Returns the new result ID for use as an operand in subsequent instructions.
  subgroup_avc_sic_get_best_ipe_luma_distortion_intel :: proc(b: ^Builder, result_type: Type_Ref, op1: Id) -> Id

  // Append the SPIR-V instruction `OpSubgroupAvcSicGetInterRawSadsINTEL` to builder `b`. Returns the new result ID for use as an operand in subsequent instructions.
  subgroup_avc_sic_get_inter_raw_sads_intel :: proc(b: ^Builder, result_type: Type_Ref, op1: Id) -> Id

  // Append the SPIR-V instruction `OpSubgroupAvcSicGetIpeChromaModeINTEL` to builder `b`. Returns the new result ID for use as an operand in subsequent instructions.
  subgroup_avc_sic_get_ipe_chroma_mode_intel :: proc(b: ^Builder, result_type: Type_Ref, op1: Id) -> Id

  // Append the SPIR-V instruction `OpSubgroupAvcSicGetIpeLumaShapeINTEL` to builder `b`. Returns the new result ID for use as an operand in subsequent instructions.
  subgroup_avc_sic_get_ipe_luma_shape_intel :: proc(b: ^Builder, result_type: Type_Ref, op1: Id) -> Id

  // Append the SPIR-V instruction `OpSubgroupAvcSicGetMotionVectorMaskINTEL` to builder `b`. Returns the new result ID for use as an operand in subsequent instructions.
  subgroup_avc_sic_get_motion_vector_mask_intel :: proc(b: ^Builder, result_type: Type_Ref, op1: Id, op2: Id) -> Id

  // Append the SPIR-V instruction `OpSubgroupAvcSicGetPackedIpeLumaModesINTEL` to builder `b`. Returns the new result ID for use as an operand in subsequent instructions.
  subgroup_avc_sic_get_packed_ipe_luma_modes_intel :: proc(b: ^Builder, result_type: Type_Ref, op1: Id) -> Id

  // Append the SPIR-V instruction `OpSubgroupAvcSicGetPackedSkcLumaCountThresholdINTEL` to builder `b`. Returns the new result ID for use as an operand in subsequent instructions.
  subgroup_avc_sic_get_packed_skc_luma_count_threshold_intel :: proc(b: ^Builder, result_type: Type_Ref, op1: Id) -> Id

  // Append the SPIR-V instruction `OpSubgroupAvcSicGetPackedSkcLumaSumThresholdINTEL` to builder `b`. Returns the new result ID for use as an operand in subsequent instructions.
  subgroup_avc_sic_get_packed_skc_luma_sum_threshold_intel :: proc(b: ^Builder, result_type: Type_Ref, op1: Id) -> Id

  // Append the SPIR-V instruction `OpSubgroupAvcSicInitializeINTEL` to builder `b`. Returns the new result ID for use as an operand in subsequent instructions.
  subgroup_avc_sic_initialize_intel :: proc(b: ^Builder, result_type: Type_Ref, op1: Id) -> Id

  // Append the SPIR-V instruction `OpSubgroupAvcSicSetBilinearFilterEnableINTEL` to builder `b`. Returns the new result ID for use as an operand in subsequent instructions.
  subgroup_avc_sic_set_bilinear_filter_enable_intel :: proc(b: ^Builder, result_type: Type_Ref, op1: Id) -> Id

  // Append the SPIR-V instruction `OpSubgroupAvcSicSetBlockBasedRawSkipSadINTEL` to builder `b`. Returns the new result ID for use as an operand in subsequent instructions.
  subgroup_avc_sic_set_block_based_raw_skip_sad_intel :: proc(b: ^Builder, result_type: Type_Ref, op1: Id, op2: Id) -> Id

  // Append the SPIR-V instruction `OpSubgroupAvcSicSetIntraChromaModeCostFunctionINTEL` to builder `b`. Returns the new result ID for use as an operand in subsequent instructions.
  subgroup_avc_sic_set_intra_chroma_mode_cost_function_intel :: proc(b: ^Builder, result_type: Type_Ref, op1: Id, op2: Id) -> Id

  // Append the SPIR-V instruction `OpSubgroupAvcSicSetIntraLumaModeCostFunctionINTEL` to builder `b`. Returns the new result ID for use as an operand in subsequent instructions.
  subgroup_avc_sic_set_intra_luma_mode_cost_function_intel :: proc(b: ^Builder, result_type: Type_Ref, op1: Id, op2: Id, op3: Id, op4: Id) -> Id

  // Append the SPIR-V instruction `OpSubgroupAvcSicSetIntraLumaShapePenaltyINTEL` to builder `b`. Returns the new result ID for use as an operand in subsequent instructions.
  subgroup_avc_sic_set_intra_luma_shape_penalty_intel :: proc(b: ^Builder, result_type: Type_Ref, op1: Id, op2: Id) -> Id

  // Append the SPIR-V instruction `OpSubgroupAvcSicSetSkcForwardTransformEnableINTEL` to builder `b`. Returns the new result ID for use as an operand in subsequent instructions.
  subgroup_avc_sic_set_skc_forward_transform_enable_intel :: proc(b: ^Builder, result_type: Type_Ref, op1: Id, op2: Id) -> Id

  // Append the SPIR-V instruction `OpSubgroupBallotKHR` to builder `b`. Returns the new result ID for use as an operand in subsequent instructions.
  subgroup_ballot_khr :: proc(b: ^Builder, result_type: Type_Ref, op1: Id) -> Id

  // Append the SPIR-V instruction `OpSubgroupBlockPrefetchINTEL` to builder `b`.
  subgroup_block_prefetch_intel :: proc(b: ^Builder, op1: Id, op2: Id, op3: Maybe(Memory_Access))

  // Append the SPIR-V instruction `OpSubgroupBlockReadINTEL` to builder `b`. Returns the new result ID for use as an operand in subsequent instructions.
  subgroup_block_read_intel :: proc(b: ^Builder, result_type: Type_Ref, op1: Id) -> Id

  // Append the SPIR-V instruction `OpSubgroupBlockWriteINTEL` to builder `b`.
  subgroup_block_write_intel :: proc(b: ^Builder, op1: Id, op2: Id)

  // Append the SPIR-V instruction `OpSubgroupFirstInvocationKHR` to builder `b`. Returns the new result ID for use as an operand in subsequent instructions.
  subgroup_first_invocation_khr :: proc(b: ^Builder, result_type: Type_Ref, op1: Id) -> Id

  // Append the SPIR-V instruction `OpSubgroupImageBlockReadINTEL` to builder `b`. Returns the new result ID for use as an operand in subsequent instructions.
  subgroup_image_block_read_intel :: proc(b: ^Builder, result_type: Type_Ref, op1: Id, op2: Id) -> Id

  // Append the SPIR-V instruction `OpSubgroupImageBlockWriteINTEL` to builder `b`.
  subgroup_image_block_write_intel :: proc(b: ^Builder, op1: Id, op2: Id, op3: Id)

  // Append the SPIR-V instruction `OpSubgroupImageMediaBlockReadINTEL` to builder `b`. Returns the new result ID for use as an operand in subsequent instructions.
  subgroup_image_media_block_read_intel :: proc(b: ^Builder, result_type: Type_Ref, op1: Id, op2: Id, op3: Id, op4: Id) -> Id

  // Append the SPIR-V instruction `OpSubgroupImageMediaBlockWriteINTEL` to builder `b`.
  subgroup_image_media_block_write_intel :: proc(b: ^Builder, op1: Id, op2: Id, op3: Id, op4: Id, op5: Id)

  // Append the SPIR-V instruction `OpSubgroupMatrixMultiplyAccumulateINTEL` to builder `b`. Returns the new result ID for use as an operand in subsequent instructions.
  subgroup_matrix_multiply_accumulate_intel :: proc(b: ^Builder, result_type: Type_Ref, op1: Id, op2: Id, op3: Id, op4: Id, op5: Maybe(Matrix_Multiply_Accumulate_Operands)) -> Id

  // Append the SPIR-V instruction `OpSubgroupReadInvocationKHR` to builder `b`. Returns the new result ID for use as an operand in subsequent instructions.
  subgroup_read_invocation_khr :: proc(b: ^Builder, result_type: Type_Ref, op1: Id, op2: Id) -> Id

  // Append the SPIR-V instruction `OpSubgroupShuffleDownINTEL` to builder `b`. Returns the new result ID for use as an operand in subsequent instructions.
  subgroup_shuffle_down_intel :: proc(b: ^Builder, result_type: Type_Ref, op1: Id, op2: Id, op3: Id) -> Id

  // Append the SPIR-V instruction `OpSubgroupShuffleINTEL` to builder `b`. Returns the new result ID for use as an operand in subsequent instructions.
  subgroup_shuffle_intel :: proc(b: ^Builder, result_type: Type_Ref, op1: Id, op2: Id) -> Id

  // Append the SPIR-V instruction `OpSubgroupShuffleUpINTEL` to builder `b`. Returns the new result ID for use as an operand in subsequent instructions.
  subgroup_shuffle_up_intel :: proc(b: ^Builder, result_type: Type_Ref, op1: Id, op2: Id, op3: Id) -> Id

  // Append the SPIR-V instruction `OpSubgroupShuffleXorINTEL` to builder `b`. Returns the new result ID for use as an operand in subsequent instructions.
  subgroup_shuffle_xor_intel :: proc(b: ^Builder, result_type: Type_Ref, op1: Id, op2: Id) -> Id

  // Append the SPIR-V instruction `OpSwitch` to builder `b`.
  switch_ :: proc(b: ^Builder, op1: Id, op2: Id, op3: []Pair_Lit_Id)

  // Detach the accumulated operations as a block body (and reset for the next block).
  take_block :: proc(b: ^Builder, label: Id) -> Block

  // Append the SPIR-V instruction `OpTaskSequenceAsyncALTERA` to builder `b`.
  task_sequence_async_altera :: proc(b: ^Builder, op1: Id, op2: []Id)

  // Append the SPIR-V instruction `OpTaskSequenceCreateALTERA` to builder `b`. Returns the new result ID for use as an operand in subsequent instructions.
  task_sequence_create_altera :: proc(b: ^Builder, result_type: Type_Ref, op1: Id, op2: i64, op3: i64, op4: i64, op5: i64) -> Id

  // Append the SPIR-V instruction `OpTaskSequenceGetALTERA` to builder `b`. Returns the new result ID for use as an operand in subsequent instructions.
  task_sequence_get_altera :: proc(b: ^Builder, result_type: Type_Ref, op1: Id) -> Id

  // Append the SPIR-V instruction `OpTaskSequenceReleaseALTERA` to builder `b`.
  task_sequence_release_altera :: proc(b: ^Builder, op1: Id)

  // Append the SPIR-V instruction `OpTensorLayoutSetBlockSizeNV` to builder `b`. Returns the new result ID for use as an operand in subsequent instructions.
  tensor_layout_set_block_size_nv :: proc(b: ^Builder, result_type: Type_Ref, op1: Id, op2: []Id) -> Id

  // Append the SPIR-V instruction `OpTensorLayoutSetClampValueNV` to builder `b`. Returns the new result ID for use as an operand in subsequent instructions.
  tensor_layout_set_clamp_value_nv :: proc(b: ^Builder, result_type: Type_Ref, op1: Id, op2: Id) -> Id

  // Append the SPIR-V instruction `OpTensorLayoutSetDimensionNV` to builder `b`. Returns the new result ID for use as an operand in subsequent instructions.
  tensor_layout_set_dimension_nv :: proc(b: ^Builder, result_type: Type_Ref, op1: Id, op2: []Id) -> Id

  // Append the SPIR-V instruction `OpTensorLayoutSetStrideNV` to builder `b`. Returns the new result ID for use as an operand in subsequent instructions.
  tensor_layout_set_stride_nv :: proc(b: ^Builder, result_type: Type_Ref, op1: Id, op2: []Id) -> Id

  // Append the SPIR-V instruction `OpTensorLayoutSliceNV` to builder `b`. Returns the new result ID for use as an operand in subsequent instructions.
  tensor_layout_slice_nv :: proc(b: ^Builder, result_type: Type_Ref, op1: Id, op2: []Id) -> Id

  // Append the SPIR-V instruction `OpTensorQuerySizeARM` to builder `b`. Returns the new result ID for use as an operand in subsequent instructions.
  tensor_query_size_arm :: proc(b: ^Builder, result_type: Type_Ref, op1: Id, op2: Id) -> Id

  // Append the SPIR-V instruction `OpTensorReadARM` to builder `b`. Returns the new result ID for use as an operand in subsequent instructions.
  tensor_read_arm :: proc(b: ^Builder, result_type: Type_Ref, op1: Id, op2: Id, op3: Maybe(Tensor_Operands)) -> Id

  // Append the SPIR-V instruction `OpTensorViewSetClipNV` to builder `b`. Returns the new result ID for use as an operand in subsequent instructions.
  tensor_view_set_clip_nv :: proc(b: ^Builder, result_type: Type_Ref, op1: Id, op2: Id, op3: Id, op4: Id, op5: Id) -> Id

  // Append the SPIR-V instruction `OpTensorViewSetDimensionNV` to builder `b`. Returns the new result ID for use as an operand in subsequent instructions.
  tensor_view_set_dimension_nv :: proc(b: ^Builder, result_type: Type_Ref, op1: Id, op2: []Id) -> Id

  // Append the SPIR-V instruction `OpTensorViewSetStrideNV` to builder `b`. Returns the new result ID for use as an operand in subsequent instructions.
  tensor_view_set_stride_nv :: proc(b: ^Builder, result_type: Type_Ref, op1: Id, op2: []Id) -> Id

  // Append the SPIR-V instruction `OpTensorWriteARM` to builder `b`.
  tensor_write_arm :: proc(b: ^Builder, op1: Id, op2: Id, op3: Id, op4: Maybe(Tensor_Operands))

  // Append the SPIR-V instruction `OpTerminateInvocation` to builder `b`.
  terminate_invocation :: proc(b: ^Builder)

  // Append the SPIR-V instruction `OpTerminateRayKHR` to builder `b`.
  terminate_ray_khr :: proc(b: ^Builder)

  // Append the SPIR-V instruction `OpTerminateRayNV` to builder `b`.
  terminate_ray_nv :: proc(b: ^Builder)

  // Append the SPIR-V instruction `OpTraceMotionNV` to builder `b`.
  trace_motion_nv :: proc(b: ^Builder, op1: Id, op2: Id, op3: Id, op4: Id, op5: Id, op6: Id, op7: Id, op8: Id, op9: Id, op10: Id, op11: Id, op12: Id)

  // Append the SPIR-V instruction `OpTraceNV` to builder `b`.
  trace_nv :: proc(b: ^Builder, op1: Id, op2: Id, op3: Id, op4: Id, op5: Id, op6: Id, op7: Id, op8: Id, op9: Id, op10: Id, op11: Id)

  // Append the SPIR-V instruction `OpTraceRayKHR` to builder `b`.
  trace_ray_khr :: proc(b: ^Builder, op1: Id, op2: Id, op3: Id, op4: Id, op5: Id, op6: Id, op7: Id, op8: Id, op9: Id, op10: Id, op11: Id)

  // Append the SPIR-V instruction `OpTraceRayMotionNV` to builder `b`.
  trace_ray_motion_nv :: proc(b: ^Builder, op1: Id, op2: Id, op3: Id, op4: Id, op5: Id, op6: Id, op7: Id, op8: Id, op9: Id, op10: Id, op11: Id, op12: Id)

  // Append the SPIR-V instruction `OpTranspose` to builder `b`. Returns the new result ID for use as an operand in subsequent instructions.
  transpose :: proc(b: ^Builder, result_type: Type_Ref, op1: Id) -> Id

  // Append the SPIR-V instruction `OpTypeAccelerationStructureKHR` to builder `b`. Returns the new result ID for use as an operand in subsequent instructions.
  type_acceleration_structure_khr :: proc(b: ^Builder) -> Id

  // Append the SPIR-V instruction `OpTypeArray` to builder `b`. Returns the new result ID for use as an operand in subsequent instructions.
  type_array_ :: proc(b: ^Builder, op1: Id, op2: Id) -> Id

  // Append the SPIR-V instruction `OpTypeAvcImeDualReferenceStreaminINTEL` to builder `b`. Returns the new result ID for use as an operand in subsequent instructions.
  type_avc_ime_dual_reference_streamin_intel :: proc(b: ^Builder) -> Id

  // Append the SPIR-V instruction `OpTypeAvcImePayloadINTEL` to builder `b`. Returns the new result ID for use as an operand in subsequent instructions.
  type_avc_ime_payload_intel :: proc(b: ^Builder) -> Id

  // Append the SPIR-V instruction `OpTypeAvcImeResultDualReferenceStreamoutINTEL` to builder `b`. Returns the new result ID for use as an operand in subsequent instructions.
  type_avc_ime_result_dual_reference_streamout_intel :: proc(b: ^Builder) -> Id

  // Append the SPIR-V instruction `OpTypeAvcImeResultINTEL` to builder `b`. Returns the new result ID for use as an operand in subsequent instructions.
  type_avc_ime_result_intel :: proc(b: ^Builder) -> Id

  // Append the SPIR-V instruction `OpTypeAvcImeResultSingleReferenceStreamoutINTEL` to builder `b`. Returns the new result ID for use as an operand in subsequent instructions.
  type_avc_ime_result_single_reference_streamout_intel :: proc(b: ^Builder) -> Id

  // Append the SPIR-V instruction `OpTypeAvcImeSingleReferenceStreaminINTEL` to builder `b`. Returns the new result ID for use as an operand in subsequent instructions.
  type_avc_ime_single_reference_streamin_intel :: proc(b: ^Builder) -> Id

  // Append the SPIR-V instruction `OpTypeAvcMcePayloadINTEL` to builder `b`. Returns the new result ID for use as an operand in subsequent instructions.
  type_avc_mce_payload_intel :: proc(b: ^Builder) -> Id

  // Append the SPIR-V instruction `OpTypeAvcMceResultINTEL` to builder `b`. Returns the new result ID for use as an operand in subsequent instructions.
  type_avc_mce_result_intel :: proc(b: ^Builder) -> Id

  // Append the SPIR-V instruction `OpTypeAvcRefPayloadINTEL` to builder `b`. Returns the new result ID for use as an operand in subsequent instructions.
  type_avc_ref_payload_intel :: proc(b: ^Builder) -> Id

  // Append the SPIR-V instruction `OpTypeAvcRefResultINTEL` to builder `b`. Returns the new result ID for use as an operand in subsequent instructions.
  type_avc_ref_result_intel :: proc(b: ^Builder) -> Id

  // Append the SPIR-V instruction `OpTypeAvcSicPayloadINTEL` to builder `b`. Returns the new result ID for use as an operand in subsequent instructions.
  type_avc_sic_payload_intel :: proc(b: ^Builder) -> Id

  // Append the SPIR-V instruction `OpTypeAvcSicResultINTEL` to builder `b`. Returns the new result ID for use as an operand in subsequent instructions.
  type_avc_sic_result_intel :: proc(b: ^Builder) -> Id

  // Append the SPIR-V instruction `OpTypeBool` to builder `b`. Returns the new result ID for use as an operand in subsequent instructions.
  type_bool_ :: proc(b: ^Builder) -> Id

  // Append the SPIR-V instruction `OpTypeBufferEXT` to builder `b`. Returns the new result ID for use as an operand in subsequent instructions.
  type_buffer_ext :: proc(b: ^Builder, op1: Storage_Class) -> Id

  // Append the SPIR-V instruction `OpTypeBufferSurfaceINTEL` to builder `b`. Returns the new result ID for use as an operand in subsequent instructions.
  type_buffer_surface_intel :: proc(b: ^Builder, op1: Access_Qualifier) -> Id

  // Append the SPIR-V instruction `OpTypeCooperativeMatrixKHR` to builder `b`. Returns the new result ID for use as an operand in subsequent instructions.
  type_cooperative_matrix_khr :: proc(b: ^Builder, op1: Id, op2: Id, op3: Id, op4: Id, op5: Id) -> Id

  // Append the SPIR-V instruction `OpTypeCooperativeMatrixNV` to builder `b`. Returns the new result ID for use as an operand in subsequent instructions.
  type_cooperative_matrix_nv :: proc(b: ^Builder, op1: Id, op2: Id, op3: Id, op4: Id) -> Id

  // Append the SPIR-V instruction `OpTypeDeviceEvent` to builder `b`. Returns the new result ID for use as an operand in subsequent instructions.
  type_device_event :: proc(b: ^Builder) -> Id

  // Append the SPIR-V instruction `OpTypeEvent` to builder `b`. Returns the new result ID for use as an operand in subsequent instructions.
  type_event :: proc(b: ^Builder) -> Id

  // Append the SPIR-V instruction `OpTypeFloat` to builder `b`. Returns the new result ID for use as an operand in subsequent instructions.
  type_float_ :: proc(b: ^Builder, op1: i64, op2: Maybe(FP_Encoding)) -> Id

  // Append the SPIR-V instruction `OpTypeForwardPointer` to builder `b`.
  type_forward_pointer :: proc(b: ^Builder, op1: Id, op2: Storage_Class)

  // Append the SPIR-V instruction `OpTypeFunction` to builder `b`. Returns the new result ID for use as an operand in subsequent instructions.
  type_function :: proc(b: ^Builder, op1: Id, op2: []Id) -> Id

  // Append the SPIR-V instruction `OpTypeGraphARM` to builder `b`. Returns the new result ID for use as an operand in subsequent instructions.
  type_graph_arm :: proc(b: ^Builder, op1: i64, op2: []Id) -> Id

  // Append the SPIR-V instruction `OpTypeHitObjectEXT` to builder `b`. Returns the new result ID for use as an operand in subsequent instructions.
  type_hit_object_ext :: proc(b: ^Builder) -> Id

  // Append the SPIR-V instruction `OpTypeHitObjectNV` to builder `b`. Returns the new result ID for use as an operand in subsequent instructions.
  type_hit_object_nv :: proc(b: ^Builder) -> Id

  // Append the SPIR-V instruction `OpTypeImage` to builder `b`. Returns the new result ID for use as an operand in subsequent instructions.
  type_image :: proc(b: ^Builder, op1: Id, op2: Dim, op3: i64, op4: i64, op5: i64, op6: i64, op7: Image_Format, op8: Maybe(Access_Qualifier)) -> Id

  // Append the SPIR-V instruction `OpTypeInt` to builder `b`. Returns the new result ID for use as an operand in subsequent instructions.
  type_int_ :: proc(b: ^Builder, op1: i64, op2: i64) -> Id

  // Append the SPIR-V instruction `OpTypeMatrix` to builder `b`. Returns the new result ID for use as an operand in subsequent instructions.
  type_matrix :: proc(b: ^Builder, op1: Id, op2: i64) -> Id

  // Append the SPIR-V instruction `OpTypeNamedBarrier` to builder `b`. Returns the new result ID for use as an operand in subsequent instructions.
  type_named_barrier :: proc(b: ^Builder) -> Id

  // Append the SPIR-V instruction `OpTypeNodePayloadArrayAMDX` to builder `b`. Returns the new result ID for use as an operand in subsequent instructions.
  type_node_payload_array_amdx :: proc(b: ^Builder, op1: Id) -> Id

  // Append the SPIR-V instruction `OpTypeOpaque` to builder `b`. Returns the new result ID for use as an operand in subsequent instructions.
  type_opaque :: proc(b: ^Builder, op1: string) -> Id

  // Append the SPIR-V instruction `OpTypePipe` to builder `b`. Returns the new result ID for use as an operand in subsequent instructions.
  type_pipe :: proc(b: ^Builder, op1: Access_Qualifier) -> Id

  // Append the SPIR-V instruction `OpTypePipeStorage` to builder `b`. Returns the new result ID for use as an operand in subsequent instructions.
  type_pipe_storage :: proc(b: ^Builder) -> Id

  // Append the SPIR-V instruction `OpTypePointer` to builder `b`. Returns the new result ID for use as an operand in subsequent instructions.
  type_pointer_ :: proc(b: ^Builder, op1: Storage_Class, op2: Id) -> Id

  // Append the SPIR-V instruction `OpTypeQueue` to builder `b`. Returns the new result ID for use as an operand in subsequent instructions.
  type_queue :: proc(b: ^Builder) -> Id

  // Append the SPIR-V instruction `OpTypeRayQueryKHR` to builder `b`. Returns the new result ID for use as an operand in subsequent instructions.
  type_ray_query_khr :: proc(b: ^Builder) -> Id

  // Append the SPIR-V instruction `OpTypeReserveId` to builder `b`. Returns the new result ID for use as an operand in subsequent instructions.
  type_reserve_id :: proc(b: ^Builder) -> Id

  // Append the SPIR-V instruction `OpTypeRuntimeArray` to builder `b`. Returns the new result ID for use as an operand in subsequent instructions.
  type_runtime_array :: proc(b: ^Builder, op1: Id) -> Id

  // Append the SPIR-V instruction `OpTypeSampledImage` to builder `b`. Returns the new result ID for use as an operand in subsequent instructions.
  type_sampled_image :: proc(b: ^Builder, op1: Id) -> Id

  // Append the SPIR-V instruction `OpTypeSampler` to builder `b`. Returns the new result ID for use as an operand in subsequent instructions.
  type_sampler :: proc(b: ^Builder) -> Id

  // Append the SPIR-V instruction `OpTypeStruct` to builder `b`. Returns the new result ID for use as an operand in subsequent instructions.
  type_struct :: proc(b: ^Builder, op1: []Id) -> Id

  // Append the SPIR-V instruction `OpTypeStructContinuedINTEL` to builder `b`.
  type_struct_continued_intel :: proc(b: ^Builder, op1: []Id)

  // Append the SPIR-V instruction `OpTypeTaskSequenceALTERA` to builder `b`. Returns the new result ID for use as an operand in subsequent instructions.
  type_task_sequence_altera :: proc(b: ^Builder) -> Id

  // Append the SPIR-V instruction `OpTypeTensorARM` to builder `b`. Returns the new result ID for use as an operand in subsequent instructions.
  type_tensor_arm :: proc(b: ^Builder, op1: Id, op2: Maybe(Id), op3: Maybe(Id)) -> Id

  // Append the SPIR-V instruction `OpTypeTensorLayoutNV` to builder `b`. Returns the new result ID for use as an operand in subsequent instructions.
  type_tensor_layout_nv :: proc(b: ^Builder, op1: Id, op2: Id) -> Id

  // Append the SPIR-V instruction `OpTypeTensorViewNV` to builder `b`. Returns the new result ID for use as an operand in subsequent instructions.
  type_tensor_view_nv :: proc(b: ^Builder, op1: Id, op2: Id, op3: []Id) -> Id

  // Append the SPIR-V instruction `OpTypeUntypedPointerKHR` to builder `b`. Returns the new result ID for use as an operand in subsequent instructions.
  type_untyped_pointer_khr :: proc(b: ^Builder, op1: Storage_Class) -> Id

  // Append the SPIR-V instruction `OpTypeVector` to builder `b`. Returns the new result ID for use as an operand in subsequent instructions.
  type_vector_ :: proc(b: ^Builder, op1: Id, op2: i64) -> Id

  // Append the SPIR-V instruction `OpTypeVectorIdEXT` to builder `b`. Returns the new result ID for use as an operand in subsequent instructions.
  type_vector_id_ext :: proc(b: ^Builder, op1: Id, op2: Id) -> Id

  // Append the SPIR-V instruction `OpTypeVmeImageINTEL` to builder `b`. Returns the new result ID for use as an operand in subsequent instructions.
  type_vme_image_intel :: proc(b: ^Builder, op1: Id) -> Id

  // Append the SPIR-V instruction `OpTypeVoid` to builder `b`. Returns the new result ID for use as an operand in subsequent instructions.
  type_void_ :: proc(b: ^Builder) -> Id

  // Append the SPIR-V instruction `OpUAddSatINTEL` to builder `b`. Returns the new result ID for use as an operand in subsequent instructions.
  u_add_sat_intel :: proc(b: ^Builder, result_type: Type_Ref, op1: Id, op2: Id) -> Id

  // Append the SPIR-V instruction `OpUAverageINTEL` to builder `b`. Returns the new result ID for use as an operand in subsequent instructions.
  u_average_intel :: proc(b: ^Builder, result_type: Type_Ref, op1: Id, op2: Id) -> Id

  // Append the SPIR-V instruction `OpUAverageRoundedINTEL` to builder `b`. Returns the new result ID for use as an operand in subsequent instructions.
  u_average_rounded_intel :: proc(b: ^Builder, result_type: Type_Ref, op1: Id, op2: Id) -> Id

  // Append the SPIR-V instruction `OpUConvert` to builder `b`. Returns the new result ID for use as an operand in subsequent instructions.
  u_convert :: proc(b: ^Builder, result_type: Type_Ref, op1: Id) -> Id

  // Append the SPIR-V instruction `OpUCountLeadingZerosINTEL` to builder `b`. Returns the new result ID for use as an operand in subsequent instructions.
  u_count_leading_zeros_intel :: proc(b: ^Builder, result_type: Type_Ref, op1: Id) -> Id

  // Append the SPIR-V instruction `OpUCountTrailingZerosINTEL` to builder `b`. Returns the new result ID for use as an operand in subsequent instructions.
  u_count_trailing_zeros_intel :: proc(b: ^Builder, result_type: Type_Ref, op1: Id) -> Id

  // Append the SPIR-V instruction `OpUDiv` to builder `b`. Returns the new result ID for use as an operand in subsequent instructions.
  u_div :: proc(b: ^Builder, result_type: Type_Ref, op1: Id, op2: Id) -> Id

  // Append the SPIR-V instruction `OpUDot` to builder `b`. Returns the new result ID for use as an operand in subsequent instructions.
  u_dot :: proc(b: ^Builder, result_type: Type_Ref, op1: Id, op2: Id, op3: Maybe(Packed_Vector_Format)) -> Id

  // Append the SPIR-V instruction `OpUDotAccSat` to builder `b`. Returns the new result ID for use as an operand in subsequent instructions.
  u_dot_acc_sat :: proc(b: ^Builder, result_type: Type_Ref, op1: Id, op2: Id, op3: Id, op4: Maybe(Packed_Vector_Format)) -> Id

  // Append the SPIR-V instruction `OpUGreaterThan` to builder `b`. Returns the new result ID for use as an operand in subsequent instructions.
  u_greater_than :: proc(b: ^Builder, result_type: Type_Ref, op1: Id, op2: Id) -> Id

  // Append the SPIR-V instruction `OpUGreaterThanEqual` to builder `b`. Returns the new result ID for use as an operand in subsequent instructions.
  u_greater_than_equal :: proc(b: ^Builder, result_type: Type_Ref, op1: Id, op2: Id) -> Id

  // Append the SPIR-V instruction `OpULessThan` to builder `b`. Returns the new result ID for use as an operand in subsequent instructions.
  u_less_than :: proc(b: ^Builder, result_type: Type_Ref, op1: Id, op2: Id) -> Id

  // Append the SPIR-V instruction `OpULessThanEqual` to builder `b`. Returns the new result ID for use as an operand in subsequent instructions.
  u_less_than_equal :: proc(b: ^Builder, result_type: Type_Ref, op1: Id, op2: Id) -> Id

  // Append the SPIR-V instruction `OpUMod` to builder `b`. Returns the new result ID for use as an operand in subsequent instructions.
  u_mod :: proc(b: ^Builder, result_type: Type_Ref, op1: Id, op2: Id) -> Id

  // Append the SPIR-V instruction `OpUMul32x16INTEL` to builder `b`. Returns the new result ID for use as an operand in subsequent instructions.
  u_mul32x16_intel :: proc(b: ^Builder, result_type: Type_Ref, op1: Id, op2: Id) -> Id

  // Append the SPIR-V instruction `OpUMulExtended` to builder `b`. Returns the new result ID for use as an operand in subsequent instructions.
  u_mul_extended :: proc(b: ^Builder, result_type: Type_Ref, op1: Id, op2: Id) -> Id

  // Append the SPIR-V instruction `OpUSubSatINTEL` to builder `b`. Returns the new result ID for use as an operand in subsequent instructions.
  u_sub_sat_intel :: proc(b: ^Builder, result_type: Type_Ref, op1: Id, op2: Id) -> Id

  // Append the SPIR-V instruction `OpUndef` to builder `b`. Returns the new result ID for use as an operand in subsequent instructions.
  undef :: proc(b: ^Builder, result_type: Type_Ref) -> Id

  // Append the SPIR-V instruction `OpUnordered` to builder `b`. Returns the new result ID for use as an operand in subsequent instructions.
  unordered :: proc(b: ^Builder, result_type: Type_Ref, op1: Id, op2: Id) -> Id

  // Append the SPIR-V instruction `OpUnreachable` to builder `b`.
  unreachable :: proc(b: ^Builder)

  // Append the SPIR-V instruction `OpUntypedAccessChainKHR` to builder `b`. Returns the new result ID for use as an operand in subsequent instructions.
  untyped_access_chain_khr :: proc(b: ^Builder, result_type: Type_Ref, op1: Id, op2: Id, op3: []Id) -> Id

  // Append the SPIR-V instruction `OpUntypedArrayLengthKHR` to builder `b`. Returns the new result ID for use as an operand in subsequent instructions.
  untyped_array_length_khr :: proc(b: ^Builder, result_type: Type_Ref, op1: Id, op2: Id, op3: i64) -> Id

  // Append the SPIR-V instruction `OpUntypedGroupAsyncCopyKHR` to builder `b`. Returns the new result ID for use as an operand in subsequent instructions.
  untyped_group_async_copy_khr :: proc(b: ^Builder, result_type: Type_Ref, op1: Id, op2: Id, op3: Id, op4: Id, op5: Id, op6: Id, op7: Id, op8: Maybe(Memory_Access), op9: Maybe(Memory_Access)) -> Id

  // Append the SPIR-V instruction `OpUntypedImageTexelPointerEXT` to builder `b`. Returns the new result ID for use as an operand in subsequent instructions.
  untyped_image_texel_pointer_ext :: proc(b: ^Builder, result_type: Type_Ref, op1: Id, op2: Id, op3: Id, op4: Id) -> Id

  // Append the SPIR-V instruction `OpUntypedInBoundsAccessChainKHR` to builder `b`. Returns the new result ID for use as an operand in subsequent instructions.
  untyped_in_bounds_access_chain_khr :: proc(b: ^Builder, result_type: Type_Ref, op1: Id, op2: Id, op3: []Id) -> Id

  // Append the SPIR-V instruction `OpUntypedInBoundsPtrAccessChainKHR` to builder `b`. Returns the new result ID for use as an operand in subsequent instructions.
  untyped_in_bounds_ptr_access_chain_khr :: proc(b: ^Builder, result_type: Type_Ref, op1: Id, op2: Id, op3: Id, op4: []Id) -> Id

  // Append the SPIR-V instruction `OpUntypedPrefetchKHR` to builder `b`.
  untyped_prefetch_khr :: proc(b: ^Builder, op1: Id, op2: Id, op3: Maybe(Id), op4: Maybe(Id), op5: Maybe(Id))

  // Append the SPIR-V instruction `OpUntypedPtrAccessChainKHR` to builder `b`. Returns the new result ID for use as an operand in subsequent instructions.
  untyped_ptr_access_chain_khr :: proc(b: ^Builder, result_type: Type_Ref, op1: Id, op2: Id, op3: Id, op4: []Id) -> Id

  // Append the SPIR-V instruction `OpUntypedVariableKHR` to builder `b`. Returns the new result ID for use as an operand in subsequent instructions.
  untyped_variable_khr :: proc(b: ^Builder, result_type: Type_Ref, op1: Storage_Class, op2: Maybe(Id), op3: Maybe(Id)) -> Id

  // Append the SPIR-V instruction `OpUntypedVariableLengthArrayINTEL` to builder `b`. Returns the new result ID for use as an operand in subsequent instructions.
  untyped_variable_length_array_intel :: proc(b: ^Builder, result_type: Type_Ref, op1: Id, op2: Id) -> Id

  // Append the SPIR-V instruction `OpVariable` to builder `b`. Returns the new result ID for use as an operand in subsequent instructions.
  variable :: proc(b: ^Builder, result_type: Type_Ref, op1: Storage_Class, op2: Maybe(Id)) -> Id

  // Append the SPIR-V instruction `OpVariableLengthArrayINTEL` to builder `b`. Returns the new result ID for use as an operand in subsequent instructions.
  variable_length_array_intel :: proc(b: ^Builder, result_type: Type_Ref, op1: Id) -> Id

  // Append the SPIR-V instruction `OpVectorExtractDynamic` to builder `b`. Returns the new result ID for use as an operand in subsequent instructions.
  vector_extract_dynamic :: proc(b: ^Builder, result_type: Type_Ref, op1: Id, op2: Id) -> Id

  // Append the SPIR-V instruction `OpVectorInsertDynamic` to builder `b`. Returns the new result ID for use as an operand in subsequent instructions.
  vector_insert_dynamic :: proc(b: ^Builder, result_type: Type_Ref, op1: Id, op2: Id, op3: Id) -> Id

  // Append the SPIR-V instruction `OpVectorShuffle` to builder `b`. Returns the new result ID for use as an operand in subsequent instructions.
  vector_shuffle :: proc(b: ^Builder, result_type: Type_Ref, op1: Id, op2: Id, op3: []i64) -> Id

  // Append the SPIR-V instruction `OpVectorTimesMatrix` to builder `b`. Returns the new result ID for use as an operand in subsequent instructions.
  vector_times_matrix :: proc(b: ^Builder, result_type: Type_Ref, op1: Id, op2: Id) -> Id

  // Append the SPIR-V instruction `OpVectorTimesScalar` to builder `b`. Returns the new result ID for use as an operand in subsequent instructions.
  vector_times_scalar :: proc(b: ^Builder, result_type: Type_Ref, op1: Id, op2: Id) -> Id

  // Append the SPIR-V instruction `OpVmeImageINTEL` to builder `b`. Returns the new result ID for use as an operand in subsequent instructions.
  vme_image_intel :: proc(b: ^Builder, result_type: Type_Ref, op1: Id, op2: Id) -> Id

  // Append the SPIR-V instruction `OpWritePackedPrimitiveIndices4x8NV` to builder `b`.
  write_packed_primitive_indices4x8_nv :: proc(b: ^Builder, op1: Id, op2: Id)

  // Append the SPIR-V instruction `OpWritePipe` to builder `b`. Returns the new result ID for use as an operand in subsequent instructions.
  write_pipe :: proc(b: ^Builder, result_type: Type_Ref, op1: Id, op2: Id, op3: Id, op4: Id) -> Id

  // Append the SPIR-V instruction `OpWritePipeBlockingALTERA` to builder `b`.
  write_pipe_blocking_altera :: proc(b: ^Builder, op1: Id, op2: Id, op3: Id, op4: Id)

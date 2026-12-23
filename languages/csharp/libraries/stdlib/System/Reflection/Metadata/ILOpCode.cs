using System.Reflection.Metadata;

/// <summary>Use `ILOpCode` from `System.Reflection.Metadata.ILOpCode`.</summary>
public enum ILOpCode {

  /// <summary>Read `ILOpCode.Nop` as a `ILOpCode` value.</summary>
  Nop,

  /// <summary>Read `ILOpCode.Break` as a `ILOpCode` value.</summary>
  Break,

  /// <summary>Read `ILOpCode.Ldarg_0` as a `ILOpCode` value.</summary>
  Ldarg_0,

  /// <summary>Read `ILOpCode.Ldarg_1` as a `ILOpCode` value.</summary>
  Ldarg_1,

  /// <summary>Read `ILOpCode.Ldarg_2` as a `ILOpCode` value.</summary>
  Ldarg_2,

  /// <summary>Read `ILOpCode.Ldarg_3` as a `ILOpCode` value.</summary>
  Ldarg_3,

  /// <summary>Read `ILOpCode.Ldloc_0` as a `ILOpCode` value.</summary>
  Ldloc_0,

  /// <summary>Read `ILOpCode.Ldloc_1` as a `ILOpCode` value.</summary>
  Ldloc_1,

  /// <summary>Read `ILOpCode.Ldloc_2` as a `ILOpCode` value.</summary>
  Ldloc_2,

  /// <summary>Read `ILOpCode.Ldloc_3` as a `ILOpCode` value.</summary>
  Ldloc_3,

  /// <summary>Read `ILOpCode.Stloc_0` as a `ILOpCode` value.</summary>
  Stloc_0,

  /// <summary>Read `ILOpCode.Stloc_1` as a `ILOpCode` value.</summary>
  Stloc_1,

  /// <summary>Read `ILOpCode.Stloc_2` as a `ILOpCode` value.</summary>
  Stloc_2,

  /// <summary>Read `ILOpCode.Stloc_3` as a `ILOpCode` value.</summary>
  Stloc_3,

  /// <summary>Read `ILOpCode.Ldarg_s` as a `ILOpCode` value.</summary>
  Ldarg_s,

  /// <summary>Read `ILOpCode.Ldarga_s` as a `ILOpCode` value.</summary>
  Ldarga_s,

  /// <summary>Read `ILOpCode.Starg_s` as a `ILOpCode` value.</summary>
  Starg_s,

  /// <summary>Read `ILOpCode.Ldloc_s` as a `ILOpCode` value.</summary>
  Ldloc_s,

  /// <summary>Read `ILOpCode.Ldloca_s` as a `ILOpCode` value.</summary>
  Ldloca_s,

  /// <summary>Read `ILOpCode.Stloc_s` as a `ILOpCode` value.</summary>
  Stloc_s,

  /// <summary>Read `ILOpCode.Ldnull` as a `ILOpCode` value.</summary>
  Ldnull,

  /// <summary>Read `ILOpCode.Ldc_i4_m1` as a `ILOpCode` value.</summary>
  Ldc_i4_m1,

  /// <summary>Read `ILOpCode.Ldc_i4_0` as a `ILOpCode` value.</summary>
  Ldc_i4_0,

  /// <summary>Read `ILOpCode.Ldc_i4_1` as a `ILOpCode` value.</summary>
  Ldc_i4_1,

  /// <summary>Read `ILOpCode.Ldc_i4_2` as a `ILOpCode` value.</summary>
  Ldc_i4_2,

  /// <summary>Read `ILOpCode.Ldc_i4_3` as a `ILOpCode` value.</summary>
  Ldc_i4_3,

  /// <summary>Read `ILOpCode.Ldc_i4_4` as a `ILOpCode` value.</summary>
  Ldc_i4_4,

  /// <summary>Read `ILOpCode.Ldc_i4_5` as a `ILOpCode` value.</summary>
  Ldc_i4_5,

  /// <summary>Read `ILOpCode.Ldc_i4_6` as a `ILOpCode` value.</summary>
  Ldc_i4_6,

  /// <summary>Read `ILOpCode.Ldc_i4_7` as a `ILOpCode` value.</summary>
  Ldc_i4_7,

  /// <summary>Read `ILOpCode.Ldc_i4_8` as a `ILOpCode` value.</summary>
  Ldc_i4_8,

  /// <summary>Read `ILOpCode.Ldc_i4_s` as a `ILOpCode` value.</summary>
  Ldc_i4_s,

  /// <summary>Read `ILOpCode.Ldc_i4` as a `ILOpCode` value.</summary>
  Ldc_i4,

  /// <summary>Read `ILOpCode.Ldc_i8` as a `ILOpCode` value.</summary>
  Ldc_i8,

  /// <summary>Read `ILOpCode.Ldc_r4` as a `ILOpCode` value.</summary>
  Ldc_r4,

  /// <summary>Read `ILOpCode.Ldc_r8` as a `ILOpCode` value.</summary>
  Ldc_r8,

  /// <summary>Read `ILOpCode.Dup` as a `ILOpCode` value.</summary>
  Dup,

  /// <summary>Read `ILOpCode.Pop` as a `ILOpCode` value.</summary>
  Pop,

  /// <summary>Read `ILOpCode.Jmp` as a `ILOpCode` value.</summary>
  Jmp,

  /// <summary>Read `ILOpCode.Call` as a `ILOpCode` value.</summary>
  Call,

  /// <summary>Read `ILOpCode.Calli` as a `ILOpCode` value.</summary>
  Calli,

  /// <summary>Read `ILOpCode.Ret` as a `ILOpCode` value.</summary>
  Ret,

  /// <summary>Read `ILOpCode.Br_s` as a `ILOpCode` value.</summary>
  Br_s,

  /// <summary>Read `ILOpCode.Brfalse_s` as a `ILOpCode` value.</summary>
  Brfalse_s,

  /// <summary>Read `ILOpCode.Brtrue_s` as a `ILOpCode` value.</summary>
  Brtrue_s,

  /// <summary>Read `ILOpCode.Beq_s` as a `ILOpCode` value.</summary>
  Beq_s,

  /// <summary>Read `ILOpCode.Bge_s` as a `ILOpCode` value.</summary>
  Bge_s,

  /// <summary>Read `ILOpCode.Bgt_s` as a `ILOpCode` value.</summary>
  Bgt_s,

  /// <summary>Read `ILOpCode.Ble_s` as a `ILOpCode` value.</summary>
  Ble_s,

  /// <summary>Read `ILOpCode.Blt_s` as a `ILOpCode` value.</summary>
  Blt_s,

  /// <summary>Read `ILOpCode.Bne_un_s` as a `ILOpCode` value.</summary>
  Bne_un_s,

  /// <summary>Read `ILOpCode.Bge_un_s` as a `ILOpCode` value.</summary>
  Bge_un_s,

  /// <summary>Read `ILOpCode.Bgt_un_s` as a `ILOpCode` value.</summary>
  Bgt_un_s,

  /// <summary>Read `ILOpCode.Ble_un_s` as a `ILOpCode` value.</summary>
  Ble_un_s,

  /// <summary>Read `ILOpCode.Blt_un_s` as a `ILOpCode` value.</summary>
  Blt_un_s,

  /// <summary>Read `ILOpCode.Br` as a `ILOpCode` value.</summary>
  Br,

  /// <summary>Read `ILOpCode.Brfalse` as a `ILOpCode` value.</summary>
  Brfalse,

  /// <summary>Read `ILOpCode.Brtrue` as a `ILOpCode` value.</summary>
  Brtrue,

  /// <summary>Read `ILOpCode.Beq` as a `ILOpCode` value.</summary>
  Beq,

  /// <summary>Read `ILOpCode.Bge` as a `ILOpCode` value.</summary>
  Bge,

  /// <summary>Read `ILOpCode.Bgt` as a `ILOpCode` value.</summary>
  Bgt,

  /// <summary>Read `ILOpCode.Ble` as a `ILOpCode` value.</summary>
  Ble,

  /// <summary>Read `ILOpCode.Blt` as a `ILOpCode` value.</summary>
  Blt,

  /// <summary>Read `ILOpCode.Bne_un` as a `ILOpCode` value.</summary>
  Bne_un,

  /// <summary>Read `ILOpCode.Bge_un` as a `ILOpCode` value.</summary>
  Bge_un,

  /// <summary>Read `ILOpCode.Bgt_un` as a `ILOpCode` value.</summary>
  Bgt_un,

  /// <summary>Read `ILOpCode.Ble_un` as a `ILOpCode` value.</summary>
  Ble_un,

  /// <summary>Read `ILOpCode.Blt_un` as a `ILOpCode` value.</summary>
  Blt_un,

  /// <summary>Read `ILOpCode.Switch` as a `ILOpCode` value.</summary>
  Switch,

  /// <summary>Read `ILOpCode.Ldind_i1` as a `ILOpCode` value.</summary>
  Ldind_i1,

  /// <summary>Read `ILOpCode.Ldind_u1` as a `ILOpCode` value.</summary>
  Ldind_u1,

  /// <summary>Read `ILOpCode.Ldind_i2` as a `ILOpCode` value.</summary>
  Ldind_i2,

  /// <summary>Read `ILOpCode.Ldind_u2` as a `ILOpCode` value.</summary>
  Ldind_u2,

  /// <summary>Read `ILOpCode.Ldind_i4` as a `ILOpCode` value.</summary>
  Ldind_i4,

  /// <summary>Read `ILOpCode.Ldind_u4` as a `ILOpCode` value.</summary>
  Ldind_u4,

  /// <summary>Read `ILOpCode.Ldind_i8` as a `ILOpCode` value.</summary>
  Ldind_i8,

  /// <summary>Read `ILOpCode.Ldind_i` as a `ILOpCode` value.</summary>
  Ldind_i,

  /// <summary>Read `ILOpCode.Ldind_r4` as a `ILOpCode` value.</summary>
  Ldind_r4,

  /// <summary>Read `ILOpCode.Ldind_r8` as a `ILOpCode` value.</summary>
  Ldind_r8,

  /// <summary>Read `ILOpCode.Ldind_ref` as a `ILOpCode` value.</summary>
  Ldind_ref,

  /// <summary>Read `ILOpCode.Stind_ref` as a `ILOpCode` value.</summary>
  Stind_ref,

  /// <summary>Read `ILOpCode.Stind_i1` as a `ILOpCode` value.</summary>
  Stind_i1,

  /// <summary>Read `ILOpCode.Stind_i2` as a `ILOpCode` value.</summary>
  Stind_i2,

  /// <summary>Read `ILOpCode.Stind_i4` as a `ILOpCode` value.</summary>
  Stind_i4,

  /// <summary>Read `ILOpCode.Stind_i8` as a `ILOpCode` value.</summary>
  Stind_i8,

  /// <summary>Read `ILOpCode.Stind_r4` as a `ILOpCode` value.</summary>
  Stind_r4,

  /// <summary>Read `ILOpCode.Stind_r8` as a `ILOpCode` value.</summary>
  Stind_r8,

  /// <summary>Read `ILOpCode.Add` as a `ILOpCode` value.</summary>
  Add,

  /// <summary>Read `ILOpCode.Sub` as a `ILOpCode` value.</summary>
  Sub,

  /// <summary>Read `ILOpCode.Mul` as a `ILOpCode` value.</summary>
  Mul,

  /// <summary>Read `ILOpCode.Div` as a `ILOpCode` value.</summary>
  Div,

  /// <summary>Read `ILOpCode.Div_un` as a `ILOpCode` value.</summary>
  Div_un,

  /// <summary>Read `ILOpCode.Rem` as a `ILOpCode` value.</summary>
  Rem,

  /// <summary>Read `ILOpCode.Rem_un` as a `ILOpCode` value.</summary>
  Rem_un,

  /// <summary>Read `ILOpCode.And` as a `ILOpCode` value.</summary>
  And,

  /// <summary>Read `ILOpCode.Or` as a `ILOpCode` value.</summary>
  Or,

  /// <summary>Read `ILOpCode.Xor` as a `ILOpCode` value.</summary>
  Xor,

  /// <summary>Read `ILOpCode.Shl` as a `ILOpCode` value.</summary>
  Shl,

  /// <summary>Read `ILOpCode.Shr` as a `ILOpCode` value.</summary>
  Shr,

  /// <summary>Read `ILOpCode.Shr_un` as a `ILOpCode` value.</summary>
  Shr_un,

  /// <summary>Read `ILOpCode.Neg` as a `ILOpCode` value.</summary>
  Neg,

  /// <summary>Read `ILOpCode.Not` as a `ILOpCode` value.</summary>
  Not,

  /// <summary>Read `ILOpCode.Conv_i1` as a `ILOpCode` value.</summary>
  Conv_i1,

  /// <summary>Read `ILOpCode.Conv_i2` as a `ILOpCode` value.</summary>
  Conv_i2,

  /// <summary>Read `ILOpCode.Conv_i4` as a `ILOpCode` value.</summary>
  Conv_i4,

  /// <summary>Read `ILOpCode.Conv_i8` as a `ILOpCode` value.</summary>
  Conv_i8,

  /// <summary>Read `ILOpCode.Conv_r4` as a `ILOpCode` value.</summary>
  Conv_r4,

  /// <summary>Read `ILOpCode.Conv_r8` as a `ILOpCode` value.</summary>
  Conv_r8,

  /// <summary>Read `ILOpCode.Conv_u4` as a `ILOpCode` value.</summary>
  Conv_u4,

  /// <summary>Read `ILOpCode.Conv_u8` as a `ILOpCode` value.</summary>
  Conv_u8,

  /// <summary>Read `ILOpCode.Callvirt` as a `ILOpCode` value.</summary>
  Callvirt,

  /// <summary>Read `ILOpCode.Cpobj` as a `ILOpCode` value.</summary>
  Cpobj,

  /// <summary>Read `ILOpCode.Ldobj` as a `ILOpCode` value.</summary>
  Ldobj,

  /// <summary>Read `ILOpCode.Ldstr` as a `ILOpCode` value.</summary>
  Ldstr,

  /// <summary>Read `ILOpCode.Newobj` as a `ILOpCode` value.</summary>
  Newobj,

  /// <summary>Read `ILOpCode.Castclass` as a `ILOpCode` value.</summary>
  Castclass,

  /// <summary>Read `ILOpCode.Isinst` as a `ILOpCode` value.</summary>
  Isinst,

  /// <summary>Read `ILOpCode.Conv_r_un` as a `ILOpCode` value.</summary>
  Conv_r_un,

  /// <summary>Read `ILOpCode.Unbox` as a `ILOpCode` value.</summary>
  Unbox,

  /// <summary>Read `ILOpCode.Throw` as a `ILOpCode` value.</summary>
  Throw,

  /// <summary>Read `ILOpCode.Ldfld` as a `ILOpCode` value.</summary>
  Ldfld,

  /// <summary>Read `ILOpCode.Ldflda` as a `ILOpCode` value.</summary>
  Ldflda,

  /// <summary>Read `ILOpCode.Stfld` as a `ILOpCode` value.</summary>
  Stfld,

  /// <summary>Read `ILOpCode.Ldsfld` as a `ILOpCode` value.</summary>
  Ldsfld,

  /// <summary>Read `ILOpCode.Ldsflda` as a `ILOpCode` value.</summary>
  Ldsflda,

  /// <summary>Read `ILOpCode.Stsfld` as a `ILOpCode` value.</summary>
  Stsfld,

  /// <summary>Read `ILOpCode.Stobj` as a `ILOpCode` value.</summary>
  Stobj,

  /// <summary>Read `ILOpCode.Conv_ovf_i1_un` as a `ILOpCode` value.</summary>
  Conv_ovf_i1_un,

  /// <summary>Read `ILOpCode.Conv_ovf_i2_un` as a `ILOpCode` value.</summary>
  Conv_ovf_i2_un,

  /// <summary>Read `ILOpCode.Conv_ovf_i4_un` as a `ILOpCode` value.</summary>
  Conv_ovf_i4_un,

  /// <summary>Read `ILOpCode.Conv_ovf_i8_un` as a `ILOpCode` value.</summary>
  Conv_ovf_i8_un,

  /// <summary>Read `ILOpCode.Conv_ovf_u1_un` as a `ILOpCode` value.</summary>
  Conv_ovf_u1_un,

  /// <summary>Read `ILOpCode.Conv_ovf_u2_un` as a `ILOpCode` value.</summary>
  Conv_ovf_u2_un,

  /// <summary>Read `ILOpCode.Conv_ovf_u4_un` as a `ILOpCode` value.</summary>
  Conv_ovf_u4_un,

  /// <summary>Read `ILOpCode.Conv_ovf_u8_un` as a `ILOpCode` value.</summary>
  Conv_ovf_u8_un,

  /// <summary>Read `ILOpCode.Conv_ovf_i_un` as a `ILOpCode` value.</summary>
  Conv_ovf_i_un,

  /// <summary>Read `ILOpCode.Conv_ovf_u_un` as a `ILOpCode` value.</summary>
  Conv_ovf_u_un,

  /// <summary>Read `ILOpCode.Box` as a `ILOpCode` value.</summary>
  Box,

  /// <summary>Read `ILOpCode.Newarr` as a `ILOpCode` value.</summary>
  Newarr,

  /// <summary>Read `ILOpCode.Ldlen` as a `ILOpCode` value.</summary>
  Ldlen,

  /// <summary>Read `ILOpCode.Ldelema` as a `ILOpCode` value.</summary>
  Ldelema,

  /// <summary>Read `ILOpCode.Ldelem_i1` as a `ILOpCode` value.</summary>
  Ldelem_i1,

  /// <summary>Read `ILOpCode.Ldelem_u1` as a `ILOpCode` value.</summary>
  Ldelem_u1,

  /// <summary>Read `ILOpCode.Ldelem_i2` as a `ILOpCode` value.</summary>
  Ldelem_i2,

  /// <summary>Read `ILOpCode.Ldelem_u2` as a `ILOpCode` value.</summary>
  Ldelem_u2,

  /// <summary>Read `ILOpCode.Ldelem_i4` as a `ILOpCode` value.</summary>
  Ldelem_i4,

  /// <summary>Read `ILOpCode.Ldelem_u4` as a `ILOpCode` value.</summary>
  Ldelem_u4,

  /// <summary>Read `ILOpCode.Ldelem_i8` as a `ILOpCode` value.</summary>
  Ldelem_i8,

  /// <summary>Read `ILOpCode.Ldelem_i` as a `ILOpCode` value.</summary>
  Ldelem_i,

  /// <summary>Read `ILOpCode.Ldelem_r4` as a `ILOpCode` value.</summary>
  Ldelem_r4,

  /// <summary>Read `ILOpCode.Ldelem_r8` as a `ILOpCode` value.</summary>
  Ldelem_r8,

  /// <summary>Read `ILOpCode.Ldelem_ref` as a `ILOpCode` value.</summary>
  Ldelem_ref,

  /// <summary>Read `ILOpCode.Stelem_i` as a `ILOpCode` value.</summary>
  Stelem_i,

  /// <summary>Read `ILOpCode.Stelem_i1` as a `ILOpCode` value.</summary>
  Stelem_i1,

  /// <summary>Read `ILOpCode.Stelem_i2` as a `ILOpCode` value.</summary>
  Stelem_i2,

  /// <summary>Read `ILOpCode.Stelem_i4` as a `ILOpCode` value.</summary>
  Stelem_i4,

  /// <summary>Read `ILOpCode.Stelem_i8` as a `ILOpCode` value.</summary>
  Stelem_i8,

  /// <summary>Read `ILOpCode.Stelem_r4` as a `ILOpCode` value.</summary>
  Stelem_r4,

  /// <summary>Read `ILOpCode.Stelem_r8` as a `ILOpCode` value.</summary>
  Stelem_r8,

  /// <summary>Read `ILOpCode.Stelem_ref` as a `ILOpCode` value.</summary>
  Stelem_ref,

  /// <summary>Read `ILOpCode.Ldelem` as a `ILOpCode` value.</summary>
  Ldelem,

  /// <summary>Read `ILOpCode.Stelem` as a `ILOpCode` value.</summary>
  Stelem,

  /// <summary>Read `ILOpCode.Unbox_any` as a `ILOpCode` value.</summary>
  Unbox_any,

  /// <summary>Read `ILOpCode.Conv_ovf_i1` as a `ILOpCode` value.</summary>
  Conv_ovf_i1,

  /// <summary>Read `ILOpCode.Conv_ovf_u1` as a `ILOpCode` value.</summary>
  Conv_ovf_u1,

  /// <summary>Read `ILOpCode.Conv_ovf_i2` as a `ILOpCode` value.</summary>
  Conv_ovf_i2,

  /// <summary>Read `ILOpCode.Conv_ovf_u2` as a `ILOpCode` value.</summary>
  Conv_ovf_u2,

  /// <summary>Read `ILOpCode.Conv_ovf_i4` as a `ILOpCode` value.</summary>
  Conv_ovf_i4,

  /// <summary>Read `ILOpCode.Conv_ovf_u4` as a `ILOpCode` value.</summary>
  Conv_ovf_u4,

  /// <summary>Read `ILOpCode.Conv_ovf_i8` as a `ILOpCode` value.</summary>
  Conv_ovf_i8,

  /// <summary>Read `ILOpCode.Conv_ovf_u8` as a `ILOpCode` value.</summary>
  Conv_ovf_u8,

  /// <summary>Read `ILOpCode.Refanyval` as a `ILOpCode` value.</summary>
  Refanyval,

  /// <summary>Read `ILOpCode.Ckfinite` as a `ILOpCode` value.</summary>
  Ckfinite,

  /// <summary>Read `ILOpCode.Mkrefany` as a `ILOpCode` value.</summary>
  Mkrefany,

  /// <summary>Read `ILOpCode.Ldtoken` as a `ILOpCode` value.</summary>
  Ldtoken,

  /// <summary>Read `ILOpCode.Conv_u2` as a `ILOpCode` value.</summary>
  Conv_u2,

  /// <summary>Read `ILOpCode.Conv_u1` as a `ILOpCode` value.</summary>
  Conv_u1,

  /// <summary>Read `ILOpCode.Conv_i` as a `ILOpCode` value.</summary>
  Conv_i,

  /// <summary>Read `ILOpCode.Conv_ovf_i` as a `ILOpCode` value.</summary>
  Conv_ovf_i,

  /// <summary>Read `ILOpCode.Conv_ovf_u` as a `ILOpCode` value.</summary>
  Conv_ovf_u,

  /// <summary>Read `ILOpCode.Add_ovf` as a `ILOpCode` value.</summary>
  Add_ovf,

  /// <summary>Read `ILOpCode.Add_ovf_un` as a `ILOpCode` value.</summary>
  Add_ovf_un,

  /// <summary>Read `ILOpCode.Mul_ovf` as a `ILOpCode` value.</summary>
  Mul_ovf,

  /// <summary>Read `ILOpCode.Mul_ovf_un` as a `ILOpCode` value.</summary>
  Mul_ovf_un,

  /// <summary>Read `ILOpCode.Sub_ovf` as a `ILOpCode` value.</summary>
  Sub_ovf,

  /// <summary>Read `ILOpCode.Sub_ovf_un` as a `ILOpCode` value.</summary>
  Sub_ovf_un,

  /// <summary>Read `ILOpCode.Endfinally` as a `ILOpCode` value.</summary>
  Endfinally,

  /// <summary>Read `ILOpCode.Leave` as a `ILOpCode` value.</summary>
  Leave,

  /// <summary>Read `ILOpCode.Leave_s` as a `ILOpCode` value.</summary>
  Leave_s,

  /// <summary>Read `ILOpCode.Stind_i` as a `ILOpCode` value.</summary>
  Stind_i,

  /// <summary>Read `ILOpCode.Conv_u` as a `ILOpCode` value.</summary>
  Conv_u,

  /// <summary>Read `ILOpCode.Arglist` as a `ILOpCode` value.</summary>
  Arglist,

  /// <summary>Read `ILOpCode.Ceq` as a `ILOpCode` value.</summary>
  Ceq,

  /// <summary>Read `ILOpCode.Cgt` as a `ILOpCode` value.</summary>
  Cgt,

  /// <summary>Read `ILOpCode.Cgt_un` as a `ILOpCode` value.</summary>
  Cgt_un,

  /// <summary>Read `ILOpCode.Clt` as a `ILOpCode` value.</summary>
  Clt,

  /// <summary>Read `ILOpCode.Clt_un` as a `ILOpCode` value.</summary>
  Clt_un,

  /// <summary>Read `ILOpCode.Ldftn` as a `ILOpCode` value.</summary>
  Ldftn,

  /// <summary>Read `ILOpCode.Ldvirtftn` as a `ILOpCode` value.</summary>
  Ldvirtftn,

  /// <summary>Read `ILOpCode.Ldarg` as a `ILOpCode` value.</summary>
  Ldarg,

  /// <summary>Read `ILOpCode.Ldarga` as a `ILOpCode` value.</summary>
  Ldarga,

  /// <summary>Read `ILOpCode.Starg` as a `ILOpCode` value.</summary>
  Starg,

  /// <summary>Read `ILOpCode.Ldloc` as a `ILOpCode` value.</summary>
  Ldloc,

  /// <summary>Read `ILOpCode.Ldloca` as a `ILOpCode` value.</summary>
  Ldloca,

  /// <summary>Read `ILOpCode.Stloc` as a `ILOpCode` value.</summary>
  Stloc,

  /// <summary>Read `ILOpCode.Localloc` as a `ILOpCode` value.</summary>
  Localloc,

  /// <summary>Read `ILOpCode.Endfilter` as a `ILOpCode` value.</summary>
  Endfilter,

  /// <summary>Read `ILOpCode.Unaligned` as a `ILOpCode` value.</summary>
  Unaligned,

  /// <summary>Read `ILOpCode.Volatile` as a `ILOpCode` value.</summary>
  Volatile,

  /// <summary>Read `ILOpCode.Tail` as a `ILOpCode` value.</summary>
  Tail,

  /// <summary>Read `ILOpCode.Initobj` as a `ILOpCode` value.</summary>
  Initobj,

  /// <summary>Read `ILOpCode.Constrained` as a `ILOpCode` value.</summary>
  Constrained,

  /// <summary>Read `ILOpCode.Cpblk` as a `ILOpCode` value.</summary>
  Cpblk,

  /// <summary>Read `ILOpCode.Initblk` as a `ILOpCode` value.</summary>
  Initblk,

  /// <summary>Read `ILOpCode.Rethrow` as a `ILOpCode` value.</summary>
  Rethrow,

  /// <summary>Read `ILOpCode.Sizeof` as a `ILOpCode` value.</summary>
  Sizeof,

  /// <summary>Read `ILOpCode.Refanytype` as a `ILOpCode` value.</summary>
  Refanytype,

  /// <summary>Read `ILOpCode.Readonly` as a `ILOpCode` value.</summary>
  Readonly,
}

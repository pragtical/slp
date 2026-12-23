const std = @import("std");

/// Access `std.dwarf.OP` after `const std = @import("std");`.
pub const OP = struct {

  /// Use `std.dwarf.OP.addr` from `std.dwarf.OP`. Defined as `0x03`.
  pub const addr = 0x03;

  /// Use `std.dwarf.OP.deref` from `std.dwarf.OP`. Defined as `0x06`.
  pub const deref = 0x06;

  /// Use `std.dwarf.OP.const1u` from `std.dwarf.OP`. Defined as `0x08`.
  pub const const1u = 0x08;

  /// Use `std.dwarf.OP.const1s` from `std.dwarf.OP`. Defined as `0x09`.
  pub const const1s = 0x09;

  /// Use `std.dwarf.OP.const2u` from `std.dwarf.OP`. Defined as `0x0a`.
  pub const const2u = 0x0a;

  /// Use `std.dwarf.OP.const2s` from `std.dwarf.OP`. Defined as `0x0b`.
  pub const const2s = 0x0b;

  /// Use `std.dwarf.OP.const4u` from `std.dwarf.OP`. Defined as `0x0c`.
  pub const const4u = 0x0c;

  /// Use `std.dwarf.OP.const4s` from `std.dwarf.OP`. Defined as `0x0d`.
  pub const const4s = 0x0d;

  /// Use `std.dwarf.OP.const8u` from `std.dwarf.OP`. Defined as `0x0e`.
  pub const const8u = 0x0e;

  /// Use `std.dwarf.OP.const8s` from `std.dwarf.OP`. Defined as `0x0f`.
  pub const const8s = 0x0f;

  /// Use `std.dwarf.OP.constu` from `std.dwarf.OP`. Defined as `0x10`.
  pub const constu = 0x10;

  /// Use `std.dwarf.OP.consts` from `std.dwarf.OP`. Defined as `0x11`.
  pub const consts = 0x11;

  /// Use `std.dwarf.OP.dup` from `std.dwarf.OP`. Defined as `0x12`.
  pub const dup = 0x12;

  /// Use `std.dwarf.OP.drop` from `std.dwarf.OP`. Defined as `0x13`.
  pub const drop = 0x13;

  /// Use `std.dwarf.OP.over` from `std.dwarf.OP`. Defined as `0x14`.
  pub const over = 0x14;

  /// Use `std.dwarf.OP.pick` from `std.dwarf.OP`. Defined as `0x15`.
  pub const pick = 0x15;

  /// Use `std.dwarf.OP.swap` from `std.dwarf.OP`. Defined as `0x16`.
  pub const swap = 0x16;

  /// Use `std.dwarf.OP.rot` from `std.dwarf.OP`. Defined as `0x17`.
  pub const rot = 0x17;

  /// Use `std.dwarf.OP.xderef` from `std.dwarf.OP`. Defined as `0x18`.
  pub const xderef = 0x18;

  /// Use `std.dwarf.OP.abs` from `std.dwarf.OP`. Defined as `0x19`.
  pub const abs = 0x19;

  /// Use `std.dwarf.OP.div` from `std.dwarf.OP`. Defined as `0x1b`.
  pub const div = 0x1b;

  /// Use `std.dwarf.OP.minus` from `std.dwarf.OP`. Defined as `0x1c`.
  pub const minus = 0x1c;

  /// Use `std.dwarf.OP.mod` from `std.dwarf.OP`. Defined as `0x1d`.
  pub const mod = 0x1d;

  /// Use `std.dwarf.OP.mul` from `std.dwarf.OP`. Defined as `0x1e`.
  pub const mul = 0x1e;

  /// Use `std.dwarf.OP.neg` from `std.dwarf.OP`. Defined as `0x1f`.
  pub const neg = 0x1f;

  /// Use `std.dwarf.OP.not` from `std.dwarf.OP`. Defined as `0x20`.
  pub const not = 0x20;

  /// Use `std.dwarf.OP.plus` from `std.dwarf.OP`. Defined as `0x22`.
  pub const plus = 0x22;

  /// Use `std.dwarf.OP.plus_uconst` from `std.dwarf.OP`. Defined as `0x23`.
  pub const plus_uconst = 0x23;

  /// Use `std.dwarf.OP.shl` from `std.dwarf.OP`. Defined as `0x24`.
  pub const shl = 0x24;

  /// Use `std.dwarf.OP.shr` from `std.dwarf.OP`. Defined as `0x25`.
  pub const shr = 0x25;

  /// Use `std.dwarf.OP.shra` from `std.dwarf.OP`. Defined as `0x26`.
  pub const shra = 0x26;

  /// Use `std.dwarf.OP.xor` from `std.dwarf.OP`. Defined as `0x27`.
  pub const xor = 0x27;

  /// Use `std.dwarf.OP.bra` from `std.dwarf.OP`. Defined as `0x28`.
  pub const bra = 0x28;

  /// Use `std.dwarf.OP.eq` from `std.dwarf.OP`. Defined as `0x29`.
  pub const eq = 0x29;

  /// Use `std.dwarf.OP.ge` from `std.dwarf.OP`. Defined as `0x2a`.
  pub const ge = 0x2a;

  /// Use `std.dwarf.OP.gt` from `std.dwarf.OP`. Defined as `0x2b`.
  pub const gt = 0x2b;

  /// Use `std.dwarf.OP.le` from `std.dwarf.OP`. Defined as `0x2c`.
  pub const le = 0x2c;

  /// Use `std.dwarf.OP.lt` from `std.dwarf.OP`. Defined as `0x2d`.
  pub const lt = 0x2d;

  /// Use `std.dwarf.OP.ne` from `std.dwarf.OP`. Defined as `0x2e`.
  pub const ne = 0x2e;

  /// Use `std.dwarf.OP.skip` from `std.dwarf.OP`. Defined as `0x2f`.
  pub const skip = 0x2f;

  /// Use `std.dwarf.OP.lit0` from `std.dwarf.OP`. Defined as `0x30`.
  pub const lit0 = 0x30;

  /// Use `std.dwarf.OP.lit1` from `std.dwarf.OP`. Defined as `0x31`.
  pub const lit1 = 0x31;

  /// Use `std.dwarf.OP.lit2` from `std.dwarf.OP`. Defined as `0x32`.
  pub const lit2 = 0x32;

  /// Use `std.dwarf.OP.lit3` from `std.dwarf.OP`. Defined as `0x33`.
  pub const lit3 = 0x33;

  /// Use `std.dwarf.OP.lit4` from `std.dwarf.OP`. Defined as `0x34`.
  pub const lit4 = 0x34;

  /// Use `std.dwarf.OP.lit5` from `std.dwarf.OP`. Defined as `0x35`.
  pub const lit5 = 0x35;

  /// Use `std.dwarf.OP.lit6` from `std.dwarf.OP`. Defined as `0x36`.
  pub const lit6 = 0x36;

  /// Use `std.dwarf.OP.lit7` from `std.dwarf.OP`. Defined as `0x37`.
  pub const lit7 = 0x37;

  /// Use `std.dwarf.OP.lit8` from `std.dwarf.OP`. Defined as `0x38`.
  pub const lit8 = 0x38;

  /// Use `std.dwarf.OP.lit9` from `std.dwarf.OP`. Defined as `0x39`.
  pub const lit9 = 0x39;

  /// Use `std.dwarf.OP.lit10` from `std.dwarf.OP`. Defined as `0x3a`.
  pub const lit10 = 0x3a;

  /// Use `std.dwarf.OP.lit11` from `std.dwarf.OP`. Defined as `0x3b`.
  pub const lit11 = 0x3b;

  /// Use `std.dwarf.OP.lit12` from `std.dwarf.OP`. Defined as `0x3c`.
  pub const lit12 = 0x3c;

  /// Use `std.dwarf.OP.lit13` from `std.dwarf.OP`. Defined as `0x3d`.
  pub const lit13 = 0x3d;

  /// Use `std.dwarf.OP.lit14` from `std.dwarf.OP`. Defined as `0x3e`.
  pub const lit14 = 0x3e;

  /// Use `std.dwarf.OP.lit15` from `std.dwarf.OP`. Defined as `0x3f`.
  pub const lit15 = 0x3f;

  /// Use `std.dwarf.OP.lit16` from `std.dwarf.OP`. Defined as `0x40`.
  pub const lit16 = 0x40;

  /// Use `std.dwarf.OP.lit17` from `std.dwarf.OP`. Defined as `0x41`.
  pub const lit17 = 0x41;

  /// Use `std.dwarf.OP.lit18` from `std.dwarf.OP`. Defined as `0x42`.
  pub const lit18 = 0x42;

  /// Use `std.dwarf.OP.lit19` from `std.dwarf.OP`. Defined as `0x43`.
  pub const lit19 = 0x43;

  /// Use `std.dwarf.OP.lit20` from `std.dwarf.OP`. Defined as `0x44`.
  pub const lit20 = 0x44;

  /// Use `std.dwarf.OP.lit21` from `std.dwarf.OP`. Defined as `0x45`.
  pub const lit21 = 0x45;

  /// Use `std.dwarf.OP.lit22` from `std.dwarf.OP`. Defined as `0x46`.
  pub const lit22 = 0x46;

  /// Use `std.dwarf.OP.lit23` from `std.dwarf.OP`. Defined as `0x47`.
  pub const lit23 = 0x47;

  /// Use `std.dwarf.OP.lit24` from `std.dwarf.OP`. Defined as `0x48`.
  pub const lit24 = 0x48;

  /// Use `std.dwarf.OP.lit25` from `std.dwarf.OP`. Defined as `0x49`.
  pub const lit25 = 0x49;

  /// Use `std.dwarf.OP.lit26` from `std.dwarf.OP`. Defined as `0x4a`.
  pub const lit26 = 0x4a;

  /// Use `std.dwarf.OP.lit27` from `std.dwarf.OP`. Defined as `0x4b`.
  pub const lit27 = 0x4b;

  /// Use `std.dwarf.OP.lit28` from `std.dwarf.OP`. Defined as `0x4c`.
  pub const lit28 = 0x4c;

  /// Use `std.dwarf.OP.lit29` from `std.dwarf.OP`. Defined as `0x4d`.
  pub const lit29 = 0x4d;

  /// Use `std.dwarf.OP.lit30` from `std.dwarf.OP`. Defined as `0x4e`.
  pub const lit30 = 0x4e;

  /// Use `std.dwarf.OP.lit31` from `std.dwarf.OP`. Defined as `0x4f`.
  pub const lit31 = 0x4f;

  /// Use `std.dwarf.OP.reg0` from `std.dwarf.OP`. Defined as `0x50`.
  pub const reg0 = 0x50;

  /// Use `std.dwarf.OP.reg1` from `std.dwarf.OP`. Defined as `0x51`.
  pub const reg1 = 0x51;

  /// Use `std.dwarf.OP.reg2` from `std.dwarf.OP`. Defined as `0x52`.
  pub const reg2 = 0x52;

  /// Use `std.dwarf.OP.reg3` from `std.dwarf.OP`. Defined as `0x53`.
  pub const reg3 = 0x53;

  /// Use `std.dwarf.OP.reg4` from `std.dwarf.OP`. Defined as `0x54`.
  pub const reg4 = 0x54;

  /// Use `std.dwarf.OP.reg5` from `std.dwarf.OP`. Defined as `0x55`.
  pub const reg5 = 0x55;

  /// Use `std.dwarf.OP.reg6` from `std.dwarf.OP`. Defined as `0x56`.
  pub const reg6 = 0x56;

  /// Use `std.dwarf.OP.reg7` from `std.dwarf.OP`. Defined as `0x57`.
  pub const reg7 = 0x57;

  /// Use `std.dwarf.OP.reg8` from `std.dwarf.OP`. Defined as `0x58`.
  pub const reg8 = 0x58;

  /// Use `std.dwarf.OP.reg9` from `std.dwarf.OP`. Defined as `0x59`.
  pub const reg9 = 0x59;

  /// Use `std.dwarf.OP.reg10` from `std.dwarf.OP`. Defined as `0x5a`.
  pub const reg10 = 0x5a;

  /// Use `std.dwarf.OP.reg11` from `std.dwarf.OP`. Defined as `0x5b`.
  pub const reg11 = 0x5b;

  /// Use `std.dwarf.OP.reg12` from `std.dwarf.OP`. Defined as `0x5c`.
  pub const reg12 = 0x5c;

  /// Use `std.dwarf.OP.reg13` from `std.dwarf.OP`. Defined as `0x5d`.
  pub const reg13 = 0x5d;

  /// Use `std.dwarf.OP.reg14` from `std.dwarf.OP`. Defined as `0x5e`.
  pub const reg14 = 0x5e;

  /// Use `std.dwarf.OP.reg15` from `std.dwarf.OP`. Defined as `0x5f`.
  pub const reg15 = 0x5f;

  /// Use `std.dwarf.OP.reg16` from `std.dwarf.OP`. Defined as `0x60`.
  pub const reg16 = 0x60;

  /// Use `std.dwarf.OP.reg17` from `std.dwarf.OP`. Defined as `0x61`.
  pub const reg17 = 0x61;

  /// Use `std.dwarf.OP.reg18` from `std.dwarf.OP`. Defined as `0x62`.
  pub const reg18 = 0x62;

  /// Use `std.dwarf.OP.reg19` from `std.dwarf.OP`. Defined as `0x63`.
  pub const reg19 = 0x63;

  /// Use `std.dwarf.OP.reg20` from `std.dwarf.OP`. Defined as `0x64`.
  pub const reg20 = 0x64;

  /// Use `std.dwarf.OP.reg21` from `std.dwarf.OP`. Defined as `0x65`.
  pub const reg21 = 0x65;

  /// Use `std.dwarf.OP.reg22` from `std.dwarf.OP`. Defined as `0x66`.
  pub const reg22 = 0x66;

  /// Use `std.dwarf.OP.reg23` from `std.dwarf.OP`. Defined as `0x67`.
  pub const reg23 = 0x67;

  /// Use `std.dwarf.OP.reg24` from `std.dwarf.OP`. Defined as `0x68`.
  pub const reg24 = 0x68;

  /// Use `std.dwarf.OP.reg25` from `std.dwarf.OP`. Defined as `0x69`.
  pub const reg25 = 0x69;

  /// Use `std.dwarf.OP.reg26` from `std.dwarf.OP`. Defined as `0x6a`.
  pub const reg26 = 0x6a;

  /// Use `std.dwarf.OP.reg27` from `std.dwarf.OP`. Defined as `0x6b`.
  pub const reg27 = 0x6b;

  /// Use `std.dwarf.OP.reg28` from `std.dwarf.OP`. Defined as `0x6c`.
  pub const reg28 = 0x6c;

  /// Use `std.dwarf.OP.reg29` from `std.dwarf.OP`. Defined as `0x6d`.
  pub const reg29 = 0x6d;

  /// Use `std.dwarf.OP.reg30` from `std.dwarf.OP`. Defined as `0x6e`.
  pub const reg30 = 0x6e;

  /// Use `std.dwarf.OP.reg31` from `std.dwarf.OP`. Defined as `0x6f`.
  pub const reg31 = 0x6f;

  /// Use `std.dwarf.OP.breg0` from `std.dwarf.OP`. Defined as `0x70`.
  pub const breg0 = 0x70;

  /// Use `std.dwarf.OP.breg1` from `std.dwarf.OP`. Defined as `0x71`.
  pub const breg1 = 0x71;

  /// Use `std.dwarf.OP.breg2` from `std.dwarf.OP`. Defined as `0x72`.
  pub const breg2 = 0x72;

  /// Use `std.dwarf.OP.breg3` from `std.dwarf.OP`. Defined as `0x73`.
  pub const breg3 = 0x73;

  /// Use `std.dwarf.OP.breg4` from `std.dwarf.OP`. Defined as `0x74`.
  pub const breg4 = 0x74;

  /// Use `std.dwarf.OP.breg5` from `std.dwarf.OP`. Defined as `0x75`.
  pub const breg5 = 0x75;

  /// Use `std.dwarf.OP.breg6` from `std.dwarf.OP`. Defined as `0x76`.
  pub const breg6 = 0x76;

  /// Use `std.dwarf.OP.breg7` from `std.dwarf.OP`. Defined as `0x77`.
  pub const breg7 = 0x77;

  /// Use `std.dwarf.OP.breg8` from `std.dwarf.OP`. Defined as `0x78`.
  pub const breg8 = 0x78;

  /// Use `std.dwarf.OP.breg9` from `std.dwarf.OP`. Defined as `0x79`.
  pub const breg9 = 0x79;

  /// Use `std.dwarf.OP.breg10` from `std.dwarf.OP`. Defined as `0x7a`.
  pub const breg10 = 0x7a;

  /// Use `std.dwarf.OP.breg11` from `std.dwarf.OP`. Defined as `0x7b`.
  pub const breg11 = 0x7b;

  /// Use `std.dwarf.OP.breg12` from `std.dwarf.OP`. Defined as `0x7c`.
  pub const breg12 = 0x7c;

  /// Use `std.dwarf.OP.breg13` from `std.dwarf.OP`. Defined as `0x7d`.
  pub const breg13 = 0x7d;

  /// Use `std.dwarf.OP.breg14` from `std.dwarf.OP`. Defined as `0x7e`.
  pub const breg14 = 0x7e;

  /// Use `std.dwarf.OP.breg15` from `std.dwarf.OP`. Defined as `0x7f`.
  pub const breg15 = 0x7f;

  /// Use `std.dwarf.OP.breg16` from `std.dwarf.OP`. Defined as `0x80`.
  pub const breg16 = 0x80;

  /// Use `std.dwarf.OP.breg17` from `std.dwarf.OP`. Defined as `0x81`.
  pub const breg17 = 0x81;

  /// Use `std.dwarf.OP.breg18` from `std.dwarf.OP`. Defined as `0x82`.
  pub const breg18 = 0x82;

  /// Use `std.dwarf.OP.breg19` from `std.dwarf.OP`. Defined as `0x83`.
  pub const breg19 = 0x83;

  /// Use `std.dwarf.OP.breg20` from `std.dwarf.OP`. Defined as `0x84`.
  pub const breg20 = 0x84;

  /// Use `std.dwarf.OP.breg21` from `std.dwarf.OP`. Defined as `0x85`.
  pub const breg21 = 0x85;

  /// Use `std.dwarf.OP.breg22` from `std.dwarf.OP`. Defined as `0x86`.
  pub const breg22 = 0x86;

  /// Use `std.dwarf.OP.breg23` from `std.dwarf.OP`. Defined as `0x87`.
  pub const breg23 = 0x87;

  /// Use `std.dwarf.OP.breg24` from `std.dwarf.OP`. Defined as `0x88`.
  pub const breg24 = 0x88;

  /// Use `std.dwarf.OP.breg25` from `std.dwarf.OP`. Defined as `0x89`.
  pub const breg25 = 0x89;

  /// Use `std.dwarf.OP.breg26` from `std.dwarf.OP`. Defined as `0x8a`.
  pub const breg26 = 0x8a;

  /// Use `std.dwarf.OP.breg27` from `std.dwarf.OP`. Defined as `0x8b`.
  pub const breg27 = 0x8b;

  /// Use `std.dwarf.OP.breg28` from `std.dwarf.OP`. Defined as `0x8c`.
  pub const breg28 = 0x8c;

  /// Use `std.dwarf.OP.breg29` from `std.dwarf.OP`. Defined as `0x8d`.
  pub const breg29 = 0x8d;

  /// Use `std.dwarf.OP.breg30` from `std.dwarf.OP`. Defined as `0x8e`.
  pub const breg30 = 0x8e;

  /// Use `std.dwarf.OP.breg31` from `std.dwarf.OP`. Defined as `0x8f`.
  pub const breg31 = 0x8f;

  /// Use `std.dwarf.OP.regx` from `std.dwarf.OP`. Defined as `0x90`.
  pub const regx = 0x90;

  /// Use `std.dwarf.OP.fbreg` from `std.dwarf.OP`. Defined as `0x91`.
  pub const fbreg = 0x91;

  /// Use `std.dwarf.OP.bregx` from `std.dwarf.OP`. Defined as `0x92`.
  pub const bregx = 0x92;

  /// Use `std.dwarf.OP.piece` from `std.dwarf.OP`. Defined as `0x93`.
  pub const piece = 0x93;

  /// Use `std.dwarf.OP.deref_size` from `std.dwarf.OP`. Defined as `0x94`.
  pub const deref_size = 0x94;

  /// Use `std.dwarf.OP.xderef_size` from `std.dwarf.OP`. Defined as `0x95`.
  pub const xderef_size = 0x95;

  /// Use `std.dwarf.OP.nop` from `std.dwarf.OP`. Defined as `0x96`.
  pub const nop = 0x96;

  /// Use `std.dwarf.OP.push_object_address` from `std.dwarf.OP`. Defined as `0x97`.
  pub const push_object_address = 0x97;

  /// Use `std.dwarf.OP.call2` from `std.dwarf.OP`. Defined as `0x98`.
  pub const call2 = 0x98;

  /// Use `std.dwarf.OP.call4` from `std.dwarf.OP`. Defined as `0x99`.
  pub const call4 = 0x99;

  /// Use `std.dwarf.OP.call_ref` from `std.dwarf.OP`. Defined as `0x9a`.
  pub const call_ref = 0x9a;

  /// Use `std.dwarf.OP.form_tls_address` from `std.dwarf.OP`. Defined as `0x9b`.
  pub const form_tls_address = 0x9b;

  /// Use `std.dwarf.OP.call_frame_cfa` from `std.dwarf.OP`. Defined as `0x9c`.
  pub const call_frame_cfa = 0x9c;

  /// Use `std.dwarf.OP.bit_piece` from `std.dwarf.OP`. Defined as `0x9d`.
  pub const bit_piece = 0x9d;

  /// Use `std.dwarf.OP.implicit_value` from `std.dwarf.OP`. Defined as `0x9e`.
  pub const implicit_value = 0x9e;

  /// Use `std.dwarf.OP.stack_value` from `std.dwarf.OP`. Defined as `0x9f`.
  pub const stack_value = 0x9f;

  /// Use `std.dwarf.OP.implicit_pointer` from `std.dwarf.OP`. Defined as `0xa0`.
  pub const implicit_pointer = 0xa0;

  /// Use `std.dwarf.OP.addrx` from `std.dwarf.OP`. Defined as `0xa1`.
  pub const addrx = 0xa1;

  /// Use `std.dwarf.OP.constx` from `std.dwarf.OP`. Defined as `0xa2`.
  pub const constx = 0xa2;

  /// Use `std.dwarf.OP.entry_value` from `std.dwarf.OP`. Defined as `0xa3`.
  pub const entry_value = 0xa3;

  /// Use `std.dwarf.OP.const_type` from `std.dwarf.OP`. Defined as `0xa4`.
  pub const const_type = 0xa4;

  /// Use `std.dwarf.OP.regval_type` from `std.dwarf.OP`. Defined as `0xa5`.
  pub const regval_type = 0xa5;

  /// Use `std.dwarf.OP.deref_type` from `std.dwarf.OP`. Defined as `0xa6`.
  pub const deref_type = 0xa6;

  /// Use `std.dwarf.OP.xderef_type` from `std.dwarf.OP`. Defined as `0xa7`.
  pub const xderef_type = 0xa7;

  /// Use `std.dwarf.OP.convert` from `std.dwarf.OP`. Defined as `0xa8`.
  pub const convert = 0xa8;

  /// Use `std.dwarf.OP.reinterpret` from `std.dwarf.OP`. Defined as `0xa9`.
  pub const reinterpret = 0xa9;

  /// Use `std.dwarf.OP.lo_user` from `std.dwarf.OP`. See `OP.zig` for the target-specific definition.
  pub const lo_user = undefined;

  /// Use `std.dwarf.OP.hi_user` from `std.dwarf.OP`. See `OP.zig` for the target-specific definition.
  pub const hi_user = undefined;

  /// Use `std.dwarf.OP.GNU_push_tls_address` from `std.dwarf.OP`. Defined as `0xe0`.
  pub const GNU_push_tls_address = 0xe0;

  /// Use `std.dwarf.OP.GNU_uninit` from `std.dwarf.OP`. Defined as `0xf0`.
  pub const GNU_uninit = 0xf0;

  /// Use `std.dwarf.OP.GNU_encoded_addr` from `std.dwarf.OP`. Defined as `0xf1`.
  pub const GNU_encoded_addr = 0xf1;

  /// Use `std.dwarf.OP.GNU_implicit_pointer` from `std.dwarf.OP`. Defined as `0xf2`.
  pub const GNU_implicit_pointer = 0xf2;

  /// Use `std.dwarf.OP.GNU_entry_value` from `std.dwarf.OP`. Defined as `0xf3`.
  pub const GNU_entry_value = 0xf3;

  /// Use `std.dwarf.OP.GNU_const_type` from `std.dwarf.OP`. Defined as `0xf4`.
  pub const GNU_const_type = 0xf4;

  /// Use `std.dwarf.OP.GNU_regval_type` from `std.dwarf.OP`. Defined as `0xf5`.
  pub const GNU_regval_type = 0xf5;

  /// Use `std.dwarf.OP.GNU_deref_type` from `std.dwarf.OP`. Defined as `0xf6`.
  pub const GNU_deref_type = 0xf6;

  /// Use `std.dwarf.OP.GNU_convert` from `std.dwarf.OP`. Defined as `0xf7`.
  pub const GNU_convert = 0xf7;

  /// Use `std.dwarf.OP.GNU_reinterpret` from `std.dwarf.OP`. Defined as `0xf9`.
  pub const GNU_reinterpret = 0xf9;

  /// Use `std.dwarf.OP.GNU_parameter_ref` from `std.dwarf.OP`. Defined as `0xfa`.
  pub const GNU_parameter_ref = 0xfa;

  /// Use `std.dwarf.OP.GNU_addr_index` from `std.dwarf.OP`. Defined as `0xfb`.
  pub const GNU_addr_index = 0xfb;

  /// Use `std.dwarf.OP.GNU_const_index` from `std.dwarf.OP`. Defined as `0xfc`.
  pub const GNU_const_index = 0xfc;

  /// Use `std.dwarf.OP.HP_unknown` from `std.dwarf.OP`. See `OP.zig` for the target-specific definition.
  pub const HP_unknown = undefined;

  /// Use `std.dwarf.OP.HP_is_value` from `std.dwarf.OP`. Defined as `0xe1`.
  pub const HP_is_value = 0xe1;

  /// Use `std.dwarf.OP.HP_fltconst4` from `std.dwarf.OP`. Defined as `0xe2`.
  pub const HP_fltconst4 = 0xe2;

  /// Use `std.dwarf.OP.HP_fltconst8` from `std.dwarf.OP`. Defined as `0xe3`.
  pub const HP_fltconst8 = 0xe3;

  /// Use `std.dwarf.OP.HP_mod_range` from `std.dwarf.OP`. Defined as `0xe4`.
  pub const HP_mod_range = 0xe4;

  /// Use `std.dwarf.OP.HP_unmod_range` from `std.dwarf.OP`. Defined as `0xe5`.
  pub const HP_unmod_range = 0xe5;

  /// Use `std.dwarf.OP.HP_tls` from `std.dwarf.OP`. Defined as `0xe6`.
  pub const HP_tls = 0xe6;

  /// Use `std.dwarf.OP.PGI_omp_thread_num` from `std.dwarf.OP`. Defined as `0xf8`.
  pub const PGI_omp_thread_num = 0xf8;

  /// Use `std.dwarf.OP.WASM_location` from `std.dwarf.OP`. Defined as `0xed`.
  pub const WASM_location = 0xed;

  /// Use `std.dwarf.OP.WASM_local` from `std.dwarf.OP`. Defined as `0x00`.
  pub const WASM_local = 0x00;

  /// Use `std.dwarf.OP.WASM_global` from `std.dwarf.OP`. Defined as `0x01`.
  pub const WASM_global = 0x01;

  /// Use `std.dwarf.OP.WASM_global_u32` from `std.dwarf.OP`. Defined as `0x03`.
  pub const WASM_global_u32 = 0x03;

  /// Use `std.dwarf.OP.WASM_operand_stack` from `std.dwarf.OP`. Defined as `0x02`.
  pub const WASM_operand_stack = 0x02;
};

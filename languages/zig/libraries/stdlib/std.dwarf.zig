const std = @import("std");

/// DWARF debugging data format.
///
/// This namespace contains unopinionated types and data definitions only. For
/// an implementation of parsing and caching DWARF information, see
/// `std.debug.Dwarf`.
pub const dwarf = struct {

  /// Use `std.dwarf.Format` from `std.dwarf`. Defined as `enum { @"32", @"64" }`.
  pub const Format = enum { @"32", @"64" };

  /// The `std.dwarf.LLE` struct in `std.dwarf`.
  pub const LLE = struct {

    /// Use `std.dwarf.LLE.end_of_list` from `std.dwarf.LLE`. Defined as `0x00`.
    pub const end_of_list = 0x00;

    /// Use `std.dwarf.LLE.base_addressx` from `std.dwarf.LLE`. Defined as `0x01`.
    pub const base_addressx = 0x01;

    /// Use `std.dwarf.LLE.startx_endx` from `std.dwarf.LLE`. Defined as `0x02`.
    pub const startx_endx = 0x02;

    /// Use `std.dwarf.LLE.startx_length` from `std.dwarf.LLE`. Defined as `0x03`.
    pub const startx_length = 0x03;

    /// Use `std.dwarf.LLE.offset_pair` from `std.dwarf.LLE`. Defined as `0x04`.
    pub const offset_pair = 0x04;

    /// Use `std.dwarf.LLE.default_location` from `std.dwarf.LLE`. Defined as `0x05`.
    pub const default_location = 0x05;

    /// Use `std.dwarf.LLE.base_address` from `std.dwarf.LLE`. Defined as `0x06`.
    pub const base_address = 0x06;

    /// Use `std.dwarf.LLE.start_end` from `std.dwarf.LLE`. Defined as `0x07`.
    pub const start_end = 0x07;

    /// Use `std.dwarf.LLE.start_length` from `std.dwarf.LLE`. Defined as `0x08`.
    pub const start_length = 0x08;
  };

  /// The `std.dwarf.CFA` struct in `std.dwarf`.
  pub const CFA = struct {

    /// Use `std.dwarf.CFA.advance_loc` from `std.dwarf.CFA`. Defined as `0x40`.
    pub const advance_loc = 0x40;

    /// Use `std.dwarf.CFA.offset` from `std.dwarf.CFA`. Defined as `0x80`.
    pub const offset = 0x80;

    /// Use `std.dwarf.CFA.restore` from `std.dwarf.CFA`. Defined as `0xc0`.
    pub const restore = 0xc0;

    /// Use `std.dwarf.CFA.nop` from `std.dwarf.CFA`. Defined as `0x00`.
    pub const nop = 0x00;

    /// Use `std.dwarf.CFA.set_loc` from `std.dwarf.CFA`. Defined as `0x01`.
    pub const set_loc = 0x01;

    /// Use `std.dwarf.CFA.advance_loc1` from `std.dwarf.CFA`. Defined as `0x02`.
    pub const advance_loc1 = 0x02;

    /// Use `std.dwarf.CFA.advance_loc2` from `std.dwarf.CFA`. Defined as `0x03`.
    pub const advance_loc2 = 0x03;

    /// Use `std.dwarf.CFA.advance_loc4` from `std.dwarf.CFA`. Defined as `0x04`.
    pub const advance_loc4 = 0x04;

    /// Use `std.dwarf.CFA.offset_extended` from `std.dwarf.CFA`. Defined as `0x05`.
    pub const offset_extended = 0x05;

    /// Use `std.dwarf.CFA.restore_extended` from `std.dwarf.CFA`. Defined as `0x06`.
    pub const restore_extended = 0x06;

    /// Use `std.dwarf.CFA.same_value` from `std.dwarf.CFA`. Defined as `0x08`.
    pub const same_value = 0x08;

    /// Use `std.dwarf.CFA.register` from `std.dwarf.CFA`. Defined as `0x09`.
    pub const register = 0x09;

    /// Use `std.dwarf.CFA.remember_state` from `std.dwarf.CFA`. Defined as `0x0a`.
    pub const remember_state = 0x0a;

    /// Use `std.dwarf.CFA.restore_state` from `std.dwarf.CFA`. Defined as `0x0b`.
    pub const restore_state = 0x0b;

    /// Use `std.dwarf.CFA.def_cfa` from `std.dwarf.CFA`. Defined as `0x0c`.
    pub const def_cfa = 0x0c;

    /// Use `std.dwarf.CFA.def_cfa_register` from `std.dwarf.CFA`. Defined as `0x0d`.
    pub const def_cfa_register = 0x0d;

    /// Use `std.dwarf.CFA.def_cfa_offset` from `std.dwarf.CFA`. Defined as `0x0e`.
    pub const def_cfa_offset = 0x0e;

    /// Use `std.dwarf.CFA.def_cfa_expression` from `std.dwarf.CFA`. Defined as `0x0f`.
    pub const def_cfa_expression = 0x0f;

    /// Use `std.dwarf.CFA.expression` from `std.dwarf.CFA`. Defined as `0x10`.
    pub const expression = 0x10;

    /// Use `std.dwarf.CFA.offset_extended_sf` from `std.dwarf.CFA`. Defined as `0x11`.
    pub const offset_extended_sf = 0x11;

    /// Use `std.dwarf.CFA.def_cfa_sf` from `std.dwarf.CFA`. Defined as `0x12`.
    pub const def_cfa_sf = 0x12;

    /// Use `std.dwarf.CFA.def_cfa_offset_sf` from `std.dwarf.CFA`. Defined as `0x13`.
    pub const def_cfa_offset_sf = 0x13;

    /// Use `std.dwarf.CFA.val_offset` from `std.dwarf.CFA`. Defined as `0x14`.
    pub const val_offset = 0x14;

    /// Use `std.dwarf.CFA.val_offset_sf` from `std.dwarf.CFA`. Defined as `0x15`.
    pub const val_offset_sf = 0x15;

    /// Use `std.dwarf.CFA.val_expression` from `std.dwarf.CFA`. Defined as `0x16`.
    pub const val_expression = 0x16;

    /// Use `std.dwarf.CFA.lo_user` from `std.dwarf.CFA`. Defined as `0x1c`.
    pub const lo_user = 0x1c;

    /// Use `std.dwarf.CFA.hi_user` from `std.dwarf.CFA`. Defined as `0x3f`.
    pub const hi_user = 0x3f;

    /// Use `std.dwarf.CFA.MIPS_advance_loc8` from `std.dwarf.CFA`. Defined as `0x1d`.
    pub const MIPS_advance_loc8 = 0x1d;

    /// Use `std.dwarf.CFA.GNU_window_save` from `std.dwarf.CFA`. Defined as `0x2d`.
    pub const GNU_window_save = 0x2d;

    /// Use `std.dwarf.CFA.GNU_args_size` from `std.dwarf.CFA`. Defined as `0x2e`.
    pub const GNU_args_size = 0x2e;

    /// Use `std.dwarf.CFA.GNU_negative_offset_extended` from `std.dwarf.CFA`. Defined as `0x2f`.
    pub const GNU_negative_offset_extended = 0x2f;
  };

  /// The `std.dwarf.CHILDREN` struct in `std.dwarf`.
  pub const CHILDREN = struct {

    /// Use `std.dwarf.CHILDREN.no` from `std.dwarf.CHILDREN`. Defined as `0x00`.
    pub const no = 0x00;

    /// Use `std.dwarf.CHILDREN.yes` from `std.dwarf.CHILDREN`. Defined as `0x01`.
    pub const yes = 0x01;
  };

  /// The `std.dwarf.LNS` struct in `std.dwarf`.
  pub const LNS = struct {

    /// Use `std.dwarf.LNS.extended_op` from `std.dwarf.LNS`. Defined as `0x00`.
    pub const extended_op = 0x00;

    /// Use `std.dwarf.LNS.copy` from `std.dwarf.LNS`. Defined as `0x01`.
    pub const copy = 0x01;

    /// Use `std.dwarf.LNS.advance_pc` from `std.dwarf.LNS`. Defined as `0x02`.
    pub const advance_pc = 0x02;

    /// Use `std.dwarf.LNS.advance_line` from `std.dwarf.LNS`. Defined as `0x03`.
    pub const advance_line = 0x03;

    /// Use `std.dwarf.LNS.set_file` from `std.dwarf.LNS`. Defined as `0x04`.
    pub const set_file = 0x04;

    /// Use `std.dwarf.LNS.set_column` from `std.dwarf.LNS`. Defined as `0x05`.
    pub const set_column = 0x05;

    /// Use `std.dwarf.LNS.negate_stmt` from `std.dwarf.LNS`. Defined as `0x06`.
    pub const negate_stmt = 0x06;

    /// Use `std.dwarf.LNS.set_basic_block` from `std.dwarf.LNS`. Defined as `0x07`.
    pub const set_basic_block = 0x07;

    /// Use `std.dwarf.LNS.const_add_pc` from `std.dwarf.LNS`. Defined as `0x08`.
    pub const const_add_pc = 0x08;

    /// Use `std.dwarf.LNS.fixed_advance_pc` from `std.dwarf.LNS`. Defined as `0x09`.
    pub const fixed_advance_pc = 0x09;

    /// Use `std.dwarf.LNS.set_prologue_end` from `std.dwarf.LNS`. Defined as `0x0a`.
    pub const set_prologue_end = 0x0a;

    /// Use `std.dwarf.LNS.set_epilogue_begin` from `std.dwarf.LNS`. Defined as `0x0b`.
    pub const set_epilogue_begin = 0x0b;

    /// Use `std.dwarf.LNS.set_isa` from `std.dwarf.LNS`. Defined as `0x0c`.
    pub const set_isa = 0x0c;
  };

  /// The `std.dwarf.LNE` struct in `std.dwarf`.
  pub const LNE = struct {

    /// Use `std.dwarf.LNE.padding` from `std.dwarf.LNE`. Defined as `0x00`.
    pub const padding = 0x00;

    /// Use `std.dwarf.LNE.end_sequence` from `std.dwarf.LNE`. Defined as `0x01`.
    pub const end_sequence = 0x01;

    /// Use `std.dwarf.LNE.set_address` from `std.dwarf.LNE`. Defined as `0x02`.
    pub const set_address = 0x02;

    /// Use `std.dwarf.LNE.define_file` from `std.dwarf.LNE`. Defined as `0x03`.
    pub const define_file = 0x03;

    /// Use `std.dwarf.LNE.set_discriminator` from `std.dwarf.LNE`. Defined as `0x04`.
    pub const set_discriminator = 0x04;

    /// Use `std.dwarf.LNE.lo_user` from `std.dwarf.LNE`. Defined as `0x80`.
    pub const lo_user = 0x80;

    /// Use `std.dwarf.LNE.hi_user` from `std.dwarf.LNE`. Defined as `0xff`.
    pub const hi_user = 0xff;

    /// Use `std.dwarf.LNE.ZIG_set_decl` from `std.dwarf.LNE`. Defined as `0xec`.
    pub const ZIG_set_decl = 0xec;
  };

  /// The `std.dwarf.UT` struct in `std.dwarf`.
  pub const UT = struct {

    /// Use `std.dwarf.UT.compile` from `std.dwarf.UT`. Defined as `0x01`.
    pub const compile = 0x01;

    /// Use `std.dwarf.UT.partial` from `std.dwarf.UT`. Defined as `0x03`.
    pub const partial = 0x03;

    /// Use `std.dwarf.UT.skeleton` from `std.dwarf.UT`. Defined as `0x04`.
    pub const skeleton = 0x04;

    /// Use `std.dwarf.UT.split_compile` from `std.dwarf.UT`. Defined as `0x05`.
    pub const split_compile = 0x05;

    /// Use `std.dwarf.UT.split_type` from `std.dwarf.UT`. Defined as `0x06`.
    pub const split_type = 0x06;

    /// Use `std.dwarf.UT.lo_user` from `std.dwarf.UT`. Defined as `0x80`.
    pub const lo_user = 0x80;

    /// Use `std.dwarf.UT.hi_user` from `std.dwarf.UT`. Defined as `0xff`.
    pub const hi_user = 0xff;
  };

  /// The `std.dwarf.LNCT` struct in `std.dwarf`.
  pub const LNCT = struct {

    /// Use `std.dwarf.LNCT.path` from `std.dwarf.LNCT`. Defined as `0x1`.
    pub const path = 0x1;

    /// Use `std.dwarf.LNCT.directory_index` from `std.dwarf.LNCT`. Defined as `0x2`.
    pub const directory_index = 0x2;

    /// Use `std.dwarf.LNCT.timestamp` from `std.dwarf.LNCT`. Defined as `0x3`.
    pub const timestamp = 0x3;

    /// Use `std.dwarf.LNCT.size` from `std.dwarf.LNCT`. Defined as `0x4`.
    pub const size = 0x4;

    /// Use `std.dwarf.LNCT.MD5` from `std.dwarf.LNCT`. Defined as `0x5`.
    pub const MD5 = 0x5;

    /// Use `std.dwarf.LNCT.lo_user` from `std.dwarf.LNCT`. Defined as `0x2000`.
    pub const lo_user = 0x2000;

    /// Use `std.dwarf.LNCT.hi_user` from `std.dwarf.LNCT`. Defined as `0x3fff`.
    pub const hi_user = 0x3fff;

    /// Use `std.dwarf.LNCT.LLVM_source` from `std.dwarf.LNCT`. Defined as `0x2001`.
    pub const LLVM_source = 0x2001;
  };

  /// The `std.dwarf.RLE` struct in `std.dwarf`.
  pub const RLE = struct {

    /// Use `std.dwarf.RLE.end_of_list` from `std.dwarf.RLE`. Defined as `0x00`.
    pub const end_of_list = 0x00;

    /// Use `std.dwarf.RLE.base_addressx` from `std.dwarf.RLE`. Defined as `0x01`.
    pub const base_addressx = 0x01;

    /// Use `std.dwarf.RLE.startx_endx` from `std.dwarf.RLE`. Defined as `0x02`.
    pub const startx_endx = 0x02;

    /// Use `std.dwarf.RLE.startx_length` from `std.dwarf.RLE`. Defined as `0x03`.
    pub const startx_length = 0x03;

    /// Use `std.dwarf.RLE.offset_pair` from `std.dwarf.RLE`. Defined as `0x04`.
    pub const offset_pair = 0x04;

    /// Use `std.dwarf.RLE.base_address` from `std.dwarf.RLE`. Defined as `0x05`.
    pub const base_address = 0x05;

    /// Use `std.dwarf.RLE.start_end` from `std.dwarf.RLE`. Defined as `0x06`.
    pub const start_end = 0x06;

    /// Use `std.dwarf.RLE.start_length` from `std.dwarf.RLE`. Defined as `0x07`.
    pub const start_length = 0x07;
  };

  /// The `std.dwarf.CC` enum in `std.dwarf`.
  pub const CC = enum {

    /// Use `.normal` when a `std.dwarf.CC` value is expected.
    normal,

    /// Use `.program` when a `std.dwarf.CC` value is expected.
    program,

    /// Use `.nocall` when a `std.dwarf.CC` value is expected.
    nocall,

    /// Use `.pass_by_reference` when a `std.dwarf.CC` value is expected.
    pass_by_reference,

    /// Use `.pass_by_value` when a `std.dwarf.CC` value is expected.
    pass_by_value,

    /// Use `.GNU_renesas_sh` when a `std.dwarf.CC` value is expected.
    GNU_renesas_sh,

    /// Use `.GNU_borland_fastcall_i386` when a `std.dwarf.CC` value is expected.
    GNU_borland_fastcall_i386,

    /// Use `.BORLAND_safecall` when a `std.dwarf.CC` value is expected.
    BORLAND_safecall,

    /// Use `.BORLAND_stdcall` when a `std.dwarf.CC` value is expected.
    BORLAND_stdcall,

    /// Use `.BORLAND_pascal` when a `std.dwarf.CC` value is expected.
    BORLAND_pascal,

    /// Use `.BORLAND_msfastcall` when a `std.dwarf.CC` value is expected.
    BORLAND_msfastcall,

    /// Use `.BORLAND_msreturn` when a `std.dwarf.CC` value is expected.
    BORLAND_msreturn,

    /// Use `.BORLAND_thiscall` when a `std.dwarf.CC` value is expected.
    BORLAND_thiscall,

    /// Use `.BORLAND_fastcall` when a `std.dwarf.CC` value is expected.
    BORLAND_fastcall,

    /// Use `.LLVM_vectorcall` when a `std.dwarf.CC` value is expected.
    LLVM_vectorcall,

    /// Use `.LLVM_Win64` when a `std.dwarf.CC` value is expected.
    LLVM_Win64,

    /// Use `.LLVM_X86_64SysV` when a `std.dwarf.CC` value is expected.
    LLVM_X86_64SysV,

    /// Use `.LLVM_AAPCS` when a `std.dwarf.CC` value is expected.
    LLVM_AAPCS,

    /// Use `.LLVM_AAPCS_VFP` when a `std.dwarf.CC` value is expected.
    LLVM_AAPCS_VFP,

    /// Use `.LLVM_IntelOclBicc` when a `std.dwarf.CC` value is expected.
    LLVM_IntelOclBicc,

    /// Use `.LLVM_SpirFunction` when a `std.dwarf.CC` value is expected.
    LLVM_SpirFunction,

    /// Use `.LLVM_OpenCLKernel` when a `std.dwarf.CC` value is expected.
    LLVM_OpenCLKernel,

    /// Use `.LLVM_Swift` when a `std.dwarf.CC` value is expected.
    LLVM_Swift,

    /// Use `.LLVM_PreserveMost` when a `std.dwarf.CC` value is expected.
    LLVM_PreserveMost,

    /// Use `.LLVM_PreserveAll` when a `std.dwarf.CC` value is expected.
    LLVM_PreserveAll,

    /// Use `.LLVM_X86RegCall` when a `std.dwarf.CC` value is expected.
    LLVM_X86RegCall,

    /// Use `.LLVM_M68kRTD` when a `std.dwarf.CC` value is expected.
    LLVM_M68kRTD,

    /// Use `.LLVM_PreserveNone` when a `std.dwarf.CC` value is expected.
    LLVM_PreserveNone,

    /// Use `.LLVM_RISCVVectorCall` when a `std.dwarf.CC` value is expected.
    LLVM_RISCVVectorCall,

    /// Use `.LLVM_SwiftTail` when a `std.dwarf.CC` value is expected.
    LLVM_SwiftTail,

    /// Use `std.dwarf.CC.lo_user` from `std.dwarf.CC`. Defined as `0x40`.
    pub const lo_user = 0x40;

    /// Use `std.dwarf.CC.hi_user` from `std.dwarf.CC`. Defined as `0xff`.
    pub const hi_user = 0xff;
  };

  /// The `std.dwarf.ACCESS` struct in `std.dwarf`.
  pub const ACCESS = struct {

    /// Use `std.dwarf.ACCESS.public` from `std.dwarf.ACCESS`. Defined as `0x01`.
    pub const public = 0x01;

    /// Use `std.dwarf.ACCESS.protected` from `std.dwarf.ACCESS`. Defined as `0x02`.
    pub const protected = 0x02;

    /// Use `std.dwarf.ACCESS.private` from `std.dwarf.ACCESS`. Defined as `0x03`.
    pub const private = 0x03;
  };
};

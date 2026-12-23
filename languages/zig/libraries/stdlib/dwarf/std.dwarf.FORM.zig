const std = @import("std");

/// Access `std.dwarf.FORM` after `const std = @import("std");`.
pub const FORM = struct {

  /// Use `std.dwarf.FORM.addr` from `std.dwarf.FORM`. Defined as `0x01`.
  pub const addr = 0x01;

  /// Use `std.dwarf.FORM.block2` from `std.dwarf.FORM`. Defined as `0x03`.
  pub const block2 = 0x03;

  /// Use `std.dwarf.FORM.block4` from `std.dwarf.FORM`. Defined as `0x04`.
  pub const block4 = 0x04;

  /// Use `std.dwarf.FORM.data2` from `std.dwarf.FORM`. Defined as `0x05`.
  pub const data2 = 0x05;

  /// Use `std.dwarf.FORM.data4` from `std.dwarf.FORM`. Defined as `0x06`.
  pub const data4 = 0x06;

  /// Use `std.dwarf.FORM.data8` from `std.dwarf.FORM`. Defined as `0x07`.
  pub const data8 = 0x07;

  /// Use `std.dwarf.FORM.string` from `std.dwarf.FORM`. Defined as `0x08`.
  pub const string = 0x08;

  /// Use `std.dwarf.FORM.block` from `std.dwarf.FORM`. Defined as `0x09`.
  pub const block = 0x09;

  /// Use `std.dwarf.FORM.block1` from `std.dwarf.FORM`. Defined as `0x0a`.
  pub const block1 = 0x0a;

  /// Use `std.dwarf.FORM.data1` from `std.dwarf.FORM`. Defined as `0x0b`.
  pub const data1 = 0x0b;

  /// Use `std.dwarf.FORM.flag` from `std.dwarf.FORM`. Defined as `0x0c`.
  pub const flag = 0x0c;

  /// Use `std.dwarf.FORM.sdata` from `std.dwarf.FORM`. Defined as `0x0d`.
  pub const sdata = 0x0d;

  /// Use `std.dwarf.FORM.strp` from `std.dwarf.FORM`. Defined as `0x0e`.
  pub const strp = 0x0e;

  /// Use `std.dwarf.FORM.udata` from `std.dwarf.FORM`. Defined as `0x0f`.
  pub const udata = 0x0f;

  /// Use `std.dwarf.FORM.ref_addr` from `std.dwarf.FORM`. Defined as `0x10`.
  pub const ref_addr = 0x10;

  /// Use `std.dwarf.FORM.ref1` from `std.dwarf.FORM`. Defined as `0x11`.
  pub const ref1 = 0x11;

  /// Use `std.dwarf.FORM.ref2` from `std.dwarf.FORM`. Defined as `0x12`.
  pub const ref2 = 0x12;

  /// Use `std.dwarf.FORM.ref4` from `std.dwarf.FORM`. Defined as `0x13`.
  pub const ref4 = 0x13;

  /// Use `std.dwarf.FORM.ref8` from `std.dwarf.FORM`. Defined as `0x14`.
  pub const ref8 = 0x14;

  /// Use `std.dwarf.FORM.ref_udata` from `std.dwarf.FORM`. Defined as `0x15`.
  pub const ref_udata = 0x15;

  /// Use `std.dwarf.FORM.indirect` from `std.dwarf.FORM`. Defined as `0x16`.
  pub const indirect = 0x16;

  /// Use `std.dwarf.FORM.sec_offset` from `std.dwarf.FORM`. Defined as `0x17`.
  pub const sec_offset = 0x17;

  /// Use `std.dwarf.FORM.exprloc` from `std.dwarf.FORM`. Defined as `0x18`.
  pub const exprloc = 0x18;

  /// Use `std.dwarf.FORM.flag_present` from `std.dwarf.FORM`. Defined as `0x19`.
  pub const flag_present = 0x19;

  /// Use `std.dwarf.FORM.strx` from `std.dwarf.FORM`. Defined as `0x1a`.
  pub const strx = 0x1a;

  /// Use `std.dwarf.FORM.addrx` from `std.dwarf.FORM`. Defined as `0x1b`.
  pub const addrx = 0x1b;

  /// Use `std.dwarf.FORM.ref_sup4` from `std.dwarf.FORM`. Defined as `0x1c`.
  pub const ref_sup4 = 0x1c;

  /// Use `std.dwarf.FORM.strp_sup` from `std.dwarf.FORM`. Defined as `0x1d`.
  pub const strp_sup = 0x1d;

  /// Use `std.dwarf.FORM.data16` from `std.dwarf.FORM`. Defined as `0x1e`.
  pub const data16 = 0x1e;

  /// Use `std.dwarf.FORM.line_strp` from `std.dwarf.FORM`. Defined as `0x1f`.
  pub const line_strp = 0x1f;

  /// Use `std.dwarf.FORM.ref_sig8` from `std.dwarf.FORM`. Defined as `0x20`.
  pub const ref_sig8 = 0x20;

  /// Use `std.dwarf.FORM.implicit_const` from `std.dwarf.FORM`. Defined as `0x21`.
  pub const implicit_const = 0x21;

  /// Use `std.dwarf.FORM.loclistx` from `std.dwarf.FORM`. Defined as `0x22`.
  pub const loclistx = 0x22;

  /// Use `std.dwarf.FORM.rnglistx` from `std.dwarf.FORM`. Defined as `0x23`.
  pub const rnglistx = 0x23;

  /// Use `std.dwarf.FORM.ref_sup8` from `std.dwarf.FORM`. Defined as `0x24`.
  pub const ref_sup8 = 0x24;

  /// Use `std.dwarf.FORM.strx1` from `std.dwarf.FORM`. Defined as `0x25`.
  pub const strx1 = 0x25;

  /// Use `std.dwarf.FORM.strx2` from `std.dwarf.FORM`. Defined as `0x26`.
  pub const strx2 = 0x26;

  /// Use `std.dwarf.FORM.strx3` from `std.dwarf.FORM`. Defined as `0x27`.
  pub const strx3 = 0x27;

  /// Use `std.dwarf.FORM.strx4` from `std.dwarf.FORM`. Defined as `0x28`.
  pub const strx4 = 0x28;

  /// Use `std.dwarf.FORM.addrx1` from `std.dwarf.FORM`. Defined as `0x29`.
  pub const addrx1 = 0x29;

  /// Use `std.dwarf.FORM.addrx2` from `std.dwarf.FORM`. Defined as `0x2a`.
  pub const addrx2 = 0x2a;

  /// Use `std.dwarf.FORM.addrx3` from `std.dwarf.FORM`. Defined as `0x2b`.
  pub const addrx3 = 0x2b;

  /// Use `std.dwarf.FORM.addrx4` from `std.dwarf.FORM`. Defined as `0x2c`.
  pub const addrx4 = 0x2c;

  /// Use `std.dwarf.FORM.GNU_addr_index` from `std.dwarf.FORM`. Defined as `0x1f01`.
  pub const GNU_addr_index = 0x1f01;

  /// Use `std.dwarf.FORM.GNU_str_index` from `std.dwarf.FORM`. Defined as `0x1f02`.
  pub const GNU_str_index = 0x1f02;

  /// Use `std.dwarf.FORM.GNU_ref_alt` from `std.dwarf.FORM`. Defined as `0x1f20`.
  pub const GNU_ref_alt = 0x1f20;

  /// Use `std.dwarf.FORM.GNU_strp_alt` from `std.dwarf.FORM`. Defined as `0x1f21`.
  pub const GNU_strp_alt = 0x1f21;
};

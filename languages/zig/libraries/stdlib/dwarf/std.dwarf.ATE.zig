const std = @import("std");

/// Access `std.dwarf.ATE` after `const std = @import("std");`.
pub const ATE = struct {

  /// Use `std.dwarf.ATE.address` from `std.dwarf.ATE`. Defined as `0x1`.
  pub const address = 0x1;

  /// Use `std.dwarf.ATE.boolean` from `std.dwarf.ATE`. Defined as `0x2`.
  pub const boolean = 0x2;

  /// Use `std.dwarf.ATE.complex_float` from `std.dwarf.ATE`. Defined as `0x3`.
  pub const complex_float = 0x3;

  /// Use `std.dwarf.ATE.float` from `std.dwarf.ATE`. Defined as `0x4`.
  pub const float = 0x4;

  /// Use `std.dwarf.ATE.signed` from `std.dwarf.ATE`. Defined as `0x5`.
  pub const signed = 0x5;

  /// Use `std.dwarf.ATE.signed_char` from `std.dwarf.ATE`. Defined as `0x6`.
  pub const signed_char = 0x6;

  /// Use `std.dwarf.ATE.unsigned` from `std.dwarf.ATE`. Defined as `0x7`.
  pub const unsigned = 0x7;

  /// Use `std.dwarf.ATE.unsigned_char` from `std.dwarf.ATE`. Defined as `0x8`.
  pub const unsigned_char = 0x8;

  /// Use `std.dwarf.ATE.imaginary_float` from `std.dwarf.ATE`. Defined as `0x9`.
  pub const imaginary_float = 0x9;

  /// Use `std.dwarf.ATE.packed_decimal` from `std.dwarf.ATE`. Defined as `0xa`.
  pub const packed_decimal = 0xa;

  /// Use `std.dwarf.ATE.numeric_string` from `std.dwarf.ATE`. Defined as `0xb`.
  pub const numeric_string = 0xb;

  /// Use `std.dwarf.ATE.edited` from `std.dwarf.ATE`. Defined as `0xc`.
  pub const edited = 0xc;

  /// Use `std.dwarf.ATE.signed_fixed` from `std.dwarf.ATE`. Defined as `0xd`.
  pub const signed_fixed = 0xd;

  /// Use `std.dwarf.ATE.unsigned_fixed` from `std.dwarf.ATE`. Defined as `0xe`.
  pub const unsigned_fixed = 0xe;

  /// Use `std.dwarf.ATE.decimal_float` from `std.dwarf.ATE`. Defined as `0xf`.
  pub const decimal_float = 0xf;

  /// Use `std.dwarf.ATE.UTF` from `std.dwarf.ATE`. Defined as `0x10`.
  pub const UTF = 0x10;

  /// Use `std.dwarf.ATE.UCS` from `std.dwarf.ATE`. Defined as `0x11`.
  pub const UCS = 0x11;

  /// Use `std.dwarf.ATE.ASCII` from `std.dwarf.ATE`. Defined as `0x12`.
  pub const ASCII = 0x12;

  /// Use `std.dwarf.ATE.lo_user` from `std.dwarf.ATE`. Defined as `0x80`.
  pub const lo_user = 0x80;

  /// Use `std.dwarf.ATE.hi_user` from `std.dwarf.ATE`. Defined as `0xff`.
  pub const hi_user = 0xff;

  /// Use `std.dwarf.ATE.HP_float80` from `std.dwarf.ATE`. See `ATE.zig` for the target-specific definition.
  pub const HP_float80 = undefined;

  /// Use `std.dwarf.ATE.HP_complex_float80` from `std.dwarf.ATE`. See `ATE.zig` for the target-specific definition.
  pub const HP_complex_float80 = undefined;

  /// Use `std.dwarf.ATE.HP_float128` from `std.dwarf.ATE`. See `ATE.zig` for the target-specific definition.
  pub const HP_float128 = undefined;

  /// Use `std.dwarf.ATE.HP_complex_float128` from `std.dwarf.ATE`. See `ATE.zig` for the target-specific definition.
  pub const HP_complex_float128 = undefined;

  /// Use `std.dwarf.ATE.HP_floathpintel` from `std.dwarf.ATE`. See `ATE.zig` for the target-specific definition.
  pub const HP_floathpintel = undefined;

  /// Use `std.dwarf.ATE.HP_imaginary_float80` from `std.dwarf.ATE`. Defined as `0x85`.
  pub const HP_imaginary_float80 = 0x85;

  /// Use `std.dwarf.ATE.HP_imaginary_float128` from `std.dwarf.ATE`. Defined as `0x86`.
  pub const HP_imaginary_float128 = 0x86;

  /// Use `std.dwarf.ATE.HP_VAX_float` from `std.dwarf.ATE`. See `ATE.zig` for the target-specific definition.
  pub const HP_VAX_float = undefined;

  /// Use `std.dwarf.ATE.HP_VAX_float_d` from `std.dwarf.ATE`. See `ATE.zig` for the target-specific definition.
  pub const HP_VAX_float_d = undefined;

  /// Use `std.dwarf.ATE.HP_packed_decimal` from `std.dwarf.ATE`. See `ATE.zig` for the target-specific definition.
  pub const HP_packed_decimal = undefined;

  /// Use `std.dwarf.ATE.HP_zoned_decimal` from `std.dwarf.ATE`. See `ATE.zig` for the target-specific definition.
  pub const HP_zoned_decimal = undefined;

  /// Use `std.dwarf.ATE.HP_edited` from `std.dwarf.ATE`. See `ATE.zig` for the target-specific definition.
  pub const HP_edited = undefined;

  /// Use `std.dwarf.ATE.HP_signed_fixed` from `std.dwarf.ATE`. See `ATE.zig` for the target-specific definition.
  pub const HP_signed_fixed = undefined;

  /// Use `std.dwarf.ATE.HP_unsigned_fixed` from `std.dwarf.ATE`. See `ATE.zig` for the target-specific definition.
  pub const HP_unsigned_fixed = undefined;

  /// Use `std.dwarf.ATE.HP_VAX_complex_float` from `std.dwarf.ATE`. See `ATE.zig` for the target-specific definition.
  pub const HP_VAX_complex_float = undefined;

  /// Use `std.dwarf.ATE.HP_VAX_complex_float_d` from `std.dwarf.ATE`. See `ATE.zig` for the target-specific definition.
  pub const HP_VAX_complex_float_d = undefined;
};

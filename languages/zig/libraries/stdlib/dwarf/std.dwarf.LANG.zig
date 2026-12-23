const std = @import("std");

/// Access `std.dwarf.LANG` after `const std = @import("std");`.
pub const LANG = struct {

  /// Use `std.dwarf.LANG.C89` from `std.dwarf.LANG`. Defined as `0x0001`.
  pub const C89 = 0x0001;

  /// Use `std.dwarf.LANG.C` from `std.dwarf.LANG`. Defined as `0x0002`.
  pub const C = 0x0002;

  /// Use `std.dwarf.LANG.Ada83` from `std.dwarf.LANG`. Defined as `0x0003`.
  pub const Ada83 = 0x0003;

  /// Use `std.dwarf.LANG.C_plus_plus` from `std.dwarf.LANG`. Defined as `0x0004`.
  pub const C_plus_plus = 0x0004;

  /// Use `std.dwarf.LANG.Cobol74` from `std.dwarf.LANG`. Defined as `0x0005`.
  pub const Cobol74 = 0x0005;

  /// Use `std.dwarf.LANG.Cobol85` from `std.dwarf.LANG`. Defined as `0x0006`.
  pub const Cobol85 = 0x0006;

  /// Use `std.dwarf.LANG.Fortran77` from `std.dwarf.LANG`. Defined as `0x0007`.
  pub const Fortran77 = 0x0007;

  /// Use `std.dwarf.LANG.Fortran90` from `std.dwarf.LANG`. Defined as `0x0008`.
  pub const Fortran90 = 0x0008;

  /// Use `std.dwarf.LANG.Pascal83` from `std.dwarf.LANG`. Defined as `0x0009`.
  pub const Pascal83 = 0x0009;

  /// Use `std.dwarf.LANG.Modula2` from `std.dwarf.LANG`. Defined as `0x000a`.
  pub const Modula2 = 0x000a;

  /// Use `std.dwarf.LANG.Java` from `std.dwarf.LANG`. Defined as `0x000b`.
  pub const Java = 0x000b;

  /// Use `std.dwarf.LANG.C99` from `std.dwarf.LANG`. Defined as `0x000c`.
  pub const C99 = 0x000c;

  /// Use `std.dwarf.LANG.Ada95` from `std.dwarf.LANG`. Defined as `0x000d`.
  pub const Ada95 = 0x000d;

  /// Use `std.dwarf.LANG.Fortran95` from `std.dwarf.LANG`. Defined as `0x000e`.
  pub const Fortran95 = 0x000e;

  /// Use `std.dwarf.LANG.PLI` from `std.dwarf.LANG`. Defined as `0x000f`.
  pub const PLI = 0x000f;

  /// Use `std.dwarf.LANG.ObjC` from `std.dwarf.LANG`. Defined as `0x0010`.
  pub const ObjC = 0x0010;

  /// Use `std.dwarf.LANG.ObjC_plus_plus` from `std.dwarf.LANG`. Defined as `0x0011`.
  pub const ObjC_plus_plus = 0x0011;

  /// Use `std.dwarf.LANG.UPC` from `std.dwarf.LANG`. Defined as `0x0012`.
  pub const UPC = 0x0012;

  /// Use `std.dwarf.LANG.D` from `std.dwarf.LANG`. Defined as `0x0013`.
  pub const D = 0x0013;

  /// Use `std.dwarf.LANG.Python` from `std.dwarf.LANG`. Defined as `0x0014`.
  pub const Python = 0x0014;

  /// Use `std.dwarf.LANG.OpenCL` from `std.dwarf.LANG`. Defined as `0x0015`.
  pub const OpenCL = 0x0015;

  /// Use `std.dwarf.LANG.Go` from `std.dwarf.LANG`. Defined as `0x0016`.
  pub const Go = 0x0016;

  /// Use `std.dwarf.LANG.Modula3` from `std.dwarf.LANG`. Defined as `0x0017`.
  pub const Modula3 = 0x0017;

  /// Use `std.dwarf.LANG.Haskell` from `std.dwarf.LANG`. Defined as `0x0018`.
  pub const Haskell = 0x0018;

  /// Use `std.dwarf.LANG.C_plus_plus_03` from `std.dwarf.LANG`. Defined as `0x0019`.
  pub const C_plus_plus_03 = 0x0019;

  /// Use `std.dwarf.LANG.C_plus_plus_11` from `std.dwarf.LANG`. Defined as `0x001a`.
  pub const C_plus_plus_11 = 0x001a;

  /// Use `std.dwarf.LANG.OCaml` from `std.dwarf.LANG`. Defined as `0x001b`.
  pub const OCaml = 0x001b;

  /// Use `std.dwarf.LANG.Rust` from `std.dwarf.LANG`. Defined as `0x001c`.
  pub const Rust = 0x001c;

  /// Use `std.dwarf.LANG.C11` from `std.dwarf.LANG`. Defined as `0x001d`.
  pub const C11 = 0x001d;

  /// Use `std.dwarf.LANG.Swift` from `std.dwarf.LANG`. Defined as `0x001e`.
  pub const Swift = 0x001e;

  /// Use `std.dwarf.LANG.Julia` from `std.dwarf.LANG`. Defined as `0x001f`.
  pub const Julia = 0x001f;

  /// Use `std.dwarf.LANG.Dylan` from `std.dwarf.LANG`. Defined as `0x0020`.
  pub const Dylan = 0x0020;

  /// Use `std.dwarf.LANG.C_plus_plus_14` from `std.dwarf.LANG`. Defined as `0x0021`.
  pub const C_plus_plus_14 = 0x0021;

  /// Use `std.dwarf.LANG.Fortran03` from `std.dwarf.LANG`. Defined as `0x0022`.
  pub const Fortran03 = 0x0022;

  /// Use `std.dwarf.LANG.Fortran08` from `std.dwarf.LANG`. Defined as `0x0023`.
  pub const Fortran08 = 0x0023;

  /// Use `std.dwarf.LANG.RenderScript` from `std.dwarf.LANG`. Defined as `0x0024`.
  pub const RenderScript = 0x0024;

  /// Use `std.dwarf.LANG.BLISS` from `std.dwarf.LANG`. Defined as `0x0025`.
  pub const BLISS = 0x0025;

  /// Use `std.dwarf.LANG.Kotlin` from `std.dwarf.LANG`. Defined as `0x0026`.
  pub const Kotlin = 0x0026;

  /// Use `std.dwarf.LANG.Zig` from `std.dwarf.LANG`. Defined as `0x0027`.
  pub const Zig = 0x0027;

  /// Use `std.dwarf.LANG.Crystal` from `std.dwarf.LANG`. Defined as `0x0028`.
  pub const Crystal = 0x0028;

  /// Use `std.dwarf.LANG.C_plus_plus_17` from `std.dwarf.LANG`. Defined as `0x002a`.
  pub const C_plus_plus_17 = 0x002a;

  /// Use `std.dwarf.LANG.C_plus_plus_20` from `std.dwarf.LANG`. Defined as `0x002b`.
  pub const C_plus_plus_20 = 0x002b;

  /// Use `std.dwarf.LANG.C17` from `std.dwarf.LANG`. Defined as `0x002c`.
  pub const C17 = 0x002c;

  /// Use `std.dwarf.LANG.Fortran18` from `std.dwarf.LANG`. Defined as `0x002d`.
  pub const Fortran18 = 0x002d;

  /// Use `std.dwarf.LANG.Ada2005` from `std.dwarf.LANG`. Defined as `0x002e`.
  pub const Ada2005 = 0x002e;

  /// Use `std.dwarf.LANG.Ada2012` from `std.dwarf.LANG`. Defined as `0x002f`.
  pub const Ada2012 = 0x002f;

  /// Use `std.dwarf.LANG.HIP` from `std.dwarf.LANG`. Defined as `0x0030`.
  pub const HIP = 0x0030;

  /// Use `std.dwarf.LANG.Assembly` from `std.dwarf.LANG`. Defined as `0x0031`.
  pub const Assembly = 0x0031;

  /// Use `std.dwarf.LANG.C_sharp` from `std.dwarf.LANG`. Defined as `0x0032`.
  pub const C_sharp = 0x0032;

  /// Use `std.dwarf.LANG.Mojo` from `std.dwarf.LANG`. Defined as `0x0033`.
  pub const Mojo = 0x0033;

  /// Use `std.dwarf.LANG.GLSL` from `std.dwarf.LANG`. Defined as `0x0034`.
  pub const GLSL = 0x0034;

  /// Use `std.dwarf.LANG.GLSL_ES` from `std.dwarf.LANG`. Defined as `0x0035`.
  pub const GLSL_ES = 0x0035;

  /// Use `std.dwarf.LANG.HLSL` from `std.dwarf.LANG`. Defined as `0x0036`.
  pub const HLSL = 0x0036;

  /// Use `std.dwarf.LANG.OpenCL_CPP` from `std.dwarf.LANG`. Defined as `0x0037`.
  pub const OpenCL_CPP = 0x0037;

  /// Use `std.dwarf.LANG.CPP_for_OpenCL` from `std.dwarf.LANG`. Defined as `0x0038`.
  pub const CPP_for_OpenCL = 0x0038;

  /// Use `std.dwarf.LANG.SYCL` from `std.dwarf.LANG`. Defined as `0x0039`.
  pub const SYCL = 0x0039;

  /// Use `std.dwarf.LANG.C_plus_plus_23` from `std.dwarf.LANG`. Defined as `0x003a`.
  pub const C_plus_plus_23 = 0x003a;

  /// Use `std.dwarf.LANG.Odin` from `std.dwarf.LANG`. Defined as `0x003b`.
  pub const Odin = 0x003b;

  /// Use `std.dwarf.LANG.Ruby` from `std.dwarf.LANG`. Defined as `0x0040`.
  pub const Ruby = 0x0040;

  /// Use `std.dwarf.LANG.Move` from `std.dwarf.LANG`. Defined as `0x0041`.
  pub const Move = 0x0041;

  /// Use `std.dwarf.LANG.Hylo` from `std.dwarf.LANG`. Defined as `0x0042`.
  pub const Hylo = 0x0042;

  /// Use `std.dwarf.LANG.lo_user` from `std.dwarf.LANG`. Defined as `0x8000`.
  pub const lo_user = 0x8000;

  /// Use `std.dwarf.LANG.hi_user` from `std.dwarf.LANG`. Defined as `0xffff`.
  pub const hi_user = 0xffff;

  /// Use `std.dwarf.LANG.Mips_Assembler` from `std.dwarf.LANG`. Defined as `0x8001`.
  pub const Mips_Assembler = 0x8001;

  /// Use `std.dwarf.LANG.Upc` from `std.dwarf.LANG`. Defined as `0x8765`.
  pub const Upc = 0x8765;

  /// Use `std.dwarf.LANG.HP_Bliss` from `std.dwarf.LANG`. Defined as `0x8003`.
  pub const HP_Bliss = 0x8003;

  /// Use `std.dwarf.LANG.HP_Basic91` from `std.dwarf.LANG`. Defined as `0x8004`.
  pub const HP_Basic91 = 0x8004;

  /// Use `std.dwarf.LANG.HP_Pascal91` from `std.dwarf.LANG`. Defined as `0x8005`.
  pub const HP_Pascal91 = 0x8005;

  /// Use `std.dwarf.LANG.HP_IMacro` from `std.dwarf.LANG`. Defined as `0x8006`.
  pub const HP_IMacro = 0x8006;

  /// Use `std.dwarf.LANG.HP_Assembler` from `std.dwarf.LANG`. Defined as `0x8007`.
  pub const HP_Assembler = 0x8007;
};

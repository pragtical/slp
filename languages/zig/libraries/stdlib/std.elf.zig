const std = @import("std");

/// Executable and Linkable Format.
pub const elf = struct {

  /// Use `std.elf.AT` from `std.elf`. See `elf.zig` for the target-specific definition.
  pub const AT = undefined;

  /// Use `std.elf.DT_NULL` from `std.elf`. Defined as `0`.
  pub const DT_NULL = 0;

  /// Use `std.elf.DT_NEEDED` from `std.elf`. Defined as `1`.
  pub const DT_NEEDED = 1;

  /// Use `std.elf.DT_PLTRELSZ` from `std.elf`. Defined as `2`.
  pub const DT_PLTRELSZ = 2;

  /// Use `std.elf.DT_PLTGOT` from `std.elf`. Defined as `3`.
  pub const DT_PLTGOT = 3;

  /// Use `std.elf.DT_HASH` from `std.elf`. Defined as `4`.
  pub const DT_HASH = 4;

  /// Use `std.elf.DT_STRTAB` from `std.elf`. Defined as `5`.
  pub const DT_STRTAB = 5;

  /// Use `std.elf.DT_SYMTAB` from `std.elf`. Defined as `6`.
  pub const DT_SYMTAB = 6;

  /// Use `std.elf.DT_RELA` from `std.elf`. Defined as `7`.
  pub const DT_RELA = 7;

  /// Use `std.elf.DT_RELASZ` from `std.elf`. Defined as `8`.
  pub const DT_RELASZ = 8;

  /// Use `std.elf.DT_RELAENT` from `std.elf`. Defined as `9`.
  pub const DT_RELAENT = 9;

  /// Use `std.elf.DT_STRSZ` from `std.elf`. Defined as `10`.
  pub const DT_STRSZ = 10;

  /// Use `std.elf.DT_SYMENT` from `std.elf`. Defined as `11`.
  pub const DT_SYMENT = 11;

  /// Use `std.elf.DT_INIT` from `std.elf`. Defined as `12`.
  pub const DT_INIT = 12;

  /// Use `std.elf.DT_FINI` from `std.elf`. Defined as `13`.
  pub const DT_FINI = 13;

  /// Use `std.elf.DT_SONAME` from `std.elf`. Defined as `14`.
  pub const DT_SONAME = 14;

  /// Use `std.elf.DT_RPATH` from `std.elf`. Defined as `15`.
  pub const DT_RPATH = 15;

  /// Use `std.elf.DT_SYMBOLIC` from `std.elf`. Defined as `16`.
  pub const DT_SYMBOLIC = 16;

  /// Use `std.elf.DT_REL` from `std.elf`. Defined as `17`.
  pub const DT_REL = 17;

  /// Use `std.elf.DT_RELSZ` from `std.elf`. Defined as `18`.
  pub const DT_RELSZ = 18;

  /// Use `std.elf.DT_RELENT` from `std.elf`. Defined as `19`.
  pub const DT_RELENT = 19;

  /// Use `std.elf.DT_PLTREL` from `std.elf`. Defined as `20`.
  pub const DT_PLTREL = 20;

  /// Use `std.elf.DT_DEBUG` from `std.elf`. Defined as `21`.
  pub const DT_DEBUG = 21;

  /// Use `std.elf.DT_TEXTREL` from `std.elf`. Defined as `22`.
  pub const DT_TEXTREL = 22;

  /// Use `std.elf.DT_JMPREL` from `std.elf`. Defined as `23`.
  pub const DT_JMPREL = 23;

  /// Use `std.elf.DT_BIND_NOW` from `std.elf`. Defined as `24`.
  pub const DT_BIND_NOW = 24;

  /// Use `std.elf.DT_INIT_ARRAY` from `std.elf`. Defined as `25`.
  pub const DT_INIT_ARRAY = 25;

  /// Use `std.elf.DT_FINI_ARRAY` from `std.elf`. Defined as `26`.
  pub const DT_FINI_ARRAY = 26;

  /// Use `std.elf.DT_INIT_ARRAYSZ` from `std.elf`. Defined as `27`.
  pub const DT_INIT_ARRAYSZ = 27;

  /// Use `std.elf.DT_FINI_ARRAYSZ` from `std.elf`. Defined as `28`.
  pub const DT_FINI_ARRAYSZ = 28;

  /// Use `std.elf.DT_RUNPATH` from `std.elf`. Defined as `29`.
  pub const DT_RUNPATH = 29;

  /// Use `std.elf.DT_FLAGS` from `std.elf`. Defined as `30`.
  pub const DT_FLAGS = 30;

  /// Use `std.elf.DT_ENCODING` from `std.elf`. Defined as `32`.
  pub const DT_ENCODING = 32;

  /// Use `std.elf.DT_PREINIT_ARRAY` from `std.elf`. Defined as `32`.
  pub const DT_PREINIT_ARRAY = 32;

  /// Use `std.elf.DT_PREINIT_ARRAYSZ` from `std.elf`. Defined as `33`.
  pub const DT_PREINIT_ARRAYSZ = 33;

  /// Use `std.elf.DT_SYMTAB_SHNDX` from `std.elf`. Defined as `34`.
  pub const DT_SYMTAB_SHNDX = 34;

  /// Use `std.elf.DT_RELRSZ` from `std.elf`. Defined as `35`.
  pub const DT_RELRSZ = 35;

  /// Use `std.elf.DT_RELR` from `std.elf`. Defined as `36`.
  pub const DT_RELR = 36;

  /// Use `std.elf.DT_RELRENT` from `std.elf`. Defined as `37`.
  pub const DT_RELRENT = 37;

  /// Use `std.elf.DT_NUM` from `std.elf`. Defined as `38`.
  pub const DT_NUM = 38;

  /// Use `std.elf.DT_LOOS` from `std.elf`. Defined as `0x6000000d`.
  pub const DT_LOOS = 0x6000000d;

  /// Use `std.elf.DT_HIOS` from `std.elf`. Defined as `0x6ffff000`.
  pub const DT_HIOS = 0x6ffff000;

  /// Use `std.elf.DT_LOPROC` from `std.elf`. Defined as `0x70000000`.
  pub const DT_LOPROC = 0x70000000;

  /// Use `std.elf.DT_HIPROC` from `std.elf`. Defined as `0x7fffffff`.
  pub const DT_HIPROC = 0x7fffffff;

  /// Use `std.elf.DT_PROCNUM` from `std.elf`. Defined as `DT_MIPS_NUM`.
  pub const DT_PROCNUM = DT_MIPS_NUM;

  /// Use `std.elf.DT_VALRNGLO` from `std.elf`. Defined as `0x6ffffd00`.
  pub const DT_VALRNGLO = 0x6ffffd00;

  /// Use `std.elf.DT_GNU_PRELINKED` from `std.elf`. Defined as `0x6ffffdf5`.
  pub const DT_GNU_PRELINKED = 0x6ffffdf5;

  /// Use `std.elf.DT_GNU_CONFLICTSZ` from `std.elf`. Defined as `0x6ffffdf6`.
  pub const DT_GNU_CONFLICTSZ = 0x6ffffdf6;

  /// Use `std.elf.DT_GNU_LIBLISTSZ` from `std.elf`. Defined as `0x6ffffdf7`.
  pub const DT_GNU_LIBLISTSZ = 0x6ffffdf7;

  /// Use `std.elf.DT_CHECKSUM` from `std.elf`. Defined as `0x6ffffdf8`.
  pub const DT_CHECKSUM = 0x6ffffdf8;

  /// Use `std.elf.DT_PLTPADSZ` from `std.elf`. Defined as `0x6ffffdf9`.
  pub const DT_PLTPADSZ = 0x6ffffdf9;

  /// Use `std.elf.DT_MOVEENT` from `std.elf`. Defined as `0x6ffffdfa`.
  pub const DT_MOVEENT = 0x6ffffdfa;

  /// Use `std.elf.DT_MOVESZ` from `std.elf`. Defined as `0x6ffffdfb`.
  pub const DT_MOVESZ = 0x6ffffdfb;

  /// Use `std.elf.DT_FEATURE_1` from `std.elf`. Defined as `0x6ffffdfc`.
  pub const DT_FEATURE_1 = 0x6ffffdfc;

  /// Use `std.elf.DT_POSFLAG_1` from `std.elf`. Defined as `0x6ffffdfd`.
  pub const DT_POSFLAG_1 = 0x6ffffdfd;

  /// Use `std.elf.DT_SYMINSZ` from `std.elf`. Defined as `0x6ffffdfe`.
  pub const DT_SYMINSZ = 0x6ffffdfe;

  /// Use `std.elf.DT_SYMINENT` from `std.elf`. Defined as `0x6ffffdff`.
  pub const DT_SYMINENT = 0x6ffffdff;

  /// Use `std.elf.DT_VALRNGHI` from `std.elf`. Defined as `0x6ffffdff`.
  pub const DT_VALRNGHI = 0x6ffffdff;

  /// Use `std.elf.DT_VALNUM` from `std.elf`. Defined as `12`.
  pub const DT_VALNUM = 12;

  /// Use `std.elf.DT_ADDRRNGLO` from `std.elf`. Defined as `0x6ffffe00`.
  pub const DT_ADDRRNGLO = 0x6ffffe00;

  /// Use `std.elf.DT_GNU_HASH` from `std.elf`. Defined as `0x6ffffef5`.
  pub const DT_GNU_HASH = 0x6ffffef5;

  /// Use `std.elf.DT_TLSDESC_PLT` from `std.elf`. Defined as `0x6ffffef6`.
  pub const DT_TLSDESC_PLT = 0x6ffffef6;

  /// Use `std.elf.DT_TLSDESC_GOT` from `std.elf`. Defined as `0x6ffffef7`.
  pub const DT_TLSDESC_GOT = 0x6ffffef7;

  /// Use `std.elf.DT_GNU_CONFLICT` from `std.elf`. Defined as `0x6ffffef8`.
  pub const DT_GNU_CONFLICT = 0x6ffffef8;

  /// Use `std.elf.DT_GNU_LIBLIST` from `std.elf`. Defined as `0x6ffffef9`.
  pub const DT_GNU_LIBLIST = 0x6ffffef9;

  /// Use `std.elf.DT_CONFIG` from `std.elf`. Defined as `0x6ffffefa`.
  pub const DT_CONFIG = 0x6ffffefa;

  /// Use `std.elf.DT_DEPAUDIT` from `std.elf`. Defined as `0x6ffffefb`.
  pub const DT_DEPAUDIT = 0x6ffffefb;

  /// Use `std.elf.DT_AUDIT` from `std.elf`. Defined as `0x6ffffefc`.
  pub const DT_AUDIT = 0x6ffffefc;

  /// Use `std.elf.DT_PLTPAD` from `std.elf`. Defined as `0x6ffffefd`.
  pub const DT_PLTPAD = 0x6ffffefd;

  /// Use `std.elf.DT_MOVETAB` from `std.elf`. Defined as `0x6ffffefe`.
  pub const DT_MOVETAB = 0x6ffffefe;

  /// Use `std.elf.DT_SYMINFO` from `std.elf`. Defined as `0x6ffffeff`.
  pub const DT_SYMINFO = 0x6ffffeff;

  /// Use `std.elf.DT_ADDRRNGHI` from `std.elf`. Defined as `0x6ffffeff`.
  pub const DT_ADDRRNGHI = 0x6ffffeff;

  /// Use `std.elf.DT_ADDRNUM` from `std.elf`. Defined as `11`.
  pub const DT_ADDRNUM = 11;

  /// Use `std.elf.DT_VERSYM` from `std.elf`. Defined as `0x6ffffff0`.
  pub const DT_VERSYM = 0x6ffffff0;

  /// Use `std.elf.DT_RELACOUNT` from `std.elf`. Defined as `0x6ffffff9`.
  pub const DT_RELACOUNT = 0x6ffffff9;

  /// Use `std.elf.DT_RELCOUNT` from `std.elf`. Defined as `0x6ffffffa`.
  pub const DT_RELCOUNT = 0x6ffffffa;

  /// Use `std.elf.DT_FLAGS_1` from `std.elf`. Defined as `0x6ffffffb`.
  pub const DT_FLAGS_1 = 0x6ffffffb;

  /// Use `std.elf.DT_VERDEF` from `std.elf`. Defined as `0x6ffffffc`.
  pub const DT_VERDEF = 0x6ffffffc;

  /// Use `std.elf.DT_VERDEFNUM` from `std.elf`. Defined as `0x6ffffffd`.
  pub const DT_VERDEFNUM = 0x6ffffffd;

  /// Use `std.elf.DT_VERNEED` from `std.elf`. Defined as `0x6ffffffe`.
  pub const DT_VERNEED = 0x6ffffffe;

  /// Use `std.elf.DT_VERNEEDNUM` from `std.elf`. Defined as `0x6fffffff`.
  pub const DT_VERNEEDNUM = 0x6fffffff;

  /// Use `std.elf.DT_VERSIONTAGNUM` from `std.elf`. Defined as `16`.
  pub const DT_VERSIONTAGNUM = 16;

  /// Use `std.elf.DT_AUXILIARY` from `std.elf`. Defined as `0x7ffffffd`.
  pub const DT_AUXILIARY = 0x7ffffffd;

  /// Use `std.elf.DT_FILTER` from `std.elf`. Defined as `0x7fffffff`.
  pub const DT_FILTER = 0x7fffffff;

  /// Use `std.elf.DT_EXTRANUM` from `std.elf`. Defined as `3`.
  pub const DT_EXTRANUM = 3;

  /// Use `std.elf.DT_SPARC_REGISTER` from `std.elf`. Defined as `0x70000001`.
  pub const DT_SPARC_REGISTER = 0x70000001;

  /// Use `std.elf.DT_SPARC_NUM` from `std.elf`. Defined as `2`.
  pub const DT_SPARC_NUM = 2;

  /// Use `std.elf.DT_MIPS_RLD_VERSION` from `std.elf`. Defined as `0x70000001`.
  pub const DT_MIPS_RLD_VERSION = 0x70000001;

  /// Use `std.elf.DT_MIPS_TIME_STAMP` from `std.elf`. Defined as `0x70000002`.
  pub const DT_MIPS_TIME_STAMP = 0x70000002;

  /// Use `std.elf.DT_MIPS_ICHECKSUM` from `std.elf`. Defined as `0x70000003`.
  pub const DT_MIPS_ICHECKSUM = 0x70000003;

  /// Use `std.elf.DT_MIPS_IVERSION` from `std.elf`. Defined as `0x70000004`.
  pub const DT_MIPS_IVERSION = 0x70000004;

  /// Use `std.elf.DT_MIPS_FLAGS` from `std.elf`. Defined as `0x70000005`.
  pub const DT_MIPS_FLAGS = 0x70000005;

  /// Use `std.elf.DT_MIPS_BASE_ADDRESS` from `std.elf`. Defined as `0x70000006`.
  pub const DT_MIPS_BASE_ADDRESS = 0x70000006;

  /// Use `std.elf.DT_MIPS_MSYM` from `std.elf`. Defined as `0x70000007`.
  pub const DT_MIPS_MSYM = 0x70000007;

  /// Use `std.elf.DT_MIPS_CONFLICT` from `std.elf`. Defined as `0x70000008`.
  pub const DT_MIPS_CONFLICT = 0x70000008;

  /// Use `std.elf.DT_MIPS_LIBLIST` from `std.elf`. Defined as `0x70000009`.
  pub const DT_MIPS_LIBLIST = 0x70000009;

  /// Use `std.elf.DT_MIPS_LOCAL_GOTNO` from `std.elf`. Defined as `0x7000000a`.
  pub const DT_MIPS_LOCAL_GOTNO = 0x7000000a;

  /// Use `std.elf.DT_MIPS_CONFLICTNO` from `std.elf`. Defined as `0x7000000b`.
  pub const DT_MIPS_CONFLICTNO = 0x7000000b;

  /// Use `std.elf.DT_MIPS_LIBLISTNO` from `std.elf`. Defined as `0x70000010`.
  pub const DT_MIPS_LIBLISTNO = 0x70000010;

  /// Use `std.elf.DT_MIPS_SYMTABNO` from `std.elf`. Defined as `0x70000011`.
  pub const DT_MIPS_SYMTABNO = 0x70000011;

  /// Use `std.elf.DT_MIPS_UNREFEXTNO` from `std.elf`. Defined as `0x70000012`.
  pub const DT_MIPS_UNREFEXTNO = 0x70000012;

  /// Use `std.elf.DT_MIPS_GOTSYM` from `std.elf`. Defined as `0x70000013`.
  pub const DT_MIPS_GOTSYM = 0x70000013;

  /// Use `std.elf.DT_MIPS_HIPAGENO` from `std.elf`. Defined as `0x70000014`.
  pub const DT_MIPS_HIPAGENO = 0x70000014;

  /// Use `std.elf.DT_MIPS_RLD_MAP` from `std.elf`. Defined as `0x70000016`.
  pub const DT_MIPS_RLD_MAP = 0x70000016;

  /// Use `std.elf.DT_MIPS_DELTA_CLASS` from `std.elf`. Defined as `0x70000017`.
  pub const DT_MIPS_DELTA_CLASS = 0x70000017;

  /// Use `std.elf.DT_MIPS_DELTA_CLASS_NO` from `std.elf`. Defined as `0x70000018`.
  pub const DT_MIPS_DELTA_CLASS_NO = 0x70000018;

  /// Use `std.elf.DT_MIPS_DELTA_INSTANCE` from `std.elf`. Defined as `0x70000019`.
  pub const DT_MIPS_DELTA_INSTANCE = 0x70000019;

  /// Use `std.elf.DT_MIPS_DELTA_INSTANCE_NO` from `std.elf`. Defined as `0x7000001a`.
  pub const DT_MIPS_DELTA_INSTANCE_NO = 0x7000001a;

  /// Use `std.elf.DT_MIPS_DELTA_RELOC` from `std.elf`. Defined as `0x7000001b`.
  pub const DT_MIPS_DELTA_RELOC = 0x7000001b;

  /// Use `std.elf.DT_MIPS_DELTA_RELOC_NO` from `std.elf`. Defined as `0x7000001c`.
  pub const DT_MIPS_DELTA_RELOC_NO = 0x7000001c;

  /// Use `std.elf.DT_MIPS_DELTA_SYM` from `std.elf`. Defined as `0x7000001d`.
  pub const DT_MIPS_DELTA_SYM = 0x7000001d;

  /// Use `std.elf.DT_MIPS_DELTA_SYM_NO` from `std.elf`. Defined as `0x7000001e`.
  pub const DT_MIPS_DELTA_SYM_NO = 0x7000001e;

  /// Use `std.elf.DT_MIPS_DELTA_CLASSSYM` from `std.elf`. Defined as `0x70000020`.
  pub const DT_MIPS_DELTA_CLASSSYM = 0x70000020;

  /// Use `std.elf.DT_MIPS_DELTA_CLASSSYM_NO` from `std.elf`. Defined as `0x70000021`.
  pub const DT_MIPS_DELTA_CLASSSYM_NO = 0x70000021;

  /// Use `std.elf.DT_MIPS_CXX_FLAGS` from `std.elf`. Defined as `0x70000022`.
  pub const DT_MIPS_CXX_FLAGS = 0x70000022;

  /// Use `std.elf.DT_MIPS_PIXIE_INIT` from `std.elf`. Defined as `0x70000023`.
  pub const DT_MIPS_PIXIE_INIT = 0x70000023;

  /// Use `std.elf.DT_MIPS_SYMBOL_LIB` from `std.elf`. Defined as `0x70000024`.
  pub const DT_MIPS_SYMBOL_LIB = 0x70000024;

  /// Use `std.elf.DT_MIPS_LOCALPAGE_GOTIDX` from `std.elf`. Defined as `0x70000025`.
  pub const DT_MIPS_LOCALPAGE_GOTIDX = 0x70000025;

  /// Use `std.elf.DT_MIPS_LOCAL_GOTIDX` from `std.elf`. Defined as `0x70000026`.
  pub const DT_MIPS_LOCAL_GOTIDX = 0x70000026;

  /// Use `std.elf.DT_MIPS_HIDDEN_GOTIDX` from `std.elf`. Defined as `0x70000027`.
  pub const DT_MIPS_HIDDEN_GOTIDX = 0x70000027;

  /// Use `std.elf.DT_MIPS_PROTECTED_GOTIDX` from `std.elf`. Defined as `0x70000028`.
  pub const DT_MIPS_PROTECTED_GOTIDX = 0x70000028;

  /// Use `std.elf.DT_MIPS_OPTIONS` from `std.elf`. Defined as `0x70000029`.
  pub const DT_MIPS_OPTIONS = 0x70000029;

  /// Use `std.elf.DT_MIPS_INTERFACE` from `std.elf`. Defined as `0x7000002a`.
  pub const DT_MIPS_INTERFACE = 0x7000002a;

  /// Use `std.elf.DT_MIPS_DYNSTR_ALIGN` from `std.elf`. Defined as `0x7000002b`.
  pub const DT_MIPS_DYNSTR_ALIGN = 0x7000002b;

  /// Use `std.elf.DT_MIPS_INTERFACE_SIZE` from `std.elf`. Defined as `0x7000002c`.
  pub const DT_MIPS_INTERFACE_SIZE = 0x7000002c;

  /// Use `std.elf.DT_MIPS_RLD_TEXT_RESOLVE_ADDR` from `std.elf`. Defined as `0x7000002d`.
  pub const DT_MIPS_RLD_TEXT_RESOLVE_ADDR = 0x7000002d;

  /// Use `std.elf.DT_MIPS_PERF_SUFFIX` from `std.elf`. Defined as `0x7000002e`.
  pub const DT_MIPS_PERF_SUFFIX = 0x7000002e;

  /// Use `std.elf.DT_MIPS_COMPACT_SIZE` from `std.elf`. Defined as `0x7000002f`.
  pub const DT_MIPS_COMPACT_SIZE = 0x7000002f;

  /// Use `std.elf.DT_MIPS_GP_VALUE` from `std.elf`. Defined as `0x70000030`.
  pub const DT_MIPS_GP_VALUE = 0x70000030;

  /// Use `std.elf.DT_MIPS_AUX_DYNAMIC` from `std.elf`. Defined as `0x70000031`.
  pub const DT_MIPS_AUX_DYNAMIC = 0x70000031;

  /// Use `std.elf.DT_MIPS_PLTGOT` from `std.elf`. Defined as `0x70000032`.
  pub const DT_MIPS_PLTGOT = 0x70000032;

  /// Use `std.elf.DT_MIPS_RWPLT` from `std.elf`. Defined as `0x70000034`.
  pub const DT_MIPS_RWPLT = 0x70000034;

  /// Use `std.elf.DT_MIPS_RLD_MAP_REL` from `std.elf`. Defined as `0x70000035`.
  pub const DT_MIPS_RLD_MAP_REL = 0x70000035;

  /// Use `std.elf.DT_MIPS_NUM` from `std.elf`. Defined as `0x36`.
  pub const DT_MIPS_NUM = 0x36;

  /// Use `std.elf.DT_ALPHA_PLTRO` from `std.elf`. Defined as `(DT_LOPROC + 0)`.
  pub const DT_ALPHA_PLTRO = (DT_LOPROC + 0);

  /// Use `std.elf.DT_ALPHA_NUM` from `std.elf`. Defined as `1`.
  pub const DT_ALPHA_NUM = 1;

  /// Use `std.elf.DT_PPC_GOT` from `std.elf`. Defined as `(DT_LOPROC + 0)`.
  pub const DT_PPC_GOT = (DT_LOPROC + 0);

  /// Use `std.elf.DT_PPC_OPT` from `std.elf`. Defined as `(DT_LOPROC + 1)`.
  pub const DT_PPC_OPT = (DT_LOPROC + 1);

  /// Use `std.elf.DT_PPC_NUM` from `std.elf`. Defined as `2`.
  pub const DT_PPC_NUM = 2;

  /// Use `std.elf.DT_PPC64_GLINK` from `std.elf`. Defined as `(DT_LOPROC + 0)`.
  pub const DT_PPC64_GLINK = (DT_LOPROC + 0);

  /// Use `std.elf.DT_PPC64_OPD` from `std.elf`. Defined as `(DT_LOPROC + 1)`.
  pub const DT_PPC64_OPD = (DT_LOPROC + 1);

  /// Use `std.elf.DT_PPC64_OPDSZ` from `std.elf`. Defined as `(DT_LOPROC + 2)`.
  pub const DT_PPC64_OPDSZ = (DT_LOPROC + 2);

  /// Use `std.elf.DT_PPC64_OPT` from `std.elf`. Defined as `(DT_LOPROC + 3)`.
  pub const DT_PPC64_OPT = (DT_LOPROC + 3);

  /// Use `std.elf.DT_PPC64_NUM` from `std.elf`. Defined as `4`.
  pub const DT_PPC64_NUM = 4;

  /// Use `std.elf.DT_IA_64_PLT_RESERVE` from `std.elf`. Defined as `(DT_LOPROC + 0)`.
  pub const DT_IA_64_PLT_RESERVE = (DT_LOPROC + 0);

  /// Use `std.elf.DT_IA_64_NUM` from `std.elf`. Defined as `1`.
  pub const DT_IA_64_NUM = 1;

  /// Use `std.elf.DT_XTENSA_GOT_LOC_OFF` from `std.elf`. Defined as `0x70000000`.
  pub const DT_XTENSA_GOT_LOC_OFF = 0x70000000;

  /// Use `std.elf.DT_XTENSA_GOT_LOC_SZ` from `std.elf`. Defined as `0x70000001`.
  pub const DT_XTENSA_GOT_LOC_SZ = 0x70000001;

  /// Use `std.elf.DT_NIOS2_GP` from `std.elf`. Defined as `0x70000002`.
  pub const DT_NIOS2_GP = 0x70000002;

  /// Use `std.elf.DF_ORIGIN` from `std.elf`. Defined as `0x00000001`.
  pub const DF_ORIGIN = 0x00000001;

  /// Use `std.elf.DF_SYMBOLIC` from `std.elf`. Defined as `0x00000002`.
  pub const DF_SYMBOLIC = 0x00000002;

  /// Use `std.elf.DF_TEXTREL` from `std.elf`. Defined as `0x00000004`.
  pub const DF_TEXTREL = 0x00000004;

  /// Use `std.elf.DF_BIND_NOW` from `std.elf`. Defined as `0x00000008`.
  pub const DF_BIND_NOW = 0x00000008;

  /// Use `std.elf.DF_STATIC_TLS` from `std.elf`. Defined as `0x00000010`.
  pub const DF_STATIC_TLS = 0x00000010;

  /// Use `std.elf.DF_1_NOW` from `std.elf`. Defined as `0x00000001`.
  pub const DF_1_NOW = 0x00000001;

  /// Use `std.elf.DF_1_GLOBAL` from `std.elf`. Defined as `0x00000002`.
  pub const DF_1_GLOBAL = 0x00000002;

  /// Use `std.elf.DF_1_GROUP` from `std.elf`. Defined as `0x00000004`.
  pub const DF_1_GROUP = 0x00000004;

  /// Use `std.elf.DF_1_NODELETE` from `std.elf`. Defined as `0x00000008`.
  pub const DF_1_NODELETE = 0x00000008;

  /// Use `std.elf.DF_1_LOADFLTR` from `std.elf`. Defined as `0x00000010`.
  pub const DF_1_LOADFLTR = 0x00000010;

  /// Use `std.elf.DF_1_INITFIRST` from `std.elf`. Defined as `0x00000020`.
  pub const DF_1_INITFIRST = 0x00000020;

  /// Use `std.elf.DF_1_NOOPEN` from `std.elf`. Defined as `0x00000040`.
  pub const DF_1_NOOPEN = 0x00000040;

  /// Use `std.elf.DF_1_ORIGIN` from `std.elf`. Defined as `0x00000080`.
  pub const DF_1_ORIGIN = 0x00000080;

  /// Use `std.elf.DF_1_DIRECT` from `std.elf`. Defined as `0x00000100`.
  pub const DF_1_DIRECT = 0x00000100;

  /// Use `std.elf.DF_1_TRANS` from `std.elf`. Defined as `0x00000200`.
  pub const DF_1_TRANS = 0x00000200;

  /// Use `std.elf.DF_1_INTERPOSE` from `std.elf`. Defined as `0x00000400`.
  pub const DF_1_INTERPOSE = 0x00000400;

  /// Use `std.elf.DF_1_NODEFLIB` from `std.elf`. Defined as `0x00000800`.
  pub const DF_1_NODEFLIB = 0x00000800;

  /// Use `std.elf.DF_1_NODUMP` from `std.elf`. Defined as `0x00001000`.
  pub const DF_1_NODUMP = 0x00001000;

  /// Use `std.elf.DF_1_CONFALT` from `std.elf`. Defined as `0x00002000`.
  pub const DF_1_CONFALT = 0x00002000;

  /// Use `std.elf.DF_1_ENDFILTEE` from `std.elf`. Defined as `0x00004000`.
  pub const DF_1_ENDFILTEE = 0x00004000;

  /// Use `std.elf.DF_1_DISPRELDNE` from `std.elf`. Defined as `0x00008000`.
  pub const DF_1_DISPRELDNE = 0x00008000;

  /// Use `std.elf.DF_1_DISPRELPND` from `std.elf`. Defined as `0x00010000`.
  pub const DF_1_DISPRELPND = 0x00010000;

  /// Use `std.elf.DF_1_NODIRECT` from `std.elf`. Defined as `0x00020000`.
  pub const DF_1_NODIRECT = 0x00020000;

  /// Use `std.elf.DF_1_IGNMULDEF` from `std.elf`. Defined as `0x00040000`.
  pub const DF_1_IGNMULDEF = 0x00040000;

  /// Use `std.elf.DF_1_NOKSYMS` from `std.elf`. Defined as `0x00080000`.
  pub const DF_1_NOKSYMS = 0x00080000;

  /// Use `std.elf.DF_1_NOHDR` from `std.elf`. Defined as `0x00100000`.
  pub const DF_1_NOHDR = 0x00100000;

  /// Use `std.elf.DF_1_EDITED` from `std.elf`. Defined as `0x00200000`.
  pub const DF_1_EDITED = 0x00200000;

  /// Use `std.elf.DF_1_NORELOC` from `std.elf`. Defined as `0x00400000`.
  pub const DF_1_NORELOC = 0x00400000;

  /// Use `std.elf.DF_1_SYMINTPOSE` from `std.elf`. Defined as `0x00800000`.
  pub const DF_1_SYMINTPOSE = 0x00800000;

  /// Use `std.elf.DF_1_GLOBAUDIT` from `std.elf`. Defined as `0x01000000`.
  pub const DF_1_GLOBAUDIT = 0x01000000;

  /// Use `std.elf.DF_1_SINGLETON` from `std.elf`. Defined as `0x02000000`.
  pub const DF_1_SINGLETON = 0x02000000;

  /// Use `std.elf.DF_1_STUB` from `std.elf`. Defined as `0x04000000`.
  pub const DF_1_STUB = 0x04000000;

  /// Use `std.elf.DF_1_PIE` from `std.elf`. Defined as `0x08000000`.
  pub const DF_1_PIE = 0x08000000;

  /// The `std.elf.Versym` struct in `std.elf`.
  pub const Versym = struct {

    /// Field of `std.elf.Versym` with type `u15`.
    VERSION: u15,

    /// Field of `std.elf.Versym` with type `bool`.
    HIDDEN: bool,

    /// Use `std.elf.Versym.LOCAL` from `std.elf.Versym`. Defined as `@bitCast(@backingInt(VER_NDX.LOCAL))`.
    pub const LOCAL: Versym = @bitCast(@backingInt(VER_NDX.LOCAL));

    /// Use `std.elf.Versym.GLOBAL` from `std.elf.Versym`. Defined as `@bitCast(@backingInt(VER_NDX.GLOBAL))`.
    pub const GLOBAL: Versym = @bitCast(@backingInt(VER_NDX.GLOBAL));
  };

  /// The `std.elf.VER_NDX` enum in `std.elf`.
  pub const VER_NDX = enum {

    /// Symbol is local
    LOCAL,

    /// Symbol is global
    GLOBAL,

    /// Beginning of reserved entries
    LORESERVE,

    /// Symbol is to be eliminated
    ELIMINATE,

    /// Use `.UNSPECIFIED` when a `std.elf.VER_NDX` value is expected.
    UNSPECIFIED,
  };

  /// Version definition of the file itself
  pub const VER_FLG_BASE = 1;

  /// Weak version identifier
  pub const VER_FLG_WEAK = 2;

  /// Use `std.elf.PN_XNUM` from `std.elf`. Defined as `0xffff`.
  pub const PN_XNUM = 0xffff;

  /// Deprecated, use `@intFromEnum(std.elf.SHT.NULL)`
  pub const SHT_NULL = @backingInt(std.elf.SHT.NULL);

  /// Deprecated, use `@intFromEnum(std.elf.SHT.PROGBITS)`
  pub const SHT_PROGBITS = @backingInt(std.elf.SHT.PROGBITS);

  /// Deprecated, use `@intFromEnum(std.elf.SHT.SYMTAB)`
  pub const SHT_SYMTAB = @backingInt(std.elf.SHT.SYMTAB);

  /// Deprecated, use `@intFromEnum(std.elf.SHT.STRTAB)`
  pub const SHT_STRTAB = @backingInt(std.elf.SHT.STRTAB);

  /// Deprecated, use `@intFromEnum(std.elf.SHT.RELA)`
  pub const SHT_RELA = @backingInt(std.elf.SHT.RELA);

  /// Deprecated, use `@intFromEnum(std.elf.SHT.HASH)`
  pub const SHT_HASH = @backingInt(std.elf.SHT.HASH);

  /// Deprecated, use `@intFromEnum(std.elf.SHT.DYNAMIC)`
  pub const SHT_DYNAMIC = @backingInt(std.elf.SHT.DYNAMIC);

  /// Deprecated, use `@intFromEnum(std.elf.SHT.NOTE)`
  pub const SHT_NOTE = @backingInt(std.elf.SHT.NOTE);

  /// Deprecated, use `@intFromEnum(std.elf.SHT.NOBITS)`
  pub const SHT_NOBITS = @backingInt(std.elf.SHT.NOBITS);

  /// Deprecated, use `@intFromEnum(std.elf.SHT.REL)`
  pub const SHT_REL = @backingInt(std.elf.SHT.REL);

  /// Deprecated, use `@intFromEnum(std.elf.SHT.SHLIB)`
  pub const SHT_SHLIB = @backingInt(std.elf.SHT.SHLIB);

  /// Deprecated, use `@intFromEnum(std.elf.SHT.DYNSYM)`
  pub const SHT_DYNSYM = @backingInt(std.elf.SHT.DYNSYM);

  /// Deprecated, use `@intFromEnum(std.elf.SHT.INIT_ARRAY)`
  pub const SHT_INIT_ARRAY = @backingInt(std.elf.SHT.INIT_ARRAY);

  /// Deprecated, use `@intFromEnum(std.elf.SHT.FINI_ARRAY)`
  pub const SHT_FINI_ARRAY = @backingInt(std.elf.SHT.FINI_ARRAY);

  /// Deprecated, use `@intFromEnum(std.elf.SHT.PREINIT_ARRAY)`
  pub const SHT_PREINIT_ARRAY = @backingInt(std.elf.SHT.PREINIT_ARRAY);

  /// Deprecated, use `@intFromEnum(std.elf.SHT.GROUP)`
  pub const SHT_GROUP = @backingInt(std.elf.SHT.GROUP);

  /// Deprecated, use `@intFromEnum(std.elf.SHT.SYMTAB_SHNDX)`
  pub const SHT_SYMTAB_SHNDX = @backingInt(std.elf.SHT.SYMTAB_SHNDX);

  /// Deprecated, use `@intFromEnum(std.elf.SHT.RELR)`
  pub const SHT_RELR = @backingInt(std.elf.SHT.RELR);

  /// Deprecated, use `std.elf.SHT.NUM`.
  pub const SHT_NUM = SHT.NUM;

  /// Deprecated, use `@intFromEnum(std.elf.SHT.LOOS)`
  pub const SHT_LOOS = @backingInt(std.elf.SHT.LOOS);

  /// Deprecated, use `@intFromEnum(std.elf.SHT.LLVM_ADDRSIG)`
  pub const SHT_LLVM_ADDRSIG = @backingInt(std.elf.SHT.LLVM_ADDRSIG);

  /// Deprecated, use `@intFromEnum(std.elf.SHT.GNU_HASH)`
  pub const SHT_GNU_HASH = @backingInt(std.elf.SHT.GNU_HASH);

  /// Deprecated, use `@intFromEnum(std.elf.SHT.GNU_VERDEF)`
  pub const SHT_GNU_VERDEF = @backingInt(std.elf.SHT.GNU_VERDEF);

  /// Deprecated, use `@intFromEnum(std.elf.SHT.GNU_VERNEED)`
  pub const SHT_GNU_VERNEED = @backingInt(std.elf.SHT.GNU_VERNEED);

  /// Deprecated, use `@intFromEnum(std.elf.SHT.GNU_VERSYM)`
  pub const SHT_GNU_VERSYM = @backingInt(std.elf.SHT.GNU_VERSYM);

  /// Deprecated, use `@intFromEnum(std.elf.SHT.HIOS)`
  pub const SHT_HIOS = @backingInt(std.elf.SHT.HIOS);

  /// Deprecated, use `@intFromEnum(std.elf.SHT.LOPROC)`
  pub const SHT_LOPROC = @backingInt(std.elf.SHT.LOPROC);

  /// Deprecated, use `@intFromEnum(std.elf.SHT.X86_64_UNWIND)`
  pub const SHT_X86_64_UNWIND = @backingInt(std.elf.SHT.X86_64_UNWIND);

  /// Deprecated, use `@intFromEnum(std.elf.SHT.HIPROC)`
  pub const SHT_HIPROC = @backingInt(std.elf.SHT.HIPROC);

  /// Deprecated, use `@intFromEnum(std.elf.SHT.LOUSER)`
  pub const SHT_LOUSER = @backingInt(std.elf.SHT.LOUSER);

  /// Deprecated, use `@intFromEnum(std.elf.SHT.HIUSER)`
  pub const SHT_HIUSER = @backingInt(std.elf.SHT.HIUSER);

  /// Use `std.elf.NT_GNU_BUILD_ID` from `std.elf`. Defined as `3`.
  pub const NT_GNU_BUILD_ID = 3;

  /// Deprecated, use `@intFromEnum(std.elf.STB.LOCAL)`
  pub const STB_LOCAL = @backingInt(STB.LOCAL);

  /// Deprecated, use `@intFromEnum(std.elf.STB.GLOBAL)`
  pub const STB_GLOBAL = @backingInt(STB.GLOBAL);

  /// Deprecated, use `@intFromEnum(std.elf.STB.WEAK)`
  pub const STB_WEAK = @backingInt(STB.WEAK);

  /// Deprecated, use `std.elf.STB.NUM`
  pub const STB_NUM = STB.NUM;

  /// Deprecated, use `@intFromEnum(std.elf.STB.LOOS)`
  pub const STB_LOOS = @backingInt(STB.LOOS);

  /// Deprecated, use `@intFromEnum(std.elf.STB.GNU_UNIQUE)`
  pub const STB_GNU_UNIQUE = @backingInt(STB.GNU_UNIQUE);

  /// Deprecated, use `@intFromEnum(std.elf.STB.HIOS)`
  pub const STB_HIOS = @backingInt(STB.HIOS);

  /// Deprecated, use `@intFromEnum(std.elf.STB.LOPROC)`
  pub const STB_LOPROC = @backingInt(STB.LOPROC);

  /// Deprecated, use `@intFromEnum(std.elf.STB.HIPROC)`
  pub const STB_HIPROC = @backingInt(STB.HIPROC);

  /// Deprecated, use `@intFromEnum(std.elf.STB.MIPS_SPLIT_COMMON)`
  pub const STB_MIPS_SPLIT_COMMON = @backingInt(STB.MIBS_SPLIT_COMMON);

  /// Deprecated, use `@intFromEnum(std.elf.STT.NOTYPE)`
  pub const STT_NOTYPE = @backingInt(STT.NOTYPE);

  /// Deprecated, use `@intFromEnum(std.elf.STT.OBJECT)`
  pub const STT_OBJECT = @backingInt(STT.OBJECT);

  /// Deprecated, use `@intFromEnum(std.elf.STT.FUNC)`
  pub const STT_FUNC = @backingInt(STT.FUNC);

  /// Deprecated, use `@intFromEnum(std.elf.STT.SECTION)`
  pub const STT_SECTION = @backingInt(STT.SECTION);

  /// Deprecated, use `@intFromEnum(std.elf.STT.FILE)`
  pub const STT_FILE = @backingInt(STT.FILE);

  /// Deprecated, use `@intFromEnum(std.elf.STT.COMMON)`
  pub const STT_COMMON = @backingInt(STT.COMMON);

  /// Deprecated, use `@intFromEnum(std.elf.STT.TLS)`
  pub const STT_TLS = @backingInt(STT.TLS);

  /// Deprecated, use `std.elf.STT.NUM`
  pub const STT_NUM = STT.NUM;

  /// Deprecated, use `@intFromEnum(std.elf.STT.LOOS)`
  pub const STT_LOOS = @backingInt(STT.LOOS);

  /// Deprecated, use `@intFromEnum(std.elf.STT.GNU_IFUNC)`
  pub const STT_GNU_IFUNC = @backingInt(STT.GNU_IFUNC);

  /// Deprecated, use `@intFromEnum(std.elf.STT.HIOS)`
  pub const STT_HIOS = @backingInt(STT.HIOS);

  /// Deprecated, use `@intFromEnum(std.elf.STT.LOPROC)`
  pub const STT_LOPROC = @backingInt(STT.LOPROC);

  /// Deprecated, use `@intFromEnum(std.elf.STT.HIPROC)`
  pub const STT_HIPROC = @backingInt(STT.HIPROC);

  /// Deprecated, use `@intFromEnum(std.elf.STT.SPARC_REGISTER)`
  pub const STT_SPARC_REGISTER = @backingInt(STT.SPARC_REGISTER);

  /// Deprecated, use `@intFromEnum(std.elf.STT.PARISC_MILLICODE)`
  pub const STT_PARISC_MILLICODE = @backingInt(STT.PARISC_MILLICODE);

  /// Deprecated, use `@intFromEnum(std.elf.STT.HP_OPAQUE)`
  pub const STT_HP_OPAQUE = @backingInt(STT.HP_OPAQUE);

  /// Deprecated, use `@intFromEnum(std.elf.STT.HP_STUB)`
  pub const STT_HP_STUB = @backingInt(STT.HP_STUB);

  /// Deprecated, use `@intFromEnum(std.elf.STT.ARM_TFUNC)`
  pub const STT_ARM_TFUNC = @backingInt(STT.ARM_TFUNC);

  /// Deprecated, use `@intFromEnum(std.elf.STT.ARM_16BIT)`
  pub const STT_ARM_16BIT = @backingInt(STT.ARM_16BIT);

  /// The `std.elf.PT` enum in `std.elf`.
  pub const PT = enum {

    /// Program header table entry unused
    NULL,

    /// Loadable program segment
    LOAD,

    /// Dynamic linking information
    DYNAMIC,

    /// Program interpreter
    INTERP,

    /// Auxiliary information
    NOTE,

    /// Reserved
    SHLIB,

    /// Entry for header table itself
    PHDR,

    /// Thread-local storage segment
    TLS,

    /// Number of defined types
    pub const NUM = @typeInfo(PT).@"enum".field_names.len;

    /// Start of OS-specific
    pub const LOOS: PT = @fromBackingInt(@intCast(0x60000000));

    /// End of OS-specific
    pub const HIOS: PT = @fromBackingInt(@intCast(0x6fffffff));

    /// GCC .eh_frame_hdr segment
    pub const GNU_EH_FRAME: PT = @fromBackingInt(@intCast(0x6474e550));

    /// Indicates stack executability
    pub const GNU_STACK: PT = @fromBackingInt(@intCast(0x6474e551));

    /// Read-only after relocation
    pub const GNU_RELRO: PT = @fromBackingInt(@intCast(0x6474e552));

    /// Use `std.elf.PT.LOSUNW` from `std.elf.PT`. Defined as `@fromBackingInt(@intCast(0x6ffffffa))`.
    pub const LOSUNW: PT = @fromBackingInt(@intCast(0x6ffffffa));

    /// Use `std.elf.PT.HISUNW` from `std.elf.PT`. Defined as `@fromBackingInt(@intCast(0x6fffffff))`.
    pub const HISUNW: PT = @fromBackingInt(@intCast(0x6fffffff));

    /// Sun specific segment
    pub const SUNWBSS: PT = @fromBackingInt(@intCast(0x6ffffffa));

    /// Stack segment
    pub const SUNWSTACK: PT = @fromBackingInt(@intCast(0x6ffffffb));

    /// Start of processor-specific
    pub const LOPROC: PT = @fromBackingInt(@intCast(0x70000000));

    /// End of processor-specific
    pub const HIPROC: PT = @fromBackingInt(@intCast(0x7fffffff));
  };

  /// The `std.elf.SHT` enum in `std.elf`.
  pub const SHT = enum {

    /// Section header table entry unused
    NULL,

    /// Program data
    PROGBITS,

    /// Symbol table
    SYMTAB,

    /// String table
    STRTAB,

    /// Relocation entries with addends
    RELA,

    /// Symbol hash table
    HASH,

    /// Dynamic linking information
    DYNAMIC,

    /// Notes
    NOTE,

    /// Program space with no data (bss)
    NOBITS,

    /// Relocation entries, no addends
    REL,

    /// Reserved
    SHLIB,

    /// Dynamic linker symbol table
    DYNSYM,

    /// Array of constructors
    INIT_ARRAY,

    /// Array of destructors
    FINI_ARRAY,

    /// Array of pre-constructors
    PREINIT_ARRAY,

    /// Section group
    GROUP,

    /// Extended section indices
    SYMTAB_SHNDX,

    /// RELR relative relocations
    RELR,

    /// Number of defined types
    pub const NUM = @typeInfo(SHT).@"enum".field_names.len;

    /// Start of OS-specific
    pub const LOOS: SHT = @fromBackingInt(@intCast(0x60000000));

    /// End of OS-specific
    pub const HIOS: SHT = @fromBackingInt(@intCast(0x6fffffff));

    /// LLVM address-significance table
    pub const LLVM_ADDRSIG: SHT = @fromBackingInt(@intCast(0x6fff4c03));

    /// GNU hash table
    pub const GNU_HASH: SHT = @fromBackingInt(@intCast(0x6ffffff6));

    /// GNU version definition table
    pub const GNU_VERDEF: SHT = @fromBackingInt(@intCast(0x6ffffffd));

    /// GNU needed versions table
    pub const GNU_VERNEED: SHT = @fromBackingInt(@intCast(0x6ffffffe));

    /// GNU symbol version table
    pub const GNU_VERSYM: SHT = @fromBackingInt(@intCast(0x6fffffff));

    /// Start of processor-specific
    pub const LOPROC: SHT = @fromBackingInt(@intCast(0x70000000));

    /// End of processor-specific
    pub const HIPROC: SHT = @fromBackingInt(@intCast(0x7fffffff));

    /// Unwind information
    pub const X86_64_UNWIND: SHT = @fromBackingInt(@intCast(0x70000001));

    /// Start of application-specific
    pub const LOUSER: SHT = @fromBackingInt(@intCast(0x80000000));

    /// End of application-specific
    pub const HIUSER: SHT = @fromBackingInt(@intCast(0xffffffff));
  };

  /// The `std.elf.STB` enum in `std.elf`.
  pub const STB = enum {

    /// Local symbol
    LOCAL,

    /// Global symbol
    GLOBAL,

    /// Weak symbol
    WEAK,

    /// Number of defined types
    pub const NUM = @typeInfo(STB).@"enum".field_names.len;

    /// Start of OS-specific
    pub const LOOS: STB = @fromBackingInt(@intCast(10));

    /// End of OS-specific
    pub const HIOS: STB = @fromBackingInt(@intCast(12));

    /// Unique symbol
    pub const GNU_UNIQUE: STB = @fromBackingInt(@intCast(@backingInt(LOOS) + 0));

    /// Start of processor-specific
    pub const LOPROC: STB = @fromBackingInt(@intCast(13));

    /// End of processor-specific
    pub const HIPROC: STB = @fromBackingInt(@intCast(15));

    /// Use `std.elf.STB.MIPS_SPLIT_COMMON` from `std.elf.STB`. Defined as `@fromBackingInt(@intCast(@backingInt(LOPROC) + 0))`.
    pub const MIPS_SPLIT_COMMON: STB = @fromBackingInt(@intCast(@backingInt(LOPROC) + 0));
  };

  /// The `std.elf.STT` enum in `std.elf`.
  pub const STT = enum {

    /// Symbol type is unspecified
    NOTYPE,

    /// Symbol is a data object
    OBJECT,

    /// Symbol is a code object
    FUNC,

    /// Symbol associated with a section
    SECTION,

    /// Symbol's name is file name
    FILE,

    /// Symbol is a common data object
    COMMON,

    /// Symbol is thread-local data object
    TLS,

    /// Number of defined types
    pub const NUM = @typeInfo(STT).@"enum".field_names.len;

    /// Start of OS-specific
    pub const LOOS: STT = @fromBackingInt(@intCast(10));

    /// End of OS-specific
    pub const HIOS: STT = @fromBackingInt(@intCast(12));

    /// Symbol is indirect code object
    pub const GNU_IFUNC: STT = @fromBackingInt(@intCast(@backingInt(LOOS) + 0));

    /// Use `std.elf.STT.HP_OPAQUE` from `std.elf.STT`. Defined as `@fromBackingInt(@intCast(@backingInt(LOOS) + 1))`.
    pub const HP_OPAQUE: STT = @fromBackingInt(@intCast(@backingInt(LOOS) + 1));

    /// Use `std.elf.STT.HP_STUB` from `std.elf.STT`. Defined as `@fromBackingInt(@intCast(@backingInt(LOOS) + 2))`.
    pub const HP_STUB: STT = @fromBackingInt(@intCast(@backingInt(LOOS) + 2));

    /// Start of processor-specific
    pub const LOPROC: STT = @fromBackingInt(@intCast(13));

    /// End of processor-specific
    pub const HIPROC: STT = @fromBackingInt(@intCast(15));

    /// Use `std.elf.STT.SPARC_REGISTER` from `std.elf.STT`. Defined as `@fromBackingInt(@intCast(@backingInt(LOPROC) + 0))`.
    pub const SPARC_REGISTER: STT = @fromBackingInt(@intCast(@backingInt(LOPROC) + 0));

    /// Use `std.elf.STT.PARISC_MILLICODE` from `std.elf.STT`. Defined as `@fromBackingInt(@intCast(@backingInt(LOPROC) + 0))`.
    pub const PARISC_MILLICODE: STT = @fromBackingInt(@intCast(@backingInt(LOPROC) + 0));

    /// Use `std.elf.STT.ARM_TFUNC` from `std.elf.STT`. Defined as `@fromBackingInt(@intCast(@backingInt(LOPROC) + 0))`.
    pub const ARM_TFUNC: STT = @fromBackingInt(@intCast(@backingInt(LOPROC) + 0));

    /// Use `std.elf.STT.ARM_16BIT` from `std.elf.STT`. Defined as `@fromBackingInt(@intCast(@backingInt(HIPROC) + 2))`.
    pub const ARM_16BIT: STT = @fromBackingInt(@intCast(@backingInt(HIPROC) + 2));
  };

  /// The `std.elf.STV` enum in `std.elf`.
  pub const STV = enum {

    /// Use `.DEFAULT` when a `std.elf.STV` value is expected.
    DEFAULT,

    /// Use `.INTERNAL` when a `std.elf.STV` value is expected.
    INTERNAL,

    /// Use `.HIDDEN` when a `std.elf.STV` value is expected.
    HIDDEN,

    /// Use `.PROTECTED` when a `std.elf.STV` value is expected.
    PROTECTED,
  };

  /// Use `std.elf.MAGIC` from `std.elf`. Defined as `"\x7fELF"`.
  pub const MAGIC = "\x7fELF";

  /// File types
  pub const ET = enum {

    /// No file type
    NONE,

    /// Relocatable file
    REL,

    /// Executable file
    EXEC,

    /// Shared object file
    DYN,

    /// Core file
    CORE,

    /// Beginning of OS-specific codes
    pub const LOOS = 0xfe00;

    /// End of OS-specific codes
    pub const HIOS = 0xfeff;

    /// Beginning of processor-specific codes
    pub const LOPROC = 0xff00;

    /// End of processor-specific codes
    pub const HIPROC = 0xffff;
  };

  /// All integers are native endian.
  pub const Header = struct {

    /// Field of `std.elf.Header` with type `bool`.
    is_64: bool,

    /// Field of `std.elf.Header` with type `Endian`.
    endian: Endian,

    /// Field of `std.elf.Header` with type `OSABI`.
    os_abi: OSABI,

    /// The meaning of this value depends on `os_abi`.
    abi_version: u8,

    /// Field of `std.elf.Header` with type `ET`.
    type: ET,

    /// Field of `std.elf.Header` with type `EM`.
    machine: EM,

    /// Field of `std.elf.Header` with type `u64`.
    entry: u64,

    /// Field of `std.elf.Header` with type `u64`.
    phoff: u64,

    /// Field of `std.elf.Header` with type `u64`.
    shoff: u64,

    /// Field of `std.elf.Header` with type `u16`.
    phentsize: u16,

    /// Field of `std.elf.Header` with type `u16`.
    phnum: u16,

    /// Field of `std.elf.Header` with type `u16`.
    shentsize: u16,

    /// Field of `std.elf.Header` with type `u16`.
    shnum: u16,

    /// Field of `std.elf.Header` with type `u16`.
    shstrndx: u16,

    /// Call `std.elf.Header.iterateProgramHeaders(h: *const Header, file_reader: *Io.File.Reader)`. The result type is `ProgramHeaderIterator`.
    pub fn iterateProgramHeaders(h: *const Header, file_reader: *Io.File.Reader) ProgramHeaderIterator { unreachable; }

    /// Call `std.elf.Header.iterateProgramHeadersBuffer(h: *const Header, buf: []const u8)`. The result type is `ProgramHeaderBufferIterator`.
    pub fn iterateProgramHeadersBuffer(h: *const Header, buf: []const u8) ProgramHeaderBufferIterator { unreachable; }

    /// Call `std.elf.Header.iterateSectionHeaders(h: *const Header, file_reader: *Io.File.Reader)`. The result type is `SectionHeaderIterator`.
    pub fn iterateSectionHeaders(h: *const Header, file_reader: *Io.File.Reader) SectionHeaderIterator { unreachable; }

    /// Call `std.elf.Header.iterateSectionHeadersBuffer(h: *const Header, buf: []const u8)`. The result type is `SectionHeaderBufferIterator`.
    pub fn iterateSectionHeadersBuffer(h: *const Header, buf: []const u8) SectionHeaderBufferIterator { unreachable; }

    /// Call `std.elf.Header.iterateDynamicSection(h: *const Header, file_reader: *Io.File.Reader, offset: u64, size: u64)`. The result type is `DynamicSectionIterator`.
    pub fn iterateDynamicSection(h: *const Header, file_reader: *Io.File.Reader, offset: u64, size: u64) DynamicSectionIterator { unreachable; }

    /// Call `std.elf.Header.iterateDynamicSectionBuffer(h: *const Header, buf: []const u8, offset: u64, size: u64)`. The result type is `DynamicSectionBufferIterator`.
    pub fn iterateDynamicSectionBuffer(h: *const Header, buf: []const u8, offset: u64, size: u64) DynamicSectionBufferIterator { unreachable; }

    /// Use `std.elf.Header.ReadError` from `std.elf.Header`. See `elf.zig` for the target-specific definition.
    pub const ReadError = undefined;

    /// If this function fails, seek position of `r` is unchanged.
    pub fn read(r: *Io.Reader) ReadError!Header { unreachable; }

    /// Call `std.elf.Header.init(hdr: anytype, endian: Endian)`. The result type is `Header`.
    pub fn init(hdr: anytype, endian: Endian) Header { unreachable; }
  };

  /// The `std.elf.ProgramHeaderIterator` struct in `std.elf`.
  pub const ProgramHeaderIterator = struct {

    /// Field of `std.elf.ProgramHeaderIterator` with type `bool`.
    is_64: bool,

    /// Field of `std.elf.ProgramHeaderIterator` with type `Endian`.
    endian: Endian,

    /// Field of `std.elf.ProgramHeaderIterator` with type `u16`.
    phnum: u16,

    /// Field of `std.elf.ProgramHeaderIterator` with type `u64`.
    phoff: u64,

    /// Field of `std.elf.ProgramHeaderIterator` with type `*Io.File.Reader`.
    file_reader: *Io.File.Reader,

    /// Field of `std.elf.ProgramHeaderIterator` with type `usize`. Defaults to `0`.
    index: usize,

    /// Call `std.elf.ProgramHeaderIterator.next(it: *ProgramHeaderIterator)`. The result type is `!?Elf64.Phdr`.
    pub fn next(it: *ProgramHeaderIterator) !?Elf64.Phdr { unreachable; }
  };

  /// The `std.elf.ProgramHeaderBufferIterator` struct in `std.elf`.
  pub const ProgramHeaderBufferIterator = struct {

    /// Field of `std.elf.ProgramHeaderBufferIterator` with type `bool`.
    is_64: bool,

    /// Field of `std.elf.ProgramHeaderBufferIterator` with type `Endian`.
    endian: Endian,

    /// Field of `std.elf.ProgramHeaderBufferIterator` with type `u16`.
    phnum: u16,

    /// Field of `std.elf.ProgramHeaderBufferIterator` with type `u64`.
    phoff: u64,

    /// Field of `std.elf.ProgramHeaderBufferIterator` with type `[]const u8`.
    buf: []const u8,

    /// Field of `std.elf.ProgramHeaderBufferIterator` with type `usize`. Defaults to `0`.
    index: usize,

    /// Call `std.elf.ProgramHeaderBufferIterator.next(it: *ProgramHeaderBufferIterator)`. The result type is `!?Elf64.Phdr`.
    pub fn next(it: *ProgramHeaderBufferIterator) !?Elf64.Phdr { unreachable; }
  };

  /// Call `std.elf.takeProgramHeader(reader: *Io.Reader, is_64: bool, endian: Endian)`. The result type is `!Elf64.Phdr`.
  pub fn takeProgramHeader(reader: *Io.Reader, is_64: bool, endian: Endian) !Elf64.Phdr { unreachable; }

  /// The `std.elf.SectionHeaderIterator` struct in `std.elf`.
  pub const SectionHeaderIterator = struct {

    /// Field of `std.elf.SectionHeaderIterator` with type `bool`.
    is_64: bool,

    /// Field of `std.elf.SectionHeaderIterator` with type `Endian`.
    endian: Endian,

    /// Field of `std.elf.SectionHeaderIterator` with type `u16`.
    shnum: u16,

    /// Field of `std.elf.SectionHeaderIterator` with type `u64`.
    shoff: u64,

    /// Field of `std.elf.SectionHeaderIterator` with type `*Io.File.Reader`.
    file_reader: *Io.File.Reader,

    /// Field of `std.elf.SectionHeaderIterator` with type `usize`. Defaults to `0`.
    index: usize,

    /// Call `std.elf.SectionHeaderIterator.next(it: *SectionHeaderIterator)`. The result type is `!?Elf64_Shdr`.
    pub fn next(it: *SectionHeaderIterator) !?Elf64_Shdr { unreachable; }
  };

  /// The `std.elf.SectionHeaderBufferIterator` struct in `std.elf`.
  pub const SectionHeaderBufferIterator = struct {

    /// Field of `std.elf.SectionHeaderBufferIterator` with type `bool`.
    is_64: bool,

    /// Field of `std.elf.SectionHeaderBufferIterator` with type `Endian`.
    endian: Endian,

    /// Field of `std.elf.SectionHeaderBufferIterator` with type `u16`.
    shnum: u16,

    /// Field of `std.elf.SectionHeaderBufferIterator` with type `u64`.
    shoff: u64,

    /// Field of `std.elf.SectionHeaderBufferIterator` with type `[]const u8`.
    buf: []const u8,

    /// Field of `std.elf.SectionHeaderBufferIterator` with type `usize`. Defaults to `0`.
    index: usize,

    /// Call `std.elf.SectionHeaderBufferIterator.next(it: *SectionHeaderBufferIterator)`. The result type is `!?Elf64_Shdr`.
    pub fn next(it: *SectionHeaderBufferIterator) !?Elf64_Shdr { unreachable; }
  };

  /// Call `std.elf.takeSectionHeader(reader: *Io.Reader, is_64: bool, endian: Endian)`. The result type is `!Elf64_Shdr`.
  pub fn takeSectionHeader(reader: *Io.Reader, is_64: bool, endian: Endian) !Elf64_Shdr { unreachable; }

  /// The `std.elf.DynamicSectionIterator` struct in `std.elf`.
  pub const DynamicSectionIterator = struct {

    /// Field of `std.elf.DynamicSectionIterator` with type `bool`.
    is_64: bool,

    /// Field of `std.elf.DynamicSectionIterator` with type `Endian`.
    endian: Endian,

    /// Field of `std.elf.DynamicSectionIterator` with type `u64`.
    offset: u64,

    /// Field of `std.elf.DynamicSectionIterator` with type `u64`.
    end_offset: u64,

    /// Field of `std.elf.DynamicSectionIterator` with type `*Io.File.Reader`.
    file_reader: *Io.File.Reader,

    /// Call `std.elf.DynamicSectionIterator.next(it: *DynamicSectionIterator)`. The result type is `!?Elf64_Dyn`.
    pub fn next(it: *DynamicSectionIterator) !?Elf64_Dyn { unreachable; }
  };

  /// The `std.elf.DynamicSectionBufferIterator` struct in `std.elf`.
  pub const DynamicSectionBufferIterator = struct {

    /// Field of `std.elf.DynamicSectionBufferIterator` with type `bool`.
    is_64: bool,

    /// Field of `std.elf.DynamicSectionBufferIterator` with type `Endian`.
    endian: Endian,

    /// Field of `std.elf.DynamicSectionBufferIterator` with type `u64`.
    offset: u64,

    /// Field of `std.elf.DynamicSectionBufferIterator` with type `u64`.
    end_offset: u64,

    /// Field of `std.elf.DynamicSectionBufferIterator` with type `[]const u8`.
    buf: []const u8,

    /// Call `std.elf.DynamicSectionBufferIterator.next(it: *DynamicSectionBufferIterator)`. The result type is `!?Elf64_Dyn`.
    pub fn next(it: *DynamicSectionBufferIterator) !?Elf64_Dyn { unreachable; }
  };

  /// Call `std.elf.takeDynamicSection(reader: *Io.Reader, is_64: bool, endian: Endian)`. The result type is `!Elf64_Dyn`.
  pub fn takeDynamicSection(reader: *Io.Reader, is_64: bool, endian: Endian) !Elf64_Dyn { unreachable; }

  /// The `std.elf.EI` struct in `std.elf`.
  pub const EI = struct {

    /// Use `std.elf.EI.CLASS` from `std.elf.EI`. Defined as `4`.
    pub const CLASS = 4;

    /// Use `std.elf.EI.DATA` from `std.elf.EI`. Defined as `5`.
    pub const DATA = 5;

    /// Use `std.elf.EI.VERSION` from `std.elf.EI`. Defined as `6`.
    pub const VERSION = 6;

    /// Use `std.elf.EI.OSABI` from `std.elf.EI`. Defined as `7`.
    pub const OSABI = 7;

    /// Use `std.elf.EI.ABIVERSION` from `std.elf.EI`. Defined as `8`.
    pub const ABIVERSION = 8;

    /// Use `std.elf.EI.PAD` from `std.elf.EI`. Defined as `9`.
    pub const PAD = 9;

    /// Use `std.elf.EI.NIDENT` from `std.elf.EI`. Defined as `16`.
    pub const NIDENT = 16;
  };

  /// Deprecated, use `std.elf.EI.CLASS`
  pub const EI_CLASS = EI.CLASS;

  /// Deprecated, use `std.elf.EI.DATA`
  pub const EI_DATA = EI.DATA;

  /// Deprecated, use `std.elf.EI.VERSION`
  pub const EI_VERSION = EI.VERSION;

  /// Deprecated, use `std.elf.EI.OSABI`
  pub const EI_OSABI = EI.OSABI;

  /// Deprecated, use `std.elf.EI.ABIVERSION`
  pub const EI_ABIVERSION = EI.ABIVERSION;

  /// Deprecated, use `std.elf.EI.PAD`
  pub const EI_PAD = EI.PAD;

  /// Deprecated, use `std.elf.EI.NIDENT`
  pub const EI_NIDENT = EI.NIDENT;

  /// Use `std.elf.Half` from `std.elf`. Defined as `u16`.
  pub const Half = u16;

  /// Use `std.elf.Word` from `std.elf`. Defined as `u32`.
  pub const Word = u32;

  /// Use `std.elf.Sword` from `std.elf`. Defined as `i32`.
  pub const Sword = i32;

  /// Use `std.elf.Xword` from `std.elf`. Defined as `u64`.
  pub const Xword = u64;

  /// Use `std.elf.Sxword` from `std.elf`. Defined as `i64`.
  pub const Sxword = i64;

  /// Use `std.elf.Section` from `std.elf`. Defined as `u16`.
  pub const Section = u16;

  /// The `std.elf.Elf32` struct in `std.elf`.
  pub const Elf32 = struct {

    /// Use `std.elf.Elf32.Addr` from `std.elf.Elf32`. Defined as `u32`.
    pub const Addr = u32;

    /// Use `std.elf.Elf32.Off` from `std.elf.Elf32`. Defined as `u32`.
    pub const Off = u32;

    /// The `std.elf.Elf32.Ehdr` struct in `std.elf.Elf32`.
    pub const Ehdr = struct {

      /// Field of `std.elf.Elf32.Ehdr` with type `Ident`.
      ident: Ident,

      /// Field of `std.elf.Elf32.Ehdr` with type `ET`.
      type: ET,

      /// Field of `std.elf.Elf32.Ehdr` with type `EM`.
      machine: EM,

      /// Field of `std.elf.Elf32.Ehdr` with type `Word`.
      version: Word,

      /// Field of `std.elf.Elf32.Ehdr` with type `Elf32.Addr`.
      entry: Elf32.Addr,

      /// Field of `std.elf.Elf32.Ehdr` with type `Elf32.Off`.
      phoff: Elf32.Off,

      /// Field of `std.elf.Elf32.Ehdr` with type `Elf32.Off`.
      shoff: Elf32.Off,

      /// Field of `std.elf.Elf32.Ehdr` with type `EhdrFlags`.
      flags: EhdrFlags,

      /// Field of `std.elf.Elf32.Ehdr` with type `Half`.
      ehsize: Half,

      /// Field of `std.elf.Elf32.Ehdr` with type `Half`.
      phentsize: Half,

      /// Field of `std.elf.Elf32.Ehdr` with type `Half`.
      phnum: Half,

      /// Field of `std.elf.Elf32.Ehdr` with type `Half`.
      shentsize: Half,

      /// Field of `std.elf.Elf32.Ehdr` with type `Half`.
      shnum: Half,

      /// Field of `std.elf.Elf32.Ehdr` with type `Half`.
      shstrndx: Half,
    };

    /// The `std.elf.Elf32.Phdr` struct in `std.elf.Elf32`.
    pub const Phdr = struct {

      /// Field of `std.elf.Elf32.Phdr` with type `PT`.
      type: PT,

      /// Field of `std.elf.Elf32.Phdr` with type `Elf32.Off`.
      offset: Elf32.Off,

      /// Field of `std.elf.Elf32.Phdr` with type `Elf32.Addr`.
      vaddr: Elf32.Addr,

      /// Field of `std.elf.Elf32.Phdr` with type `Elf32.Addr`.
      paddr: Elf32.Addr,

      /// Field of `std.elf.Elf32.Phdr` with type `Word`.
      filesz: Word,

      /// Field of `std.elf.Elf32.Phdr` with type `Word`.
      memsz: Word,

      /// Field of `std.elf.Elf32.Phdr` with type `PF`.
      flags: PF,
    };

    /// The `std.elf.Elf32.Shdr` struct in `std.elf.Elf32`.
    pub const Shdr = struct {

      /// Field of `std.elf.Elf32.Shdr` with type `Word`.
      name: Word,

      /// Field of `std.elf.Elf32.Shdr` with type `SHT`.
      type: SHT,

      /// Field of `std.elf.Elf32.Shdr` with type `packed struct(Word) { shf: SHF }`.
      flags: packed struct(Word) { shf: SHF },

      /// Field of `std.elf.Elf32.Shdr` with type `Elf32.Addr`.
      addr: Elf32.Addr,

      /// Field of `std.elf.Elf32.Shdr` with type `Elf32.Off`.
      offset: Elf32.Off,

      /// Field of `std.elf.Elf32.Shdr` with type `Word`.
      size: Word,

      /// Field of `std.elf.Elf32.Shdr` with type `Word`.
      link: Word,

      /// Field of `std.elf.Elf32.Shdr` with type `Word`.
      info: Word,

      /// Field of `std.elf.Elf32.Shdr` with type `Word`.
      addralign: Word,

      /// Field of `std.elf.Elf32.Shdr` with type `Word`.
      entsize: Word,
    };

    /// The `std.elf.Elf32.Chdr` struct in `std.elf.Elf32`.
    pub const Chdr = struct {

      /// Field of `std.elf.Elf32.Chdr` with type `COMPRESS`.
      type: COMPRESS,

      /// Field of `std.elf.Elf32.Chdr` with type `Word`.
      size: Word,

      /// Field of `std.elf.Elf32.Chdr` with type `Word`.
      addralign: Word,
    };

    /// The `std.elf.Elf32.Sym` struct in `std.elf.Elf32`.
    pub const Sym = struct {

      /// Field of `std.elf.Elf32.Sym` with type `Word`.
      name: Word,

      /// Field of `std.elf.Elf32.Sym` with type `Elf32.Addr`.
      value: Elf32.Addr,

      /// Field of `std.elf.Elf32.Sym` with type `Word`.
      size: Word,

      /// Field of `std.elf.Elf32.Sym` with type `Info`.
      info: Info,

      /// Field of `std.elf.Elf32.Sym` with type `Other`.
      other: Other,

      /// Field of `std.elf.Elf32.Sym` with type `Section`.
      shndx: Section,

      /// The `std.elf.Elf32.Sym.Info` struct in `std.elf.Elf32.Sym`.
      pub const Info = struct {

        /// Field of `std.elf.Elf32.Sym.Info` with type `STT`.
        type: STT,

        /// Field of `std.elf.Elf32.Sym.Info` with type `STB`.
        bind: STB,
      };

      /// The `std.elf.Elf32.Sym.Other` struct in `std.elf.Elf32.Sym`.
      pub const Other = struct {

        /// Field of `std.elf.Elf32.Sym.Other` with type `STV`.
        visibility: STV,

        /// Field of `std.elf.Elf32.Sym.Other` with type `u5`. Defaults to `0`.
        unused: u5,
      };
    };

    /// The `std.elf.Elf32.Rel` struct in `std.elf.Elf32`.
    pub const Rel = struct {

      /// Field of `std.elf.Elf32.Rel` with type `Elf32.Addr`.
      offset: Elf32.Addr,

      /// Field of `std.elf.Elf32.Rel` with type `Info`.
      info: Info,

      /// Field of `std.elf.Elf32.Rel` with type `u0`. Defaults to `0`.
      addend: u0,

      /// The `std.elf.Elf32.Rel.Info` struct in `std.elf.Elf32.Rel`.
      pub const Info = struct {

        /// Field of `std.elf.Elf32.Rel.Info` with type `u8`.
        type: u8,

        /// Field of `std.elf.Elf32.Rel.Info` with type `u24`.
        sym: u24,
      };
    };

    /// The `std.elf.Elf32.Rela` struct in `std.elf.Elf32`.
    pub const Rela = struct {

      /// Field of `std.elf.Elf32.Rela` with type `Elf32.Addr`.
      offset: Elf32.Addr,

      /// Field of `std.elf.Elf32.Rela` with type `Info`.
      info: Info,

      /// Field of `std.elf.Elf32.Rela` with type `i32`.
      addend: i32,

      /// Use `std.elf.Elf32.Rela.Info` from `std.elf.Elf32.Rela`. Defined as `Elf32.Rel.Info`.
      pub const Info = Elf32.Rel.Info;
    };
  };

  /// The `std.elf.Elf64` struct in `std.elf`.
  pub const Elf64 = struct {

    /// Use `std.elf.Elf64.Addr` from `std.elf.Elf64`. Defined as `u64`.
    pub const Addr = u64;

    /// Use `std.elf.Elf64.Off` from `std.elf.Elf64`. Defined as `u64`.
    pub const Off = u64;

    /// The `std.elf.Elf64.Ehdr` struct in `std.elf.Elf64`.
    pub const Ehdr = struct {

      /// Field of `std.elf.Elf64.Ehdr` with type `Ident`.
      ident: Ident,

      /// Field of `std.elf.Elf64.Ehdr` with type `ET`.
      type: ET,

      /// Field of `std.elf.Elf64.Ehdr` with type `EM`.
      machine: EM,

      /// Field of `std.elf.Elf64.Ehdr` with type `Word`.
      version: Word,

      /// Field of `std.elf.Elf64.Ehdr` with type `Elf64.Addr`.
      entry: Elf64.Addr,

      /// Field of `std.elf.Elf64.Ehdr` with type `Elf64.Off`.
      phoff: Elf64.Off,

      /// Field of `std.elf.Elf64.Ehdr` with type `Elf64.Off`.
      shoff: Elf64.Off,

      /// Field of `std.elf.Elf64.Ehdr` with type `EhdrFlags`.
      flags: EhdrFlags,

      /// Field of `std.elf.Elf64.Ehdr` with type `Half`.
      ehsize: Half,

      /// Field of `std.elf.Elf64.Ehdr` with type `Half`.
      phentsize: Half,

      /// Field of `std.elf.Elf64.Ehdr` with type `Half`.
      phnum: Half,

      /// Field of `std.elf.Elf64.Ehdr` with type `Half`.
      shentsize: Half,

      /// Field of `std.elf.Elf64.Ehdr` with type `Half`.
      shnum: Half,

      /// Field of `std.elf.Elf64.Ehdr` with type `Half`.
      shstrndx: Half,
    };

    /// The `std.elf.Elf64.Phdr` struct in `std.elf.Elf64`.
    pub const Phdr = struct {

      /// Field of `std.elf.Elf64.Phdr` with type `PT`.
      type: PT,

      /// Field of `std.elf.Elf64.Phdr` with type `PF`.
      flags: PF,

      /// Field of `std.elf.Elf64.Phdr` with type `Elf64.Off`.
      offset: Elf64.Off,

      /// Field of `std.elf.Elf64.Phdr` with type `Elf64.Addr`.
      vaddr: Elf64.Addr,

      /// Field of `std.elf.Elf64.Phdr` with type `Elf64.Addr`.
      paddr: Elf64.Addr,

      /// Field of `std.elf.Elf64.Phdr` with type `Xword`.
      filesz: Xword,

      /// Field of `std.elf.Elf64.Phdr` with type `Xword`.
      memsz: Xword,
    };

    /// The `std.elf.Elf64.Shdr` struct in `std.elf.Elf64`.
    pub const Shdr = struct {

      /// Field of `std.elf.Elf64.Shdr` with type `Word`.
      name: Word,

      /// Field of `std.elf.Elf64.Shdr` with type `SHT`.
      type: SHT,

      /// Field of `std.elf.Elf64.Shdr` with type `packed struct(Xword) { shf: SHF, unused: Word`. Defaults to `0 }`.
      flags: packed struct(Xword) { shf: SHF, unused: Word,

      /// Field of `std.elf.Elf64.Shdr` with type `Elf64.Addr`.
      addr: Elf64.Addr,

      /// Field of `std.elf.Elf64.Shdr` with type `Elf64.Off`.
      offset: Elf64.Off,

      /// Field of `std.elf.Elf64.Shdr` with type `Xword`.
      size: Xword,

      /// Field of `std.elf.Elf64.Shdr` with type `Word`.
      link: Word,

      /// Field of `std.elf.Elf64.Shdr` with type `Word`.
      info: Word,

      /// Field of `std.elf.Elf64.Shdr` with type `Xword`.
      addralign: Xword,

      /// Field of `std.elf.Elf64.Shdr` with type `Xword`.
      entsize: Xword,
    };

    /// The `std.elf.Elf64.Chdr` struct in `std.elf.Elf64`.
    pub const Chdr = struct {

      /// Field of `std.elf.Elf64.Chdr` with type `COMPRESS`.
      type: COMPRESS,

      /// Field of `std.elf.Elf64.Chdr` with type `Word`. Defaults to `0`.
      reserved: Word,

      /// Field of `std.elf.Elf64.Chdr` with type `Xword`.
      size: Xword,

      /// Field of `std.elf.Elf64.Chdr` with type `Xword`.
      addralign: Xword,
    };

    /// The `std.elf.Elf64.Sym` struct in `std.elf.Elf64`.
    pub const Sym = struct {

      /// Field of `std.elf.Elf64.Sym` with type `Word`.
      name: Word,

      /// Field of `std.elf.Elf64.Sym` with type `Info`.
      info: Info,

      /// Field of `std.elf.Elf64.Sym` with type `Other`.
      other: Other,

      /// Field of `std.elf.Elf64.Sym` with type `Section`.
      shndx: Section,

      /// Field of `std.elf.Elf64.Sym` with type `Elf64.Addr`.
      value: Elf64.Addr,

      /// Field of `std.elf.Elf64.Sym` with type `Xword`.
      size: Xword,

      /// Use `std.elf.Elf64.Sym.Info` from `std.elf.Elf64.Sym`. Defined as `Elf32.Sym.Info`.
      pub const Info = Elf32.Sym.Info;

      /// Use `std.elf.Elf64.Sym.Other` from `std.elf.Elf64.Sym`. Defined as `Elf32.Sym.Other`.
      pub const Other = Elf32.Sym.Other;
    };

    /// The `std.elf.Elf64.Rel` struct in `std.elf.Elf64`.
    pub const Rel = struct {

      /// Field of `std.elf.Elf64.Rel` with type `Elf64.Addr`.
      offset: Elf64.Addr,

      /// Field of `std.elf.Elf64.Rel` with type `Info`.
      info: Info,

      /// Field of `std.elf.Elf64.Rel` with type `u0`. Defaults to `0`.
      addend: u0,

      /// The `std.elf.Elf64.Rel.Info` struct in `std.elf.Elf64.Rel`.
      pub const Info = struct {

        /// Field of `std.elf.Elf64.Rel.Info` with type `u32`.
        type: u32,

        /// Field of `std.elf.Elf64.Rel.Info` with type `u32`.
        sym: u32,
      };
    };

    /// The `std.elf.Elf64.Rela` struct in `std.elf.Elf64`.
    pub const Rela = struct {

      /// Field of `std.elf.Elf64.Rela` with type `Elf64.Addr`.
      offset: Elf64.Addr,

      /// Field of `std.elf.Elf64.Rela` with type `Info`.
      info: Info,

      /// Field of `std.elf.Elf64.Rela` with type `i64`.
      addend: i64,

      /// Use `std.elf.Elf64.Rela.Info` from `std.elf.Elf64.Rela`. Defined as `Elf64.Rel.Info`.
      pub const Info = Elf64.Rel.Info;
    };
  };

  /// Use `std.elf.ElfN` from `std.elf`. See `elf.zig` for the target-specific definition.
  pub const ElfN = undefined;

  /// Deprecated, use `std.elf.Xword`
  pub const Elf32_Xword = Xword;

  /// Deprecated, use `std.elf.Sxword`
  pub const Elf32_Sxword = Sxword;

  /// Deprecated, use `std.elf.Xword`
  pub const Elf64_Xword = Xword;

  /// Deprecated, use `std.elf.Sxword`
  pub const Elf64_Sxword = i64;

  /// Deprecated, use `std.elf.Elf32.Addr`
  pub const Elf32_Addr = u32;

  /// Deprecated, use `std.elf.Elf64.Addr`
  pub const Elf64_Addr = u64;

  /// Deprecated, use `std.elf.Elf32.Off`
  pub const Elf32_Off = u32;

  /// Deprecated, use `std.elf.Elf64.Off`
  pub const Elf64_Off = u64;

  /// Deprecated, use `std.elf.Section`
  pub const Elf32_Section = u16;

  /// Deprecated, use `std.elf.Section`
  pub const Elf64_Section = u16;

  /// Deprecated, use `std.elf.Elf32.Ehdr`
  pub const Elf32_Ehdr = struct {

    /// Field of `std.elf.Elf32_Ehdr` with type `[EI_NIDENT]u8`.
    e_ident: [EI_NIDENT]u8,

    /// Field of `std.elf.Elf32_Ehdr` with type `ET`.
    e_type: ET,

    /// Field of `std.elf.Elf32_Ehdr` with type `EM`.
    e_machine: EM,

    /// Field of `std.elf.Elf32_Ehdr` with type `Word`.
    e_version: Word,

    /// Field of `std.elf.Elf32_Ehdr` with type `Elf32_Addr`.
    e_entry: Elf32_Addr,

    /// Field of `std.elf.Elf32_Ehdr` with type `Elf32_Off`.
    e_phoff: Elf32_Off,

    /// Field of `std.elf.Elf32_Ehdr` with type `Elf32_Off`.
    e_shoff: Elf32_Off,

    /// Field of `std.elf.Elf32_Ehdr` with type `Word`.
    e_flags: Word,

    /// Field of `std.elf.Elf32_Ehdr` with type `Half`.
    e_ehsize: Half,

    /// Field of `std.elf.Elf32_Ehdr` with type `Half`.
    e_phentsize: Half,

    /// Field of `std.elf.Elf32_Ehdr` with type `Half`.
    e_phnum: Half,

    /// Field of `std.elf.Elf32_Ehdr` with type `Half`.
    e_shentsize: Half,

    /// Field of `std.elf.Elf32_Ehdr` with type `Half`.
    e_shnum: Half,

    /// Field of `std.elf.Elf32_Ehdr` with type `Half`.
    e_shstrndx: Half,
  };

  /// Deprecated, use `std.elf.Elf64.Ehdr`
  pub const Elf64_Ehdr = struct {

    /// Field of `std.elf.Elf64_Ehdr` with type `[EI.NIDENT]u8`.
    e_ident: [EI.NIDENT]u8,

    /// Field of `std.elf.Elf64_Ehdr` with type `ET`.
    e_type: ET,

    /// Field of `std.elf.Elf64_Ehdr` with type `EM`.
    e_machine: EM,

    /// Field of `std.elf.Elf64_Ehdr` with type `Word`.
    e_version: Word,

    /// Field of `std.elf.Elf64_Ehdr` with type `Elf64_Addr`.
    e_entry: Elf64_Addr,

    /// Field of `std.elf.Elf64_Ehdr` with type `Elf64_Off`.
    e_phoff: Elf64_Off,

    /// Field of `std.elf.Elf64_Ehdr` with type `Elf64_Off`.
    e_shoff: Elf64_Off,

    /// Field of `std.elf.Elf64_Ehdr` with type `Word`.
    e_flags: Word,

    /// Field of `std.elf.Elf64_Ehdr` with type `Half`.
    e_ehsize: Half,

    /// Field of `std.elf.Elf64_Ehdr` with type `Half`.
    e_phentsize: Half,

    /// Field of `std.elf.Elf64_Ehdr` with type `Half`.
    e_phnum: Half,

    /// Field of `std.elf.Elf64_Ehdr` with type `Half`.
    e_shentsize: Half,

    /// Field of `std.elf.Elf64_Ehdr` with type `Half`.
    e_shnum: Half,

    /// Field of `std.elf.Elf64_Ehdr` with type `Half`.
    e_shstrndx: Half,
  };

  /// Deprecated, use `std.elf.Elf32.Shdr`
  pub const Elf32_Shdr = struct {

    /// Field of `std.elf.Elf32_Shdr` with type `Word`.
    sh_name: Word,

    /// Field of `std.elf.Elf32_Shdr` with type `Word`.
    sh_type: Word,

    /// Field of `std.elf.Elf32_Shdr` with type `Word`.
    sh_flags: Word,

    /// Field of `std.elf.Elf32_Shdr` with type `Elf32_Addr`.
    sh_addr: Elf32_Addr,

    /// Field of `std.elf.Elf32_Shdr` with type `Elf32_Off`.
    sh_offset: Elf32_Off,

    /// Field of `std.elf.Elf32_Shdr` with type `Word`.
    sh_size: Word,

    /// Field of `std.elf.Elf32_Shdr` with type `Word`.
    sh_link: Word,

    /// Field of `std.elf.Elf32_Shdr` with type `Word`.
    sh_info: Word,

    /// Field of `std.elf.Elf32_Shdr` with type `Word`.
    sh_addralign: Word,

    /// Field of `std.elf.Elf32_Shdr` with type `Word`.
    sh_entsize: Word,
  };

  /// Deprecated, use `std.elf.Elf64.Shdr`
  pub const Elf64_Shdr = struct {

    /// Field of `std.elf.Elf64_Shdr` with type `Word`.
    sh_name: Word,

    /// Field of `std.elf.Elf64_Shdr` with type `Word`.
    sh_type: Word,

    /// Field of `std.elf.Elf64_Shdr` with type `Elf64_Xword`.
    sh_flags: Elf64_Xword,

    /// Field of `std.elf.Elf64_Shdr` with type `Elf64_Addr`.
    sh_addr: Elf64_Addr,

    /// Field of `std.elf.Elf64_Shdr` with type `Elf64_Off`.
    sh_offset: Elf64_Off,

    /// Field of `std.elf.Elf64_Shdr` with type `Elf64_Xword`.
    sh_size: Elf64_Xword,

    /// Field of `std.elf.Elf64_Shdr` with type `Word`.
    sh_link: Word,

    /// Field of `std.elf.Elf64_Shdr` with type `Word`.
    sh_info: Word,

    /// Field of `std.elf.Elf64_Shdr` with type `Elf64_Xword`.
    sh_addralign: Elf64_Xword,

    /// Field of `std.elf.Elf64_Shdr` with type `Elf64_Xword`.
    sh_entsize: Elf64_Xword,
  };

  /// Deprecated, use `std.elf.Elf32.Chdr`
  pub const Elf32_Chdr = struct {

    /// Field of `std.elf.Elf32_Chdr` with type `COMPRESS`.
    ch_type: COMPRESS,

    /// Field of `std.elf.Elf32_Chdr` with type `Word`.
    ch_size: Word,

    /// Field of `std.elf.Elf32_Chdr` with type `Word`.
    ch_addralign: Word,
  };

  /// Deprecated, use `std.elf.Elf64.Chdr`
  pub const Elf64_Chdr = struct {

    /// Field of `std.elf.Elf64_Chdr` with type `COMPRESS`.
    ch_type: COMPRESS,

    /// Field of `std.elf.Elf64_Chdr` with type `Word`. Defaults to `0`.
    ch_reserved: Word,

    /// Field of `std.elf.Elf64_Chdr` with type `Elf64_Xword`.
    ch_size: Elf64_Xword,

    /// Field of `std.elf.Elf64_Chdr` with type `Elf64_Xword`.
    ch_addralign: Elf64_Xword,
  };

  /// Deprecated, use `std.elf.Elf32.Sym`
  pub const Elf32_Sym = struct {

    /// Field of `std.elf.Elf32_Sym` with type `Word`.
    st_name: Word,

    /// Field of `std.elf.Elf32_Sym` with type `Elf32_Addr`.
    st_value: Elf32_Addr,

    /// Field of `std.elf.Elf32_Sym` with type `Word`.
    st_size: Word,

    /// Field of `std.elf.Elf32_Sym` with type `u8`.
    st_info: u8,

    /// Field of `std.elf.Elf32_Sym` with type `u8`.
    st_other: u8,

    /// Field of `std.elf.Elf32_Sym` with type `Elf32_Section`.
    st_shndx: Elf32_Section,

    /// Call `std.elf.Elf32_Sym.st_type(self: @This())`. The result type is `u4`.
    pub fn st_type(self: @This()) u4 { unreachable; }

    /// Call `std.elf.Elf32_Sym.st_bind(self: @This())`. The result type is `u4`.
    pub fn st_bind(self: @This()) u4 { unreachable; }
  };

  /// Deprecated, use `std.elf.Elf64.Sym`
  pub const Elf64_Sym = struct {

    /// Field of `std.elf.Elf64_Sym` with type `Word`.
    st_name: Word,

    /// Field of `std.elf.Elf64_Sym` with type `u8`.
    st_info: u8,

    /// Field of `std.elf.Elf64_Sym` with type `u8`.
    st_other: u8,

    /// Field of `std.elf.Elf64_Sym` with type `Elf64_Section`.
    st_shndx: Elf64_Section,

    /// Field of `std.elf.Elf64_Sym` with type `Elf64_Addr`.
    st_value: Elf64_Addr,

    /// Field of `std.elf.Elf64_Sym` with type `Elf64_Xword`.
    st_size: Elf64_Xword,

    /// Call `std.elf.Elf64_Sym.st_type(self: @This())`. The result type is `u4`.
    pub fn st_type(self: @This()) u4 { unreachable; }

    /// Call `std.elf.Elf64_Sym.st_bind(self: @This())`. The result type is `u4`.
    pub fn st_bind(self: @This()) u4 { unreachable; }
  };

  /// The `std.elf.Elf32_Syminfo` struct in `std.elf`.
  pub const Elf32_Syminfo = struct {

    /// Field of `std.elf.Elf32_Syminfo` with type `Half`.
    si_boundto: Half,

    /// Field of `std.elf.Elf32_Syminfo` with type `Half`.
    si_flags: Half,
  };

  /// The `std.elf.Elf64_Syminfo` struct in `std.elf`.
  pub const Elf64_Syminfo = struct {

    /// Field of `std.elf.Elf64_Syminfo` with type `Half`.
    si_boundto: Half,

    /// Field of `std.elf.Elf64_Syminfo` with type `Half`.
    si_flags: Half,
  };

  /// The `std.elf.Elf32_Rel` struct in `std.elf`.
  pub const Elf32_Rel = struct {

    /// Field of `std.elf.Elf32_Rel` with type `Elf32_Addr`.
    r_offset: Elf32_Addr,

    /// Field of `std.elf.Elf32_Rel` with type `Word`.
    r_info: Word,

    /// Call `std.elf.Elf32_Rel.r_sym(self: @This())`. The result type is `u24`.
    pub fn r_sym(self: @This()) u24 { unreachable; }

    /// Call `std.elf.Elf32_Rel.r_type(self: @This())`. The result type is `u8`.
    pub fn r_type(self: @This()) u8 { unreachable; }
  };

  /// The `std.elf.Elf64_Rel` struct in `std.elf`.
  pub const Elf64_Rel = struct {

    /// Field of `std.elf.Elf64_Rel` with type `Elf64_Addr`.
    r_offset: Elf64_Addr,

    /// Field of `std.elf.Elf64_Rel` with type `Elf64_Xword`.
    r_info: Elf64_Xword,

    /// Call `std.elf.Elf64_Rel.r_sym(self: @This())`. The result type is `u32`.
    pub fn r_sym(self: @This()) u32 { unreachable; }

    /// Call `std.elf.Elf64_Rel.r_type(self: @This())`. The result type is `u32`.
    pub fn r_type(self: @This()) u32 { unreachable; }
  };

  /// The `std.elf.Elf32_Rela` struct in `std.elf`.
  pub const Elf32_Rela = struct {

    /// Field of `std.elf.Elf32_Rela` with type `Elf32_Addr`.
    r_offset: Elf32_Addr,

    /// Field of `std.elf.Elf32_Rela` with type `Word`.
    r_info: Word,

    /// Field of `std.elf.Elf32_Rela` with type `Sword`.
    r_addend: Sword,

    /// Call `std.elf.Elf32_Rela.r_sym(self: @This())`. The result type is `u24`.
    pub fn r_sym(self: @This()) u24 { unreachable; }

    /// Call `std.elf.Elf32_Rela.r_type(self: @This())`. The result type is `u8`.
    pub fn r_type(self: @This()) u8 { unreachable; }
  };

  /// The `std.elf.Elf64_Rela` struct in `std.elf`.
  pub const Elf64_Rela = struct {

    /// Field of `std.elf.Elf64_Rela` with type `Elf64_Addr`.
    r_offset: Elf64_Addr,

    /// Field of `std.elf.Elf64_Rela` with type `Elf64_Xword`.
    r_info: Elf64_Xword,

    /// Field of `std.elf.Elf64_Rela` with type `Elf64_Sxword`.
    r_addend: Elf64_Sxword,

    /// Call `std.elf.Elf64_Rela.r_sym(self: @This())`. The result type is `u32`.
    pub fn r_sym(self: @This()) u32 { unreachable; }

    /// Call `std.elf.Elf64_Rela.r_type(self: @This())`. The result type is `u32`.
    pub fn r_type(self: @This()) u32 { unreachable; }
  };

  /// Use `std.elf.Elf32_Relr` from `std.elf`. Defined as `Word`.
  pub const Elf32_Relr = Word;

  /// Use `std.elf.Elf64_Relr` from `std.elf`. Defined as `Elf64_Xword`.
  pub const Elf64_Relr = Elf64_Xword;

  /// The `std.elf.Elf32_Dyn` struct in `std.elf`.
  pub const Elf32_Dyn = struct {

    /// Field of `std.elf.Elf32_Dyn` with type `Sword`.
    d_tag: Sword,

    /// Field of `std.elf.Elf32_Dyn` with type `Elf32_Addr`.
    d_val: Elf32_Addr,
  };

  /// The `std.elf.Elf64_Dyn` struct in `std.elf`.
  pub const Elf64_Dyn = struct {

    /// Field of `std.elf.Elf64_Dyn` with type `Elf64_Sxword`.
    d_tag: Elf64_Sxword,

    /// Field of `std.elf.Elf64_Dyn` with type `Elf64_Addr`.
    d_val: Elf64_Addr,
  };

  /// The `std.elf.Verdef` struct in `std.elf`.
  pub const Verdef = struct {

    /// Field of `std.elf.Verdef` with type `Half`.
    version: Half,

    /// Field of `std.elf.Verdef` with type `Half`.
    flags: Half,

    /// Field of `std.elf.Verdef` with type `VER_NDX`.
    ndx: VER_NDX,

    /// Field of `std.elf.Verdef` with type `Half`.
    cnt: Half,

    /// Field of `std.elf.Verdef` with type `Word`.
    hash: Word,

    /// Field of `std.elf.Verdef` with type `Word`.
    aux: Word,

    /// Field of `std.elf.Verdef` with type `Word`.
    next: Word,
  };

  /// The `std.elf.Verdaux` struct in `std.elf`.
  pub const Verdaux = struct {

    /// Field of `std.elf.Verdaux` with type `Word`.
    name: Word,

    /// Field of `std.elf.Verdaux` with type `Word`.
    next: Word,
  };

  /// Deprecated, use `std.elf.Verneed`
  pub const Elf32_Verneed = struct {

    /// Field of `std.elf.Elf32_Verneed` with type `Half`.
    vn_version: Half,

    /// Field of `std.elf.Elf32_Verneed` with type `Half`.
    vn_cnt: Half,

    /// Field of `std.elf.Elf32_Verneed` with type `Word`.
    vn_file: Word,

    /// Field of `std.elf.Elf32_Verneed` with type `Word`.
    vn_aux: Word,

    /// Field of `std.elf.Elf32_Verneed` with type `Word`.
    vn_next: Word,
  };

  /// Deprecated, use `std.elf.Verneed`
  pub const Elf64_Verneed = struct {

    /// Field of `std.elf.Elf64_Verneed` with type `Half`.
    vn_version: Half,

    /// Field of `std.elf.Elf64_Verneed` with type `Half`.
    vn_cnt: Half,

    /// Field of `std.elf.Elf64_Verneed` with type `Word`.
    vn_file: Word,

    /// Field of `std.elf.Elf64_Verneed` with type `Word`.
    vn_aux: Word,

    /// Field of `std.elf.Elf64_Verneed` with type `Word`.
    vn_next: Word,
  };

  /// The `std.elf.Verneed` struct in `std.elf`.
  pub const Verneed = struct {

    /// Field of `std.elf.Verneed` with type `Half`.
    version: Half,

    /// Field of `std.elf.Verneed` with type `Half`.
    cnt: Half,

    /// Field of `std.elf.Verneed` with type `Word`.
    file: Word,

    /// Field of `std.elf.Verneed` with type `Word`.
    aux: Word,

    /// Field of `std.elf.Verneed` with type `Word`.
    next: Word,
  };

  /// The `std.elf.Vernaux` struct in `std.elf`.
  pub const Vernaux = struct {

    /// Field of `std.elf.Vernaux` with type `Word`.
    hash: Word,

    /// Field of `std.elf.Vernaux` with type `Half`.
    flags: Half,

    /// Field of `std.elf.Vernaux` with type `Half`.
    other: Half,

    /// Field of `std.elf.Vernaux` with type `Word`.
    name: Word,

    /// Field of `std.elf.Vernaux` with type `Word`.
    next: Word,
  };

  /// The `std.elf.Elf32_auxv_t` struct in `std.elf`.
  pub const Elf32_auxv_t = struct {

    /// Field of `std.elf.Elf32_auxv_t` with type `u32`.
    a_type: u32,
  };

  /// The `std.elf.Elf64_auxv_t` struct in `std.elf`.
  pub const Elf64_auxv_t = struct {

    /// Field of `std.elf.Elf64_auxv_t` with type `if (native_os == .netbsd or native_os == .openbsd) u32 else u64`.
    a_type: if (native_os == .netbsd or native_os == .openbsd) u32 else u64,
  };

  /// The `std.elf.Elf32_Nhdr` struct in `std.elf`.
  pub const Elf32_Nhdr = struct {

    /// Field of `std.elf.Elf32_Nhdr` with type `Word`.
    n_namesz: Word,

    /// Field of `std.elf.Elf32_Nhdr` with type `Word`.
    n_descsz: Word,

    /// Field of `std.elf.Elf32_Nhdr` with type `Word`.
    n_type: Word,
  };

  /// The `std.elf.Elf64_Nhdr` struct in `std.elf`.
  pub const Elf64_Nhdr = struct {

    /// Field of `std.elf.Elf64_Nhdr` with type `Word`.
    n_namesz: Word,

    /// Field of `std.elf.Elf64_Nhdr` with type `Word`.
    n_descsz: Word,

    /// Field of `std.elf.Elf64_Nhdr` with type `Word`.
    n_type: Word,
  };

  /// The `std.elf.Elf32_Move` struct in `std.elf`.
  pub const Elf32_Move = struct {

    /// Field of `std.elf.Elf32_Move` with type `Elf32_Xword`.
    m_value: Elf32_Xword,

    /// Field of `std.elf.Elf32_Move` with type `Word`.
    m_info: Word,

    /// Field of `std.elf.Elf32_Move` with type `Word`.
    m_poffset: Word,

    /// Field of `std.elf.Elf32_Move` with type `Half`.
    m_repeat: Half,

    /// Field of `std.elf.Elf32_Move` with type `Half`.
    m_stride: Half,
  };

  /// The `std.elf.Elf64_Move` struct in `std.elf`.
  pub const Elf64_Move = struct {

    /// Field of `std.elf.Elf64_Move` with type `Elf64_Xword`.
    m_value: Elf64_Xword,

    /// Field of `std.elf.Elf64_Move` with type `Elf64_Xword`.
    m_info: Elf64_Xword,

    /// Field of `std.elf.Elf64_Move` with type `Elf64_Xword`.
    m_poffset: Elf64_Xword,

    /// Field of `std.elf.Elf64_Move` with type `Half`.
    m_repeat: Half,

    /// Field of `std.elf.Elf64_Move` with type `Half`.
    m_stride: Half,
  };

  /// The `std.elf.Elf32_gptab` union in `std.elf`.
  pub const Elf32_gptab = union {
  };

  /// The `std.elf.Elf32_RegInfo` struct in `std.elf`.
  pub const Elf32_RegInfo = struct {

    /// Field of `std.elf.Elf32_RegInfo` with type `Word`.
    ri_gprmask: Word,

    /// Field of `std.elf.Elf32_RegInfo` with type `[4]Word`.
    ri_cprmask: [4]Word,

    /// Field of `std.elf.Elf32_RegInfo` with type `Sword`.
    ri_gp_value: Sword,
  };

  /// The `std.elf.Elf_Options` struct in `std.elf`.
  pub const Elf_Options = struct {

    /// Field of `std.elf.Elf_Options` with type `u8`.
    kind: u8,

    /// Field of `std.elf.Elf_Options` with type `u8`.
    size: u8,

    /// Field of `std.elf.Elf_Options` with type `Elf32_Section`.
    section: Elf32_Section,

    /// Field of `std.elf.Elf_Options` with type `Word`.
    info: Word,
  };

  /// The `std.elf.Elf_Options_Hw` struct in `std.elf`.
  pub const Elf_Options_Hw = struct {

    /// Field of `std.elf.Elf_Options_Hw` with type `Word`.
    hwp_flags1: Word,

    /// Field of `std.elf.Elf_Options_Hw` with type `Word`.
    hwp_flags2: Word,
  };

  /// The `std.elf.Elf32_Lib` struct in `std.elf`.
  pub const Elf32_Lib = struct {

    /// Field of `std.elf.Elf32_Lib` with type `Word`.
    l_name: Word,

    /// Field of `std.elf.Elf32_Lib` with type `Word`.
    l_time_stamp: Word,

    /// Field of `std.elf.Elf32_Lib` with type `Word`.
    l_checksum: Word,

    /// Field of `std.elf.Elf32_Lib` with type `Word`.
    l_version: Word,

    /// Field of `std.elf.Elf32_Lib` with type `Word`.
    l_flags: Word,
  };

  /// The `std.elf.Elf64_Lib` struct in `std.elf`.
  pub const Elf64_Lib = struct {

    /// Field of `std.elf.Elf64_Lib` with type `Word`.
    l_name: Word,

    /// Field of `std.elf.Elf64_Lib` with type `Word`.
    l_time_stamp: Word,

    /// Field of `std.elf.Elf64_Lib` with type `Word`.
    l_checksum: Word,

    /// Field of `std.elf.Elf64_Lib` with type `Word`.
    l_version: Word,

    /// Field of `std.elf.Elf64_Lib` with type `Word`.
    l_flags: Word,
  };

  /// Use `std.elf.Elf32_Conflict` from `std.elf`. Defined as `Elf32_Addr`.
  pub const Elf32_Conflict = Elf32_Addr;

  /// The `std.elf.Elf_MIPS_ABIFlags_v0` struct in `std.elf`.
  pub const Elf_MIPS_ABIFlags_v0 = struct {

    /// Field of `std.elf.Elf_MIPS_ABIFlags_v0` with type `Half`.
    version: Half,

    /// Field of `std.elf.Elf_MIPS_ABIFlags_v0` with type `u8`.
    isa_level: u8,

    /// Field of `std.elf.Elf_MIPS_ABIFlags_v0` with type `u8`.
    isa_rev: u8,

    /// Field of `std.elf.Elf_MIPS_ABIFlags_v0` with type `u8`.
    gpr_size: u8,

    /// Field of `std.elf.Elf_MIPS_ABIFlags_v0` with type `u8`.
    cpr1_size: u8,

    /// Field of `std.elf.Elf_MIPS_ABIFlags_v0` with type `u8`.
    cpr2_size: u8,

    /// Field of `std.elf.Elf_MIPS_ABIFlags_v0` with type `u8`.
    fp_abi: u8,

    /// Field of `std.elf.Elf_MIPS_ABIFlags_v0` with type `Word`.
    isa_ext: Word,

    /// Field of `std.elf.Elf_MIPS_ABIFlags_v0` with type `Word`.
    ases: Word,

    /// Field of `std.elf.Elf_MIPS_ABIFlags_v0` with type `Word`.
    flags1: Word,

    /// Field of `std.elf.Elf_MIPS_ABIFlags_v0` with type `Word`.
    flags2: Word,
  };

  /// Use `std.elf.Auxv` from `std.elf`. See `elf.zig` for the target-specific definition.
  pub const Auxv = undefined;

  /// Deprecated, use `std.elf.ElfN.Ehdr`
  pub const Ehdr = undefined;

  /// Use `std.elf.Dyn` from `std.elf`. See `elf.zig` for the target-specific definition.
  pub const Dyn = undefined;

  /// Use `std.elf.Rel` from `std.elf`. See `elf.zig` for the target-specific definition.
  pub const Rel = undefined;

  /// Use `std.elf.Rela` from `std.elf`. See `elf.zig` for the target-specific definition.
  pub const Rela = undefined;

  /// Use `std.elf.Relr` from `std.elf`. See `elf.zig` for the target-specific definition.
  pub const Relr = undefined;

  /// Use `std.elf.Shdr` from `std.elf`. See `elf.zig` for the target-specific definition.
  pub const Shdr = undefined;

  /// Deprecated, use `std.elf.ElfN.Chdr`
  pub const Chdr = undefined;

  /// Deprecated, use `std.elf.ElfN.Sym`
  pub const Sym = undefined;

  /// Deprecated, use `std.elf.ElfN.Addr`
  pub const Addr = ElfN.Addr;

  /// The `std.elf.Ident` struct in `std.elf`.
  pub const Ident = struct {

    /// Field of `std.elf.Ident` with type `[MAGIC.len]u8`. Defaults to `MAGIC.*`.
    magic: [MAGIC.len]u8,

    /// Field of `std.elf.Ident` with type `CLASS`.
    class: CLASS,

    /// Field of `std.elf.Ident` with type `DATA`.
    data: DATA,

    /// Field of `std.elf.Ident` with type `u8`.
    version: u8,

    /// Field of `std.elf.Ident` with type `OSABI`.
    osabi: OSABI,

    /// Field of `std.elf.Ident` with type `u8`.
    abiversion: u8,

    /// Field of `std.elf.Ident` with type `[7]u8`. Defaults to `@splat(0)`.
    pad: [7]u8,
  };

  /// Deprecated, use `@intFromEnum(std.elf.CLASS.NONE)`
  pub const ELFCLASSNONE = @backingInt(CLASS.NONE);

  /// Deprecated, use `@intFromEnum(std.elf.CLASS.@"32")`
  pub const ELFCLASS32 = @backingInt(CLASS.@"32");

  /// Deprecated, use `@intFromEnum(std.elf.CLASS.@"64")`
  pub const ELFCLASS64 = @backingInt(CLASS.@"64");

  /// Deprecated, use `@intFromEnum(std.elf.CLASS.NUM)`
  pub const ELFCLASSNUM = CLASS.NUM;

  /// The `std.elf.CLASS` enum in `std.elf`.
  pub const CLASS = enum {

    /// Use `.NONE` when a `std.elf.CLASS` value is expected.
    NONE,

    /// Use `std.elf.CLASS.NUM` from `std.elf.CLASS`. Defined as `@typeInfo(CLASS).@"enum".field_names.len`.
    pub const NUM = @typeInfo(CLASS).@"enum".field_names.len;

    /// Call `std.elf.CLASS.size(class: CLASS)`. The result type is `u8`.
    pub fn size(class: CLASS) u8 { unreachable; }

    /// Call `std.elf.CLASS.ElfN(comptime class: CLASS)`. The result type is `type`.
    pub fn ElfN(comptime class: CLASS) type { unreachable; }
  };

  /// Deprecated, use `@intFromEnum(std.elf.DATA.NONE)`
  pub const ELFDATANONE = @backingInt(DATA.NONE);

  /// Deprecated, use `@intFromEnum(std.elf.DATA.@"2LSB")`
  pub const ELFDATA2LSB = @backingInt(DATA.@"2LSB");

  /// Deprecated, use `@intFromEnum(std.elf.DATA.@"2MSB")`
  pub const ELFDATA2MSB = @backingInt(DATA.@"2MSB");

  /// Deprecated, use `@intFromEnum(std.elf.DATA.NUM)`
  pub const ELFDATANUM = DATA.NUM;

  /// The `std.elf.DATA` enum in `std.elf`.
  pub const DATA = enum {

    /// Use `.NONE` when a `std.elf.DATA` value is expected.
    NONE,

    /// Use `std.elf.DATA.NUM` from `std.elf.DATA`. Defined as `@typeInfo(DATA).@"enum".field_names.len`.
    pub const NUM = @typeInfo(DATA).@"enum".field_names.len;

    /// Call `std.elf.DATA.endian(data: DATA)`. The result type is `std.lang.Endian`.
    pub fn endian(data: DATA) std.lang.Endian { unreachable; }
  };

  /// The `std.elf.OSABI` enum in `std.elf`.
  pub const OSABI = enum {

    /// UNIX System V ABI
    NONE,

    /// HP-UX operating system
    HPUX,

    /// NetBSD
    NETBSD,

    /// GNU (Hurd/Linux)
    GNU,

    /// Solaris
    SOLARIS,

    /// AIX
    AIX,

    /// IRIX
    IRIX,

    /// FreeBSD
    FREEBSD,

    /// TRU64 UNIX
    TRU64,

    /// Novell Modesto
    MODESTO,

    /// OpenBSD
    OPENBSD,

    /// OpenVMS
    OPENVMS,

    /// Hewlett-Packard Non-Stop Kernel
    NSK,

    /// AROS
    AROS,

    /// FenixOS
    FENIXOS,

    /// Nuxi CloudABI
    CLOUDABI,

    /// Stratus Technologies OpenVOS
    OPENVOS,

    /// NVIDIA CUDA architecture (not gABI assigned)
    CUDA,

    /// AMD HSA Runtime (not gABI assigned)
    AMDGPU_HSA,

    /// AMD PAL Runtime (not gABI assigned)
    AMDGPU_PAL,

    /// AMD Mesa3D Runtime (not gABI assigned)
    AMDGPU_MESA3D,

    /// ARM (not gABI assigned)
    ARM,

    /// Standalone (embedded) application (not gABI assigned)
    STANDALONE,
  };

  /// Machine architectures.
  ///
  /// See current registered ELF machine architectures at:
  /// http://www.sco.com/developers/gabi/latest/ch4.eheader.html
  pub const EM = enum {

    /// No machine
    NONE,

    /// AT&T WE 32100
    M32,

    /// SUN SPARC
    SPARC,

    /// Intel MCU
    IAMCU,

    /// MIPS R3000 (officially, big-endian only)
    MIPS,

    /// IBM System/370
    S370,

    /// MIPS R3000 (and R4000) little-endian, Oct 4 1993 Draft (deprecated)
    MIPS_RS3_LE,

    /// Old version of Sparc v9, from before the ABI (not gABI assigned)
    OLD_SPARCV9,

    /// HPPA
    PARISC,

    /// Fujitsu VPP500 (also old version of PowerPC, which was not gABI assigned)
    VPP500,

    /// Sun's "v8plus"
    SPARC32PLUS,

    /// PowerPC
    PPC,

    /// 64-bit PowerPC
    PPC64,

    /// IBM S/390
    S390,

    /// Sony/Toshiba/IBM SPU
    SPU,

    /// NEC V800 series
    V800,

    /// Fujitsu FR20
    FR20,

    /// TRW RH32
    RH32,

    /// Motorola M*Core, aka RCE (also old Fujitsu MMA, which was not gABI assigned)
    MCORE,

    /// ARM
    ARM,

    /// Digital Alpha
    OLD_ALPHA,

    /// Renesas (formerly Hitachi) / SuperH SH
    SH,

    /// SPARC v9 64-bit
    SPARCV9,

    /// Siemens Tricore embedded processor
    TRICORE,

    /// ARC Cores
    ARC,

    /// Renesas (formerly Hitachi) H8/300
    H8_300,

    /// Renesas (formerly Hitachi) H8/300H
    H8_300H,

    /// Renesas (formerly Hitachi) H8S
    H8S,

    /// Renesas (formerly Hitachi) H8/500
    H8_500,

    /// Intel IA-64 Processor
    IA_64,

    /// Stanford MIPS-X
    MIPS_X,

    /// Motorola Coldfire
    COLDFIRE,

    /// Fujitsu Multimedia Accelerator
    MMA,

    /// Siemens PCP
    PCP,

    /// Sony nCPU embedded RISC processor
    NCPU,

    /// Denso NDR1 microprocessor
    NDR1,

    /// Motorola Star*Core processor
    STARCORE,

    /// Toyota ME16 processor
    ME16,

    /// STMicroelectronics ST100 processor
    ST100,

    /// Advanced Logic Corp. TinyJ embedded processor
    TINYJ,

    /// Advanced Micro Devices X86-64 processor
    X86_64,

    /// Sony DSP Processor
    PDSP,

    /// Digital Equipment Corp. PDP-10
    PDP10,

    /// Digital Equipment Corp. PDP-11
    PDP11,

    /// Siemens FX66 microcontroller
    FX66,

    /// STMicroelectronics ST9+ 8/16 bit microcontroller
    ST9PLUS,

    /// STMicroelectronics ST7 8-bit microcontroller
    ST7,

    /// Silicon Graphics SVx
    SVX,

    /// STMicroelectronics ST19 8-bit cpu
    ST19,

    /// Digital VAX
    VAX,

    /// Axis Communications 32-bit embedded processor
    CRIS,

    /// Infineon Technologies 32-bit embedded cpu
    JAVELIN,

    /// Element 14 64-bit DSP processor
    FIREPATH,

    /// LSI Logic's 16-bit DSP processor
    ZSP,

    /// Donald Knuth's educational 64-bit processor
    MMIX,

    /// Harvard's machine-independent format
    HUANY,

    /// SiTera Prism
    PRISM,

    /// Atmel AVR 8-bit microcontroller
    AVR,

    /// Fujitsu FR30
    FR30,

    /// Mitsubishi D10V
    D10V,

    /// Mitsubishi D30V
    D30V,

    /// Renesas V850 (formerly NEC V850)
    V850,

    /// Renesas M32R (formerly Mitsubishi M32R)
    M32R,

    /// Matsushita MN10300
    MN10300,

    /// Matsushita MN10200
    MN10200,

    /// picoJava
    PJ,

    /// OpenRISC 1000 32-bit embedded processor
    OR1K,

    /// ARC International ARCompact processor
    ARC_COMPACT,

    /// Tensilica Xtensa Architecture
    XTENSA,

    /// Alphamosaic VideoCore processor (also old Sunplus S+core7 backend magic number, which was not gABI assigned)
    VIDEOCORE,

    /// Thompson Multimedia General Purpose Processor
    TMM_GPP,

    /// National Semiconductor 32000 series
    NS32K,

    /// Tenor Network TPC processor
    TPC,

    /// Trebia SNP 1000 processor (also old value for picoJava, which was not gABI assigned)
    SNP1K,

    /// STMicroelectronics ST200 microcontroller
    ST200,

    /// Ubicom IP2022 micro controller
    IP2K,

    /// MAX Processor
    MAX,

    /// National Semiconductor CompactRISC
    CR,

    /// Fujitsu F2MC16
    F2MC16,

    /// TI msp430 micro controller
    MSP430,

    /// ADI Blackfin
    BLACKFIN,

    /// S1C33 Family of Seiko Epson processors
    SE_C33,

    /// Sharp embedded microprocessor
    SEP,

    /// Arca RISC Microprocessor
    ARCA,

    /// Microprocessor series from PKU-Unity Ltd. and MPRC of Peking University
    UNICORE,

    /// eXcess: 16/32/64-bit configurable embedded CPU
    EXCESS,

    /// Icera Semiconductor Inc. Deep Execution Processor
    DXP,

    /// Altera Nios II soft-core processor
    ALTERA_NIOS2,

    /// National Semiconductor CRX
    CRX,

    /// Motorola XGATE embedded processor (also old value for National Semiconductor CompactRISC, which was not gABI assigned)
    XGATE,

    /// Infineon C16x/XC16x processor
    C166,

    /// Renesas M16C series microprocessors
    M16C,

    /// Microchip Technology dsPIC30F Digital Signal Controller
    DSPIC30F,

    /// Freescale Communication Engine RISC core
    CE,

    /// Renesas M32C series microprocessors
    M32C,

    /// Altium TSK3000 core
    TSK3000,

    /// Freescale RS08 embedded processor
    RS08,

    /// Analog Devices SHARC family of 32-bit DSP processors
    SHARC,

    /// Cyan Technology eCOG2 microprocessor
    ECOG2,

    /// Sunplus S+core (and S+core7) RISC processor
    SCORE,

    /// New Japan Radio (NJR) 24-bit DSP Processor
    DSP24,

    /// Broadcom VideoCore III processor
    VIDEOCORE3,

    /// RISC processor for Lattice FPGA architecture
    LATTICEMICO32,

    /// Seiko Epson C17 family
    SE_C17,

    /// Texas Instruments TMS320C6000 DSP family
    TI_C6000,

    /// Texas Instruments TMS320C2000 DSP family
    TI_C2000,

    /// Texas Instruments TMS320C55x DSP family
    TI_C5500,

    /// Texas Instruments Application Specific RISC Processor, 32bit fetch
    TI_ARP32,

    /// Texas Instruments Programmable Realtime Unit
    TI_PRU,

    /// STMicroelectronics 64bit VLIW Data Signal Processor
    MMDSP_PLUS,

    /// Cypress M8C microprocessor
    CYPRESS_M8C,

    /// Renesas R32C series microprocessors
    R32C,

    /// NXP Semiconductors TriMedia architecture family
    TRIMEDIA,

    /// QUALCOMM DSP6 Processor
    QDSP6,

    /// STMicroelectronics STxP7x family
    STXP7X,

    /// Andes Technology compact code size embedded RISC processor family
    NDS32,

    /// Cyan Technology eCOG1X family
    ECOG1X,

    /// Dallas Semiconductor MAXQ30 Core Micro-controllers
    MAXQ30,

    /// New Japan Radio (NJR) 16-bit DSP Processor
    XIMO16,

    /// M2000 Reconfigurable RISC Microprocessor
    MANIK,

    /// Cray Inc. NV2 vector architecture
    CRAYNV2,

    /// Renesas RX family
    RX,

    /// Imagination Technologies Meta processor architecture
    METAG,

    /// MCST Elbrus general purpose hardware architecture
    MCST_ELBRUS,

    /// Cyan Technology eCOG16 family
    ECOG16,

    /// National Semiconductor CompactRISC 16-bit processor
    CR16,

    /// Freescale Extended Time Processing Unit
    ETPU,

    /// Infineon Technologies SLE9X core
    SLE9X,

    /// Intel L10M
    L10M,

    /// Intel K10M
    K10M,

    /// ARM 64-bit architecture
    AARCH64,

    /// Atmel Corporation 32-bit microprocessor family
    AVR32,

    /// STMicroeletronics STM8 8-bit microcontroller
    STM8,

    /// Tilera TILE64 multicore architecture family
    TILE64,

    /// Tilera TILEPro multicore architecture family
    TILEPRO,

    /// Xilinx MicroBlaze 32-bit RISC soft processor core
    MICROBLAZE,

    /// NVIDIA CUDA architecture
    CUDA,

    /// Tilera TILE-Gx multicore architecture family
    TILEGX,

    /// CloudShield architecture family
    CLOUDSHIELD,

    /// KIPO-KAIST Core-A 1st generation processor family
    COREA_1ST,

    /// KIPO-KAIST Core-A 2nd generation processor family
    COREA_2ND,

    /// Synopsys ARCompact V2
    ARC_COMPACT2,

    /// Open8 8-bit RISC soft processor core
    OPEN8,

    /// Renesas RL78 family
    RL78,

    /// Broadcom VideoCore V processor
    VIDEOCORE5,

    /// Beyond BA1 CPU architecture
    BA1,

    /// Beyond BA2 CPU architecture
    BA2,

    /// XMOS xCORE processor family
    XCORE,

    /// Microchip 8-bit PIC(r) family
    MCHP_PIC,

    /// Intel Graphics Technology
    INTELGT,

    /// KM211 KM32 32-bit processor
    KM32,

    /// KM211 KMX32 32-bit processor
    KMX32,

    /// KM211 KMX16 16-bit processor
    KMX16,

    /// KM211 KMX8 8-bit processor
    KMX8,

    /// KM211 KVARC processor
    KVARC,

    /// Paneve CDP architecture family
    CDP,

    /// Cognitive Smart Memory Processor
    COGE,

    /// Bluechip Systems CoolEngine
    COOL,

    /// Nanoradio Optimized RISC
    NORC,

    /// CSR Kalimba architecture family
    CSR_KALIMBA,

    /// Zilog Z80
    Z80,

    /// Controls and Data Services VISIUMcore processor
    VISIUM,

    /// FTDI Chip FT32 high performance 32-bit RISC architecture
    FT32,

    /// Moxie processor family
    MOXIE,

    /// AMD GPU architecture
    AMDGPU,

    /// RISC-V
    RISCV,

    /// Lanai 32-bit processor
    LANAI,

    /// CEVA Processor Architecture Family
    CEVA,

    /// CEVA X2 Processor Family
    CEVA_X2,

    /// Linux BPF - in-kernel virtual machine
    BPF,

    /// Graphcore Intelligent Processing Unit
    GRAPHCORE_IPU,

    /// Imagination Technologies
    IMG1,

    /// Netronome Flow Processor
    NFP,

    /// NEC Vector Engine
    VE,

    /// C-SKY processor family
    CSKY,

    /// Synopsys ARCv2.3 64-bit
    ARC_COMPACT3_64,

    /// MOS Technology MCS 6502 processor
    MCS6502,

    /// Synopsys ARCv2.3 32-bit
    ARC_COMPACT3,

    /// Kalray VLIW core of the MPPA processor family
    KVX,

    /// LoongArch
    LOONGARCH,

    /// ChipON KungFu32
    KF32,

    /// LAPIS nX-U16/U8
    U16_U8CORE,

    /// Tachyum
    TACHYUM,

    /// Solana Bytecode Format
    SBF,

    /// AMD/Xilinx AIEngine architecture
    AIENGINE,

    /// SiMa MLA
    SIMA_MLA,

    /// Cambricon BANG
    BANG,

    /// Loongson LoongGPU
    LOONGGPU,

    /// Wuxi Institute of Advanced Technology SW64
    SW64,

    /// AMD/Xilinx AIEngine ctrlcode
    AIECTRLCODE,

    /// T-Head PPU
    PPU,

    /// AVR
    AVR_OLD,

    /// MSP430
    MSP430_OLD,

    /// Morpho MT
    MT,

    /// FR30
    CYGNUS_FR30,

    /// WebAssembly (as used by LLVM)
    WEBASSEMBLY,

    /// Infineon Technologies 16-bit microcontroller with C166-V2 core
    XC16X,

    /// Freescale S12Z
    S12Z,

    /// DLX
    DLX,

    /// FRV
    CYGNUS_FRV,

    /// D10V
    CYGNUS_D10V,

    /// D30V
    CYGNUS_D30V,

    /// Ubicom IP2xxx
    IP2K_OLD,

    /// Cygnus PowerPC ELF
    CYGNUS_POWERPC,

    /// Alpha
    ALPHA,

    /// Cygnus M32R ELF
    CYGNUS_M32R,

    /// V850
    CYGNUS_V850,

    /// Old S/390
    S390_OLD,

    /// Old unofficial value for Xtensa
    XTENSA_OLD,

    /// Xstormy16
    XSTORMY16,

    /// MN10300
    CYGNUS_MN10300,

    /// MN10200
    CYGNUS_MN10200,

    /// Renesas M32C and M16C
    M32C_OLD,

    /// Vitesse IQ2000
    IQ2000,

    /// NIOS
    NIOS32,

    /// Toshiba MeP
    CYGNUS_MEP,

    /// Old unofficial value for Moxie
    MOXIE_OLD,

    /// Old MicroBlaze
    MICROBLAZE_OLD,

    /// Adapteva's Epiphany architecture
    ADAPTEVA_EPIPHANY,

    /// Parallax Propeller (P1)
    /// This value is an unofficial ELF value used in: https://github.com/parallaxinc/propgcc
    PROPELLER,

    /// Parallax Propeller 2 (P2)
    /// This value is an unofficial ELF value used in: https://github.com/ne75/llvm-project
    PROPELLER2,
  };

  /// Use `std.elf.GRP_COMDAT` from `std.elf`. Defined as `1`.
  pub const GRP_COMDAT = 1;

  /// Section data should be writable during execution.
  pub const SHF_WRITE = 0x1;

  /// Section occupies memory during program execution.
  pub const SHF_ALLOC = 0x2;

  /// Section contains executable machine instructions.
  pub const SHF_EXECINSTR = 0x4;

  /// The data in this section may be merged.
  pub const SHF_MERGE = 0x10;

  /// The data in this section is null-terminated strings.
  pub const SHF_STRINGS = 0x20;

  /// A field in this section holds a section header table index.
  pub const SHF_INFO_LINK = 0x40;

  /// Adds special ordering requirements for link editors.
  pub const SHF_LINK_ORDER = 0x80;

  /// This section requires special OS-specific processing to avoid incorrect
  /// behavior.
  pub const SHF_OS_NONCONFORMING = 0x100;

  /// This section is a member of a section group.
  pub const SHF_GROUP = 0x200;

  /// This section holds Thread-Local Storage.
  pub const SHF_TLS = 0x400;

  /// Identifies a section containing compressed data.
  pub const SHF_COMPRESSED = 0x800;

  /// Not to be GCed by the linker
  pub const SHF_GNU_RETAIN = 0x200000;

  /// This section is excluded from the final executable or shared library.
  pub const SHF_EXCLUDE = 0x80000000;

  /// Start of target-specific flags.
  pub const SHF_MASKOS = 0x0ff00000;

  /// Bits indicating processor-specific flags.
  pub const SHF_MASKPROC = 0xf0000000;

  /// All sections with the "d" flag are grouped together by the linker to form
  /// the data section and the dp register is set to the start of the section by
  /// the boot code.
  pub const XCORE_SHF_DP_SECTION = 0x10000000;

  /// All sections with the "c" flag are grouped together by the linker to form
  /// the constant pool and the cp register is set to the start of the constant
  /// pool by the boot code.
  pub const XCORE_SHF_CP_SECTION = 0x20000000;

  /// If an object file section does not have this flag set, then it may not hold
  /// more than 2GB and can be freely referred to in objects using smaller code
  /// models. Otherwise, only objects using larger code models can refer to them.
  /// For example, a medium code model object can refer to data in a section that
  /// sets this flag besides being able to refer to data in a section that does
  /// not set it; likewise, a small code model object can refer only to code in a
  /// section that does not set this flag.
  pub const SHF_X86_64_LARGE = 0x10000000;

  /// All sections with the GPREL flag are grouped into a global data area
  /// for faster accesses
  pub const SHF_HEX_GPREL = 0x10000000;

  /// Section contains text/data which may be replicated in other sections.
  /// Linker must retain only one copy.
  pub const SHF_MIPS_NODUPES = 0x01000000;

  /// Linker must generate implicit hidden weak names.
  pub const SHF_MIPS_NAMES = 0x02000000;

  /// Section data local to process.
  pub const SHF_MIPS_LOCAL = 0x04000000;

  /// Do not strip this section.
  pub const SHF_MIPS_NOSTRIP = 0x08000000;

  /// Section must be part of global data area.
  pub const SHF_MIPS_GPREL = 0x10000000;

  /// This section should be merged.
  pub const SHF_MIPS_MERGE = 0x20000000;

  /// Address size to be inferred from section entry size.
  pub const SHF_MIPS_ADDR = 0x40000000;

  /// Section data is string data by default.
  pub const SHF_MIPS_STRING = 0x80000000;

  /// Make code section unreadable when in execute-only mode
  pub const SHF_ARM_PURECODE = 0x2000000;

  /// The `std.elf.SHF` struct in `std.elf`.
  pub const SHF = struct {

    /// Section data should be writable during execution.
    WRITE: bool,

    /// Section occupies memory during program execution.
    ALLOC: bool,

    /// Section contains executable machine instructions.
    EXECINSTR: bool,

    /// Field of `std.elf.SHF` with type `u1`. Defaults to `0`.
    unused3: u1,

    /// The data in this section may be merged.
    MERGE: bool,

    /// The data in this section is null-terminated strings.
    STRINGS: bool,

    /// A field in this section holds a section header table index.
    INFO_LINK: bool,

    /// Adds special ordering requirements for link editors.
    LINK_ORDER: bool,

    /// This section requires special OS-specific processing to avoid incorrect behavior.
    OS_NONCONFORMING: bool,

    /// This section is a member of a section group.
    GROUP: bool,

    /// This section holds Thread-Local Storage.
    TLS: bool,

    /// Identifies a section containing compressed data.
    COMPRESSED: bool,

    /// Field of `std.elf.SHF` with type `u8`. Defaults to `0`.
    unused12: u8,
  };

  /// Execute
  pub const PF_X = 1;

  /// Write
  pub const PF_W = 2;

  /// Read
  pub const PF_R = 4;

  /// Bits for operating system-specific semantics.
  pub const PF_MASKOS = 0x0ff00000;

  /// Bits for processor-specific semantics.
  pub const PF_MASKPROC = 0xf0000000;

  /// The `std.elf.PF` struct in `std.elf`.
  pub const PF = struct {

    /// Field of `std.elf.PF` with type `bool`. Defaults to `false`.
    X: bool,

    /// Field of `std.elf.PF` with type `bool`. Defaults to `false`.
    W: bool,

    /// Field of `std.elf.PF` with type `bool`. Defaults to `false`.
    R: bool,

    /// Field of `std.elf.PF` with type `u17`. Defaults to `0`.
    unused3: u17,
  };

  /// Undefined section
  pub const SHN_UNDEF = 0;

  /// Start of reserved indices
  pub const SHN_LORESERVE = 0xff00;

  /// Start of processor-specific
  pub const SHN_LOPROC = 0xff00;

  /// End of processor-specific
  pub const SHN_HIPROC = 0xff1f;

  /// Use `std.elf.SHN_LIVEPATCH` from `std.elf`. Defined as `0xff20`.
  pub const SHN_LIVEPATCH = 0xff20;

  /// Associated symbol is absolute
  pub const SHN_ABS = 0xfff1;

  /// Associated symbol is common
  pub const SHN_COMMON = 0xfff2;

  /// End of reserved indices
  pub const SHN_HIRESERVE = 0xffff;

  /// The `std.elf.COMPRESS` enum in `std.elf`.
  pub const COMPRESS = enum {

    /// Use `.ZLIB` when a `std.elf.COMPRESS` value is expected.
    ZLIB,

    /// Use `.ZSTD` when a `std.elf.COMPRESS` value is expected.
    ZSTD,

    /// Use `.LOOS` when a `std.elf.COMPRESS` value is expected.
    LOOS,

    /// Use `.HIOS` when a `std.elf.COMPRESS` value is expected.
    HIOS,

    /// Use `.LOPROC` when a `std.elf.COMPRESS` value is expected.
    LOPROC,

    /// Use `.HIPROC` when a `std.elf.COMPRESS` value is expected.
    HIPROC,
  };

  /// AMD x86-64 relocations.
  pub const R_X86_64 = enum {

    /// No reloc
    NONE,

    /// PC relative 32 bit signed
    PC32,

    /// 32 bit GOT entry
    GOT32,

    /// 32 bit PLT address
    PLT32,

    /// Copy symbol at runtime
    COPY,

    /// Create GOT entry
    GLOB_DAT,

    /// Create PLT entry
    JUMP_SLOT,

    /// Adjust by program base
    RELATIVE,

    /// 32 bit signed PC relative offset to GOT
    GOTPCREL,

    /// 16 bit sign extended pc relative
    PC16,

    /// 8 bit sign extended pc relative
    PC8,

    /// ID of module containing symbol
    DTPMOD64,

    /// Offset in module's TLS block
    DTPOFF64,

    /// Offset in initial TLS block
    TPOFF64,

    /// 32 bit signed PC relative offset to two GOT entries for GD symbol
    TLSGD,

    /// 32 bit signed PC relative offset to two GOT entries for LD symbol
    TLSLD,

    /// Offset in TLS block
    DTPOFF32,

    /// 32 bit signed PC relative offset to GOT entry for IE symbol
    GOTTPOFF,

    /// Offset in initial TLS block
    TPOFF32,

    /// PC relative 64 bit
    PC64,

    /// 64 bit offset to GOT
    GOTOFF64,

    /// 32 bit signed pc relative offset to GOT
    GOTPC32,

    /// 64 bit GOT entry offset
    GOT64,

    /// 64 bit PC relative offset to GOT entry
    GOTPCREL64,

    /// 64 bit PC relative offset to GOT
    GOTPC64,

    /// Like GOT64, says PLT entry needed
    GOTPLT64,

    /// 64-bit GOT relative offset to PLT entry
    PLTOFF64,

    /// Size of symbol plus 32-bit addend
    SIZE32,

    /// Size of symbol plus 64-bit addend
    SIZE64,

    /// GOT offset for TLS descriptor
    GOTPC32_TLSDESC,

    /// Marker for call through TLS descriptor
    TLSDESC_CALL,

    /// TLS descriptor
    TLSDESC,

    /// Adjust indirectly by program base
    IRELATIVE,

    /// 64-bit adjust by program base
    RELATIVE64,

    /// 39 Reserved was PC32_BND
    /// 40 Reserved was PLT32_BND
    /// Load from 32 bit signed pc relative offset to GOT entry without REX prefix, relaxable
    GOTPCRELX,

    /// Load from 32 bit signed PC relative offset to GOT entry with REX prefix, relaxable
    REX_GOTPCRELX,
  };

  /// AArch64 relocations.
  pub const R_AARCH64 = enum {

    /// No relocation.
    NONE,

    /// ILP32 AArch64 relocs.
    /// Direct 32 bit.
    P32_ABS32,

    /// Copy symbol at runtime.
    P32_COPY,

    /// Create GOT entry.
    P32_GLOB_DAT,

    /// Create PLT entry.
    P32_JUMP_SLOT,

    /// Adjust by program base.
    P32_RELATIVE,

    /// Module number, 32 bit.
    P32_TLS_DTPMOD,

    /// Module-relative offset, 32 bit.
    P32_TLS_DTPREL,

    /// TP-relative offset, 32 bit.
    P32_TLS_TPREL,

    /// TLS Descriptor.
    P32_TLSDESC,

    /// STT_GNU_IFUNC relocation.
    P32_IRELATIVE,

    /// LP64 AArch64 relocs.
    /// Direct 64 bit.
    ABS64,

    /// Direct 32 bit.
    ABS32,

    /// Direct 16-bit.
    ABS16,

    /// PC-relative 64-bit.
    PREL64,

    /// PC-relative 32-bit.
    PREL32,

    /// PC-relative 16-bit.
    PREL16,

    /// Dir. MOVZ imm. from bits 15:0.
    MOVW_UABS_G0,

    /// Likewise for MOVK; no check.
    MOVW_UABS_G0_NC,

    /// Dir. MOVZ imm. from bits 31:16.
    MOVW_UABS_G1,

    /// Likewise for MOVK; no check.
    MOVW_UABS_G1_NC,

    /// Dir. MOVZ imm. from bits 47:32.
    MOVW_UABS_G2,

    /// Likewise for MOVK; no check.
    MOVW_UABS_G2_NC,

    /// Dir. MOV{K,Z} imm. from 63:48.
    MOVW_UABS_G3,

    /// Dir. MOV{N,Z} imm. from 15:0.
    MOVW_SABS_G0,

    /// Dir. MOV{N,Z} imm. from 31:16.
    MOVW_SABS_G1,

    /// Dir. MOV{N,Z} imm. from 47:32.
    MOVW_SABS_G2,

    /// PC-rel. LD imm. from bits 20:2.
    LD_PREL_LO19,

    /// PC-rel. ADR imm. from bits 20:0.
    ADR_PREL_LO21,

    /// Page-rel. ADRP imm. from 32:12.
    ADR_PREL_PG_HI21,

    /// Likewise; no overflow check.
    ADR_PREL_PG_HI21_NC,

    /// Dir. ADD imm. from bits 11:0.
    ADD_ABS_LO12_NC,

    /// Likewise for LD/ST; no check.
    LDST8_ABS_LO12_NC,

    /// PC-rel. TBZ/TBNZ imm. from 15:2.
    TSTBR14,

    /// PC-rel. cond. br. imm. from 20:2.
    CONDBR19,

    /// PC-rel. B imm. from bits 27:2.
    JUMP26,

    /// Likewise for CALL.
    CALL26,

    /// Dir. ADD imm. from bits 11:1.
    LDST16_ABS_LO12_NC,

    /// Likewise for bits 11:2.
    LDST32_ABS_LO12_NC,

    /// Likewise for bits 11:3.
    LDST64_ABS_LO12_NC,

    /// PC-rel. MOV{N,Z} imm. from 15:0.
    MOVW_PREL_G0,

    /// Likewise for MOVK; no check.
    MOVW_PREL_G0_NC,

    /// PC-rel. MOV{N,Z} imm. from 31:16.
    MOVW_PREL_G1,

    /// Likewise for MOVK; no check.
    MOVW_PREL_G1_NC,

    /// PC-rel. MOV{N,Z} imm. from 47:32.
    MOVW_PREL_G2,

    /// Likewise for MOVK; no check.
    MOVW_PREL_G2_NC,

    /// PC-rel. MOV{N,Z} imm. from 63:48.
    MOVW_PREL_G3,

    /// Dir. ADD imm. from bits 11:4.
    LDST128_ABS_LO12_NC,

    /// GOT-rel. off. MOV{N,Z} imm. 15:0.
    MOVW_GOTOFF_G0,

    /// Likewise for MOVK; no check.
    MOVW_GOTOFF_G0_NC,

    /// GOT-rel. o. MOV{N,Z} imm. 31:16.
    MOVW_GOTOFF_G1,

    /// Likewise for MOVK; no check.
    MOVW_GOTOFF_G1_NC,

    /// GOT-rel. o. MOV{N,Z} imm. 47:32.
    MOVW_GOTOFF_G2,

    /// Likewise for MOVK; no check.
    MOVW_GOTOFF_G2_NC,

    /// GOT-rel. o. MOV{N,Z} imm. 63:48.
    MOVW_GOTOFF_G3,

    /// GOT-relative 64-bit.
    GOTREL64,

    /// GOT-relative 32-bit.
    GOTREL32,

    /// PC-rel. GOT off. load imm. 20:2.
    GOT_LD_PREL19,

    /// GOT-rel. off. LD/ST imm. 14:3.
    LD64_GOTOFF_LO15,

    /// P-page-rel. GOT off. ADRP 32:12.
    ADR_GOT_PAGE,

    /// Dir. GOT off. LD/ST imm. 11:3.
    LD64_GOT_LO12_NC,

    /// GOT-page-rel. GOT off. LD/ST 14:3
    LD64_GOTPAGE_LO15,

    /// PC-relative ADR imm. 20:0.
    TLSGD_ADR_PREL21,

    /// page-rel. ADRP imm. 32:12.
    TLSGD_ADR_PAGE21,

    /// direct ADD imm. from 11:0.
    TLSGD_ADD_LO12_NC,

    /// GOT-rel. MOV{N,Z} 31:16.
    TLSGD_MOVW_G1,

    /// GOT-rel. MOVK imm. 15:0.
    TLSGD_MOVW_G0_NC,

    /// Like 512; local dynamic model.
    TLSLD_ADR_PREL21,

    /// Like 513; local dynamic model.
    TLSLD_ADR_PAGE21,

    /// Like 514; local dynamic model.
    TLSLD_ADD_LO12_NC,

    /// Like 515; local dynamic model.
    TLSLD_MOVW_G1,

    /// Like 516; local dynamic model.
    TLSLD_MOVW_G0_NC,

    /// TLS PC-rel. load imm. 20:2.
    TLSLD_LD_PREL19,

    /// TLS DTP-rel. MOV{N,Z} 47:32.
    TLSLD_MOVW_DTPREL_G2,

    /// TLS DTP-rel. MOV{N,Z} 31:16.
    TLSLD_MOVW_DTPREL_G1,

    /// Likewise; MOVK; no check.
    TLSLD_MOVW_DTPREL_G1_NC,

    /// TLS DTP-rel. MOV{N,Z} 15:0.
    TLSLD_MOVW_DTPREL_G0,

    /// Likewise; MOVK; no check.
    TLSLD_MOVW_DTPREL_G0_NC,

    /// DTP-rel. ADD imm. from 23:12.
    TLSLD_ADD_DTPREL_HI12,

    /// DTP-rel. ADD imm. from 11:0.
    TLSLD_ADD_DTPREL_LO12,

    /// Likewise; no ovfl. check.
    TLSLD_ADD_DTPREL_LO12_NC,

    /// DTP-rel. LD/ST imm. 11:0.
    TLSLD_LDST8_DTPREL_LO12,

    /// Likewise; no check.
    TLSLD_LDST8_DTPREL_LO12_NC,

    /// DTP-rel. LD/ST imm. 11:1.
    TLSLD_LDST16_DTPREL_LO12,

    /// Likewise; no check.
    TLSLD_LDST16_DTPREL_LO12_NC,

    /// DTP-rel. LD/ST imm. 11:2.
    TLSLD_LDST32_DTPREL_LO12,

    /// Likewise; no check.
    TLSLD_LDST32_DTPREL_LO12_NC,

    /// DTP-rel. LD/ST imm. 11:3.
    TLSLD_LDST64_DTPREL_LO12,

    /// Likewise; no check.
    TLSLD_LDST64_DTPREL_LO12_NC,

    /// GOT-rel. MOV{N,Z} 31:16.
    TLSIE_MOVW_GOTTPREL_G1,

    /// GOT-rel. MOVK 15:0.
    TLSIE_MOVW_GOTTPREL_G0_NC,

    /// Page-rel. ADRP 32:12.
    TLSIE_ADR_GOTTPREL_PAGE21,

    /// Direct LD off. 11:3.
    TLSIE_LD64_GOTTPREL_LO12_NC,

    /// PC-rel. load imm. 20:2.
    TLSIE_LD_GOTTPREL_PREL19,

    /// TLS TP-rel. MOV{N,Z} 47:32.
    TLSLE_MOVW_TPREL_G2,

    /// TLS TP-rel. MOV{N,Z} 31:16.
    TLSLE_MOVW_TPREL_G1,

    /// Likewise; MOVK; no check.
    TLSLE_MOVW_TPREL_G1_NC,

    /// TLS TP-rel. MOV{N,Z} 15:0.
    TLSLE_MOVW_TPREL_G0,

    /// Likewise; MOVK; no check.
    TLSLE_MOVW_TPREL_G0_NC,

    /// TP-rel. ADD imm. 23:12.
    TLSLE_ADD_TPREL_HI12,

    /// TP-rel. ADD imm. 11:0.
    TLSLE_ADD_TPREL_LO12,

    /// Likewise; no ovfl. check.
    TLSLE_ADD_TPREL_LO12_NC,

    /// TP-rel. LD/ST off. 11:0.
    TLSLE_LDST8_TPREL_LO12,

    /// Likewise; no ovfl. check.
    TLSLE_LDST8_TPREL_LO12_NC,

    /// TP-rel. LD/ST off. 11:1.
    TLSLE_LDST16_TPREL_LO12,

    /// Likewise; no check.
    TLSLE_LDST16_TPREL_LO12_NC,

    /// TP-rel. LD/ST off. 11:2.
    TLSLE_LDST32_TPREL_LO12,

    /// Likewise; no check.
    TLSLE_LDST32_TPREL_LO12_NC,

    /// TP-rel. LD/ST off. 11:3.
    TLSLE_LDST64_TPREL_LO12,

    /// Likewise; no check.
    TLSLE_LDST64_TPREL_LO12_NC,

    /// PC-rel. load immediate 20:2.
    TLSDESC_LD_PREL19,

    /// PC-rel. ADR immediate 20:0.
    TLSDESC_ADR_PREL21,

    /// Page-rel. ADRP imm. 32:12.
    TLSDESC_ADR_PAGE21,

    /// Direct LD off. from 11:3.
    TLSDESC_LD64_LO12,

    /// Direct ADD imm. from 11:0.
    TLSDESC_ADD_LO12,

    /// GOT-rel. MOV{N,Z} imm. 31:16.
    TLSDESC_OFF_G1,

    /// GOT-rel. MOVK imm. 15:0; no ck.
    TLSDESC_OFF_G0_NC,

    /// Relax LDR.
    TLSDESC_LDR,

    /// Relax ADD.
    TLSDESC_ADD,

    /// Relax BLR.
    TLSDESC_CALL,

    /// TP-rel. LD/ST off. 11:4.
    TLSLE_LDST128_TPREL_LO12,

    /// Likewise; no check.
    TLSLE_LDST128_TPREL_LO12_NC,

    /// DTP-rel. LD/ST imm. 11:4.
    TLSLD_LDST128_DTPREL_LO12,

    /// Likewise; no check.
    TLSLD_LDST128_DTPREL_LO12_NC,

    /// Copy symbol at runtime.
    COPY,

    /// Create GOT entry.
    GLOB_DAT,

    /// Create PLT entry.
    JUMP_SLOT,

    /// Adjust by program base.
    RELATIVE,

    /// Module number, 64 bit.
    TLS_DTPMOD,

    /// Module-relative offset, 64 bit.
    TLS_DTPREL,

    /// TP-relative offset, 64 bit.
    TLS_TPREL,

    /// TLS Descriptor.
    TLSDESC,

    /// STT_GNU_IFUNC relocation.
    IRELATIVE,
  };

  /// RISC-V relocations.
  pub const R_RISCV = enum {

    /// Use `.NONE` when a `std.elf.R_RISCV` value is expected.
    NONE,

    /// Use `.RELATIVE` when a `std.elf.R_RISCV` value is expected.
    RELATIVE,

    /// Use `.COPY` when a `std.elf.R_RISCV` value is expected.
    COPY,

    /// Use `.JUMP_SLOT` when a `std.elf.R_RISCV` value is expected.
    JUMP_SLOT,

    /// Use `.TLS_DTPMOD32` when a `std.elf.R_RISCV` value is expected.
    TLS_DTPMOD32,

    /// Use `.TLS_DTPMOD64` when a `std.elf.R_RISCV` value is expected.
    TLS_DTPMOD64,

    /// Use `.TLS_DTPREL32` when a `std.elf.R_RISCV` value is expected.
    TLS_DTPREL32,

    /// Use `.TLS_DTPREL64` when a `std.elf.R_RISCV` value is expected.
    TLS_DTPREL64,

    /// Use `.TLS_TPREL32` when a `std.elf.R_RISCV` value is expected.
    TLS_TPREL32,

    /// Use `.TLS_TPREL64` when a `std.elf.R_RISCV` value is expected.
    TLS_TPREL64,

    /// Use `.TLSDESC` when a `std.elf.R_RISCV` value is expected.
    TLSDESC,

    /// Use `.BRANCH` when a `std.elf.R_RISCV` value is expected.
    BRANCH,

    /// Use `.JAL` when a `std.elf.R_RISCV` value is expected.
    JAL,

    /// Use `.CALL` when a `std.elf.R_RISCV` value is expected.
    CALL,

    /// Use `.CALL_PLT` when a `std.elf.R_RISCV` value is expected.
    CALL_PLT,

    /// Use `.GOT_HI20` when a `std.elf.R_RISCV` value is expected.
    GOT_HI20,

    /// Use `.TLS_GOT_HI20` when a `std.elf.R_RISCV` value is expected.
    TLS_GOT_HI20,

    /// Use `.TLS_GD_HI20` when a `std.elf.R_RISCV` value is expected.
    TLS_GD_HI20,

    /// Use `.PCREL_HI20` when a `std.elf.R_RISCV` value is expected.
    PCREL_HI20,

    /// Use `.PCREL_LO12_I` when a `std.elf.R_RISCV` value is expected.
    PCREL_LO12_I,

    /// Use `.PCREL_LO12_S` when a `std.elf.R_RISCV` value is expected.
    PCREL_LO12_S,

    /// Use `.HI20` when a `std.elf.R_RISCV` value is expected.
    HI20,

    /// Use `.LO12_I` when a `std.elf.R_RISCV` value is expected.
    LO12_I,

    /// Use `.LO12_S` when a `std.elf.R_RISCV` value is expected.
    LO12_S,

    /// Use `.TPREL_HI20` when a `std.elf.R_RISCV` value is expected.
    TPREL_HI20,

    /// Use `.TPREL_LO12_I` when a `std.elf.R_RISCV` value is expected.
    TPREL_LO12_I,

    /// Use `.TPREL_LO12_S` when a `std.elf.R_RISCV` value is expected.
    TPREL_LO12_S,

    /// Use `.TPREL_ADD` when a `std.elf.R_RISCV` value is expected.
    TPREL_ADD,

    /// Use `.ADD8` when a `std.elf.R_RISCV` value is expected.
    ADD8,

    /// Use `.ADD16` when a `std.elf.R_RISCV` value is expected.
    ADD16,

    /// Use `.ADD32` when a `std.elf.R_RISCV` value is expected.
    ADD32,

    /// Use `.ADD64` when a `std.elf.R_RISCV` value is expected.
    ADD64,

    /// Use `.SUB8` when a `std.elf.R_RISCV` value is expected.
    SUB8,

    /// Use `.SUB16` when a `std.elf.R_RISCV` value is expected.
    SUB16,

    /// Use `.SUB32` when a `std.elf.R_RISCV` value is expected.
    SUB32,

    /// Use `.SUB64` when a `std.elf.R_RISCV` value is expected.
    SUB64,

    /// Use `.GNU_VTINHERIT` when a `std.elf.R_RISCV` value is expected.
    GNU_VTINHERIT,

    /// Use `.GNU_VTENTRY` when a `std.elf.R_RISCV` value is expected.
    GNU_VTENTRY,

    /// Use `.ALIGN` when a `std.elf.R_RISCV` value is expected.
    ALIGN,

    /// Use `.RVC_BRANCH` when a `std.elf.R_RISCV` value is expected.
    RVC_BRANCH,

    /// Use `.RVC_JUMP` when a `std.elf.R_RISCV` value is expected.
    RVC_JUMP,

    /// Use `.RVC_LUI` when a `std.elf.R_RISCV` value is expected.
    RVC_LUI,

    /// Use `.GPREL_I` when a `std.elf.R_RISCV` value is expected.
    GPREL_I,

    /// Use `.GPREL_S` when a `std.elf.R_RISCV` value is expected.
    GPREL_S,

    /// Use `.TPREL_I` when a `std.elf.R_RISCV` value is expected.
    TPREL_I,

    /// Use `.TPREL_S` when a `std.elf.R_RISCV` value is expected.
    TPREL_S,

    /// Use `.RELAX` when a `std.elf.R_RISCV` value is expected.
    RELAX,

    /// Use `.SUB6` when a `std.elf.R_RISCV` value is expected.
    SUB6,

    /// Use `.SET6` when a `std.elf.R_RISCV` value is expected.
    SET6,

    /// Use `.SET8` when a `std.elf.R_RISCV` value is expected.
    SET8,

    /// Use `.SET16` when a `std.elf.R_RISCV` value is expected.
    SET16,

    /// Use `.SET32` when a `std.elf.R_RISCV` value is expected.
    SET32,

    /// Use `.IRELATIVE` when a `std.elf.R_RISCV` value is expected.
    IRELATIVE,

    /// Use `.PLT32` when a `std.elf.R_RISCV` value is expected.
    PLT32,

    /// Use `.SET_ULEB128` when a `std.elf.R_RISCV` value is expected.
    SET_ULEB128,

    /// Use `.SUB_ULEB128` when a `std.elf.R_RISCV` value is expected.
    SUB_ULEB128,
  };

  /// PowerPC64 relocations.
  pub const R_PPC64 = enum {

    /// Use `.NONE` when a `std.elf.R_PPC64` value is expected.
    NONE,

    /// Use `.ADDR32` when a `std.elf.R_PPC64` value is expected.
    ADDR32,

    /// Use `.ADDR24` when a `std.elf.R_PPC64` value is expected.
    ADDR24,

    /// Use `.ADDR16` when a `std.elf.R_PPC64` value is expected.
    ADDR16,

    /// Use `.ADDR16_LO` when a `std.elf.R_PPC64` value is expected.
    ADDR16_LO,

    /// Use `.ADDR16_HI` when a `std.elf.R_PPC64` value is expected.
    ADDR16_HI,

    /// Use `.ADDR16_HA` when a `std.elf.R_PPC64` value is expected.
    ADDR16_HA,

    /// Use `.ADDR14` when a `std.elf.R_PPC64` value is expected.
    ADDR14,

    /// Use `.ADDR14_BRTAKEN` when a `std.elf.R_PPC64` value is expected.
    ADDR14_BRTAKEN,

    /// Use `.ADDR14_BRNTAKEN` when a `std.elf.R_PPC64` value is expected.
    ADDR14_BRNTAKEN,

    /// Use `.REL24` when a `std.elf.R_PPC64` value is expected.
    REL24,

    /// Use `.REL14` when a `std.elf.R_PPC64` value is expected.
    REL14,

    /// Use `.REL14_BRTAKEN` when a `std.elf.R_PPC64` value is expected.
    REL14_BRTAKEN,

    /// Use `.REL14_BRNTAKEN` when a `std.elf.R_PPC64` value is expected.
    REL14_BRNTAKEN,

    /// Use `.GOT16` when a `std.elf.R_PPC64` value is expected.
    GOT16,

    /// Use `.GOT16_LO` when a `std.elf.R_PPC64` value is expected.
    GOT16_LO,

    /// Use `.GOT16_HI` when a `std.elf.R_PPC64` value is expected.
    GOT16_HI,

    /// Use `.GOT16_HA` when a `std.elf.R_PPC64` value is expected.
    GOT16_HA,

    /// Use `.COPY` when a `std.elf.R_PPC64` value is expected.
    COPY,

    /// Use `.GLOB_DAT` when a `std.elf.R_PPC64` value is expected.
    GLOB_DAT,

    /// Use `.JMP_SLOT` when a `std.elf.R_PPC64` value is expected.
    JMP_SLOT,

    /// Use `.RELATIVE` when a `std.elf.R_PPC64` value is expected.
    RELATIVE,

    /// Use `.REL32` when a `std.elf.R_PPC64` value is expected.
    REL32,

    /// Use `.PLT16_LO` when a `std.elf.R_PPC64` value is expected.
    PLT16_LO,

    /// Use `.PLT16_HI` when a `std.elf.R_PPC64` value is expected.
    PLT16_HI,

    /// Use `.PLT16_HA` when a `std.elf.R_PPC64` value is expected.
    PLT16_HA,

    /// Use `.ADDR64` when a `std.elf.R_PPC64` value is expected.
    ADDR64,

    /// Use `.ADDR16_HIGHER` when a `std.elf.R_PPC64` value is expected.
    ADDR16_HIGHER,

    /// Use `.ADDR16_HIGHERA` when a `std.elf.R_PPC64` value is expected.
    ADDR16_HIGHERA,

    /// Use `.ADDR16_HIGHEST` when a `std.elf.R_PPC64` value is expected.
    ADDR16_HIGHEST,

    /// Use `.ADDR16_HIGHESTA` when a `std.elf.R_PPC64` value is expected.
    ADDR16_HIGHESTA,

    /// Use `.REL64` when a `std.elf.R_PPC64` value is expected.
    REL64,

    /// Use `.TOC16` when a `std.elf.R_PPC64` value is expected.
    TOC16,

    /// Use `.TOC16_LO` when a `std.elf.R_PPC64` value is expected.
    TOC16_LO,

    /// Use `.TOC16_HI` when a `std.elf.R_PPC64` value is expected.
    TOC16_HI,

    /// Use `.TOC16_HA` when a `std.elf.R_PPC64` value is expected.
    TOC16_HA,

    /// Use `.TOC` when a `std.elf.R_PPC64` value is expected.
    TOC,

    /// Use `.ADDR16_DS` when a `std.elf.R_PPC64` value is expected.
    ADDR16_DS,

    /// Use `.ADDR16_LO_DS` when a `std.elf.R_PPC64` value is expected.
    ADDR16_LO_DS,

    /// Use `.GOT16_DS` when a `std.elf.R_PPC64` value is expected.
    GOT16_DS,

    /// Use `.GOT16_LO_DS` when a `std.elf.R_PPC64` value is expected.
    GOT16_LO_DS,

    /// Use `.PLT16_LO_DS` when a `std.elf.R_PPC64` value is expected.
    PLT16_LO_DS,

    /// Use `.TOC16_DS` when a `std.elf.R_PPC64` value is expected.
    TOC16_DS,

    /// Use `.TOC16_LO_DS` when a `std.elf.R_PPC64` value is expected.
    TOC16_LO_DS,

    /// Use `.TLS` when a `std.elf.R_PPC64` value is expected.
    TLS,

    /// Use `.DTPMOD64` when a `std.elf.R_PPC64` value is expected.
    DTPMOD64,

    /// Use `.TPREL16` when a `std.elf.R_PPC64` value is expected.
    TPREL16,

    /// Use `.TPREL16_LO` when a `std.elf.R_PPC64` value is expected.
    TPREL16_LO,

    /// Use `.TPREL16_HI` when a `std.elf.R_PPC64` value is expected.
    TPREL16_HI,

    /// Use `.TPREL16_HA` when a `std.elf.R_PPC64` value is expected.
    TPREL16_HA,

    /// Use `.TPREL64` when a `std.elf.R_PPC64` value is expected.
    TPREL64,

    /// Use `.DTPREL16` when a `std.elf.R_PPC64` value is expected.
    DTPREL16,

    /// Use `.DTPREL16_LO` when a `std.elf.R_PPC64` value is expected.
    DTPREL16_LO,

    /// Use `.DTPREL16_HI` when a `std.elf.R_PPC64` value is expected.
    DTPREL16_HI,

    /// Use `.DTPREL16_HA` when a `std.elf.R_PPC64` value is expected.
    DTPREL16_HA,

    /// Use `.DTPREL64` when a `std.elf.R_PPC64` value is expected.
    DTPREL64,

    /// Use `.GOT_TLSGD16` when a `std.elf.R_PPC64` value is expected.
    GOT_TLSGD16,

    /// Use `.GOT_TLSGD16_LO` when a `std.elf.R_PPC64` value is expected.
    GOT_TLSGD16_LO,

    /// Use `.GOT_TLSGD16_HI` when a `std.elf.R_PPC64` value is expected.
    GOT_TLSGD16_HI,

    /// Use `.GOT_TLSGD16_HA` when a `std.elf.R_PPC64` value is expected.
    GOT_TLSGD16_HA,

    /// Use `.GOT_TLSLD16` when a `std.elf.R_PPC64` value is expected.
    GOT_TLSLD16,

    /// Use `.GOT_TLSLD16_LO` when a `std.elf.R_PPC64` value is expected.
    GOT_TLSLD16_LO,

    /// Use `.GOT_TLSLD16_HI` when a `std.elf.R_PPC64` value is expected.
    GOT_TLSLD16_HI,

    /// Use `.GOT_TLSLD16_HA` when a `std.elf.R_PPC64` value is expected.
    GOT_TLSLD16_HA,

    /// Use `.GOT_TPREL16_DS` when a `std.elf.R_PPC64` value is expected.
    GOT_TPREL16_DS,

    /// Use `.GOT_TPREL16_LO_DS` when a `std.elf.R_PPC64` value is expected.
    GOT_TPREL16_LO_DS,

    /// Use `.GOT_TPREL16_HI` when a `std.elf.R_PPC64` value is expected.
    GOT_TPREL16_HI,

    /// Use `.GOT_TPREL16_HA` when a `std.elf.R_PPC64` value is expected.
    GOT_TPREL16_HA,

    /// Use `.GOT_DTPREL16_DS` when a `std.elf.R_PPC64` value is expected.
    GOT_DTPREL16_DS,

    /// Use `.GOT_DTPREL16_LO_DS` when a `std.elf.R_PPC64` value is expected.
    GOT_DTPREL16_LO_DS,

    /// Use `.GOT_DTPREL16_HI` when a `std.elf.R_PPC64` value is expected.
    GOT_DTPREL16_HI,

    /// Use `.GOT_DTPREL16_HA` when a `std.elf.R_PPC64` value is expected.
    GOT_DTPREL16_HA,

    /// Use `.TPREL16_DS` when a `std.elf.R_PPC64` value is expected.
    TPREL16_DS,

    /// Use `.TPREL16_LO_DS` when a `std.elf.R_PPC64` value is expected.
    TPREL16_LO_DS,

    /// Use `.TPREL16_HIGHER` when a `std.elf.R_PPC64` value is expected.
    TPREL16_HIGHER,

    /// Use `.TPREL16_HIGHERA` when a `std.elf.R_PPC64` value is expected.
    TPREL16_HIGHERA,

    /// Use `.TPREL16_HIGHEST` when a `std.elf.R_PPC64` value is expected.
    TPREL16_HIGHEST,

    /// Use `.TPREL16_HIGHESTA` when a `std.elf.R_PPC64` value is expected.
    TPREL16_HIGHESTA,

    /// Use `.DTPREL16_DS` when a `std.elf.R_PPC64` value is expected.
    DTPREL16_DS,

    /// Use `.DTPREL16_LO_DS` when a `std.elf.R_PPC64` value is expected.
    DTPREL16_LO_DS,

    /// Use `.DTPREL16_HIGHER` when a `std.elf.R_PPC64` value is expected.
    DTPREL16_HIGHER,

    /// Use `.DTPREL16_HIGHERA` when a `std.elf.R_PPC64` value is expected.
    DTPREL16_HIGHERA,

    /// Use `.DTPREL16_HIGHEST` when a `std.elf.R_PPC64` value is expected.
    DTPREL16_HIGHEST,

    /// Use `.DTPREL16_HIGHESTA` when a `std.elf.R_PPC64` value is expected.
    DTPREL16_HIGHESTA,

    /// Use `.TLSGD` when a `std.elf.R_PPC64` value is expected.
    TLSGD,

    /// Use `.TLSLD` when a `std.elf.R_PPC64` value is expected.
    TLSLD,

    /// Use `.ADDR16_HIGH` when a `std.elf.R_PPC64` value is expected.
    ADDR16_HIGH,

    /// Use `.ADDR16_HIGHA` when a `std.elf.R_PPC64` value is expected.
    ADDR16_HIGHA,

    /// Use `.TPREL16_HIGH` when a `std.elf.R_PPC64` value is expected.
    TPREL16_HIGH,

    /// Use `.TPREL16_HIGHA` when a `std.elf.R_PPC64` value is expected.
    TPREL16_HIGHA,

    /// Use `.DTPREL16_HIGH` when a `std.elf.R_PPC64` value is expected.
    DTPREL16_HIGH,

    /// Use `.DTPREL16_HIGHA` when a `std.elf.R_PPC64` value is expected.
    DTPREL16_HIGHA,

    /// Use `.REL24_NOTOC` when a `std.elf.R_PPC64` value is expected.
    REL24_NOTOC,

    /// Use `.PLTSEQ` when a `std.elf.R_PPC64` value is expected.
    PLTSEQ,

    /// Use `.PLTCALL` when a `std.elf.R_PPC64` value is expected.
    PLTCALL,

    /// Use `.PLTSEQ_NOTOC` when a `std.elf.R_PPC64` value is expected.
    PLTSEQ_NOTOC,

    /// Use `.PLTCALL_NOTOC` when a `std.elf.R_PPC64` value is expected.
    PLTCALL_NOTOC,

    /// Use `.PCREL_OPT` when a `std.elf.R_PPC64` value is expected.
    PCREL_OPT,

    /// Use `.PCREL34` when a `std.elf.R_PPC64` value is expected.
    PCREL34,

    /// Use `.GOT_PCREL34` when a `std.elf.R_PPC64` value is expected.
    GOT_PCREL34,

    /// Use `.PLT_PCREL34` when a `std.elf.R_PPC64` value is expected.
    PLT_PCREL34,

    /// Use `.PLT_PCREL34_NOTOC` when a `std.elf.R_PPC64` value is expected.
    PLT_PCREL34_NOTOC,

    /// Use `.TPREL34` when a `std.elf.R_PPC64` value is expected.
    TPREL34,

    /// Use `.DTPREL34` when a `std.elf.R_PPC64` value is expected.
    DTPREL34,

    /// Use `.GOT_TLSGD_PCREL34` when a `std.elf.R_PPC64` value is expected.
    GOT_TLSGD_PCREL34,

    /// Use `.GOT_TLSLD_PCREL34` when a `std.elf.R_PPC64` value is expected.
    GOT_TLSLD_PCREL34,

    /// Use `.GOT_TPREL_PCREL34` when a `std.elf.R_PPC64` value is expected.
    GOT_TPREL_PCREL34,

    /// Use `.IRELATIVE` when a `std.elf.R_PPC64` value is expected.
    IRELATIVE,

    /// Use `.REL16` when a `std.elf.R_PPC64` value is expected.
    REL16,

    /// Use `.REL16_LO` when a `std.elf.R_PPC64` value is expected.
    REL16_LO,

    /// Use `.REL16_HI` when a `std.elf.R_PPC64` value is expected.
    REL16_HI,

    /// Use `.REL16_HA` when a `std.elf.R_PPC64` value is expected.
    REL16_HA,
  };

  /// LoongArch relocations, as of v2.50 of the ABI specs.
  pub const R_LARCH = enum {

    /// Use `.NONE` when a `std.elf.R_LARCH` value is expected.
    NONE,

    /// Use `.RELATIVE` when a `std.elf.R_LARCH` value is expected.
    RELATIVE,

    /// Use `.COPY` when a `std.elf.R_LARCH` value is expected.
    COPY,

    /// Use `.JUMP_SLOT` when a `std.elf.R_LARCH` value is expected.
    JUMP_SLOT,

    /// Use `.TLS_DTPMOD32` when a `std.elf.R_LARCH` value is expected.
    TLS_DTPMOD32,

    /// Use `.TLS_DTPMOD64` when a `std.elf.R_LARCH` value is expected.
    TLS_DTPMOD64,

    /// Use `.TLS_DTPREL32` when a `std.elf.R_LARCH` value is expected.
    TLS_DTPREL32,

    /// Use `.TLS_DTPREL64` when a `std.elf.R_LARCH` value is expected.
    TLS_DTPREL64,

    /// Use `.TLS_TPREL32` when a `std.elf.R_LARCH` value is expected.
    TLS_TPREL32,

    /// Use `.TLS_TPREL64` when a `std.elf.R_LARCH` value is expected.
    TLS_TPREL64,

    /// Use `.IRELATIVE` when a `std.elf.R_LARCH` value is expected.
    IRELATIVE,

    /// Use `.TLS_DESC32` when a `std.elf.R_LARCH` value is expected.
    TLS_DESC32,

    /// Use `.TLS_DESC64` when a `std.elf.R_LARCH` value is expected.
    TLS_DESC64,

    /// Use `.MARK_LA` when a `std.elf.R_LARCH` value is expected.
    MARK_LA,

    /// Use `.MARK_PCREL` when a `std.elf.R_LARCH` value is expected.
    MARK_PCREL,

    /// Use `.SOP_PUSH_PCREL` when a `std.elf.R_LARCH` value is expected.
    SOP_PUSH_PCREL,

    /// Use `.SOP_PUSH_ABSOLUTE` when a `std.elf.R_LARCH` value is expected.
    SOP_PUSH_ABSOLUTE,

    /// Use `.SOP_PUSH_DUP` when a `std.elf.R_LARCH` value is expected.
    SOP_PUSH_DUP,

    /// Use `.SOP_PUSH_GPREL` when a `std.elf.R_LARCH` value is expected.
    SOP_PUSH_GPREL,

    /// Use `.SOP_PUSH_TLS_TPREL` when a `std.elf.R_LARCH` value is expected.
    SOP_PUSH_TLS_TPREL,

    /// Use `.SOP_PUSH_TLS_GOT` when a `std.elf.R_LARCH` value is expected.
    SOP_PUSH_TLS_GOT,

    /// Use `.SOP_PUSH_TLS_GD` when a `std.elf.R_LARCH` value is expected.
    SOP_PUSH_TLS_GD,

    /// Use `.SOP_PUSH_PLT_PCREL` when a `std.elf.R_LARCH` value is expected.
    SOP_PUSH_PLT_PCREL,

    /// Use `.SOP_ASSERT` when a `std.elf.R_LARCH` value is expected.
    SOP_ASSERT,

    /// Use `.SOP_NOT` when a `std.elf.R_LARCH` value is expected.
    SOP_NOT,

    /// Use `.SOP_SUB` when a `std.elf.R_LARCH` value is expected.
    SOP_SUB,

    /// Use `.SOP_SL` when a `std.elf.R_LARCH` value is expected.
    SOP_SL,

    /// Use `.SOP_SR` when a `std.elf.R_LARCH` value is expected.
    SOP_SR,

    /// Use `.SOP_ADD` when a `std.elf.R_LARCH` value is expected.
    SOP_ADD,

    /// Use `.SOP_AND` when a `std.elf.R_LARCH` value is expected.
    SOP_AND,

    /// Use `.SOP_IF_ELSE` when a `std.elf.R_LARCH` value is expected.
    SOP_IF_ELSE,

    /// Use `.SOP_POP_32_S_10_5` when a `std.elf.R_LARCH` value is expected.
    SOP_POP_32_S_10_5,

    /// Use `.SOP_POP_32_U_10_12` when a `std.elf.R_LARCH` value is expected.
    SOP_POP_32_U_10_12,

    /// Use `.SOP_POP_32_S_10_12` when a `std.elf.R_LARCH` value is expected.
    SOP_POP_32_S_10_12,

    /// Use `.SOP_POP_32_S_10_16` when a `std.elf.R_LARCH` value is expected.
    SOP_POP_32_S_10_16,

    /// Use `.SOP_POP_32_S_10_16_S2` when a `std.elf.R_LARCH` value is expected.
    SOP_POP_32_S_10_16_S2,

    /// Use `.SOP_POP_32_S_5_20` when a `std.elf.R_LARCH` value is expected.
    SOP_POP_32_S_5_20,

    /// Use `.SOP_POP_32_S_0_5_10_16_S2` when a `std.elf.R_LARCH` value is expected.
    SOP_POP_32_S_0_5_10_16_S2,

    /// Use `.SOP_POP_32_S_0_10_10_16_S2` when a `std.elf.R_LARCH` value is expected.
    SOP_POP_32_S_0_10_10_16_S2,

    /// Use `.SOP_POP_32_U` when a `std.elf.R_LARCH` value is expected.
    SOP_POP_32_U,

    /// Use `.ADD8` when a `std.elf.R_LARCH` value is expected.
    ADD8,

    /// Use `.ADD16` when a `std.elf.R_LARCH` value is expected.
    ADD16,

    /// Use `.ADD24` when a `std.elf.R_LARCH` value is expected.
    ADD24,

    /// Use `.ADD32` when a `std.elf.R_LARCH` value is expected.
    ADD32,

    /// Use `.ADD64` when a `std.elf.R_LARCH` value is expected.
    ADD64,

    /// Use `.SUB8` when a `std.elf.R_LARCH` value is expected.
    SUB8,

    /// Use `.SUB16` when a `std.elf.R_LARCH` value is expected.
    SUB16,

    /// Use `.SUB24` when a `std.elf.R_LARCH` value is expected.
    SUB24,

    /// Use `.SUB32` when a `std.elf.R_LARCH` value is expected.
    SUB32,

    /// Use `.SUB64` when a `std.elf.R_LARCH` value is expected.
    SUB64,

    /// Use `.GNU_VTINHERIT` when a `std.elf.R_LARCH` value is expected.
    GNU_VTINHERIT,

    /// Use `.GNU_VTENTRY` when a `std.elf.R_LARCH` value is expected.
    GNU_VTENTRY,

    /// Use `.B16` when a `std.elf.R_LARCH` value is expected.
    B16,

    /// Use `.B21` when a `std.elf.R_LARCH` value is expected.
    B21,

    /// Use `.B26` when a `std.elf.R_LARCH` value is expected.
    B26,

    /// Use `.ABS_HI20` when a `std.elf.R_LARCH` value is expected.
    ABS_HI20,

    /// Use `.ABS_LO12` when a `std.elf.R_LARCH` value is expected.
    ABS_LO12,

    /// Use `.ABS64_LO20` when a `std.elf.R_LARCH` value is expected.
    ABS64_LO20,

    /// Use `.ABS64_HI12` when a `std.elf.R_LARCH` value is expected.
    ABS64_HI12,

    /// Use `.PCALA_HI20` when a `std.elf.R_LARCH` value is expected.
    PCALA_HI20,

    /// Use `.PCALA_LO12` when a `std.elf.R_LARCH` value is expected.
    PCALA_LO12,

    /// Use `.PCALA64_LO20` when a `std.elf.R_LARCH` value is expected.
    PCALA64_LO20,

    /// Use `.PCALA64_HI12` when a `std.elf.R_LARCH` value is expected.
    PCALA64_HI12,

    /// Use `.GOT_PC_HI20` when a `std.elf.R_LARCH` value is expected.
    GOT_PC_HI20,

    /// Use `.GOT_PC_LO12` when a `std.elf.R_LARCH` value is expected.
    GOT_PC_LO12,

    /// Use `.GOT64_PC_LO20` when a `std.elf.R_LARCH` value is expected.
    GOT64_PC_LO20,

    /// Use `.GOT64_PC_HI12` when a `std.elf.R_LARCH` value is expected.
    GOT64_PC_HI12,

    /// Use `.GOT_HI20` when a `std.elf.R_LARCH` value is expected.
    GOT_HI20,

    /// Use `.GOT_LO12` when a `std.elf.R_LARCH` value is expected.
    GOT_LO12,

    /// Use `.GOT64_LO20` when a `std.elf.R_LARCH` value is expected.
    GOT64_LO20,

    /// Use `.GOT64_HI12` when a `std.elf.R_LARCH` value is expected.
    GOT64_HI12,

    /// Use `.TLS_LE_HI20` when a `std.elf.R_LARCH` value is expected.
    TLS_LE_HI20,

    /// Use `.TLS_LE_LO12` when a `std.elf.R_LARCH` value is expected.
    TLS_LE_LO12,

    /// Use `.TLS_LE64_LO20` when a `std.elf.R_LARCH` value is expected.
    TLS_LE64_LO20,

    /// Use `.TLS_LE64_HI12` when a `std.elf.R_LARCH` value is expected.
    TLS_LE64_HI12,

    /// Use `.TLS_IE_PC_HI20` when a `std.elf.R_LARCH` value is expected.
    TLS_IE_PC_HI20,

    /// Use `.TLS_IE_PC_LO12` when a `std.elf.R_LARCH` value is expected.
    TLS_IE_PC_LO12,

    /// Use `.TLS_IE64_PC_LO20` when a `std.elf.R_LARCH` value is expected.
    TLS_IE64_PC_LO20,

    /// Use `.TLS_IE64_PC_HI12` when a `std.elf.R_LARCH` value is expected.
    TLS_IE64_PC_HI12,

    /// Use `.TLS_IE_HI20` when a `std.elf.R_LARCH` value is expected.
    TLS_IE_HI20,

    /// Use `.TLS_IE_LO12` when a `std.elf.R_LARCH` value is expected.
    TLS_IE_LO12,

    /// Use `.TLS_IE64_LO20` when a `std.elf.R_LARCH` value is expected.
    TLS_IE64_LO20,

    /// Use `.TLS_IE64_HI12` when a `std.elf.R_LARCH` value is expected.
    TLS_IE64_HI12,

    /// Use `.TLS_LD_PC_HI20` when a `std.elf.R_LARCH` value is expected.
    TLS_LD_PC_HI20,

    /// Use `.TLS_LD_HI20` when a `std.elf.R_LARCH` value is expected.
    TLS_LD_HI20,

    /// Use `.TLS_GD_PC_HI20` when a `std.elf.R_LARCH` value is expected.
    TLS_GD_PC_HI20,

    /// Use `.TLS_GD_HI20` when a `std.elf.R_LARCH` value is expected.
    TLS_GD_HI20,

    /// Use `.RELAX` when a `std.elf.R_LARCH` value is expected.
    RELAX,

    /// Use `.DELETE` when a `std.elf.R_LARCH` value is expected.
    DELETE,

    /// Use `.ALIGN` when a `std.elf.R_LARCH` value is expected.
    ALIGN,

    /// Use `.PCREL20_S2` when a `std.elf.R_LARCH` value is expected.
    PCREL20_S2,

    /// Use `.CFA` when a `std.elf.R_LARCH` value is expected.
    CFA,

    /// Use `.ADD6` when a `std.elf.R_LARCH` value is expected.
    ADD6,

    /// Use `.SUB6` when a `std.elf.R_LARCH` value is expected.
    SUB6,

    /// Use `.ADD_ULEB128` when a `std.elf.R_LARCH` value is expected.
    ADD_ULEB128,

    /// Use `.SUB_ULEB128` when a `std.elf.R_LARCH` value is expected.
    SUB_ULEB128,

    /// Use `.CALL36` when a `std.elf.R_LARCH` value is expected.
    CALL36,

    /// Use `.TLS_DESC_PC_HI20` when a `std.elf.R_LARCH` value is expected.
    TLS_DESC_PC_HI20,

    /// Use `.TLS_DESC_PC_LO12` when a `std.elf.R_LARCH` value is expected.
    TLS_DESC_PC_LO12,

    /// Use `.TLS_DESC64_PC_LO20` when a `std.elf.R_LARCH` value is expected.
    TLS_DESC64_PC_LO20,

    /// Use `.TLS_DESC64_PC_HI12` when a `std.elf.R_LARCH` value is expected.
    TLS_DESC64_PC_HI12,

    /// Use `.TLS_DESC_HI20` when a `std.elf.R_LARCH` value is expected.
    TLS_DESC_HI20,

    /// Use `.TLS_DESC_LO12` when a `std.elf.R_LARCH` value is expected.
    TLS_DESC_LO12,

    /// Use `.TLS_DESC64_LO20` when a `std.elf.R_LARCH` value is expected.
    TLS_DESC64_LO20,

    /// Use `.TLS_DESC64_HI12` when a `std.elf.R_LARCH` value is expected.
    TLS_DESC64_HI12,

    /// Use `.TLS_DESC_LD` when a `std.elf.R_LARCH` value is expected.
    TLS_DESC_LD,

    /// Use `.TLS_DESC_CALL` when a `std.elf.R_LARCH` value is expected.
    TLS_DESC_CALL,

    /// Use `.TLS_LE_HI20_R` when a `std.elf.R_LARCH` value is expected.
    TLS_LE_HI20_R,

    /// Use `.TLS_LE_ADD_R` when a `std.elf.R_LARCH` value is expected.
    TLS_LE_ADD_R,

    /// Use `.TLS_LE_LO12_R` when a `std.elf.R_LARCH` value is expected.
    TLS_LE_LO12_R,

    /// Use `.TLS_LD_PCREL20_S2` when a `std.elf.R_LARCH` value is expected.
    TLS_LD_PCREL20_S2,

    /// Use `.TLS_GD_PCREL20_S2` when a `std.elf.R_LARCH` value is expected.
    TLS_GD_PCREL20_S2,

    /// Use `.TLS_DESC_PCREL20_S2` when a `std.elf.R_LARCH` value is expected.
    TLS_DESC_PCREL20_S2,

    /// Use `.CALL30` when a `std.elf.R_LARCH` value is expected.
    CALL30,

    /// Use `.PCADD_HI20` when a `std.elf.R_LARCH` value is expected.
    PCADD_HI20,

    /// Use `.PCADD_LO12` when a `std.elf.R_LARCH` value is expected.
    PCADD_LO12,

    /// Use `.GOT_PCADD_HI20` when a `std.elf.R_LARCH` value is expected.
    GOT_PCADD_HI20,

    /// Use `.GOT_PCADD_LO12` when a `std.elf.R_LARCH` value is expected.
    GOT_PCADD_LO12,

    /// Use `.TLS_IE_PCADD_HI20` when a `std.elf.R_LARCH` value is expected.
    TLS_IE_PCADD_HI20,

    /// Use `.TLS_IE_PCADD_LO12` when a `std.elf.R_LARCH` value is expected.
    TLS_IE_PCADD_LO12,

    /// Use `.TLS_LD_PCADD_HI20` when a `std.elf.R_LARCH` value is expected.
    TLS_LD_PCADD_HI20,

    /// Use `.TLS_LD_PCADD_LO12` when a `std.elf.R_LARCH` value is expected.
    TLS_LD_PCADD_LO12,

    /// Use `.TLS_GD_PCADD_HI20` when a `std.elf.R_LARCH` value is expected.
    TLS_GD_PCADD_HI20,

    /// Use `.TLS_GD_PCADD_LO12` when a `std.elf.R_LARCH` value is expected.
    TLS_GD_PCADD_LO12,

    /// Use `.TLS_DESC_PCADD_HI20` when a `std.elf.R_LARCH` value is expected.
    TLS_DESC_PCADD_HI20,

    /// Use `.TLS_DESC_PCADD_LO12` when a `std.elf.R_LARCH` value is expected.
    TLS_DESC_PCADD_LO12,
  };

  /// The `std.elf.R_SPARC` enum in `std.elf`.
  pub const R_SPARC = enum {

    /// Use `.NONE` when a `std.elf.R_SPARC` value is expected.
    NONE,

    /// Use `.DISP8` when a `std.elf.R_SPARC` value is expected.
    DISP8,

    /// Use `.DISP16` when a `std.elf.R_SPARC` value is expected.
    DISP16,

    /// Use `.DISP32` when a `std.elf.R_SPARC` value is expected.
    DISP32,

    /// Use `.WDISP30` when a `std.elf.R_SPARC` value is expected.
    WDISP30,

    /// Use `.WDISP22` when a `std.elf.R_SPARC` value is expected.
    WDISP22,

    /// Use `.HI22` when a `std.elf.R_SPARC` value is expected.
    HI22,

    /// Use `.LO10` when a `std.elf.R_SPARC` value is expected.
    LO10,

    /// Use `.GOT10` when a `std.elf.R_SPARC` value is expected.
    GOT10,

    /// Use `.GOT13` when a `std.elf.R_SPARC` value is expected.
    GOT13,

    /// Use `.GOT22` when a `std.elf.R_SPARC` value is expected.
    GOT22,

    /// Use `.PC10` when a `std.elf.R_SPARC` value is expected.
    PC10,

    /// Use `.PC22` when a `std.elf.R_SPARC` value is expected.
    PC22,

    /// Use `.WPLT30` when a `std.elf.R_SPARC` value is expected.
    WPLT30,

    /// Use `.COPY` when a `std.elf.R_SPARC` value is expected.
    COPY,

    /// Use `.GLOB_DAT` when a `std.elf.R_SPARC` value is expected.
    GLOB_DAT,

    /// Use `.JMP_SLOT` when a `std.elf.R_SPARC` value is expected.
    JMP_SLOT,

    /// Use `.RELATIVE` when a `std.elf.R_SPARC` value is expected.
    RELATIVE,

    /// Use `.UA32` when a `std.elf.R_SPARC` value is expected.
    UA32,

    /// Use `.PLT32` when a `std.elf.R_SPARC` value is expected.
    PLT32,

    /// Use `.HIPLT22` when a `std.elf.R_SPARC` value is expected.
    HIPLT22,

    /// Use `.LOPLT10` when a `std.elf.R_SPARC` value is expected.
    LOPLT10,

    /// Use `.PCPLT32` when a `std.elf.R_SPARC` value is expected.
    PCPLT32,

    /// Use `.PCPLT22` when a `std.elf.R_SPARC` value is expected.
    PCPLT22,

    /// Use `.PCPLT10` when a `std.elf.R_SPARC` value is expected.
    PCPLT10,

    /// Use `.OLO10` when a `std.elf.R_SPARC` value is expected.
    OLO10,

    /// Use `.HH22` when a `std.elf.R_SPARC` value is expected.
    HH22,

    /// Use `.HM10` when a `std.elf.R_SPARC` value is expected.
    HM10,

    /// Use `.LM22` when a `std.elf.R_SPARC` value is expected.
    LM22,

    /// Use `.PC_HH22` when a `std.elf.R_SPARC` value is expected.
    PC_HH22,

    /// Use `.PC_HM10` when a `std.elf.R_SPARC` value is expected.
    PC_HM10,

    /// Use `.PC_LM22` when a `std.elf.R_SPARC` value is expected.
    PC_LM22,

    /// Use `.WDISP16` when a `std.elf.R_SPARC` value is expected.
    WDISP16,

    /// Use `.WDISP19` when a `std.elf.R_SPARC` value is expected.
    WDISP19,

    /// Use `.DISP64` when a `std.elf.R_SPARC` value is expected.
    DISP64,

    /// Use `.PLT64` when a `std.elf.R_SPARC` value is expected.
    PLT64,

    /// Use `.HIX22` when a `std.elf.R_SPARC` value is expected.
    HIX22,

    /// Use `.LOX10` when a `std.elf.R_SPARC` value is expected.
    LOX10,

    /// Use `.H44` when a `std.elf.R_SPARC` value is expected.
    H44,

    /// Use `.M44` when a `std.elf.R_SPARC` value is expected.
    M44,

    /// Use `.L44` when a `std.elf.R_SPARC` value is expected.
    L44,

    /// Use `.REGISTER` when a `std.elf.R_SPARC` value is expected.
    REGISTER,

    /// Use `.UA64` when a `std.elf.R_SPARC` value is expected.
    UA64,

    /// Use `.UA16` when a `std.elf.R_SPARC` value is expected.
    UA16,

    /// Use `.TLS_GD_HI22` when a `std.elf.R_SPARC` value is expected.
    TLS_GD_HI22,

    /// Use `.TLS_GD_LO10` when a `std.elf.R_SPARC` value is expected.
    TLS_GD_LO10,

    /// Use `.TLS_GD_ADD` when a `std.elf.R_SPARC` value is expected.
    TLS_GD_ADD,

    /// Use `.TLS_GD_CALL` when a `std.elf.R_SPARC` value is expected.
    TLS_GD_CALL,

    /// Use `.TLS_LDM_HI22` when a `std.elf.R_SPARC` value is expected.
    TLS_LDM_HI22,

    /// Use `.TLS_LDM_LO10` when a `std.elf.R_SPARC` value is expected.
    TLS_LDM_LO10,

    /// Use `.TLS_LDM_ADD` when a `std.elf.R_SPARC` value is expected.
    TLS_LDM_ADD,

    /// Use `.TLS_LDM_CALL` when a `std.elf.R_SPARC` value is expected.
    TLS_LDM_CALL,

    /// Use `.TLS_LDO_HIX22` when a `std.elf.R_SPARC` value is expected.
    TLS_LDO_HIX22,

    /// Use `.TLS_LDO_LOX10` when a `std.elf.R_SPARC` value is expected.
    TLS_LDO_LOX10,

    /// Use `.TLS_LDO_ADD` when a `std.elf.R_SPARC` value is expected.
    TLS_LDO_ADD,

    /// Use `.TLS_IE_HI22` when a `std.elf.R_SPARC` value is expected.
    TLS_IE_HI22,

    /// Use `.TLS_IE_LO10` when a `std.elf.R_SPARC` value is expected.
    TLS_IE_LO10,

    /// Use `.TLS_IE_LD` when a `std.elf.R_SPARC` value is expected.
    TLS_IE_LD,

    /// Use `.TLS_IE_LDX` when a `std.elf.R_SPARC` value is expected.
    TLS_IE_LDX,

    /// Use `.TLS_IE_ADD` when a `std.elf.R_SPARC` value is expected.
    TLS_IE_ADD,

    /// Use `.TLS_LE_HIX22` when a `std.elf.R_SPARC` value is expected.
    TLS_LE_HIX22,

    /// Use `.TLS_LE_LOX10` when a `std.elf.R_SPARC` value is expected.
    TLS_LE_LOX10,

    /// Use `.TLS_DTPMOD32` when a `std.elf.R_SPARC` value is expected.
    TLS_DTPMOD32,

    /// Use `.TLS_DTPMOD64` when a `std.elf.R_SPARC` value is expected.
    TLS_DTPMOD64,

    /// Use `.TLS_DTPOFF32` when a `std.elf.R_SPARC` value is expected.
    TLS_DTPOFF32,

    /// Use `.TLS_DTPOFF64` when a `std.elf.R_SPARC` value is expected.
    TLS_DTPOFF64,

    /// Use `.TLS_TPOFF32` when a `std.elf.R_SPARC` value is expected.
    TLS_TPOFF32,

    /// Use `.TLS_TPOFF64` when a `std.elf.R_SPARC` value is expected.
    TLS_TPOFF64,

    /// Use `.GOTDATA_HIX22` when a `std.elf.R_SPARC` value is expected.
    GOTDATA_HIX22,

    /// Use `.GOTDATA_LOX10` when a `std.elf.R_SPARC` value is expected.
    GOTDATA_LOX10,

    /// Use `.GOTDATA_OP_HIX22` when a `std.elf.R_SPARC` value is expected.
    GOTDATA_OP_HIX22,

    /// Use `.GOTDATA_OP_LOX10` when a `std.elf.R_SPARC` value is expected.
    GOTDATA_OP_LOX10,

    /// Use `.GOTDATA_OP` when a `std.elf.R_SPARC` value is expected.
    GOTDATA_OP,

    /// Use `.H34` when a `std.elf.R_SPARC` value is expected.
    H34,

    /// Use `.SIZE32` when a `std.elf.R_SPARC` value is expected.
    SIZE32,

    /// Use `.SIZE64` when a `std.elf.R_SPARC` value is expected.
    SIZE64,

    /// Use `.WDISP10` when a `std.elf.R_SPARC` value is expected.
    WDISP10,

    /// Use `.IRELATIVE` when a `std.elf.R_SPARC` value is expected.
    IRELATIVE,
  };

  /// The `std.elf.ar_hdr` struct in `std.elf`.
  pub const ar_hdr = struct {

    /// Member file name, sometimes / terminated.
    ar_name: [16]u8,

    /// File date, decimal seconds since Epoch.
    ar_date: [12]u8,

    /// User ID, in ASCII format.
    ar_uid: [6]u8,

    /// Group ID, in ASCII format.
    ar_gid: [6]u8,

    /// File mode, in ASCII octal.
    ar_mode: [8]u8,

    /// File size, in ASCII decimal.
    ar_size: [10]u8,

    /// Always contains ARFMAG.
    ar_fmag: [2]u8,

    /// Call `std.elf.ar_hdr.date(self: ar_hdr)`. The result type is `std.fmt.ParseIntError!u64`.
    pub fn date(self: ar_hdr) std.fmt.ParseIntError!u64 { unreachable; }

    /// Call `std.elf.ar_hdr.size(self: ar_hdr)`. The result type is `std.fmt.ParseIntError!u32`.
    pub fn size(self: ar_hdr) std.fmt.ParseIntError!u32 { unreachable; }

    /// Call `std.elf.ar_hdr.isStrtab(self: ar_hdr)`. The result type is `bool`.
    pub fn isStrtab(self: ar_hdr) bool { unreachable; }

    /// Call `std.elf.ar_hdr.isSymtab(self: ar_hdr)`. The result type is `bool`.
    pub fn isSymtab(self: ar_hdr) bool { unreachable; }

    /// Call `std.elf.ar_hdr.isSymtab64(self: ar_hdr)`. The result type is `bool`.
    pub fn isSymtab64(self: ar_hdr) bool { unreachable; }

    /// Call `std.elf.ar_hdr.isSymdef(self: ar_hdr)`. The result type is `bool`.
    pub fn isSymdef(self: ar_hdr) bool { unreachable; }

    /// Call `std.elf.ar_hdr.isSymdefSorted(self: ar_hdr)`. The result type is `bool`.
    pub fn isSymdefSorted(self: ar_hdr) bool { unreachable; }

    /// Call `std.elf.ar_hdr.name(self: *const ar_hdr)`. The result type is `?[]const u8`.
    pub fn name(self: *const ar_hdr) ?[]const u8 { unreachable; }

    /// Call `std.elf.ar_hdr.nameOffset(self: ar_hdr)`. The result type is `std.fmt.ParseIntError!?u32`.
    pub fn nameOffset(self: ar_hdr) std.fmt.ParseIntError!?u32 { unreachable; }
  };

  /// String that begins an archive file.
  pub const ARMAG = "!<arch>\n";

  /// String that begins a thin archive file.
  pub const ARMAG_THIN = "!<thin>\n";

  /// String in ar_fmag at the end of each header.
  pub const ARFMAG = "`\n";

  /// 32-bit symtab identifier
  pub const SYMNAME = genSpecialMemberName("/");

  /// Strtab identifier
  pub const STRNAME = genSpecialMemberName("//");

  /// 64-bit symtab identifier
  pub const SYM64NAME = genSpecialMemberName("/SYM64/");

  /// Use `std.elf.SYMDEFNAME` from `std.elf`. Defined as `genSpecialMemberName("__.SYMDEF")`.
  pub const SYMDEFNAME = genSpecialMemberName("__.SYMDEF");

  /// Use `std.elf.SYMDEFSORTEDNAME` from `std.elf`. Defined as `genSpecialMemberName("__.SYMDEF SORTED")`.
  pub const SYMDEFSORTEDNAME = genSpecialMemberName("__.SYMDEF SORTED");

  /// The `std.elf.gnu_hash` struct in `std.elf`.
  pub const gnu_hash = struct {

    /// The `std.elf.gnu_hash.Header` struct in `std.elf.gnu_hash`.
    pub const Header = struct {

      /// Field of `std.elf.gnu_hash.Header` with type `u32`.
      nbuckets: u32,

      /// Field of `std.elf.gnu_hash.Header` with type `u32`.
      symoffset: u32,

      /// Field of `std.elf.gnu_hash.Header` with type `u32`.
      bloom_size: u32,

      /// Field of `std.elf.gnu_hash.Header` with type `u32`.
      bloom_shift: u32,
    };

    /// The `std.elf.gnu_hash.ChainEntry` struct in `std.elf.gnu_hash`.
    pub const ChainEntry = struct {

      /// Field of `std.elf.gnu_hash.ChainEntry` with type `bool`.
      end_of_chain: bool,

      /// Contains the top bits of the hash value.
      hash: u31,
    };

    /// Calculate the hash value for a name
    pub fn calculate(name: []const u8) u32 { unreachable; }
  };

  /// Things for the `SHT.HASH` section type.
  ///
  /// Resources:
  /// * https://refspecs.linuxfoundation.org/elf/gabi4+/ch5.dynamic.html#hash
  /// * https://flapenguin.me/elf-dt-hash
  /// * https://github.com/IBM/s390x-abi
  pub const hash = struct {

    /// Call `std.elf.hash.calculate(name: []const u8)`. The result type is `u32`.
    pub fn calculate(name: []const u8) u32 { unreachable; }

    /// The header of a `SHT.HASH` section on most architectures. Immediately followed by:
    /// * `buckets: [nbucket]u32`
    /// * `chains: [nchain]u32`
    ///
    /// The bucket for a symbol named `name` is `std.elf.hash.calculate(name) % nbuckets`.
    ///
    /// `buckets[b]` is the index of the first symbol in bucket `b`. If bucket `b` is empty then the
    /// value is 0 (`STN_UNDEF`).
    ///
    /// `chain[sym_index]` is the index of the next symbol in the same bucket as `sym_index`. If
    /// `sym_index` is the last symbol in its bucket then the value is 0 (`STN_UNDEF`).
    ///
    /// See also `Header64`.
    pub const Header32 = struct {

      /// Field of `std.elf.hash.Header32` with type `u32`.
      nbucket: u32,

      /// Field of `std.elf.hash.Header32` with type `u32`.
      nchain: u32,
    };

    /// The header of a `SHT.HASH` section on alpha and s390x. Immediately followed by:
    /// * `buckets: [nbucket]u64`
    /// * `chains: [nchain]u64`
    ///
    /// See also `Header32`.
    pub const Header64 = struct {

      /// Field of `std.elf.hash.Header64` with type `u64`.
      nbucket: u64,

      /// Field of `std.elf.hash.Header64` with type `u64`.
      nchain: u64,
    };
  };

  /// The `std.elf.EhdrFlags` union in `std.elf`.
  pub const EhdrFlags = union {

    /// Use `.int` when a `std.elf.EhdrFlags` value is expected.
    int,

    /// Use `.loongarch` when a `std.elf.EhdrFlags` value is expected.
    loongarch,

    /// Use `.sparc` when a `std.elf.EhdrFlags` value is expected.
    sparc,

    /// The `std.elf.EhdrFlags.Loongarch` struct in `std.elf.EhdrFlags`.
    pub const Loongarch = struct {

      /// Field of `std.elf.EhdrFlags.Loongarch` with type `BaseAbiModifier`.
      base_abi_modifier: BaseAbiModifier,

      /// Field of `std.elf.EhdrFlags.Loongarch` with type `AbiExtension`.
      abi_extension: AbiExtension,

      /// Field of `std.elf.EhdrFlags.Loongarch` with type `u2`.
      abi_version: u2,

      /// Field of `std.elf.EhdrFlags.Loongarch` with type `u24`. Defaults to `0`.
      reserved: u24,

      /// The `std.elf.EhdrFlags.Loongarch.BaseAbiModifier` enum in `std.elf.EhdrFlags.Loongarch`.
      pub const BaseAbiModifier = enum {

        /// Use `.s` when a `std.elf.EhdrFlags.Loongarch.BaseAbiModifier` value is expected.
        s,

        /// Use `.f` when a `std.elf.EhdrFlags.Loongarch.BaseAbiModifier` value is expected.
        f,

        /// Use `.d` when a `std.elf.EhdrFlags.Loongarch.BaseAbiModifier` value is expected.
        d,
      };

      /// Use `std.elf.EhdrFlags.Loongarch.AbiExtension` from `std.elf.EhdrFlags.Loongarch`. Defined as `enum(u3) { base = 0, _ }`.
      pub const AbiExtension = enum(u3) { base = 0, _ };
    };

    /// The `std.elf.EhdrFlags.Sparc` struct in `std.elf.EhdrFlags`.
    pub const Sparc = struct {

      /// Field of `std.elf.EhdrFlags.Sparc` with type `MemoryModel`.
      mm: MemoryModel,

      /// Field of `std.elf.EhdrFlags.Sparc` with type `u6`. Defaults to `0`.
      _reserved1: u6,

      /// Field of `std.elf.EhdrFlags.Sparc` with type `Extensions`.
      ext: Extensions,

      /// Field of `std.elf.EhdrFlags.Sparc` with type `u8`. Defaults to `0`.
      _reserved2: u8,

      /// The `std.elf.EhdrFlags.Sparc.MemoryModel` enum in `std.elf.EhdrFlags.Sparc`.
      pub const MemoryModel = enum {

        /// Total Store Ordering
        tso,

        /// Partial Store Ordering
        pso,

        /// Relaxed Memory Ordering
        rmo,
      };

      /// The `std.elf.EhdrFlags.Sparc.Extensions` struct in `std.elf.EhdrFlags.Sparc`.
      pub const Extensions = struct {

        /// Uses Sun UltraSPARC extensions.
        sun_us1: bool,

        /// Uses HaL R1 extensions.
        hal_r1: bool,

        /// Uses Sun UltraSPARC III extensions.
        sun_us3: bool,

        /// Field of `std.elf.EhdrFlags.Sparc.Extensions` with type `u11`. Defaults to `0`.
        _reserved: u11,

        /// Uses little endian data (SPARC v9+).
        le_data: bool,
      };
    };
  };
};

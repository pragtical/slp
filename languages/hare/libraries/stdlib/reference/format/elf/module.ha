use format::elf;

// Import `format::elf` to use these exported functions.
export namespace elf {

  // Obtains the binding part of [sym64.st_info].
  //
  // Equivalent to the ELF64_ST_BIND macro.
  export fn st_bind(i: u8) stb;

  // Obtains the type part of [sym64.st_info].
  //
  // Equivalent to the ELF64_ST_TYPE macro.
  export fn st_type(i: u8) stt;

  // Converts symbol bindings and type into [sym64.st_info].
  //
  // Equivalent to the ELF64_ST_INFO macro.
  export fn st_info(b: stb, t: stt) u8;

  // Obtains the symbol table index part of [rel64.r_info].
  //
  // Equivalent to the ELF64_R_SYM macro.
  export fn r64_sym(info: u64) u64;

  // Obtains the relocation type part of [rel64.r_info].
  //
  // Equivalent to the ELF64_R_TYPE macro.
  export fn r64_type(info: u64) u64;

  // Converts symbol table index and a relocation type into [rel64.r_info].
  //
  // Equivalent to the ELF64_R_INFO macro.
  export fn r64_info(sym: u64, stype: u64) u64;

}

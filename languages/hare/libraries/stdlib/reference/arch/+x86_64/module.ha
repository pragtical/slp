use arch;

// Import `arch` to use these exported functions.
export namespace arch {

  // Figures out cpu vendor using cpuid
  // Build selector `+x86_64`.
  export fn cpuid_getvendor() (cpuid_vendor | cpuid_unknownvendor);

  // Checks if cpu has given features. See `cpuid_edxflag` and
  // `cpuid_ecxflag` for available options.
  // Build selector `+x86_64`.
  export fn cpuid_hasflags(edx: u32, ecx: u32) bool;

}

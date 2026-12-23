use debug;

// Import `debug` to use these exported functions.
export namespace debug {

  // Tries to translate a pointer into an ELF address of the currently running
  // binary.
  // Build selector `+dragonfly`.
  export fn translate(ptr: uintptr) (uintptr | void);

}

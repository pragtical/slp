use debug;

// Import `debug` to use these exported functions.
export namespace debug {

  // Prints a backtrace to the provided `io::handle`.
  export fn backtrace(self: *image::image, out: io::handle, frame: stackframe) (size | io::error);

  // Converts a symbol name to a Hare identifier. The return value is statically
  // allocated.
  export fn symname_to_ident(name: str) const str;

  // Returns symbol information by name.
  export fn symbol_byname(image: *image::image, name: str) (elf::sym64 | io::error | void);

  // Returns the symbol that occupies a given address.
  export fn symbol_byaddr(image: *image::image, addr: uintptr) (elf::sym64 | io::error | void);

  // Returns the name of the given symbol, or void if the executable was stripped.
  export fn symbol_name(image: *image::image, sym: *elf::sym64) (const str | io::error | void);

  // Retrives a stack trace by its ID.
  export fn trace_by_id(id: u64) (stackframe | void);

  // Stores a stack trace and returns its ID. Stored stack traces are hashed and
  // de-duplicated in a global stack list.
  export fn trace_store(frame: stackframe) (u64 | nomem);

}

use linux::vdso;

// Import `linux::vdso` to use these exported functions.
export namespace vdso {

  // Use `vdso::getsym(symname: str, symver: str)` after importing `linux::vdso`. The result has type `nullable *opaque`.
  // Build selector `+linux`.
  export fn getsym(symname: str, symver: str) nullable *opaque;

}

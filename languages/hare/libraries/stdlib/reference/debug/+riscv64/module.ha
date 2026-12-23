use debug;

// Import `debug` to use these exported functions.
export namespace debug {

  // Returns the caller's stack frame. Call `next` to walk the stack.
  // Build selector `+riscv64`.
  export fn walk() stackframe;

  // Returns the next stack frame walking the stack.
  // Build selector `+riscv64`.
  export fn next(frame: stackframe) (stackframe | done);

  // Return the program counter address for the given stack frame.
  // Build selector `+riscv64`.
  export fn frame_pc(frame: stackframe) uintptr;

}

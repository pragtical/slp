use arch;

// Import `arch` to use these exported functions.
export namespace arch {

  // Use `arch::feclearexcept(ex: uint)` after importing `arch`. The result has type `void`.
  export fn feclearexcept(ex: uint) void;

  // Use `arch::feraiseexcept(ex: uint)` after importing `arch`. The result has type `void`.
  export fn feraiseexcept(ex: uint) void;

  // Use `arch::fetestexcept(ex: uint)` after importing `arch`. The result has type `uint`.
  export fn fetestexcept(ex: uint) uint;

  // Use `arch::fegetround()` after importing `arch`. The result has type `uint`.
  export fn fegetround() uint;

  // Use `arch::fesetround(mode: uint)` after importing `arch`. The result has type `void`.
  export fn fesetround(mode: uint) void;

  // Use `arch::setjmp(buf: *jmp_buf)` after importing `arch`. The result has type `int`.
  export fn setjmp(buf: *jmp_buf) int;

  // Use `arch::longjmp(buf: *jmp_buf, n: int)` after importing `arch`. The result has type `never`.
  export fn longjmp(buf: *jmp_buf, n: int) never;

}

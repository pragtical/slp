// Use `interface UnsafeAs(Dest: type)` from the implicit Core prelude.
interface UnsafeAs(Dest: type) {

  // Call `UnsafeAs.Convert` to obtain `Dest`.
  fn Convert(self) -> Dest;

}

// Use `interface As(Dest: type)` from the implicit Core prelude.
interface As(Dest: type) {

  // Call `As.Convert` to obtain `Dest`.
  fn Convert(self) -> Dest;

}

// Use `interface ImplicitAs(Dest: type)` from the implicit Core prelude.
interface ImplicitAs(Dest: type) {

  // Call `ImplicitAs.Convert` to obtain `Dest`.
  fn Convert(self) -> Dest;

}

// Use `interface IntFitsIn(Dest: type)` from the implicit Core prelude.
interface IntFitsIn(Dest: type) {

}

// Use `interface FloatFitsIn(Src: type)` from the implicit Core prelude.
interface FloatFitsIn(Src: type) {

}

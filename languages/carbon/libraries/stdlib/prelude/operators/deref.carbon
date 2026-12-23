// Use `interface CppUnsafeDeref` from the implicit Core prelude.
interface CppUnsafeDeref {

  // Associated type required by `CppUnsafeDeref`.
  let Result: type;

  // Implement the `CppUnsafeDeref` operation for this type.
  fn Op(self) -> Result;

}

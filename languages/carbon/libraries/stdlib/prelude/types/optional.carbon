// Use `class Optional(T: OptionalStorage)` from the implicit Core prelude.
class Optional(T: OptionalStorage) {

  // Call `Optional.None` to obtain `Self`.
  fn None() -> Self;

  // Call `Optional.Some` to obtain `Self`.
  fn Some(value: T) -> Self;

  // Test whether the optional contains a value before calling `Get()`.
  fn HasValue(self) -> bool;

  // Return the contained value. Check `HasValue()` before calling this method.
  fn Get(self) -> T;

}

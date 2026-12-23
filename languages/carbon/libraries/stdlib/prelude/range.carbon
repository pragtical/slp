// Use `class IntRange(N: IntLiteral)` from the implicit Core prelude.
class IntRange(N: IntLiteral) {

  // Call `IntRange.Make` to obtain `Self`.
  fn Make(start: Int(N), end: Int(N)) -> Self;

}

// Call `Core.Range` to obtain `IntRange(32)`.
fn Range(end: i32) -> IntRange(32);

// Call `Core.InclusiveRange` to obtain `IntRange(32)`.
fn InclusiveRange(start: i32, end: i32) -> IntRange(32);

// Use `interface Iterate` from the implicit Core prelude.
interface Iterate {

  // Associated type required by `Iterate`.
  let ElementType: Copy & Destroy;

  // Associated type required by `Iterate`.
  let CursorType: Destroy;

  // Call `Iterate.NewCursor` to obtain `CursorType`.
  fn NewCursor(self) -> CursorType;

  // Call `Iterate.Next` to obtain `Optional(ElementType)`.
  fn Next(self, ref cursor: CursorType) -> Optional(ElementType);

}

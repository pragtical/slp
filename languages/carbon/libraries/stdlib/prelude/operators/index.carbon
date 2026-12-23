// Use `interface IndexWith(SubscriptType: type)` from the implicit Core prelude.
interface IndexWith(SubscriptType: type) {

  // Associated type required by `IndexWith`.
  let ElementType: type;

  // Call `IndexWith.At` to obtain `ElementType`.
  fn At(self, subscript: SubscriptType) -> ElementType;

}

// Use `interface IndirectIndexWith(SubscriptType: type)` from the implicit Core prelude.
interface IndirectIndexWith(SubscriptType: type) {

  // Associated type required by `IndirectIndexWith`.
  let ElementType: type;

  // Call `IndirectIndexWith.Ref` to obtain `ref ElementType`.
  fn Ref(self, subscript: SubscriptType) -> ref ElementType;

}

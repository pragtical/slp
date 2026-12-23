// Equality comparison: `a == b` and `a != b`.
interface EqWith(Other: type) {

  // Call `EqWith.Equal` to obtain `bool`.
  fn Equal(self, other: Other) -> bool;

}

// Use `constraint Eq` from the implicit Core prelude.
constraint Eq {

}

// Relational comparison: `a < b`, `a <= b`, `a > b`, `a >= b`.
interface OrderedWith(Other: type) {

  // Call `OrderedWith.Less` to obtain `bool`.
  fn Less(self, other: Other) -> bool;

  // Call `OrderedWith.LessOrEquivalent` to obtain `bool`.
  fn LessOrEquivalent(self, other: Other) -> bool;

  // Call `OrderedWith.Greater` to obtain `bool`.
  fn Greater(self, other: Other) -> bool;

  // Call `OrderedWith.GreaterOrEquivalent` to obtain `bool`.
  fn GreaterOrEquivalent(self, other: Other) -> bool;

}

// Use `constraint Ordered` from the implicit Core prelude.
constraint Ordered {

}

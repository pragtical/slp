// Addition: `a + b`.
interface AddWith(Other: type) {

  // Associated type required by `AddWith`.
  let Result: type;

  // Implement the `AddWith` operation for this type.
  fn Op(self, other: Other) -> Result;

}

// Use `constraint Add` from the implicit Core prelude.
constraint Add {

}

// Addition with assignment: `a += b`.
interface AddAssignWith(Other: type) {

  // Implement the `AddAssignWith` operation for this type.
  fn Op(ref self, other: Other);

}

// Use `constraint AddAssign` from the implicit Core prelude.
constraint AddAssign {

}

// Increment: `++a`.
interface Inc {

  // Implement the `Inc` operation for this type.
  fn Op(ref self);

}

// Negation: `-a`.
interface Negate {

  // Associated type required by `Negate`.
  let Result: type;

  // Implement the `Negate` operation for this type.
  fn Op(self) -> Result;

}

// Subtraction: `a - b`.
interface SubWith(Other: type) {

  // Associated type required by `SubWith`.
  let Result: type;

  // Implement the `SubWith` operation for this type.
  fn Op(self, other: Other) -> Result;

}

// Use `constraint Sub` from the implicit Core prelude.
constraint Sub {

}

// Subtraction with assignment: `a -= b`.
interface SubAssignWith(Other: type) {

  // Implement the `SubAssignWith` operation for this type.
  fn Op(ref self, other: Other);

}

// Use `constraint SubAssign` from the implicit Core prelude.
constraint SubAssign {

}

// Decrement: `--a`.
interface Dec {

  // Implement the `Dec` operation for this type.
  fn Op(ref self);

}

// Multiplication: `a * b`.
interface MulWith(Other: type) {

  // Associated type required by `MulWith`.
  let Result: type;

  // Implement the `MulWith` operation for this type.
  fn Op(self, other: Other) -> Result;

}

// Use `constraint Mul` from the implicit Core prelude.
constraint Mul {

}

// Multiplication with assignment: `a *= b`.
interface MulAssignWith(Other: type) {

  // Implement the `MulAssignWith` operation for this type.
  fn Op(ref self, other: Other);

}

// Use `constraint MulAssign` from the implicit Core prelude.
constraint MulAssign {

}

// Division: `a / b`.
interface DivWith(Other: type) {

  // Associated type required by `DivWith`.
  let Result: type;

  // Implement the `DivWith` operation for this type.
  fn Op(self, other: Other) -> Result;

}

// Use `constraint Div` from the implicit Core prelude.
constraint Div {

}

// Division with assignment: `a /= b`.
interface DivAssignWith(Other: type) {

  // Implement the `DivAssignWith` operation for this type.
  fn Op(ref self, other: Other);

}

// Use `constraint DivAssign` from the implicit Core prelude.
constraint DivAssign {

}

// Modulo: `a % b`.
interface ModWith(Other: type) {

  // Associated type required by `ModWith`.
  let Result: type;

  // Implement the `ModWith` operation for this type.
  fn Op(self, other: Other) -> Result;

}

// Use `constraint Mod` from the implicit Core prelude.
constraint Mod {

}

// Modulo with assignment: `a %= b`.
interface ModAssignWith(Other: type) {

  // Implement the `ModAssignWith` operation for this type.
  fn Op(ref self, other: Other);

}

// Use `constraint ModAssign` from the implicit Core prelude.
constraint ModAssign {

}

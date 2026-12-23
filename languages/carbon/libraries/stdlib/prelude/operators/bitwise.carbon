// Bit complement: `^a`.
interface BitComplement {

  // Associated type required by `BitComplement`.
  let Result: type;

  // Implement the `BitComplement` operation for this type.
  fn Op(self) -> Result;

}

// Bitwise AND: `a & b`.
interface BitAndWith(Other: type) {

  // Associated type required by `BitAndWith`.
  let Result: type;

  // Implement the `BitAndWith` operation for this type.
  fn Op(self, other: Other) -> Result;

}

// Use `constraint BitAnd` from the implicit Core prelude.
constraint BitAnd {

}

// Bitwise AND with assignment: `a &= b`.
interface BitAndAssignWith(Other: type) {

  // Implement the `BitAndAssignWith` operation for this type.
  fn Op(ref self, other: Other);

}

// Use `constraint BitAndAssign` from the implicit Core prelude.
constraint BitAndAssign {

}

// Bitwise OR: `a | b`.
interface BitOrWith(Other: type) {

  // Associated type required by `BitOrWith`.
  let Result: type;

  // Implement the `BitOrWith` operation for this type.
  fn Op(self, other: Other) -> Result;

}

// Use `constraint BitOr` from the implicit Core prelude.
constraint BitOr {

}

// Bitwise OR with assignment: `a |= b`.
interface BitOrAssignWith(Other: type) {

  // Implement the `BitOrAssignWith` operation for this type.
  fn Op(ref self, other: Other);

}

// Use `constraint BitOrAssign` from the implicit Core prelude.
constraint BitOrAssign {

}

// Bitwise XOR: `a ^ b`.
interface BitXorWith(Other: type) {

  // Associated type required by `BitXorWith`.
  let Result: type;

  // Implement the `BitXorWith` operation for this type.
  fn Op(self, other: Other) -> Result;

}

// Use `constraint BitXor` from the implicit Core prelude.
constraint BitXor {

}

// Bitwise XOR with assignment: `a ^= b`.
interface BitXorAssignWith(Other: type) {

  // Implement the `BitXorAssignWith` operation for this type.
  fn Op(ref self, other: Other);

}

// Use `constraint BitXorAssign` from the implicit Core prelude.
constraint BitXorAssign {

}

// Left shift: `a << b`.
interface LeftShiftWith(Other: type) {

  // Associated type required by `LeftShiftWith`.
  let Result: type;

  // Implement the `LeftShiftWith` operation for this type.
  fn Op(self, other: Other) -> Result;

}

// Use `constraint LeftShift` from the implicit Core prelude.
constraint LeftShift {

}

// Left shift with assignment: `a <<= b`.
interface LeftShiftAssignWith(Other: type) {

  // Implement the `LeftShiftAssignWith` operation for this type.
  fn Op(ref self, other: Other);

}

// Use `constraint LeftShiftAssign` from the implicit Core prelude.
constraint LeftShiftAssign {

}

// Right shift: `a >> b`.
interface RightShiftWith(Other: type) {

  // Associated type required by `RightShiftWith`.
  let Result: type;

  // Implement the `RightShiftWith` operation for this type.
  fn Op(self, other: Other) -> Result;

}

// Use `constraint RightShift` from the implicit Core prelude.
constraint RightShift {

}

// Right shift with assignment: `a >>= b`.
interface RightShiftAssignWith(Other: type) {

  // Implement the `RightShiftAssignWith` operation for this type.
  fn Op(ref self, other: Other);

}

// Use `constraint RightShiftAssign` from the implicit Core prelude.
constraint RightShiftAssign {

}

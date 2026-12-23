// Copying an object, which is a conversion from a value representation to an
// initializing representation.
interface Copy {

  // Implement the `Copy` operation for this type.
  fn Op(self) -> Self;

}

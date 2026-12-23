/// Operations declared on `UniqueBox` by the Swift standard library.
extension UniqueBox {

  /// Dereferences the unique box allowing for in-place reads and writes to the stored `Value`.
  var value: Value

  /// Consumes the unique box and returns the instance of `Value` that was within the box.
  func consume() -> Value

  /// A span over the single element stored in this box.
  var span: Span<Value>

  /// A mutable span over the single element stored in this box.
  var mutableSpan: MutableSpan<Value>

  /// Copies the value within the unqiue box and returns it in a new unique instance.
  func clone() -> Self

}

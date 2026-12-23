/// Operations declared on `Optional` by the Swift standard library.
extension Optional {

  /// Encodes this optional value into the given encoder.
  func encode(to encoder: any Encoder) -> Void

  /// Returns a borrowed reference to the payload within the optional, if there is one.
  var ref: Ref<Wrapped>?

  /// Returns the mutable reference to the payload within the optional, if there is one.
  var mutableRef: MutableRef<Wrapped>?

  /// Sets the value of the optional to the passed in new value while returning a mutable reference to that value inside the optional.
  func put(_ new: consuming Wrapped) -> MutableRef<Wrapped>

  /// Evaluates the given closure when this `Optional` instance is not `nil`, passing the unwrapped value as a parameter.
  func map(_ transform: (consuming Wrapped) throws(E) -> U) -> U?

  /// Evaluates the given closure when this `Optional` instance is not `nil`, passing the unwrapped value as a parameter.
  func flatMap(_ transform: (consuming Wrapped) throws(E) -> U?) -> U?

  /// The wrapped value of this instance, unwrapped without checking whether the instance is `nil`.
  var unsafelyUnwrapped: Wrapped

  /// A span over the wrapped value of this instance.
  var span: Span<Wrapped>

  /// A mutable span over the wrapped value of this instance.
  var mutableSpan: MutableSpan<Wrapped>

  /// Edit this instance through a closure with an output span over its storage.
  func edit(_ body: (inout OutputSpan<Wrapped>) throws(E) -> R) -> R

  /// Takes the wrapped value being stored in this instance and returns it while also setting the instance to `nil`. If there is no value being stored in this instance, this returns `nil` instead.
  func take() -> Self

  /// A textual representation of this instance, suitable for debugging.
  var debugDescription: String

  /// Read the property `Optional.customMirror` for a value of type `Mirror`.
  var customMirror: Mirror

  /// Hashes the essential components of this value by feeding them into the given hasher.
  func hash(into hasher: inout Hasher) -> Void

}

/// Operations declared on `AnySequence` by the Swift standard library.
extension AnySequence {

  /// Returns an iterator over the elements of this sequence.
  func makeIterator() -> Iterator

  /// Call `AnySequence.dropLast` for a value of type `[Element]`.
  func dropLast(_ n: Int = 1) -> [Element]

  /// Call `AnySequence.prefix` for a value of type `Bool) -> [Element]`.
  func prefix(while predicate: (Element) throws -> Bool) -> [Element]

  /// Call `AnySequence.suffix` for a value of type `[Element]`.
  func suffix(_ maxLength: Int) -> [Element]

  /// Read the property `AnySequence.underestimatedCount` for a value of type `Int`.
  var underestimatedCount: Int

  /// Call `AnySequence.map` for a value of type `T) -> [T]`.
  func map(_ transform: (Element) throws(E) -> T) -> [T]

  /// Call `AnySequence.filter` for a value of type `Bool) -> [Element]`.
  func filter(_ isIncluded: (Element) throws -> Bool) -> [Element]

  /// Call `AnySequence.forEach` for a value of type `Void) -> Void`.
  func forEach(_ body: (Element) throws -> Void) -> Void

  /// Call `AnySequence.drop` for a value of type `Bool) -> AnySequence<Element>`.
  func drop(while predicate: (Element) throws -> Bool) -> AnySequence<Element>

  /// Call `AnySequence.dropFirst` for a value of type `AnySequence<Element>`.
  func dropFirst(_ n: Int = 1) -> AnySequence<Element>

  /// Call `AnySequence.prefix` for a value of type `AnySequence<Element>`.
  func prefix(_ maxLength: Int = 1) -> AnySequence<Element>

}

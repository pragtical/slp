/// Operations declared on `KeyValuePairs` by the Swift standard library.
extension KeyValuePairs {

  /// The position of the first element in a nonempty collection.
  var startIndex: Index

  /// The collection's "past the end" position---that is, the position one greater than the last valid subscript argument.
  var endIndex: Index

  /// A span over the key-value pairs of this collection.
  var span: Span<Element>

  /// A string that represents the contents of the dictionary.
  var description: String

  /// A string that represents the contents of the dictionary, suitable for debugging.
  var debugDescription: String

}

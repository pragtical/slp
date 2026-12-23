/// Operations declared on `Dictionary` by the Swift standard library.
extension Dictionary {

  /// Encodes the contents of this dictionary into the given encoder.
  func encode(to encoder: any Encoder) -> Void

  /// Returns an iterator over the dictionary's key-value pairs.
  func makeIterator() -> Iterator

  /// Returns a new dictionary containing the key-value pairs of the dictionary that satisfy the given predicate.
  func filter(_ isIncluded: (Element) throws(E) -> Bool) -> [Key: Value]

  /// The position of the first element in a nonempty dictionary.
  var startIndex: Index

  /// The dictionary's "past the end" position---that is, the position one greater than the last valid subscript argument.
  var endIndex: Index

  /// Call `Dictionary.index` for a value of type `Index`.
  func index(after i: Index) -> Index

  /// Call `Dictionary.formIndex`.
  func formIndex(after i: inout Index) -> Void

  /// Returns the index for the given key.
  func index(forKey key: Key) -> Index?

  /// The number of key-value pairs in the dictionary.
  var count: Int

  /// A Boolean value that indicates whether the dictionary is empty.
  var isEmpty: Bool

  /// Returns a new dictionary containing the keys of this dictionary with the values transformed by the given closure.
  func mapValues(_ transform: (Value) throws(E) -> T) -> Dictionary<Key, T>

  /// Returns a new dictionary containing the keys of this dictionary with the values transformed by the given closure.
  func mapKeyedValues(_ transform: (Key, Value) throws(E) -> T) -> Dictionary<Key, T>

  /// Returns a new dictionary containing only the key-value pairs that have non-`nil` values as the result of transformation by the given closure.
  func compactMapValues(_ transform: (Value) throws -> T?) -> Dictionary<Key, T>

  /// Returns a new dictionary containing only the key-value pairs that have non-`nil` values as the result of transformation by the given closure.
  func compactMapKeyedValues(_ transform: (Key, Value) throws(E) -> T?) -> Dictionary<Key, T>

  /// Updates the value stored in the dictionary for the given key, or adds a new key-value pair if the key does not exist.
  func updateValue(_ value: Value, forKey key: Key) -> Value?

  /// Merges the key-value pairs in the given sequence into the dictionary, using a combining closure to determine the value for any duplicate keys.
  func merge(_ other: S, uniquingKeysWith combine: (Value, Value) throws(E) -> Value) -> Void

  /// Merges the given dictionary into this dictionary, using a combining closure to determine the value for any duplicate keys.
  func merge(_ other: [Key: Value], uniquingKeysWith combine: (Value, Value) throws(E) -> Value) -> Void

  /// Creates a dictionary by merging key-value pairs in a sequence into the dictionary, using a combining closure to determine the value for duplicate keys.
  func merging(_ other: S, uniquingKeysWith combine: (Value, Value) throws(E) -> Value) -> [Key: Value]

  /// Creates a dictionary by merging the given dictionary into this dictionary, using a combining closure to determine the value for duplicate keys.
  func merging(_ other: [Key: Value], uniquingKeysWith combine: (Value, Value) throws(E) -> Value) -> [Key: Value]

  /// Removes and returns the key-value pair at the specified index.
  func remove(at index: Index) -> Element

  /// Removes the given key and its associated value from the dictionary.
  func removeValue(forKey key: Key) -> Value?

  /// Removes all key-value pairs from the dictionary.
  func removeAll(keepingCapacity keepCapacity: Bool = false) -> Void

  /// A collection containing just the keys of the dictionary.
  var keys: Keys

  /// A collection containing just the values of the dictionary.
  var values: Values

  /// Read the property `Dictionary.description` for a value of type `String`.
  var description: String

  /// Read the property `Dictionary.debugDescription` for a value of type `String`.
  var debugDescription: String

  /// Call `Dictionary.hash`.
  func hash(into hasher: inout Hasher) -> Void

  /// Read the property `Dictionary.hashValue` for a value of type `Int`.
  var hashValue: Int

  /// Advances to the next element and returns it, or `nil` if no next element exists.
  func next() -> (key: Key, value: Value)?

  /// A mirror that reflects the iterator.
  var customMirror: Mirror

  /// Removes and returns the first key-value pair of the dictionary if the dictionary isn't empty.
  func popFirst() -> Element?

  /// The total number of key-value pairs that the dictionary can contain without allocating new storage.
  var capacity: Int

  /// Returns a boolean value indicating whether this dictionary is identical to `other`.
  func isTriviallyIdentical(to other: Self) -> Bool

}

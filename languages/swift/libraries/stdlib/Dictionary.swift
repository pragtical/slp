/// Store values by key. Check membership first when an absent key needs different handling
/// from a stored empty value.
class Dictionary {
  /// Enumerate dictionary keys or values. Iterate over entries when both halves of each pair
  /// are needed.
  var keys: Keys
  /// Enumerate dictionary keys or values. Iterate over entries when both halves of each pair
  /// are needed.
  var values: Values
  /// Return the element count. For a string this counts extended grapheme clusters.
  var count: Int
  /// Store the new value and return the previous value as an optional.
  func updateValue(_ value: Value, forKey key: Key) -> Value?
  /// Remove the value for a key and return the old value, or `nil` for a missing key.
  func removeValue(forKey key: Key) -> Value?
}

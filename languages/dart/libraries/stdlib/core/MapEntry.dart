/// A key/value pair representing an entry in a Map.
///
/// The Map interface contains various methods that can inspect or modify the map based on entry objects.
class MapEntry {

  /// Creates an entry with `key` and `value`.
  MapEntry(K key, V value);

  /// The key of the entry.
  K key;

  /// String representation intended for debugging only.
  ///
  /// Not guaranteed to be stable over time.
  String toString();

  /// The value associated to key in a map.
  V value;

}

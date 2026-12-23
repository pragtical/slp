import 'dart:collection';

/// A hash-table based implementation of Map.
///
/// The HashMap is unordered (the order of iteration is not guaranteed).
class HashMap implements Map {

  /// Creates a HashMap that contains all key/value pairs of `other`.
  ///
  /// The keys must all be instances of `K` and the values of `V`. The `other` map itself can have any type.
  HashMap.from(Map other);

  /// Creates a HashMap containing the entries of `entries`.
  ///
  /// Returns a new `HashMap<K, V>` where all entries of `entries` have been added in iteration order.
  HashMap.fromEntries(Iterable<MapEntry<K, V>> entries);

  /// Creates a HashMap where the keys and values are computed from the `iterable`.
  ///
  /// For each element of the `iterable` this constructor computes a key/value pair, by applying `key` and `value` respectively.
  HashMap.fromIterable(Iterable iterable, { K key( dynamic element )?, V value( dynamic element )?, });

  /// Creates a HashMap associating the given `keys` to `values`.
  ///
  /// This constructor iterates over `keys` and `values` and maps each element of `keys` to the corresponding element of `values`.
  HashMap.fromIterables(Iterable<K> keys, Iterable<V> values);

  /// Creates an unordered identity-based map.
  ///
  /// Keys of this map are considered equal only to the same object, and do not use Object.== at all.
  HashMap.identity();

  /// Creates an unordered hash-table based Map.
  ///
  /// The created map is not ordered in any way. When iterating the keys or values, the iteration order is unspecified except that it will stay the same as long as the map isn't changed.
  HashMap({ bool equals( K, K )?, int hashCode( K )?, bool isValidKey( dynamic )?, });

  /// Creates a HashMap that contains all key/value pairs of `other`. Example:
  HashMap.of(Map<K, V> other);

}

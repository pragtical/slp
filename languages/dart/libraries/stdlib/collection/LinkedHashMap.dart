import 'dart:collection';

/// An insertion-ordered Map with expected constant-time lookup.
///
/// A non-constant map literal, like `{"a": 42, "b": 7}`, is a `LinkedHashMap`.
class LinkedHashMap implements Map {

  /// Creates a LinkedHashMap that contains all key value pairs of `other`.
  ///
  /// The keys must all be instances of `K` and the values to `V`. The `other` map itself can have any type. Example:
  LinkedHashMap.from(Map other);

  /// Creates a LinkedHashMap containing the entries of `entries`.
  ///
  /// Returns a new `LinkedHashMap<K, V>` where all entries of `entries` have been added in iteration order.
  LinkedHashMap.fromEntries(Iterable<MapEntry<K, V>> entries);

  /// Creates a LinkedHashMap where the keys and values are computed from the `iterable`.
  ///
  /// For each element of the `iterable`, this constructor computes a key/value pair by applying `key` and `value` respectively.
  LinkedHashMap.fromIterable(Iterable iterable, { K key( dynamic element )?, V value( dynamic element )?, });

  /// Creates a LinkedHashMap associating the given `keys` to `values`.
  ///
  /// This constructor iterates over `keys` and `values` and maps each element of `keys` to the corresponding element of `values`.
  LinkedHashMap.fromIterables(Iterable<K> keys, Iterable<V> values);

  /// Creates an insertion-ordered identity-based map.
  ///
  /// Effectively shorthand for:
  LinkedHashMap.identity();

  /// Creates an insertion-ordered hash-table based Map.
  ///
  /// If `equals` is provided, it is used to compare the keys in the table with new keys. If `equals` is omitted, the key's own Object.== is used instead. The `equals` function must not change the map it's used as an equality for. If it does, the resulting behavior is unspecified.
  LinkedHashMap({ bool equals( K, K )?, int hashCode( K )?, bool isValidKey( dynamic )?, });

  /// Creates a LinkedHashMap that contains all key value pairs of `other`. Example:
  LinkedHashMap.of(Map<K, V> other);

}

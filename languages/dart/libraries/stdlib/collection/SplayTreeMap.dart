import 'dart:collection';

/// A Map of objects that can be ordered relative to each other.
///
/// The map is based on a self-balancing binary tree. It allows most single-entry operations in amortized logarithmic time.
class SplayTreeMap {

  /// Creates a SplayTreeMap that contains all key/value pairs of `other`.
  ///
  /// The keys must all be instances of `K` and the values of `V`. The `other` map itself can have any type. Example:
  SplayTreeMap.from(Map<Object?, Object?> other, [ int compare( K key1, K key2 )?, bool isValidKey( dynamic )? ]);

  /// Creates a SplayTreeMap where the keys and values are computed from the `iterable`.
  ///
  /// For each element of the `iterable` this constructor computes a key/value pair, by applying `key` and `value` respectively.
  SplayTreeMap.fromIterable(Iterable iterable, { K key( dynamic element )?, V value( dynamic element )?, int compare( K key1, K key2 )?, bool isValidKey( dynamic )?, });

  /// Creates a SplayTreeMap associating the given `keys` to `values`.
  ///
  /// This constructor iterates over `keys` and `values` and maps each element of `keys` to the corresponding element of `values`.
  SplayTreeMap.fromIterables(Iterable<K> keys, Iterable<V> values, [ int compare( K key1, K key2 )?, bool isValidKey( dynamic )?, ]);

  /// Declared by `dart:collection`. Use `SplayTreeMap([ int compare( K key1, K key2 )?, bool isValidKey( dynamic )? ]);` on `SplayTreeMap`.
  SplayTreeMap([ int compare( K key1, K key2 )?, bool isValidKey( dynamic )? ]);

  /// Creates a SplayTreeMap that contains all key/value pairs of `other`. Example:
  SplayTreeMap.of(Map<K, V> other, [ int compare( K key1, K key2 )?, bool isValidKey( dynamic )? ]);

  /// Adds all key/value pairs of `other` to this map.
  ///
  /// If a key of `other` is already in this map, its value is overwritten.
  void addAll(Map<K, V> other);

  /// Removes all entries from the map.
  ///
  /// After this, the map is empty.
  void clear();

  /// Whether this map contains the given `key`.
  ///
  /// Returns true if any of the keys in the map are equal to `key` according to the equality used by the map.
  bool containsKey(Object? key);

  /// Whether this map contains the given `value`.
  ///
  /// Returns true if any of the values in the map are equal to `value` according to the `==` operator.
  bool containsValue(Object? value);

  /// The map entries of this Map.
  Iterable<MapEntry<K, V>> entries;

  /// The first key in the map.
  ///
  /// Returns `null` if the map is empty.
  K? firstKey();

  /// Get the first key in the map that is strictly larger than `key`. Returns `null` if such a key was not found.
  K? firstKeyAfter(K key);

  /// Applies `action` to each key/value pair of the map.
  ///
  /// Calling `action` must not add or remove keys from the map.
  void forEach(void f( K key, V value ));

  /// Whether there is no key/value pair in the map.
  bool isEmpty;

  /// Whether there is at least one key/value pair in the map.
  bool isNotEmpty;

  /// The keys of this Map.
  ///
  /// The returned iterable has efficient `length` and `contains` operations, based on length and containsKey of the map.
  Iterable<K> keys;

  /// The last key in the map.
  ///
  /// Returns `null` if the map is empty.
  K? lastKey();

  /// The last key in the map that is strictly smaller than `key`.
  ///
  /// Returns `null` if such a key was not found.
  K? lastKeyBefore(K key);

  /// The number of key/value pairs in the map.
  int length;

  /// The value for the given `key`, or `null` if `key` is not in the map.
  ///
  /// Some maps allow `null` as a value. For those maps, a lookup using this operator cannot distinguish between a key not being in the map, and the key being there with a `null` value. Methods like containsKey or putIfAbsent can be used if the distinction is important.
  V? operator [](Object? key);

  /// Associates the `key` with the given `value`.
  ///
  /// If the key was already in the map, its associated value is changed. Otherwise the key/value pair is added to the map.
  void operator []=(K key, V value);

  /// Look up the value of `key`, or add a new entry if it isn't there.
  ///
  /// Returns the value associated to `key`, if there is one. Otherwise calls `ifAbsent` to get a new value, associates `key` to that value, and then returns the new value.
  V putIfAbsent(K key, V ifAbsent());

  /// Removes `key` and its associated value, if present, from the map.
  ///
  /// Returns the value associated with `key` before it was removed. Returns `null` if `key` was not in the map.
  V? remove(Object? key);

  /// Updates the value for the provided `key`.
  ///
  /// Returns the new value associated with the key.
  V update(K key, V update( V value ), { V ifAbsent()?, });

  /// Updates all values.
  ///
  /// Iterates over all entries in the map and updates them with the result of invoking `update`.
  void updateAll(V update( K key, V value ));

  /// The values of this Map.
  ///
  /// The values are iterated in the order of their corresponding keys. This means that iterating keys and values in parallel will provide matching pairs of keys and values.
  Iterable<V> values;

}

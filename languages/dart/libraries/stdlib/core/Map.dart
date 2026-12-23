/// A collection of key/value pairs, from which you retrieve a value using its associated key.
///
/// There is a finite number of keys in the map, and each key has exactly one value associated with it.
class Map {

  /// Creates a LinkedHashMap with the same keys and values as `other`.
  ///
  /// The keys must all be instances of `K` and the values of `V`. The `other` map itself can have any type, unlike for Map.of, and the key and value types are checked (and can fail) at run-time.
  Map.from(Map other);

  /// Creates a new map and adds all entries.
  ///
  /// Returns a new `Map<K, V>` where all entries of `entries` have been added in iteration order.
  Map.fromEntries(Iterable<MapEntry<K, V>> entries);

  /// Creates a Map instance in which the keys and values are computed from the `iterable`.
  ///
  /// For each element of the `iterable`, a key/value pair is computed by applying `key` and `value` respectively to the element of the iterable.
  Map.fromIterable(Iterable iterable, { K key( dynamic element )?, V value( dynamic element )?, });

  /// Creates a map associating the given `keys` to the given `values`.
  ///
  /// The map construction iterates over `keys` and `values` simultaneously, and adds an entry to the map for each pair of key and value.
  Map.fromIterables(Iterable<K> keys, Iterable<V> values);

  /// Creates an identity map with the default implementation, LinkedHashMap.
  ///
  /// An identity map uses identical for equality and identityHashCode for hash codes of keys instead of the intrinsic Object.== and Object.hashCode of the keys.
  Map.identity();

  /// Creates an empty LinkedHashMap.
  ///
  /// This constructor is equivalent to the non-const map literal `<K, V>{}`.
  Map();

  /// Creates a LinkedHashMap with the same keys and values as `other`.
  ///
  /// A `LinkedHashMap` requires the keys to implement compatible `operator==` and `hashCode`, and it allows `null` as a key. It iterates in key insertion order.
  Map.of(Map<K, V> other);

  /// Creates an unmodifiable hash-based map containing the entries of `other`.
  ///
  /// The keys must all be instances of `K` and the values of `V`. The `other` map itself can have any type.
  Map.unmodifiable(Map other);

  /// Creates an unmodifiable hash-based map containing the entries of `other`.
  ///
  /// The map requires the keys to implement compatible `operator==` and `hashCode`. The created map iterates keys in a fixed order, preserving the order provided by `other`.
  ///
  /// Available since Dart 3.13.
  Map.unmodifiableOf(Map<K, V> other);

  /// Adds all key/value pairs of `other` to this map.
  ///
  /// If a key of `other` is already in this map, its value is overwritten.
  void addAll(Map<K, V> other);

  /// Adds all key/value pairs of `newEntries` to this map.
  ///
  /// If a key of `newEntries` is already in this map, the corresponding value is overwritten.
  void addEntries(Iterable<MapEntry<K, V>> newEntries);

  /// Provides a view of this map as having `RK` keys and `RV` instances, if necessary.
  ///
  /// If this map is already a `Map<RK, RV>`, it is returned unchanged.
  Map<RK, RV> cast<RK, RV>();

  /// Adapts `source` to be a `Map<K2, V2>`.
  ///
  /// Any time the set would produce a key or value that is not a `K2` or `V2`, the access will throw.
  static Map<K2, V2> castFrom<K, V, K2, V2>(Map<K, V> source);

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

  /// Applies `action` to each key/value pair of the map.
  ///
  /// Calling `action` must not add or remove keys from the map.
  void forEach(void action( K key, V value ));

  /// Whether there is no key/value pair in the map.
  bool isEmpty;

  /// Whether there is at least one key/value pair in the map.
  bool isNotEmpty;

  /// The keys of this Map.
  ///
  /// The returned iterable has efficient `length` and `contains` operations, based on length and containsKey of the map.
  Iterable<K> keys;

  /// The number of key/value pairs in the map.
  int length;

  /// Returns a new map where all entries of this map are transformed by the given `convert` function.
  Map<K2, V2> map<K2, V2>(MapEntry<K2, V2> convert( K key, V value ));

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

  /// Removes all entries of this map that satisfy the given `test`.
  void removeWhere(bool test( K key, V value ));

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

import 'dart:collection';

/// Basic implementation of an unmodifiable Map.
///
/// This class has a basic implementation of all but two of the members of an unmodifiable Map. A simple unmodifiable `Map` class can be implemented by extending this class and implementing `keys` and `operator[]`.
class UnmodifiableMapBase extends MapBase implements Map {

  /// Declared by `dart:collection`. Use `UnmodifiableMapBase();` on `UnmodifiableMapBase`.
  UnmodifiableMapBase();

  /// This operation is not supported by an unmodifiable map.
  void addAll(Map<K, V> other);

  /// This operation is not supported by an unmodifiable map.
  void addEntries(Iterable<MapEntry<K, V>> entries);

  /// This operation is not supported by an unmodifiable map.
  void clear();

  /// This operation is not supported by an unmodifiable map.
  void operator []=(K key, V value);

  /// This operation is not supported by an unmodifiable map.
  V putIfAbsent(K key, V ifAbsent());

  /// This operation is not supported by an unmodifiable map.
  V? remove(Object? key);

  /// This operation is not supported by an unmodifiable map.
  void removeWhere(bool test( K key, V value ));

  /// This operation is not supported by an unmodifiable map.
  V update(K key, V update( V value ), { V ifAbsent()?, });

  /// This operation is not supported by an unmodifiable map.
  void updateAll(V update( K key, V value ));

}

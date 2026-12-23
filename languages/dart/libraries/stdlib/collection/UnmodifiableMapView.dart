import 'dart:collection';

/// View of a Map that disallow modifying the map.
///
/// A wrapper around a `Map` that forwards all members to the map provided in the constructor, except for operations that modify the map. Modifying operations throw instead.
class UnmodifiableMapView extends MapView implements Map {

  /// Declared by `dart:collection`. Use `UnmodifiableMapView(Map<K, V> map);` on `UnmodifiableMapView`.
  UnmodifiableMapView(Map<K, V> map);

  /// This operation is not supported by an unmodifiable map.
  void addAll(Map<K, V> other);

  /// This operation is not supported by an unmodifiable map.
  void addEntries(Iterable<MapEntry<K, V>> entries);

  /// Provides a view of this map as having `RK` keys and `RV` instances, if necessary.
  ///
  /// If this map is already a `Map<RK, RV>`, it is returned unchanged.
  Map<RK, RV> cast<RK, RV>();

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

import 'dart:html';

/// The type used by the Window.localStorage and Window.sessionStorage properties. Storage is implemented as a Map<String, String>.
///
/// To store and get values, use Dart's built-in map syntax:
class Storage {

  /// Adds all key/value pairs of `other` to this map.
  ///
  /// If a key of `other` is already in this map, its value is overwritten.
  void addAll(Map<String, String> other);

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

  /// Applies `action` to each key/value pair of the map.
  ///
  /// Calling `action` must not add or remove keys from the map.
  void forEach(void f( String where, String text ));

  /// Whether there is no key/value pair in the map.
  bool isEmpty;

  /// Whether there is at least one key/value pair in the map.
  bool isNotEmpty;

  /// The keys of this Map.
  ///
  /// The returned iterable has efficient `length` and `contains` operations, based on length and containsKey of the map.
  Iterable<String> keys;

  /// The number of key/value pairs in the map.
  int length;

  /// The value for the given `key`, or `null` if `key` is not in the map.
  ///
  /// Some maps allow `null` as a value. For those maps, a lookup using this operator cannot distinguish between a key not being in the map, and the key being there with a `null` value. Methods like containsKey or putIfAbsent can be used if the distinction is important.
  String? operator [](Object? key);

  /// Associates the `key` with the given `value`.
  ///
  /// If the key was already in the map, its associated value is changed. Otherwise the key/value pair is added to the map.
  void operator []=(String key, String value);

  /// Look up the value of `key`, or add a new entry if it isn't there.
  ///
  /// Returns the value associated to `key`, if there is one. Otherwise calls `ifAbsent` to get a new value, associates `key` to that value, and then returns the new value.
  String putIfAbsent(String key, String ifAbsent());

  /// Removes `key` and its associated value, if present, from the map.
  ///
  /// Returns the value associated with `key` before it was removed. Returns `null` if `key` was not in the map.
  String? remove(Object? key);

  /// The values of this Map.
  ///
  /// The values are iterated in the order of their corresponding keys. This means that iterating keys and values in parallel will provide matching pairs of keys and values.
  Iterable<String> values;

}

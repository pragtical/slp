import 'dart:html';

/// Use `SpeechGrammarList` from `dart:html` as a class type.
class SpeechGrammarList implements List {

  /// Declared by `dart:html`. Use `SpeechGrammarList();` on `SpeechGrammarList`.
  SpeechGrammarList();

  /// Declared by `dart:html`. Use `void addFromString(String string, [ num? weight ]);` on `SpeechGrammarList`.
  void addFromString(String string, [ num? weight ]);

  /// Declared by `dart:html`. Use `void addFromUri(String src, [ num? weight ]);` on `SpeechGrammarList`.
  void addFromUri(String src, [ num? weight ]);

  /// Returns the `index`th element.
  ///
  /// The `index` must be non-negative and less than length. Index zero represents the first element (so `iterable.elementAt(0)` is equivalent to `iterable.first`).
  SpeechGrammar elementAt(int index);

  /// The first element.
  ///
  /// Throws a StateError if `this` is empty. Otherwise returns the first element in the iteration order, equivalent to `this.elementAt(0)`.
  SpeechGrammar first;

  /// Declared by `dart:html`. Use `SpeechGrammar item(int index);` on `SpeechGrammarList`.
  SpeechGrammar item(int index);

  /// The last element.
  ///
  /// Throws a StateError if `this` is empty. Otherwise may iterate through the elements and returns the last one seen. Some iterables may have more efficient ways to find the last element (for example a list can directly access the last element, without iterating through the previous ones).
  SpeechGrammar last;

  /// The number of objects in this list.
  ///
  /// The valid indices for a list are `0` through `length - 1`.
  int length;

  /// The object at the given `index` in the list.
  ///
  /// The `index` must be a valid index of this list, which means that `index` must be non-negative and less than length.
  SpeechGrammar operator [](int index);

  /// Sets the value at the given `index` in the list to `value`.
  ///
  /// The `index` must be a valid index of this list, which means that `index` must be non-negative and less than length.
  void operator []=(int index, SpeechGrammar value);

  /// Checks that this iterable has only one element, and returns that element.
  ///
  /// Throws a StateError if `this` is empty or has more than one element. This operation will not iterate past the second element.
  SpeechGrammar single;

}

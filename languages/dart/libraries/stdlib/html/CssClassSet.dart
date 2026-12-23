import 'dart:html';

/// A Set that stores the CSS class names for an element.
class CssClassSet implements Set {

  /// Declared by `dart:html`. Use `CssClassSet();` on `CssClassSet`.
  CssClassSet();

  /// Add the class `value` to element.
  ///
  /// add and addAll are the Dart equivalent of jQuery's addClass.
  bool add(String value);

  /// Add all classes specified in `iterable` to element.
  ///
  /// add and addAll are the Dart equivalent of jQuery's addClass.
  void addAll(Iterable<String> iterable);

  /// Determine if this element contains the class `value`.
  ///
  /// This is the Dart equivalent of jQuery's hasClass.
  bool contains(Object? value);

  /// Returns `true` if classes cannot be added or removed from this `CssClassSet`.
  bool frozen;

  /// Remove the class `value` from element, and return true on successful removal.
  ///
  /// remove and removeAll are the Dart equivalent of jQuery's removeClass.
  bool remove(Object? value);

  /// Remove all classes specified in `iterable` from element.
  ///
  /// remove and removeAll are the Dart equivalent of jQuery's removeClass.
  void removeAll(Iterable<Object?> iterable);

  /// Adds the class `value` to the element if it is not on it, removes it if it is.
  ///
  /// If `shouldAdd` is true, then we always add that `value` to the element. If `shouldAdd` is false then we always remove `value` from the element.
  bool toggle(String value, [ bool? shouldAdd ]);

  /// Toggles all classes specified in `iterable` on element.
  ///
  /// Iterate through `iterable`'s items, and add it if it is not on it, or remove it if it is. This is the Dart equivalent of jQuery's toggleClass. If `shouldAdd` is true, then we always add all the classes in `iterable` element. If `shouldAdd` is false then we always remove all the classes in `iterable` from the element.
  void toggleAll(Iterable<String> iterable, [ bool? shouldAdd ]);

}

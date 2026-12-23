import 'dart:svg';

/// Use `AttributeClassSet` from `dart:svg` as a class type.
class AttributeClassSet extends String implements CssClassSet {

  /// Declared by `dart:svg`. Use `AttributeClassSet(Element _element);` on `AttributeClassSet`.
  AttributeClassSet(Element _element);

  /// Add the class `value` to element.
  ///
  /// This is the Dart equivalent of jQuery's addClass.
  bool add(String value);

  /// Add all classes specified in `iterable` to element.
  ///
  /// This is the Dart equivalent of jQuery's addClass.
  void addAll(Iterable<String> iterable);

  /// Checks whether any element of this iterable satisfies `test`.
  ///
  /// Checks every element in iteration order, and returns `true` if any of them make `test` return `true`, otherwise returns false. Returns `false` if the iterable is empty.
  bool any(bool f( String name ));

  /// Removes all elements from the set.
  void clear();

  /// Determine if this element contains the class `value`.
  ///
  /// This is the Dart equivalent of jQuery's hasClass.
  bool contains(Object? value);

  /// Whether this set contains all the elements of `other`.
  bool containsAll(Iterable<Object?> collection);

  /// Creates a new set with the elements of this that are not in `other`.
  ///
  /// That is, the returned set contains all the elements of this Set that are not elements of `other` according to `other.contains`.
  Set<String> difference(Set<Object?> other);

  /// Returns the `index`th element.
  ///
  /// The `index` must be non-negative and less than length. Index zero represents the first element (so `iterable.elementAt(0)` is equivalent to `iterable.first`).
  String elementAt(int index);

  /// Checks whether every element of this iterable satisfies `test`.
  ///
  /// Checks every element in iteration order, and returns `false` if any of them make `test` return `false`, otherwise returns `true`. Returns `true` if the iterable is empty.
  bool every(bool f( String name ));

  /// Expands each element of this Iterable into zero or more elements.
  ///
  /// The resulting Iterable runs through the elements returned by `toElements` for each element of this, in iteration order.
  Iterable<T> expand<T>(Iterable<T> f( String element ));

  /// The first element.
  ///
  /// Throws a StateError if `this` is empty. Otherwise returns the first element in the iteration order, equivalent to `this.elementAt(0)`.
  String first;

  /// The first element that satisfies the given predicate `test`.
  ///
  /// Iterates through elements and returns the first to satisfy `test`.
  String firstWhere(bool test( String name ), { String orElse()?, });

  /// Reduces a collection to a single value by iteratively combining each element of the collection with an existing value
  ///
  /// Uses `initialValue` as the initial value, then iterates through the elements and updates the value with each element using the `combine` function, as if by:
  T fold<T>(T initialValue, T combine( T previousValue, String element ));

  /// Invokes `action` on each element of this iterable in iteration order.
  ///
  /// Example:
  void forEach(void f( String text ));

  /// Returns `true` if classes cannot be added or removed from this `CssClassSet`.
  bool frozen;

  /// Creates a new set which is the intersection between this set and `other`.
  ///
  /// That is, the returned set contains all the elements of this Set that are also elements of `other` according to `other.contains`.
  Set<String> intersection(Set<Object?> other);

  /// Whether this collection has no elements.
  ///
  /// May be computed by checking if `iterator.moveNext()` returns `false`.
  bool isEmpty;

  /// Whether this collection has at least one element.
  ///
  /// May be computed by checking if `iterator.moveNext()` returns `true`.
  bool isNotEmpty;

  /// An iterator that iterates over the elements of this set.
  ///
  /// The order of iteration is defined by the individual `Set` implementation, but must be consistent between changes to the set.
  Iterator<String> iterator;

  /// Converts each element to a String and concatenates the strings.
  ///
  /// Iterates through elements of this iterable, converts each one to a String by calling Object.toString, and then concatenates the strings, with the `separator` string interleaved between the elements.
  String join([ String separator = "" ]);

  /// The last element.
  ///
  /// Throws a StateError if `this` is empty. Otherwise may iterate through the elements and returns the last one seen. Some iterables may have more efficient ways to find the last element (for example a list can directly access the last element, without iterating through the previous ones).
  String last;

  /// The last element that satisfies the given predicate `test`.
  ///
  /// An iterable that can access its elements directly may check its elements in any order (for example a list starts by checking the last element and then moves towards the start of the list). The default implementation iterates elements in iteration order, checks `test(element)` for each, and finally returns that last one that matched.
  String lastWhere(bool test( String name ), { String orElse()?, });

  /// The number of elements in this Iterable.
  ///
  /// Counting all elements may involve iterating through all elements and can therefore be slow. Some iterables have a more efficient way to find the number of elements. These must override the default implementation of `length`.
  int length;

  /// Lookup from the Set interface. Not interesting for a String set.
  String? lookup(Object? value);

  /// The current elements of this iterable modified by `toElement`.
  ///
  /// Returns a new lazy Iterable with elements that are created by calling `toElement` on each element of this `Iterable` in iteration order.
  Iterable<T> map<T>(T f( String e ));

  /// Helper method used to modify the set of css classes on this element.
  ///
  /// f - callback with: s - a Set of all the css class name currently on this element.
  dynamic modify(dynamic f( Set<String> s ));

  /// Read the class names from the Element class property, and put them into a set (duplicates are discarded). This is intended to be overridden by specific implementations.
  Set<String> readClasses();

  /// Reduces a collection to a single value by iteratively combining elements of the collection using the provided function.
  ///
  /// The iterable must have at least one element. If it has only one element, that element is returned.
  String reduce(String combine( String previousValue, String element ));

  /// Remove the class `value` from element, and return true on successful removal.
  ///
  /// This is the Dart equivalent of jQuery's removeClass.
  bool remove(Object? value);

  /// Remove all classes specified in `iterable` from element.
  ///
  /// This is the Dart equivalent of jQuery's removeClass.
  void removeAll(Iterable<Object?> iterable);

  /// Removes all elements of this set that satisfy `test`.
  void removeWhere(bool test( String name ));

  /// Removes all elements of this set that are not elements in `elements`.
  ///
  /// Checks for each element of `elements` whether there is an element in this set that is equal to it (according to `this.contains`), and if so, the equal element in this set is retained, and elements that are not equal to any element in `elements` are removed.
  void retainAll(Iterable<Object?> iterable);

  /// Removes all elements of this set that fail to satisfy `test`.
  void retainWhere(bool test( String name ));

  /// Checks that this iterable has only one element, and returns that element.
  ///
  /// Throws a StateError if `this` is empty or has more than one element. This operation will not iterate past the second element.
  String single;

  /// The single element that satisfies `test`.
  ///
  /// Checks elements to see if `test(element)` returns true. If exactly one element satisfies `test`, that element is returned. If more than one matching element is found, throws StateError. If no matching element is found, returns the result of `orElse`. If `orElse` is omitted, it defaults to throwing a StateError.
  String singleWhere(bool test( String name ), { String orElse()?, });

  /// Creates an Iterable that provides all but the first `count` elements.
  ///
  /// When the returned iterable is iterated, it starts iterating over `this`, first skipping past the initial `count` elements. If `this` has fewer than `count` elements, then the resulting Iterable is empty. After that, the remaining elements are iterated in the same order as in this iterable.
  Iterable<String> skip(int n);

  /// Creates an `Iterable` that skips leading elements while `test` is satisfied.
  ///
  /// The filtering happens lazily. Every new Iterator of the returned iterable iterates over all elements of `this`.
  Iterable<String> skipWhile(bool test( String name ));

  /// Creates a lazy iterable of the `count` first elements of this iterable.
  ///
  /// The returned `Iterable` may contain fewer than `count` elements, if `this` contains fewer than `count` elements.
  Iterable<String> take(int n);

  /// Creates a lazy iterable of the leading elements satisfying `test`.
  ///
  /// The filtering happens lazily. Every new iterator of the returned iterable starts iterating over the elements of `this`.
  Iterable<String> takeWhile(bool test( String name ));

  /// Creates a List containing the elements of this Iterable.
  ///
  /// The elements are in iteration order. The list is fixed-length if `growable` is false.
  List<String> toList({ bool growable = true, });

  /// Creates a Set with the same elements and behavior as this `Set`.
  ///
  /// The returned set behaves the same as this set with regard to adding and removing elements. It initially contains the same elements. If this set specifies an ordering of the elements, the returned set will have the same order.
  Set<String> toSet();

  /// A string representation of this object.
  ///
  /// Some classes have a default textual representation, often paired with a static `parse` function (like int.parse). These classes will provide the textual representation as their string representation.
  String toString();

  /// Adds the class `value` to the element if it is not on it, removes it if it is.
  ///
  /// If `shouldAdd` is true, then we always add that `value` to the element. If `shouldAdd` is false then we always remove `value` from the element.
  bool toggle(String value, [ bool? shouldAdd ]);

  /// Toggles all classes specified in `iterable` on element.
  ///
  /// Iterate through `iterable`'s items, and add it if it is not on it, or remove it if it is. This is the Dart equivalent of jQuery's toggleClass. If `shouldAdd` is true, then we always add all the classes in `iterable` element. If `shouldAdd` is false then we always remove all the classes in `iterable` from the element.
  void toggleAll(Iterable<String> iterable, [ bool? shouldAdd ]);

  /// Creates a new set which contains all the elements of this set and `other`.
  ///
  /// That is, the returned set contains all the elements of this Set and all the elements of `other`.
  Set<String> union(Set<String> other);

  /// Creates a new lazy Iterable with all elements that satisfy the predicate `test`.
  ///
  /// The matching elements have the same order in the returned iterable as they have in iterator.
  Iterable<String> where(bool f( String name ));

  /// Join all the elements of a set into one string and write back to the element. This is intended to be overridden by specific implementations.
  void writeClasses(Set s);

}

import 'dart:js_interop';

/// A proper JS iterator.
///
/// In JS, a "proper iterator" implements the JS iterator protocol and is an instance of the JS `Iterator` class.
extension type JSIterator {

  /// See `Iterator.drop()`.
  JSIterator<T> drop(int limit);

  /// Converts an object that just implements the Iterator protocol into a proper iterator.
  static JSIterator<T> from<T extends JSAny?>(JSIteratorProtocol<T> object);

  /// Creates a proper JSIterator from the methods defined by the Iterator protocol.
  ///
  /// This is the best way to create a custom JS iterator from Dart code. To convert an existing Dart iterable, use IterableToJSIterable.toJSIterable, and to convert an existing Dart iterator use IteratorToJSIterator.toJSIterator
  static JSIterator<T> fromFunctions<T extends JSAny?>(JSIteratorResult<T> next(), { JSIteratorResult<T> returnValue()?, });

  /// Creates a proper iterator from an object that just implements the Iterable protocol.
  ///
  /// This is equivalent to `JSIterator.from(object.iterator)`.
  static JSIterator<T> fromIterable<T extends JSAny?>(JSIterableProtocol<T> object);

  /// See `Iterator.take()`.
  JSIterator<T> take(int limit);

}

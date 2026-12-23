import 'dart:js_interop';

/// A JavaScript `Array`.
///
/// Because JSArray is an extension type, `T` is only a static guarantee and the array does not necessarily only contain `T`-typed elements. For example:
extension type JSArray {

  /// Creates an empty JavaScript `Array`.
  ///
  /// Equivalent to `new Array()` and more efficient than `[].jsify()`.
  JSArray();

  /// Creates a JavaScript `Array` of size `length` with no elements.
  JSArray.withLength(int length);

  /// Adds `value` to the end of this `Array`, extending the length by one.
  void add(T value);

  /// Creates a new, shallow-copied JavaScript `Array` instance from a JavaScript iterable or array-like object.
  static JSArray<T> from<T extends JSAny>(JSObject arrayLike);

  /// Creates a new, shallow-copied JavaScript `Array` instance from an JavaScript asynchronous iterable or array-like object that may contain JavaScript promises.
  static JSPromise<JSArray<T>> fromAsync<T extends JSAny>(JSObject arrayLike);

  /// The length in elements of this `Array`.
  int length;

  /// The value at `position` in this `Array`.
  T operator [](int position);

  /// Sets the `value` at `position` in this `Array`.
  void operator []=(int position, T value);

}

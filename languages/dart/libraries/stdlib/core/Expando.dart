/// An Expando allows adding new properties to objects.
///
/// Does not work on numbers, strings, booleans, records, `null`, `dart:ffi` pointers, `dart:ffi` structs, or `dart:ffi` unions.
class Expando {

  /// Creates a new Expando. The optional name is only used for debugging purposes and creating two different Expandos with the same name yields two Expandos that work on different properties of the objects they are used on.
  Expando([ String? name ]);

  /// The name of the this Expando as passed to the constructor.
  ///
  /// If no name was passed to the constructor, the value is the `null` value.
  String? name;

  /// Gets the value of this Expando's property on the given object.
  ///
  /// If the object hasn't been expanded, the result is the `null` value.
  T? operator [](Object object);

  /// Sets this Expando's property value on the given object to `value`.
  ///
  /// Properties can effectively be removed again by setting their value to `null`.
  void operator []=(Object object, T? value);

  /// Expando toString method override.
  String toString();

}

/// A function value.
///
/// The `Function` class is a supertype of all function types, and contains no values itself. All objects that implement `Function` have a function type as their runtime type.
class Function {

  /// Dynamically call `function` with the specified arguments.
  ///
  /// Acts the same as dynamically calling `function` with positional arguments corresponding to the elements of `positionalArguments` and named arguments corresponding to the elements of `namedArguments`.
  static dynamic apply(Function function, List? positionalArguments, [ Map<Symbol, dynamic>? namedArguments ]);

  /// A hash code value that is compatible with `operator==`.
  int hashCode;

  /// Test whether another object is equal to this function.
  ///
  /// Function objects are only equal to other function objects (an object satisfying `object is Function`), and never to non-function objects.
  bool operator ==(Object other);

}

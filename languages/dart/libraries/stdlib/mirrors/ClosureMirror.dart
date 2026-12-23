import 'dart:mirrors';

/// A ClosureMirror reflects a closure.
///
/// A ClosureMirror provides the ability to execute its reflectee and introspect its function.
class ClosureMirror implements InstanceMirror {

  /// Declared by `dart:mirrors`. Use `ClosureMirror();` on `ClosureMirror`.
  ClosureMirror();

  /// Executes the closure and returns a mirror on the result.
  ///
  /// Let f be the closure reflected by this mirror, let a1, ..., an be the elements of `positionalArguments`, let k1, ..., km be the identifiers denoted by the elements of `namedArguments`.keys, and let v1, ..., vm be the elements of `namedArguments`.values.
  InstanceMirror apply(List positionalArguments, [ Map<Symbol, dynamic> namedArguments = const <Symbol, dynamic>{} ]);

  /// A mirror on the function associated with this closure.
  ///
  /// The function associated with an implicit closure of a function is that function.
  MethodMirror function;

}

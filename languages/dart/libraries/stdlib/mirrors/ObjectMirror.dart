import 'dart:mirrors';

/// An ObjectMirror is a common superinterface of InstanceMirror, ClassMirror, and LibraryMirror that represents their shared functionality.
///
/// For the purposes of the mirrors library, these types are all object-like, in that they support method invocation and field access. Real Dart objects are represented by the InstanceMirror type.
class ObjectMirror implements Mirror {

  /// Declared by `dart:mirrors`. Use `ObjectMirror();` on `ObjectMirror`.
  ObjectMirror();

  /// Performs `invocation` on the reflectee of this ObjectMirror.
  ///
  /// Equivalent to
  dynamic delegate(Invocation invocation);

  /// Invokes a getter and returns a mirror on the result.
  ///
  /// The getter can be the implicit getter for a field or a user-defined getter method.
  InstanceMirror getField(Symbol fieldName);

  /// Invokes the named function and returns a mirror on the result.
  ///
  /// Let o be the object reflected by this mirror, let f be the simple name of the member denoted by `memberName`, let a1, ..., an be the elements of `positionalArguments`, let k1, ..., km be the identifiers denoted by the elements of `namedArguments`.keys, and let v1, ..., vm be the elements of `namedArguments`.values. Then this method will perform the method invocation o.f(a1, ..., an, k1: v1, ..., km: vm) in a scope that has access to the private members of o (if o is a class or library) or the private members of the class of o (otherwise).
  InstanceMirror invoke(Symbol memberName, List positionalArguments, [ Map<Symbol, dynamic> namedArguments = const <Symbol, dynamic>{} ]);

  /// Invokes a setter and returns a mirror on the result.
  ///
  /// The setter may be either the implicit setter for a non-final field or a user-defined setter method.
  InstanceMirror setField(Symbol fieldName, dynamic value);

}

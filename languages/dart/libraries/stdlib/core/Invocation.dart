/// Representation of the invocation of a member on an object.
///
/// This is the type of objects passed to Object.noSuchMethod when an object doesn't support the member invocation that was attempted on it.
class Invocation {

  /// Creates an invocation corresponding to a generic method invocation.
  ///
  /// If `typeArguments` is `null` or empty, the constructor is equivalent to calling Invocation.method with the remaining arguments. All the individual type arguments must be non-null.
  Invocation.genericMethod(Symbol memberName, Iterable<Type>? typeArguments, Iterable<Object?>? positionalArguments, [ Map<Symbol, Object?>? namedArguments, ]);

  /// Creates an invocation corresponding to a getter invocation.
  Invocation.getter(Symbol name);

  /// Creates an invocation corresponding to a method invocation.
  ///
  /// The method invocation has no type arguments. If the named arguments are omitted, they default to no named arguments.
  Invocation.method(Symbol memberName, Iterable<Object?>? positionalArguments, [ Map<Symbol, Object?>? namedArguments ]);

  /// Declared by `dart:core`. Use `Invocation();` on `Invocation`.
  Invocation();

  /// Creates an invocation corresponding to a setter invocation.
  ///
  /// This constructor accepts any Symbol as `memberName`, but remember that actual setter names end in `=`, so the invocation corresponding to `object.member = value` is
  Invocation.setter(Symbol memberName, Object? argument);

  /// Whether the invocation was a getter or a setter call.
  bool isAccessor;

  /// Whether the invocation was a getter call. If so, all three types of arguments lists are empty.
  bool isGetter;

  /// Whether the invocation was a method call.
  bool isMethod;

  /// Whether the invocation was a setter call.
  ///
  /// If so, positionalArguments has exactly one positional argument, namedArguments is empty, and typeArguments is empty.
  bool isSetter;

  /// The name of the invoked member.
  Symbol memberName;

  /// An unmodifiable view of the named arguments of the call.
  ///
  /// If the member is a getter, setter or operator, the named arguments map is always empty.
  Map<Symbol, dynamic> namedArguments;

  /// An unmodifiable view of the positional arguments of the call.
  ///
  /// If the member is a getter, the positional arguments list is always empty.
  List positionalArguments;

  /// An unmodifiable view of the type arguments of the call.
  ///
  /// If the member is a getter, setter or operator, the type argument list is always empty.
  List<Type> typeArguments;

}

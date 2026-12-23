import 'dart:mirrors';

/// A ClassMirror reflects a Dart language class.
class ClassMirror implements TypeMirror, ObjectMirror {

  /// Declared by `dart:mirrors`. Use `ClassMirror();` on `ClassMirror`.
  ClassMirror();

  /// Returns an immutable map of the declarations actually given in the class declaration.
  ///
  /// This map includes all regular methods, getters, setters, fields, constructors and type variables actually declared in the class. Both static and instance members are included, but no inherited members are included. The map is keyed by the simple names of the declarations.
  Map<Symbol, DeclarationMirror> declarations;

  /// Returns a map of the methods, getters and setters of an instance of the class.
  ///
  /// The intent is to capture those members that constitute the API of an instance. Hence fields are not included, but the getters and setters implicitly introduced by fields are included. The map includes methods, getters and setters that are inherited as well as those introduced by the class itself.
  Map<Symbol, MethodMirror> instanceMembers;

  /// Is the reflectee abstract?
  bool isAbstract;

  /// Is the reflectee an enum?
  bool isEnum;

  /// Returns whether the class denoted by the receiver is a subclass of the class denoted by the argument.
  ///
  /// Note that the subclass relationship is reflexive.
  bool isSubclassOf(ClassMirror other);

  /// The mixin of this class.
  ///
  /// If this class is the result of a mixin application of the form S with M, returns a class mirror on M. Otherwise returns a class mirror on the reflectee.
  ClassMirror mixin;

  /// Invokes the named constructor and returns a mirror on the result.
  ///
  /// Let c be the class reflected by this mirror, let a1, ..., an be the elements of `positionalArguments`, let k1, ..., km be the identifiers denoted by the elements of `namedArguments`.keys, and let v1, ..., vm be the elements of `namedArguments`.values.
  InstanceMirror newInstance(Symbol constructorName, List positionalArguments, [ Map<Symbol, dynamic> namedArguments = const <Symbol, dynamic>{} ]);

  /// Whether this mirror is equal to `other`.
  ///
  /// The equality holds if and only if
  bool operator ==(Object other);

  /// Returns a map of the static methods, getters and setters of the class.
  ///
  /// The intent is to capture those members that constitute the API of a class. Hence fields are not included, but the getters and setters implicitly introduced by fields are included.
  Map<Symbol, MethodMirror> staticMembers;

  /// A mirror on the superclass on the reflectee.
  ///
  /// If this type is `Object`, the superclass will be null.
  ClassMirror? superclass;

  /// A list of mirrors on the superinterfaces of the reflectee.
  List<ClassMirror> superinterfaces;

}

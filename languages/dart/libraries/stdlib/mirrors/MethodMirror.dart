import 'dart:mirrors';

/// A MethodMirror reflects a Dart language function, method, constructor, getter, or setter.
class MethodMirror implements DeclarationMirror {

  /// Declared by `dart:mirrors`. Use `MethodMirror();` on `MethodMirror`.
  MethodMirror();

  /// The constructor name for named constructors and factory methods.
  ///
  /// For unnamed constructors, this is the empty string. For non-constructors, this is the empty string.
  Symbol constructorName;

  /// Is the reflectee abstract?
  bool isAbstract;

  /// Is the reflectee a const constructor?
  bool isConstConstructor;

  /// Is the reflectee a constructor?
  bool isConstructor;

  /// Is the reflectee an extension method?
  bool isExtensionMember;

  /// Is the reflectee an extension type method?
  bool isExtensionTypeMember;

  /// Is the reflectee a factory constructor?
  bool isFactoryConstructor;

  /// Is the reflectee a generative constructor?
  bool isGenerativeConstructor;

  /// Is the reflectee a getter?
  bool isGetter;

  /// Is the reflectee an operator?
  bool isOperator;

  /// Is the reflectee a redirecting constructor?
  bool isRedirectingConstructor;

  /// Is the reflectee a regular function or method?
  ///
  /// A function or method is regular if it is not a getter, setter, or constructor. Note that operators, by this definition, are regular methods.
  bool isRegularMethod;

  /// Is the reflectee a setter?
  bool isSetter;

  /// A function is considered non-static iff it is permitted to refer to 'this'.
  ///
  /// Note that generative constructors are considered non-static, whereas factory constructors are considered static.
  bool isStatic;

  /// Returns true if the reflectee is synthetic, and returns false otherwise.
  ///
  /// A reflectee is synthetic if it is a getter or setter implicitly introduced for a field or Type, or if it is a constructor that was implicitly introduced as a default constructor or as part of a mixin application.
  bool isSynthetic;

  /// Whether this mirror is equal to `other`.
  ///
  /// The equality holds if and only if
  bool operator ==(Object other);

  /// A list of mirrors on the parameters for the reflectee.
  List<ParameterMirror> parameters;

  /// A mirror on the return type for the reflectee.
  TypeMirror returnType;

  /// The source code for the reflectee, if available. Otherwise null.
  String? source;

}

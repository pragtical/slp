/// Basic reflection in Dart, with support for introspection and dynamic invocation.
///
/// Introspection is that subset of reflection by which a running program can examine its own structure. For example, a function that prints out the names of all the members of an arbitrary object.
library mirrors;

import 'dart:mirrors';

/// Returns a MirrorSystem for the current isolate.
MirrorSystem currentMirrorSystem();

/// Reflects an instance.
///
/// Returns an InstanceMirror reflecting `reflectee`. If `reflectee` is a function or an instance of a class that has a `call` method, the returned instance mirror will be a ClosureMirror.
InstanceMirror reflect(dynamic reflectee);

/// Reflects a class declaration.
///
/// Let C be the original class declaration of the class represented by `key`. This function returns a ClassMirror reflecting C.
ClassMirror reflectClass(Type key);

/// Reflects the type represented by `key`.
///
/// If `key` is not an instance of Type, then this function throws an ArgumentError.
TypeMirror reflectType(Type key, [ List<Type>? typeArguments ]);

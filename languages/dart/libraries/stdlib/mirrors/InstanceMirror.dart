import 'dart:mirrors';

/// An InstanceMirror reflects an instance of a Dart language object.
class InstanceMirror implements ObjectMirror {

  /// Declared by `dart:mirrors`. Use `InstanceMirror();` on `InstanceMirror`.
  InstanceMirror();

  /// Whether reflectee will return the instance reflected by this mirror.
  ///
  /// This will always be true in the local case (reflecting instances in the same isolate), but only true in the remote case if this mirror reflects a simple value.
  bool hasReflectee;

  /// Whether this mirror is equal to `other`.
  ///
  /// The equality holds if and only if
  bool operator ==(Object other);

  /// If the InstanceMirror reflects an instance it is meaningful to have a local reference to, we provide access to the actual instance here.
  ///
  /// If you access reflectee when hasReflectee is false, an exception is thrown.
  dynamic reflectee;

  /// A mirror on the type of the reflectee.
  ///
  /// Returns a mirror on the actual class of the reflectee. The class of the reflectee may differ from the object returned by invoking runtimeType on the reflectee.
  ClassMirror type;

}

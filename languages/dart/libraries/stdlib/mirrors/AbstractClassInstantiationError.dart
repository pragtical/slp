import 'dart:mirrors';

/// Error thrown when trying to instantiate an abstract class.
class AbstractClassInstantiationError extends Error {

  /// Declared by `dart:mirrors`. Use `AbstractClassInstantiationError(String className);` on `AbstractClassInstantiationError`.
  AbstractClassInstantiationError(String className);

  /// A string representation of this object.
  ///
  /// Some classes have a default textual representation, often paired with a static `parse` function (like int.parse). These classes will provide the textual representation as their string representation.
  String toString();

}

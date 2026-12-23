import 'dart:developer';

/// Holds the source code location where an object was created, when its class was annotated with `@pragma('track-creation-locations')`.
///
/// When a class definition is annotated with `@pragma('track-creation-locations')`, the Dart compiler injects the call-site location into any invocation of that class's or any subclass's constructors and stores it in the created object.
class CreationLocation {

  /// 1-based column number.
  int column;

  /// File path of the location.
  String file;

  /// 1-based line number.
  int line;

  /// Optional name of the parameter or function at this location.
  String? name;

  /// Returns the creation location of `object`.
  ///
  /// The provided object must be an instance of a class annotated with `@pragma('track-creation-locations')`.
  static CreationLocation? of(Object? object);

  /// JSON representation of this location.
  Map<String, Object?> toJsonMap();

  /// A string representation of this object.
  ///
  /// Some classes have a default textual representation, often paired with a static `parse` function (like int.parse). These classes will provide the textual representation as their string representation.
  String toString();

}

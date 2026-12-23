/// The reserved words `true` and `false` denote objects that are the only two instances of this class.
///
/// It is a compile-time error for a class to attempt to extend or implement bool.
class bool {

  /// Boolean value for `name` in the compilation configuration environment.
  ///
  /// The compilation configuration environment is provided by the surrounding tools which are compiling or running the Dart program. The environment is a mapping from a set of string keys to their associated string value. The string value, or lack of a value, associated with a `name` must be consistent across all calls to String.fromEnvironment, int.fromEnvironment, `bool.fromEnvironment` and bool.hasEnvironment in a single program. The string values can be directly accessed using String.fromEnvironment.
  bool.fromEnvironment(String name, { bool defaultValue = false, });

  /// Whether `name` is declared in the compilation configuration environment.
  ///
  /// The compilation configuration environment is provided by the surrounding tools which are compiling or running the Dart program. The environment is a mapping from a set of string keys to their associated string value. The string value, or lack of a value, associated with a `name` must be consistent across all calls to String.fromEnvironment, int.fromEnvironment, `bool.fromEnvironment` and bool.hasEnvironment in a single program.
  bool.hasEnvironment(String name);

  /// The hash code for this object.
  ///
  /// A hash code is a single integer which represents the state of the object that affects operator == comparisons.
  int hashCode;

  /// The logical conjunction ("and") of this and `other`.
  ///
  /// Returns `true` if both this and `other` are `true`, and `false` otherwise.
  bool operator &(bool other);

  /// The logical exclusive disjunction ("exclusive or") of this and `other`.
  ///
  /// Returns whether this and `other` are neither both `true` nor both `false`.
  bool operator ^(bool other);

  /// The logical disjunction ("inclusive or") of this and `other`.
  ///
  /// Returns `true` if either this or `other` is `true`, and `false` otherwise.
  bool operator |(bool other);

  /// Parses `source` as an, optionally case-insensitive, boolean literal.
  ///
  /// If `caseSensitive` is `true`, which is the default, the only accepted inputs are the strings `"true"` and `"false"`, which returns the results `true` and `false` respectively.
  ///
  /// Available since Dart 3.0.
  static bool parse(String source, { bool caseSensitive = true, });

  /// Returns either `"true"` for `true` and `"false"` for `false`.
  String toString();

  /// Parses `source` as an, optionally case-insensitive, boolean literal.
  ///
  /// If `caseSensitive` is `true`, which is the default, the only accepted inputs are the strings `"true"` and `"false"`, which returns the results `true` and `false` respectively.
  ///
  /// Available since Dart 3.0.
  static bool? tryParse(String source, { bool caseSensitive = true, });

}

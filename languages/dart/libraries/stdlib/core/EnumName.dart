/// Access to the name of an enum value.
///
/// This method is declared as an extension method instead of an instance method in order to allow enum values to have the name `name`.
///
/// Available since Dart 2.15.
extension EnumName {

  /// The name of the enum value.
  ///
  /// The name is a string containing the source identifier used to declare the enum value.
  String name;

}

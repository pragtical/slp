/// Adds copyWith method to DateTime objects.
///
/// Available since Dart 2.19.
extension DateTimeCopyWith {

  /// Creates a new DateTime from this one by updating individual properties.
  ///
  /// The copyWith method creates a new DateTime object with values for the properties DateTime.year, DateTime.hour, etc, provided by similarly named arguments, or using the existing value of the property if no argument, or `null`, is provided.
  DateTime copyWith({ int? year, int? month, int? day, int? hour, int? minute, int? second, int? millisecond, int? microsecond, bool? isUtc, });

}

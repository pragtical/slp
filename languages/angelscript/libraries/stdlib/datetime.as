/// A calendar date and time. Check the return value of `setDate` before using user input.
/// Available when the host registers this SDK add-on.
class datetime {
  /// Returns the year of the date stored in the object.
  uint year;

  /// Returns the month of the date stored in the object. The range is 1 to 12, i.e. 1 is
  /// January, 12 is December, and so on.
  uint month;

  /// Returns the day of the month of the date stored in the object.
  uint day;

  /// Returns the hour of the time stored in the object. The range is 0 to 23.
  uint hour;

  /// Returns the minute of the time stored in the object. The range is 0 to 59.
  uint minute;

  /// Returns the second of the time stored in the object. The range is 0 to 59.
  uint second;

  /// Set the calendar date. Returns false and leaves the object unchanged if the date is
  /// invalid, such as February 30.
  bool setDate(uint year, uint month, uint day);

  /// Set the time using a 24-hour clock. Check the boolean result. Invalid input leaves the
  /// previous time unchanged.
  bool setTime(uint hour, uint minute, uint second);

  /// Returns the day of the week for the date stored in the object. The range is 0 to 6,
  /// where 0 represents Sunday, 1 represents Monday, and so on.
  uint weekDay;
}

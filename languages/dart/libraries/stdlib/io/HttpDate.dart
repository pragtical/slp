import 'dart:io';

/// Utility functions for working with dates with HTTP specific date formats.
class HttpDate {

  /// Declared by `dart:io`. Use `HttpDate();` on `HttpDate`.
  HttpDate();

  /// Format a date according to RFC-1123, e.g. `Thu, 1 Jan 1970 00:00:00 GMT`.
  static String format(DateTime date);

  /// Parse a date string in either of the formats RFC-1123, RFC-850 or ANSI C's asctime() format. These formats are listed here.
  ///
  /// For more information see RFC-2616 section 3.1.1.
  static DateTime parse(String date);

}

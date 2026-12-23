import 'dart:io';

/// Representation of a header value in the form:
///
/// HeaderValue can be used to conveniently build and parse header values on this form.
class HeaderValue {

  /// Creates a new header value object setting the value and parameters.
  HeaderValue([ String value = "", Map<String, String?> parameters = const {} ]);

  /// A map of parameters.
  ///
  /// This map cannot be modified.
  Map<String, String?> parameters;

  /// Creates a new header value object from parsing a header value string with both value and optional parameters.
  static HeaderValue parse(String value, { String parameterSeparator = ";", String? valueSeparator, bool preserveBackslash = false, });

  /// Returns the formatted string representation in the form:
  String toString();

  /// The value of the header.
  String value;

}

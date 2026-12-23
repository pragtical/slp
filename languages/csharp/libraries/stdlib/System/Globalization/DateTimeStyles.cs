using System.Globalization;

/// <summary>Defines the formatting options that customize string parsing for some date and time parsing methods.</summary>
public enum DateTimeStyles {

  /// <summary>Default formatting options must be used. This value represents the default style for the `System.DateTime.Parse(System.String)`, `System.DateTime.ParseExact(System.String,System.String,System.IFormatProvider)`, and `System.DateTime.TryParse(System.String,System.DateTime@)` methods.</summary>
  None,

  /// <summary>Leading white-space characters must be ignored during parsing, except if they occur in the `System.Globalization.DateTimeFormatInfo` format patterns.</summary>
  AllowLeadingWhite,

  /// <summary>Trailing white-space characters must be ignored during parsing, except if they occur in the `System.Globalization.DateTimeFormatInfo` format patterns.</summary>
  AllowTrailingWhite,

  /// <summary>Extra white-space characters in the middle of the string must be ignored during parsing, except if they occur in the `System.Globalization.DateTimeFormatInfo` format patterns.</summary>
  AllowInnerWhite,

  /// <summary>Extra white-space characters anywhere in the string must be ignored during parsing, except if they occur in the `System.Globalization.DateTimeFormatInfo` format patterns. This value is a combination of the `System.Globalization.DateTimeStyles.AllowLeadingWhite`, `System.Globalization.DateTimeStyles.AllowTrailingWhite`, and `System.Globalization.DateTimeStyles.AllowInnerWhite` values.</summary>
  AllowWhiteSpaces,

  /// <summary>If the parsed string contains only the time and not the date, the parsing methods assume the Gregorian date with year = 1, month = 1, and day = 1. If this value is not used, the current date is assumed.</summary>
  NoCurrentDateDefault,

  /// <summary>Date and time are returned as a Coordinated Universal Time (UTC). If the input string denotes a local time, through a time zone specifier or `System.Globalization.DateTimeStyles.AssumeLocal`, the date and time are converted from the local time to UTC. If the input string denotes a UTC time, through a time zone specifier or `System.Globalization.DateTimeStyles.AssumeUniversal`, no conversion occurs. If the input string does not denote a local or UTC time, no conversion occurs and the resulting `System.DateTime.Kind` property is `System.DateTimeKind.Unspecified`. This value cannot be used with `System.Globalization.DateTimeStyles.RoundtripKind`.</summary>
  AdjustToUniversal,

  /// <summary>If no time zone is specified in the parsed string, the string is assumed to denote a local time. This value cannot be used with `System.Globalization.DateTimeStyles.AssumeUniversal` or `System.Globalization.DateTimeStyles.RoundtripKind`.</summary>
  AssumeLocal,

  /// <summary>If no time zone is specified in the parsed string, the string is assumed to denote a UTC. This value cannot be used with `System.Globalization.DateTimeStyles.AssumeLocal` or `System.Globalization.DateTimeStyles.RoundtripKind`.</summary>
  AssumeUniversal,

  /// <summary>The `System.DateTimeKind` field of a date is preserved when a `System.DateTime` object is converted to a string using the "o" or "r" standard format specifier, and the string is then converted back to a `System.DateTime` object.</summary>
  RoundtripKind,
}

using System.Globalization;

/// <summary>Defines the formatting options that customize string parsing for the `erload:System.TimeSpan.ParseExact` and `erload:System.TimeSpan.TryParseExact` methods.</summary>
public enum TimeSpanStyles {

  /// <summary>Indicates that input is interpreted as a negative time interval only if a negative sign is present.</summary>
  None,

  /// <summary>Indicates that input is always interpreted as a negative time interval.</summary>
  AssumeNegative,
}

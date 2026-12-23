using System;

/// <summary>Specifies options for applicable `erload:System.String.Split` method overloads, such as whether to omit empty substrings from the returned array or trim whitespace from substrings.</summary>
public enum StringSplitOptions {

  /// <summary>Use the default options when splitting strings.</summary>
  None,

  /// <summary>Omit array elements that contain an empty string from the result. If `System.StringSplitOptions.RemoveEmptyEntries` and `System.StringSplitOptions.TrimEntries` are specified together, then substrings that consist only of white-space characters are also removed from the result.</summary>
  RemoveEmptyEntries,

  /// <summary>Trim white-space characters from each substring in the result. This field is available in .NET 5 and later versions only. If `System.StringSplitOptions.RemoveEmptyEntries` and `System.StringSplitOptions.TrimEntries` are specified together, then substrings that consist only of white-space characters are also removed from the result.</summary>
  TrimEntries,
}

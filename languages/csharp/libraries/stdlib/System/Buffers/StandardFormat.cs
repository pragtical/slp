using System.Buffers;

/// <summary>Represents a standard format string without using an actual string.</summary>
public struct StandardFormat {

  /// <summary>Defines the maximum valid precision value.</summary>
  public const byte MaxPrecision;

  /// <summary>Indicates that a format doesn't use a precision or that the precision is unspecified.</summary>
  public const byte NoPrecision;

  /// <summary>Gets a value that indicates whether a format has a defined precision.</summary>
  /// <returns>`true` if the format has a precision other than `System.Buffers.StandardFormat.NoPrecision`; otherwise, `false`.</returns>
  public bool HasPrecision { get; }

  /// <summary>Gets a value that indicates whether the current instance is a default format.</summary>
  /// <returns>`true` if the current instance is a default format; otherwise, `false`.</returns>
  public bool IsDefault { get; }

  /// <summary>Gets the precision component of the format.</summary>
  /// <returns>The precision component, which can be `System.Buffers.StandardFormat.NoPrecision`, or can range from 0 to 9.</returns>
  public byte Precision { get; }

  /// <summary>Gets the character component of the format.</summary>
  /// <returns>The character component of the format.</returns>
  public char Symbol { get; }

  /// <summary>Initializes a new instance of the `System.Buffers.StandardFormat` structure.</summary>
  /// <param name="symbol">A type-specific format specifier, such as 'G', 'D', or 'X'.</param>
  /// <param name="precision">An optional precision ranging from 0 to 99, or the special value `System.Buffers.StandardFormat.NoPrecision` (the default).</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`symbol` is not `System.Buffers.StandardFormat.NoPrecision`, and its value is greater than `System.Buffers.StandardFormat.MaxPrecision`. -or- `symbol` cannot be converted to a `System.Byte`.</exception>
  public StandardFormat(char symbol, byte precision = 255);

  /// <summary>Returns a value that indicates whether the specified `System.Buffers.StandardFormat` is equal to the current instance.</summary>
  /// <param name="other">The format to compare to the current instance.</param>
  /// <returns>`true` if the two instances are equal; otherwise, `false`.</returns>
  public bool Equals(StandardFormat other);

  /// <summary>Returns a value that indicates whether the specified object is a `System.Buffers.StandardFormat` object that is equal to the current instance.</summary>
  /// <param name="obj">An object to compare to the current instance.</param>
  /// <returns>`true` if the two instances are equal; otherwise, `false`.</returns>
  public bool Equals(object obj);

  /// <summary>Returns the hash code for this instance.</summary>
  /// <returns>The hash code for this instance.</returns>
  public int GetHashCode();

  /// <summary>Converts a `ReadOnlySpan&lt;System.Char&gt;` into a `System.Buffers.StandardFormat` instance using `System.Buffers.StandardFormat.NoPrecision` precision.</summary>
  /// <param name="format">A read-only span that contains the character to parse.</param>
  /// <returns>A value whose `System.Buffers.StandardFormat.Symbol` property value is the character in `format` and whose `System.Buffers.StandardFormat.Precision` property value is `System.Buffers.StandardFormat.NoPrecision`.</returns>
  public static StandardFormat Parse(ReadOnlySpan<char> format);

  /// <summary>Converts a classic .NET standard format string to a `System.Buffers.StandardFormat` instance.</summary>
  /// <param name="format">A classic .NET standard format string.</param>
  /// <exception cref="T:System.FormatException">`format` is not a valid standard format string.</exception>
  /// <returns>A format.</returns>
  public static StandardFormat Parse(string format);

  /// <summary>Returns the string representation of this format.</summary>
  /// <returns>The string representation of this format.</returns>
  public string ToString();

  /// <summary>Attempts to convert a `ReadOnlySpan&lt;Char&gt;` to a `System.Buffers.StandardFormat` instance and returns a value that indicates whether the parsing operation succeeded.</summary>
  /// <param name="format">A read-only span that contains the character to convert.</param>
  /// <param name="result">When the method returns, contains the parsed `System.Buffers.StandardFormat` instance if the operation was successful.</param>
  /// <returns>`true` if the parsing operation was successful; otherwise, `false`.</returns>
  public static bool TryParse(ReadOnlySpan<char> format, out StandardFormat result);
}

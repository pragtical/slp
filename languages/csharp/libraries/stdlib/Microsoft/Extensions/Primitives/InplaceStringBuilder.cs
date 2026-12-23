using Microsoft.Extensions.Primitives;

/// <summary>Provides a mechanism for fast, non-allocating string concatenation.</summary>
public struct InplaceStringBuilder {

  /// <summary>Gets the number of characters that the current `Microsoft.Extensions.Primitives.InplaceStringBuilder` object can contain.</summary>
  public int Capacity { get; set; }

  /// <summary>Initializes a new instance of the `Microsoft.Extensions.Primitives.InplaceStringBuilder` class.</summary>
  /// <param name="capacity">The suggested starting size of the `Microsoft.Extensions.Primitives.InplaceStringBuilder` instance.</param>
  public InplaceStringBuilder(int capacity);

  /// <summary>Appends a string segment to the end of the current `Microsoft.Extensions.Primitives.InplaceStringBuilder` instance.</summary>
  /// <param name="segment">The string segment to append.</param>
  public void Append(StringSegment segment);

  /// <summary>Appends a character to the end of the current `Microsoft.Extensions.Primitives.InplaceStringBuilder` instance.</summary>
  /// <param name="c">The character to append.</param>
  public void Append(char c);

  /// <summary>Appends a string to the end of the current `Microsoft.Extensions.Primitives.InplaceStringBuilder` instance.</summary>
  /// <param name="value">The string to append.</param>
  public void Append(string value);

  /// <summary>Appends a substring to the end of the current `Microsoft.Extensions.Primitives.InplaceStringBuilder` instance.</summary>
  /// <param name="value">The string that contains the substring to append.</param>
  /// <param name="offset">The starting position of the substring within value.</param>
  /// <param name="count">The number of characters in value to append.</param>
  public void Append(string value, int offset, int count);

  /// <summary>Converts the value of this instance to a String.</summary>
  /// <returns>A string whose value is the same as this instance.</returns>
  public string ToString();
}

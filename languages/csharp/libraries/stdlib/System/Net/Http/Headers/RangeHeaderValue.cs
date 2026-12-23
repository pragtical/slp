using System.Net.Http.Headers;

/// <summary>Represents a Range header value.</summary>
public class RangeHeaderValue {

  /// <summary>Gets the ranges specified from the `System.Net.Http.Headers.RangeHeaderValue` object.</summary>
  /// <returns>The ranges from the `System.Net.Http.Headers.RangeHeaderValue` object.</returns>
  public ICollection<RangeItemHeaderValue> Ranges { get; }

  /// <summary>Gets the unit from the `System.Net.Http.Headers.RangeHeaderValue` object.</summary>
  /// <returns>The unit from the `System.Net.Http.Headers.RangeHeaderValue` object.</returns>
  public string Unit { get; set; }

  /// <summary>Initializes a new instance of the `System.Net.Http.Headers.RangeHeaderValue` class.</summary>
  public RangeHeaderValue();

  /// <summary>Initializes a new instance of the `System.Net.Http.Headers.RangeHeaderValue` class with a byte range.</summary>
  /// <param name="from">The position at which to start sending data.</param>
  /// <param name="to">The position at which to stop sending data.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`from` is greater than `to` -or- `from` or `to` is less than 0.</exception>
  public RangeHeaderValue(Nullable<long> from, Nullable<long> to);

  /// <summary>Determines whether the specified `System.Object` is equal to the current `System.Net.Http.Headers.RangeHeaderValue` object.</summary>
  /// <param name="obj">The object to compare with the current object.</param>
  /// <returns>`true` if the specified `System.Object` is equal to the current object; otherwise, `false`.</returns>
  public bool Equals(object obj);

  /// <summary>Serves as a hash function for an `System.Net.Http.Headers.RangeHeaderValue` object.</summary>
  /// <returns>A hash code for the current object.</returns>
  public int GetHashCode();

  /// <summary>Converts a string to an `System.Net.Http.Headers.RangeHeaderValue` instance.</summary>
  /// <param name="input">A string that represents range header value information.</param>
  /// <exception cref="T:System.ArgumentNullException">`input` is a `null` reference.</exception>
  /// <exception cref="T:System.FormatException">`input` is not valid range header value information.</exception>
  /// <returns>A `System.Net.Http.Headers.RangeHeaderValue` instance.</returns>
  public static RangeHeaderValue Parse(string input);

  /// <summary>Returns a string that represents the current `System.Net.Http.Headers.RangeHeaderValue` object.</summary>
  /// <returns>A string that represents the current object.</returns>
  public string ToString();

  /// <summary>Determines whether a string is valid `System.Net.Http.Headers.RangeHeaderValue` information.</summary>
  /// <param name="input">he string to validate.</param>
  /// <param name="parsedValue">The `System.Net.Http.Headers.RangeHeaderValue` version of the string.</param>
  /// <returns>`true` if `input` is valid `System.Net.Http.Headers.AuthenticationHeaderValue` information; otherwise, `false`.</returns>
  public static bool TryParse(string input, out RangeHeaderValue parsedValue);
}

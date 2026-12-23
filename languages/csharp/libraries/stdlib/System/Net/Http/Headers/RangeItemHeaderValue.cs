using System.Net.Http.Headers;

/// <summary>Represents a byte range in a Range header value.</summary>
public class RangeItemHeaderValue {

  /// <summary>Gets the position at which to start sending data.</summary>
  /// <returns>The position at which to start sending data.</returns>
  public Nullable<long> From { get; }

  /// <summary>Gets the position at which to stop sending data.</summary>
  /// <returns>The position at which to stop sending data.</returns>
  public Nullable<long> To { get; }

  /// <summary>Initializes a new instance of the `System.Net.Http.Headers.RangeItemHeaderValue` class.</summary>
  /// <param name="from">The position at which to start sending data.</param>
  /// <param name="to">The position at which to stop sending data.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`from` is greater than `to` -or- `from` or `to` is less than 0.</exception>
  public RangeItemHeaderValue(Nullable<long> from, Nullable<long> to);

  /// <summary>Determines whether the specified `System.Object` is equal to the current `System.Net.Http.Headers.RangeItemHeaderValue` object.</summary>
  /// <param name="obj">The object to compare with the current object.</param>
  /// <returns>`true` if the specified `System.Object` is equal to the current object; otherwise, `false`.</returns>
  public bool Equals(object obj);

  /// <summary>Serves as a hash function for an `System.Net.Http.Headers.RangeItemHeaderValue` object.</summary>
  /// <returns>A hash code for the current object.</returns>
  public int GetHashCode();

  /// <summary>Returns a string that represents the current `System.Net.Http.Headers.RangeItemHeaderValue` object.</summary>
  /// <returns>A string that represents the current object.</returns>
  public string ToString();
}

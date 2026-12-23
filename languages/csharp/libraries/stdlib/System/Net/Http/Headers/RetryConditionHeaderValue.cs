using System.Net.Http.Headers;

/// <summary>Represents a Retry-After header value that can either be a date/time or a timespan value.</summary>
public class RetryConditionHeaderValue {

  /// <summary>Gets the date and time offset from the `System.Net.Http.Headers.RetryConditionHeaderValue` object.</summary>
  /// <returns>The date and time offset from the `System.Net.Http.Headers.RetryConditionHeaderValue` object.</returns>
  public Nullable<DateTimeOffset> Date { get; }

  /// <summary>Gets the delta in seconds from the `System.Net.Http.Headers.RetryConditionHeaderValue` object.</summary>
  /// <returns>The delta in seconds from the `System.Net.Http.Headers.RetryConditionHeaderValue` object.</returns>
  public Nullable<TimeSpan> Delta { get; }

  /// <summary>Initializes a new instance of the `System.Net.Http.Headers.RetryConditionHeaderValue` class.</summary>
  /// <param name="date">The date and time offset used to initialize the new instance.</param>
  public RetryConditionHeaderValue(DateTimeOffset date);

  /// <summary>Initializes a new instance of the `System.Net.Http.Headers.RetryConditionHeaderValue` class.</summary>
  /// <param name="delta">The delta, in seconds, used to initialize the new instance.</param>
  public RetryConditionHeaderValue(TimeSpan delta);

  /// <summary>Determines whether the specified `System.Object` is equal to the current `System.Net.Http.Headers.RetryConditionHeaderValue` object.</summary>
  /// <param name="obj">The object to compare with the current object.</param>
  /// <returns>`true` if the specified `System.Object` is equal to the current object; otherwise, `false`.</returns>
  public bool Equals(object obj);

  /// <summary>Serves as a hash function for an `System.Net.Http.Headers.RetryConditionHeaderValue` object.</summary>
  /// <returns>A hash code for the current object.</returns>
  public int GetHashCode();

  /// <summary>Converts a string to an `System.Net.Http.Headers.RetryConditionHeaderValue` instance.</summary>
  /// <param name="input">A string that represents retry condition header value information.</param>
  /// <exception cref="T:System.ArgumentNullException">`input` is a `null` reference.</exception>
  /// <exception cref="T:System.FormatException">`input` is not valid retry condition header value information.</exception>
  /// <returns>A `System.Net.Http.Headers.RetryConditionHeaderValue` instance.</returns>
  public static RetryConditionHeaderValue Parse(string input);

  /// <summary>Returns a string that represents the current `System.Net.Http.Headers.RetryConditionHeaderValue` object.</summary>
  /// <returns>A string that represents the current object.</returns>
  public string ToString();

  /// <summary>Determines whether a string is valid `System.Net.Http.Headers.RetryConditionHeaderValue` information.</summary>
  /// <param name="input">The string to validate.</param>
  /// <param name="parsedValue">The `System.Net.Http.Headers.RetryConditionHeaderValue` version of the string.</param>
  /// <returns>`true` if `input` is valid `System.Net.Http.Headers.RetryConditionHeaderValue` information; otherwise, `false`.</returns>
  public static bool TryParse(string input, out RetryConditionHeaderValue parsedValue);
}

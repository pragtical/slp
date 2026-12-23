using System.Net.Http.Headers;

/// <summary>Represents an If-Range header value that can either be a date/time or an entity-tag value.</summary>
public class RangeConditionHeaderValue {

  /// <summary>Gets the date from the `System.Net.Http.Headers.RangeConditionHeaderValue` object.</summary>
  /// <returns>The date from the `System.Net.Http.Headers.RangeConditionHeaderValue` object.</returns>
  public Nullable<DateTimeOffset> Date { get; }

  /// <summary>Gets the entity tag from the `System.Net.Http.Headers.RangeConditionHeaderValue` object.</summary>
  /// <returns>The entity tag from the `System.Net.Http.Headers.RangeConditionHeaderValue` object.</returns>
  public EntityTagHeaderValue EntityTag { get; }

  /// <summary>Initializes a new instance of the `System.Net.Http.Headers.RangeConditionHeaderValue` class.</summary>
  /// <param name="date">A date value used to initialize the new instance.</param>
  public RangeConditionHeaderValue(DateTimeOffset date);

  /// <summary>Initializes a new instance of the `System.Net.Http.Headers.RangeConditionHeaderValue` class.</summary>
  /// <param name="entityTag">An `System.Net.Http.Headers.EntityTagHeaderValue` object used to initialize the new instance.</param>
  public RangeConditionHeaderValue(EntityTagHeaderValue entityTag);

  /// <summary>Initializes a new instance of the `System.Net.Http.Headers.RangeConditionHeaderValue` class.</summary>
  /// <param name="entityTag">An entity tag represented as a string used to initialize the new instance.</param>
  public RangeConditionHeaderValue(string entityTag);

  /// <summary>Determines whether the specified `System.Object` is equal to the current `System.Net.Http.Headers.RangeConditionHeaderValue` object.</summary>
  /// <param name="obj">The object to compare with the current object.</param>
  /// <returns>`true` if the specified `System.Object` is equal to the current object; otherwise, `false`.</returns>
  public bool Equals(object obj);

  /// <summary>Serves as a hash function for an `System.Net.Http.Headers.RangeConditionHeaderValue` object.</summary>
  /// <returns>A hash code for the current object.</returns>
  public int GetHashCode();

  /// <summary>Converts a string to an `System.Net.Http.Headers.RangeConditionHeaderValue` instance.</summary>
  /// <param name="input">A string that represents range condition header value information.</param>
  /// <exception cref="T:System.ArgumentNullException">`input` is a `null` reference.</exception>
  /// <exception cref="T:System.FormatException">`input` is not valid range Condition header value information.</exception>
  /// <returns>A `System.Net.Http.Headers.RangeConditionHeaderValue` instance.</returns>
  public static RangeConditionHeaderValue Parse(string input);

  /// <summary>Returns a string that represents the current `System.Net.Http.Headers.RangeConditionHeaderValue` object.</summary>
  /// <returns>A string that represents the current object.</returns>
  public string ToString();

  /// <summary>Determines whether a string is valid `System.Net.Http.Headers.RangeConditionHeaderValue` information.</summary>
  /// <param name="input">The string to validate.</param>
  /// <param name="parsedValue">The `System.Net.Http.Headers.RangeConditionHeaderValue` version of the string.</param>
  /// <returns>`true` if `input` is valid `System.Net.Http.Headers.RangeConditionHeaderValue` information; otherwise, `false`.</returns>
  public static bool TryParse(string input, out RangeConditionHeaderValue parsedValue);
}

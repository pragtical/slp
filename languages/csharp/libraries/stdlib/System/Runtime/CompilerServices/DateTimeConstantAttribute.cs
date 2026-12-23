using System.Runtime.CompilerServices;

/// <summary>Persists an 8-byte `System.DateTime` constant for a field or parameter.</summary>
public class DateTimeConstantAttribute : CustomConstantAttribute {

  /// <summary>Gets the number of 100-nanosecond ticks that represent the date and time of this instance.</summary>
  /// <returns>The number of 100-nanosecond ticks that represent the date and time of this instance.</returns>
  public object Value { get; }

  /// <summary>Initializes a new instance of the `DateTimeConstantAttribute` class with the number of 100-nanosecond ticks that represent the date and time of this instance.</summary>
  /// <param name="ticks">The number of 100-nanosecond ticks that represent the date and time of this instance.</param>
  public DateTimeConstantAttribute(long ticks);
}

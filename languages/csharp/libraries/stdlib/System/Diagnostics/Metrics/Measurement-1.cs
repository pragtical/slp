using System.Diagnostics.Metrics;

/// <summary>Stores one observed metrics value and its associated tags. This type is used by an Observable instrument's Observe() method when reporting current measurements.</summary>
public struct Measurement<T> {

  /// <summary>Gets the measurement tags list.</summary>
  public ReadOnlySpan<KeyValuePair<string,object>> Tags { get; }

  /// <summary>Gets the measurement value.</summary>
  public T Value { get; }

  /// <summary>Initializes a new instance of `System.Diagnostics.Metrics.Measurement` using the specified value.</summary>
  /// <param name="value">The measurement value.</param>
  public Measurement(T value);

  /// <summary>Initializes a new instance of `System.Diagnostics.Metrics.Measurement` using the specified value and list of tags.</summary>
  /// <param name="value">The measurement value.</param>
  /// <param name="tags">The list of tags associated with the measurement.</param>
  public Measurement(T value, IEnumerable<KeyValuePair<string,object>> tags);

  /// <summary>Initializes a new instance of `System.Diagnostics.Metrics.Measurement` using the specified value and list of tags.</summary>
  /// <param name="value">The measurement value.</param>
  /// <param name="tags">The list of tags associated with the measurement.</param>
  public Measurement(T value, params KeyValuePair<string,object>[] tags);

  /// <summary>Initializes a new instance of `System.Diagnostics.Metrics.Measurement` using the specified value and list of tags.</summary>
  /// <param name="value">The measurement value.</param>
  /// <param name="tags">The list of tags associated with the measurement.</param>
  public Measurement(T value, ReadOnlySpan<KeyValuePair<string,object>> tags);

  /// <summary>Initializes a new instance of the Measurement with the provided `value` and a `System.Diagnostics.TagList` containing zero or more associated `tags`.</summary>
  /// <param name="value">The value of the measurement.</param>
  /// <param name="tags">A `System.Diagnostics.TagList` containing the `System.Collections.Generic.KeyValuePair` tags associated with the measurement.</param>
  public Measurement(T value, in TagList tags);
}

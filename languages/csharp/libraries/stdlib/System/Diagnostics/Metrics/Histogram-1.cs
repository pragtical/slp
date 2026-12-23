using System.Diagnostics.Metrics;

/// <summary>Represents a metrics instrument that can be used to report arbitrary values that are likely to be statistically meaningful, for example, the request duration. Call `System.Diagnostics.Metrics.Meter.CreateHistogram(System.String,System.String,System.String)` to create a Histogram object.</summary>
public class Histogram<T> : Instrument<T> {

  /// <summary>Records a measurement value.</summary>
  /// <param name="value">The measurement value.</param>
  public void Record(T value);

  /// <summary>Records a measurement value.</summary>
  /// <param name="value">The measurement value.</param>
  /// <param name="tag">A key-value pair tag associated with the measurement.</param>
  public void Record(T value, KeyValuePair<string,object> tag);

  /// <summary>Records a measurement value.</summary>
  /// <param name="value">The measurement value.</param>
  /// <param name="tag1">A first key-value pair tag associated with the measurement.</param>
  /// <param name="tag2">A second key-value pair tag associated with the measurement.</param>
  public void Record(T value, KeyValuePair<string,object> tag1, KeyValuePair<string,object> tag2);

  /// <summary>Records a measurement value.</summary>
  /// <param name="value">The measurement value.</param>
  /// <param name="tag1">A first key-value pair tag associated with the measurement.</param>
  /// <param name="tag2">A second key-value pair tag associated with the measurement.</param>
  /// <param name="tag3">A third key-value pair tag associated with the measurement.</param>
  public void Record(T value, KeyValuePair<string,object> tag1, KeyValuePair<string,object> tag2, KeyValuePair<string,object> tag3);

  /// <summary>Records a measurement value.</summary>
  /// <param name="value">The measurement value.</param>
  /// <param name="tagList">The tags associated with the measurement.</param>
  public void Record(T value, in TagList tagList);

  /// <summary>Records a measurement value.</summary>
  /// <param name="value">The measurement value.</param>
  /// <param name="tags">A span of key-value pair tags associated with the measurement.</param>
  public void Record(T value, ReadOnlySpan<KeyValuePair<string,object>> tags);

  /// <summary>Records a measurement value.</summary>
  /// <param name="value">The measurement value.</param>
  /// <param name="tags">A list of key-value pair tags associated with the measurement.</param>
  public void Record(T value, params KeyValuePair<string,object>[] tags);
}

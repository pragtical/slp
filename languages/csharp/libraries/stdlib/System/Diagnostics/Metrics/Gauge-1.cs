using System.Diagnostics.Metrics;

/// <summary>The Gauge is an instrument used to record non-additive values whenever changes occur. For example, record the room background noise level value when changes occur.</summary>
public class Gauge<T> : Instrument<T> {

  /// <summary>Record the Gauge current value.</summary>
  /// <param name="value">The Gauge current value.</param>
  public void Record(T value);

  /// <summary>Record the Gauge current value.</summary>
  /// <param name="value">The Gauge current value.</param>
  /// <param name="tag">A key-value pair tag associated with the measurement.</param>
  public void Record(T value, KeyValuePair<string,object> tag);

  /// <summary>Record the Gauge current value.</summary>
  /// <param name="value">The Gauge current value.</param>
  /// <param name="tag1">A first key-value pair tag associated with the measurement.</param>
  /// <param name="tag2">A second key-value pair tag associated with the measurement.</param>
  public void Record(T value, KeyValuePair<string,object> tag1, KeyValuePair<string,object> tag2);

  /// <summary>Record the Gauge current value.</summary>
  /// <param name="value">The Gauge current value.</param>
  /// <param name="tag1">A first key-value pair tag associated with the measurement.</param>
  /// <param name="tag2">A second key-value pair tag associated with the measurement.</param>
  /// <param name="tag3">A third key-value pair tag associated with the measurement.</param>
  public void Record(T value, KeyValuePair<string,object> tag1, KeyValuePair<string,object> tag2, KeyValuePair<string,object> tag3);

  /// <summary>Record the Gauge current value.</summary>
  /// <param name="value">The Gauge current value.</param>
  /// <param name="tags">A span of key-value pair tags associated with the measurement.</param>
  public void Record(T value, ReadOnlySpan<KeyValuePair<string,object>> tags);

  /// <summary>Record the Gauge current value.</summary>
  /// <param name="value">The Gauge current value.</param>
  /// <param name="tags">A list of key-value pair tags associated with the measurement.</param>
  public void Record(T value, params KeyValuePair<string,object>[] tags);

  /// <summary>Record the Gauge current value.</summary>
  /// <param name="value">The Gauge current value.</param>
  /// <param name="tagList">A `System.Diagnostics.TagList` of tags associated with the measurement.</param>
  public void Record(T value, in TagList tagList);
}

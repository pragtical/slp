using System.Diagnostics.Metrics;

/// <summary>Represents an instrument that supports adding non-negative values. For example, you might call `counter.Add(1)` each time a request is processed to track the total number of requests. Most metric viewers display counters using a rate (requests/sec), by default, but can also display a cumulative total.</summary>
public class Counter<T> : Instrument<T> {

  /// <summary>Records the increment value of the measurement.</summary>
  /// <param name="delta">The increment measurement.</param>
  public void Add(T delta);

  /// <summary>Records the increment value of the measurement.</summary>
  /// <param name="delta">The increment measurement.</param>
  /// <param name="tag">A key-value pair tag associated with the measurement.</param>
  public void Add(T delta, KeyValuePair<string,object> tag);

  /// <summary>Records the increment value of the measurement.</summary>
  /// <param name="delta">The increment measurement.</param>
  /// <param name="tag1">A first key-value pair tag associated with the measurement.</param>
  /// <param name="tag2">A second key-value pair tag associated with the measurement.</param>
  public void Add(T delta, KeyValuePair<string,object> tag1, KeyValuePair<string,object> tag2);

  /// <summary>Records the increment value of the measurement.</summary>
  /// <param name="delta">The increment measurement.</param>
  /// <param name="tag1">A first key-value pair tag associated with the measurement.</param>
  /// <param name="tag2">A second key-value pair tag associated with the measurement.</param>
  /// <param name="tag3">A third key-value pair tag associated with the measurement.</param>
  public void Add(T delta, KeyValuePair<string,object> tag1, KeyValuePair<string,object> tag2, KeyValuePair<string,object> tag3);

  /// <summary>Records the increment value of the measurement.</summary>
  /// <param name="delta">The increment measurement.</param>
  /// <param name="tags">A span of key-value pair tags associated with the measurement.</param>
  public void Add(T delta, ReadOnlySpan<KeyValuePair<string,object>> tags);

  /// <summary>Records the increment value of the measurement.</summary>
  /// <param name="delta">The increment measurement.</param>
  /// <param name="tags">A list of key-value pair tags associated with the measurement.</param>
  public void Add(T delta, params KeyValuePair<string,object>[] tags);

  /// <summary>Adds the increment value of the measurement.</summary>
  /// <param name="delta">The measurement value.</param>
  /// <param name="tagList">The tags associated with the measurement.</param>
  public void Add(T delta, in TagList tagList);
}

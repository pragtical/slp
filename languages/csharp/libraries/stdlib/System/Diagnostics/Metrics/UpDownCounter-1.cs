using System.Diagnostics.Metrics;

/// <summary>An instrument that supports reporting positive or negative metric values. UpDownCounter may be used in scenarios like reporting the change in active requests or queue size.</summary>
public class UpDownCounter<T> : Instrument<T> {

  /// <summary>Records the delta value of the measurement. The delta can be positive, negative, or zero.</summary>
  /// <param name="delta">The amount to be added, which can be positive, negative, or zero.</param>
  public void Add(T delta);

  /// <summary>Records the delta value of the measurement. The delta can be positive, negative, or zero.</summary>
  /// <param name="delta">The amount to be added, which can be positive, negative, or zero.</param>
  /// <param name="tag">A key-value pair tag associated with the measurement.</param>
  public void Add(T delta, KeyValuePair<string,object> tag);

  /// <summary>Records the delta value of the measurement. The delta can be positive, negative, or zero.</summary>
  /// <param name="delta">The amount to be added, which can be positive, negative, or zero.</param>
  /// <param name="tag1">A first key-value pair tag associated with the measurement.</param>
  /// <param name="tag2">A second key-value pair tag associated with the measurement.</param>
  public void Add(T delta, KeyValuePair<string,object> tag1, KeyValuePair<string,object> tag2);

  /// <summary>Records the delta value of the measurement. The delta can be positive, negative, or zero.</summary>
  /// <param name="delta">The amount to be added, which can be positive, negative, or zero.</param>
  /// <param name="tag1">A first key-value pair tag associated with the measurement.</param>
  /// <param name="tag2">A second key-value pair tag associated with the measurement.</param>
  /// <param name="tag3">A third key-value pair tag associated with the measurement.</param>
  public void Add(T delta, KeyValuePair<string,object> tag1, KeyValuePair<string,object> tag2, KeyValuePair<string,object> tag3);

  /// <summary>Records the delta value of the measurement. The delta can be positive, negative, or zero.</summary>
  /// <param name="delta">The amount to be added, which can be positive, negative, or zero.</param>
  /// <param name="tags">A span of key-value pair tags associated with the measurement.</param>
  public void Add(T delta, ReadOnlySpan<KeyValuePair<string,object>> tags);

  /// <summary>Records the delta value of the measurement. The delta can be positive, negative, or zero.</summary>
  /// <param name="delta">The amount to be added, which can be positive, negative, or zero.</param>
  /// <param name="tags">A list of key-value pair tags associated with the measurement.</param>
  public void Add(T delta, params KeyValuePair<string,object>[] tags);

  /// <summary>Records the delta value of the measurement. The delta can be positive, negative, or zero.</summary>
  /// <param name="delta">The amount to be added, which can be positive, negative, or zero.</param>
  /// <param name="tagList">A `System.Diagnostics.TagList` of tags associated with the measurement.</param>
  public void Add(T delta, in TagList tagList);
}

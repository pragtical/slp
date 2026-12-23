using System.Diagnostics.Tracing;

/// <summary>Provides the ability to collect statistics for very frequent events through the `System.Diagnostics.Tracing.EventSource` class.</summary>
public class EventCounter : DiagnosticCounter {

  /// <summary>Initializes a new instance of the `System.Diagnostics.Tracing.EventCounter` class.</summary>
  /// <param name="name">The event counter name.</param>
  /// <param name="eventSource">The event source.</param>
  /// <exception cref="T:System.ArgumentNullException">`name` is `null`. -or- `eventSource` is `null`.</exception>
  public EventCounter(string name, EventSource eventSource);

  /// <summary>Returns a string representation of the current event counter instance.</summary>
  /// <returns>The name, count and mean of the current event counter.</returns>
  public string ToString();

  /// <summary>Writes the metric if performance counters are on.</summary>
  /// <param name="value">The value to be written.</param>
  public void WriteMetric(double value);

  /// <summary>Writes the metric if performance counters are on.</summary>
  /// <param name="value">The value to be written.</param>
  public void WriteMetric(float value);
}

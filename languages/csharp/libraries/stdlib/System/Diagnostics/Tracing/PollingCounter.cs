using System.Diagnostics.Tracing;

/// <summary>Provides a variant of `System.Diagnostics.Tracing.EventCounter` that collects and calculates similar statistics as `System.Diagnostics.Tracing.EventCounter`.</summary>
public class PollingCounter : DiagnosticCounter {

  /// <summary>Initializes a new instance of the `System.Diagnostics.Tracing.PollingCounter` class.</summary>
  /// <param name="name">The name for this `System.Diagnostics.Tracing.PollingCounter` instance.</param>
  /// <param name="eventSource">The event source.</param>
  /// <param name="metricProvider">A method that will be used to poll the value.</param>
  public PollingCounter(string name, EventSource eventSource, Func<double> metricProvider);

  /// <summary>Returns a string representation of the current polling counter instance.</summary>
  /// <returns>The name and mean of the current polling counter.</returns>
  public string ToString();
}

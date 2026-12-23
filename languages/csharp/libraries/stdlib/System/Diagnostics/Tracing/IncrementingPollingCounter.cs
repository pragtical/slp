using System.Diagnostics.Tracing;

/// <summary>Provides a variant of `System.Diagnostics.Tracing.EventCounter` for variables that are ever-increasing, such as the number of exceptions in the runtime.</summary>
public class IncrementingPollingCounter : DiagnosticCounter {

  /// <summary>Gets or sets rate at which this metric should be displayed as.</summary>
  /// <returns>The rate at which this metric should be displayed.</returns>
  public TimeSpan DisplayRateTimeScale { get; set; }

  /// <summary>Initializes a new instance of the `System.Diagnostics.Tracing.IncrementingPollingCounter` class.</summary>
  /// <param name="name">The name for this `System.Diagnostics.Tracing.IncrementingPollingCounter` instance.</param>
  /// <param name="eventSource">The event source this instance is a part of.</param>
  /// <param name="totalValueProvider">A method that will be used to poll the value.</param>
  public IncrementingPollingCounter(string name, EventSource eventSource, Func<double> totalValueProvider);

  /// <summary>Returns a string representation of the current incrementing polling counter instance.</summary>
  /// <returns>The name and increment of the current incrementing polling counter.</returns>
  public string ToString();
}

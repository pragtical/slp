using System.Diagnostics.Tracing;

/// <summary>Provides a variant of `System.Diagnostics.Tracing.EventCounter` for variables that are ever-increasing, such as the number of exceptions in the runtime.</summary>
public class IncrementingEventCounter : DiagnosticCounter {

  /// <summary>Gets or sets the rate at which this metric should be displayed as.</summary>
  /// <returns>Gets or sets the rate at which this metric should be displayed.</returns>
  public TimeSpan DisplayRateTimeScale { get; set; }

  /// <summary>Initializes a new instance of the `System.Diagnostics.Tracing.IncrementingEventCounter` class.</summary>
  /// <param name="name">The name for this `System.Diagnostics.Tracing.IncrementingEventCounter` instance.</param>
  /// <param name="eventSource">The event source.</param>
  public IncrementingEventCounter(string name, EventSource eventSource);

  /// <summary>Adds a value to a running total that will be published by the counter at the next timer interval.</summary>
  /// <param name="increment">The value to increment the running total by.</param>
  public void Increment(double increment = 1);

  /// <summary>Returns a string representation of the current incrementing event counter instance.</summary>
  /// <returns>The name and increment of the current incrementing event counter.</returns>
  public string ToString();
}

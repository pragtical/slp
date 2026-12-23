using System.Diagnostics.Tracing;

/// <summary>`System.Diagnostics.Tracing.DiagnosticCounter` is an abstract class that serves as the parent class for various Counter* classes, namely `System.Diagnostics.Tracing.EventCounter`, `System.Diagnostics.Tracing.PollingCounter`, `System.Diagnostics.Tracing.IncrementingEventCounter`, and `System.Diagnostics.Tracing.IncrementingPollingCounter`.</summary>
public class DiagnosticCounter {

  /// <summary>Gets or sets the display name of the counter.</summary>
  /// <returns>The display name of the counter.</returns>
  public string DisplayName { get; set; }

  /// <summary>Gets or sets the display units of the counter.</summary>
  /// <returns>The display units of the counter.</returns>
  public string DisplayUnits { get; set; }

  /// <summary>Gets the EventSource that this counter is attached to.</summary>
  /// <returns>The EventSource that this counter is attached to.</returns>
  public EventSource EventSource { get; }

  /// <summary>Gets the name of this counter.</summary>
  /// <returns>The name of this counter.</returns>
  public string Name { get; }

  /// <summary>Adds key-value metadata to the counter that will be included as a part of the payload.</summary>
  /// <param name="key">The metadata key.</param>
  /// <param name="value">The metadata value.</param>
  public void AddMetadata(string key, string value);

  /// <summary>Removes the counter from the set that the `System.Diagnostics.Tracing.EventSource` will report on.</summary>
  public void Dispose();
}

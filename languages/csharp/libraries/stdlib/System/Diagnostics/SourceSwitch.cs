using System.Diagnostics;

/// <summary>Provides a multilevel switch to control tracing and debug output without recompiling your code.</summary>
public class SourceSwitch : Switch {

  /// <summary>Gets or sets the level of the switch.</summary>
  /// <returns>One of the `System.Diagnostics.SourceLevels` values that represents the event level of the switch.</returns>
  public SourceLevels Level { get; set; }

  /// <summary>Initializes a new instance of the `System.Diagnostics.SourceSwitch` class, specifying the name of the source.</summary>
  /// <param name="name">The name of the source.</param>
  public SourceSwitch(string name);

  /// <summary>Initializes a new instance of the `System.Diagnostics.SourceSwitch` class, specifying the display name and the default value for the source switch.</summary>
  /// <param name="displayName">The name of the source switch.</param>
  /// <param name="defaultSwitchValue">The default value for the switch.</param>
  public SourceSwitch(string displayName, string defaultSwitchValue);

  /// <summary>Determines if trace listeners should be called, based on the trace event type.</summary>
  /// <param name="eventType">One of the `System.Diagnostics.TraceEventType` values.</param>
  /// <returns>`true` if the trace listeners should be called; otherwise, `false`.</returns>
  public bool ShouldTrace(TraceEventType eventType);
}

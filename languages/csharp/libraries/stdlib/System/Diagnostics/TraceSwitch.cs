using System.Diagnostics;

/// <summary>Provides a multilevel switch to control tracing and debug output without recompiling your code.</summary>
public class TraceSwitch : Switch {

  /// <summary>Gets or sets the trace level that determines the messages the switch allows.</summary>
  /// <exception cref="T:System.ArgumentException">`System.Diagnostics.TraceSwitch.Level` is set to a value that is not one of the `System.Diagnostics.TraceLevel` values.</exception>
  /// <returns>One of the `System.Diagnostics.TraceLevel` values that specifies the level of messages that are allowed by the switch.</returns>
  public TraceLevel Level { get; set; }

  /// <summary>Gets a value indicating whether the switch allows error-handling messages.</summary>
  /// <returns>`true` if the `System.Diagnostics.TraceSwitch.Level` property is set to `System.Diagnostics.TraceLevel.Error`, `System.Diagnostics.TraceLevel.Warning`, `System.Diagnostics.TraceLevel.Info`, or `System.Diagnostics.TraceLevel.Verbose`; otherwise, `false`.</returns>
  public bool TraceError { get; }

  /// <summary>Gets a value indicating whether the switch allows informational messages.</summary>
  /// <returns>`true` if the `System.Diagnostics.TraceSwitch.Level` property is set to `System.Diagnostics.TraceLevel.Info` or `System.Diagnostics.TraceLevel.Verbose`; otherwise, `false`.</returns>
  public bool TraceInfo { get; }

  /// <summary>Gets a value indicating whether the switch allows all messages.</summary>
  /// <returns>`true` if the `System.Diagnostics.TraceSwitch.Level` property is set to `System.Diagnostics.TraceLevel.Verbose`; otherwise, `false`.</returns>
  public bool TraceVerbose { get; }

  /// <summary>Gets a value indicating whether the switch allows warning messages.</summary>
  /// <returns>`true` if the `System.Diagnostics.TraceSwitch.Level` property is set to `System.Diagnostics.TraceLevel.Warning`, `System.Diagnostics.TraceLevel.Info`, or `System.Diagnostics.TraceLevel.Verbose`; otherwise, `false`.</returns>
  public bool TraceWarning { get; }

  /// <summary>Initializes a new instance of the `System.Diagnostics.TraceSwitch` class, using the specified display name and description.</summary>
  /// <param name="displayName">The name to display on a user interface.</param>
  /// <param name="description">The description of the switch.</param>
  public TraceSwitch(string displayName, string description);

  /// <summary>Initializes a new instance of the `System.Diagnostics.TraceSwitch` class, using the specified display name, description, and default value for the switch.</summary>
  /// <param name="displayName">The name to display on a user interface.</param>
  /// <param name="description">The description of the switch.</param>
  /// <param name="defaultSwitchValue">The default value of the switch.</param>
  public TraceSwitch(string displayName, string description, string defaultSwitchValue);
}

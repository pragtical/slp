using System.Diagnostics;

/// <summary>Specifies what messages to output for the `System.Diagnostics.Debug`, `System.Diagnostics.Trace` and `System.Diagnostics.TraceSwitch` classes.</summary>
public enum TraceLevel {

  /// <summary>Output no tracing and debugging messages.</summary>
  Off,

  /// <summary>Output error-handling messages.</summary>
  Error,

  /// <summary>Output warnings and error-handling messages.</summary>
  Warning,

  /// <summary>Output informational messages, warnings, and error-handling messages.</summary>
  Info,

  /// <summary>Output all debugging and tracing messages.</summary>
  Verbose,
}

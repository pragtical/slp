using System.Diagnostics;

/// <summary>Identifies the type of event that has caused the trace.</summary>
public enum TraceEventType {

  /// <summary>Fatal error or application crash.</summary>
  Critical,

  /// <summary>Recoverable error.</summary>
  Error,

  /// <summary>Noncritical problem.</summary>
  Warning,

  /// <summary>Informational message.</summary>
  Information,

  /// <summary>Debugging trace.</summary>
  Verbose,

  /// <summary>Starting of a logical operation.</summary>
  Start,

  /// <summary>Stopping of a logical operation.</summary>
  Stop,

  /// <summary>Suspension of a logical operation.</summary>
  Suspend,

  /// <summary>Resumption of a logical operation.</summary>
  Resume,

  /// <summary>Changing of correlation identity.</summary>
  Transfer,
}

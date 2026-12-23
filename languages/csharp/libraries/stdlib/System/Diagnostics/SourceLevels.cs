using System.Diagnostics;

/// <summary>Specifies the levels of trace messages filtered by the source switch and event type filter.</summary>
public enum SourceLevels {

  /// <summary>Allows all events through.</summary>
  All,

  /// <summary>Does not allow any events through.</summary>
  Off,

  /// <summary>Allows only `System.Diagnostics.TraceEventType.Critical` events through.</summary>
  Critical,

  /// <summary>Allows `System.Diagnostics.TraceEventType.Critical` and `System.Diagnostics.TraceEventType.Error` events through.</summary>
  Error,

  /// <summary>Allows `System.Diagnostics.TraceEventType.Critical`, `System.Diagnostics.TraceEventType.Error`, and `System.Diagnostics.TraceEventType.Warning` events through.</summary>
  Warning,

  /// <summary>Allows `System.Diagnostics.TraceEventType.Critical`, `System.Diagnostics.TraceEventType.Error`, `System.Diagnostics.TraceEventType.Warning`, and `System.Diagnostics.TraceEventType.Information` events through.</summary>
  Information,

  /// <summary>Allows `System.Diagnostics.TraceEventType.Critical`, `System.Diagnostics.TraceEventType.Error`, `System.Diagnostics.TraceEventType.Warning`, `System.Diagnostics.TraceEventType.Information`, and `System.Diagnostics.TraceEventType.Verbose` events through.</summary>
  Verbose,

  /// <summary>Allows the `System.Diagnostics.TraceEventType.Stop`, `System.Diagnostics.TraceEventType.Start`, `System.Diagnostics.TraceEventType.Suspend`, `System.Diagnostics.TraceEventType.Transfer`, and `System.Diagnostics.TraceEventType.Resume` events through.</summary>
  ActivityTracing,
}

using System.Diagnostics;

/// <summary>Provides data for the `System.Diagnostics.TraceSource.Initializing` event.</summary>
public class InitializingTraceSourceEventArgs : EventArgs {

  /// <summary>Gets the trace source that is being initialized.</summary>
  public TraceSource TraceSource { get; }

  /// <summary>Gets or sets a value indicating whether the trace source was initialized from configuration.</summary>
  public bool WasInitialized { get; set; }

  /// <summary>Initializes a new instance of the `System.Diagnostics.InitializingTraceSourceEventArgs` class.</summary>
  /// <param name="traceSource">The trace source that is being initialized.</param>
  public InitializingTraceSourceEventArgs(TraceSource traceSource);
}

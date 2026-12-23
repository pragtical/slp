using System.Diagnostics;

/// <summary>Indicates whether a listener should trace a message based on the source of a trace.</summary>
public class SourceFilter : TraceFilter {

  /// <summary>Gets or sets the name of the trace source.</summary>
  /// <exception cref="T:System.ArgumentNullException">The value is `null`.</exception>
  /// <returns>The name of the trace source.</returns>
  public string Source { get; set; }

  /// <summary>Initializes a new instance of the `System.Diagnostics.SourceFilter` class, specifying the name of the trace source.</summary>
  /// <param name="source">The name of the trace source.</param>
  public SourceFilter(string source);

  /// <summary>Determines whether the trace listener should trace the event.</summary>
  /// <param name="cache">An object that represents the information cache for the trace event.</param>
  /// <param name="source">The name of the source.</param>
  /// <param name="eventType">One of the enumeration values that identifies the event type.</param>
  /// <param name="id">A trace identifier number.</param>
  /// <param name="formatOrMessage">The format to use for writing an array of arguments or a message to write.</param>
  /// <param name="args">An array of argument objects.</param>
  /// <param name="data1">A trace data object.</param>
  /// <param name="data">An array of trace data objects.</param>
  /// <exception cref="T:System.ArgumentNullException">`source` is `null`.</exception>
  /// <returns>`true` if the trace should be produced; otherwise, `false`.</returns>
  public bool ShouldTrace(TraceEventCache cache, string source, TraceEventType eventType, int id, string formatOrMessage, object[] args, object data1, object[] data);
}

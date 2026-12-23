using System.Diagnostics;

/// <summary>Indicates whether a listener should trace based on the event type.</summary>
public class EventTypeFilter : TraceFilter {

  /// <summary>Gets or sets the event type of the messages to trace.</summary>
  /// <returns>A bitwise combination of the `System.Diagnostics.SourceLevels` values.</returns>
  public SourceLevels EventType { get; set; }

  /// <summary>Initializes a new instance of the `System.Diagnostics.EventTypeFilter` class.</summary>
  /// <param name="level">A bitwise combination of the `System.Diagnostics.SourceLevels` values that specifies the event type of the messages to trace.</param>
  public EventTypeFilter(SourceLevels level);

  /// <summary>Determines whether the trace listener should trace the event.</summary>
  /// <param name="cache">A `System.Diagnostics.TraceEventCache` that represents the information cache for the trace event.</param>
  /// <param name="source">The name of the source.</param>
  /// <param name="eventType">One of the `System.Diagnostics.TraceEventType` values.</param>
  /// <param name="id">A trace identifier number.</param>
  /// <param name="formatOrMessage">The format to use for writing an array of arguments, or a message to write.</param>
  /// <param name="args">An array of argument objects.</param>
  /// <param name="data1">A trace data object.</param>
  /// <param name="data">An array of trace data objects.</param>
  /// <returns>`true` if the trace should be produced; otherwise, `false`.</returns>
  public bool ShouldTrace(TraceEventCache cache, string source, TraceEventType eventType, int id, string formatOrMessage, object[] args, object data1, object[] data);
}

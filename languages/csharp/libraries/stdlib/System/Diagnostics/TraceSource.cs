using System.Diagnostics;

/// <summary>Provides a set of methods and properties that enable applications to trace the execution of code and associate trace messages with their source.</summary>
public class TraceSource {

  /// <summary>Gets the custom switch attributes defined in the application configuration file.</summary>
  /// <returns>A `System.Collections.Specialized.StringDictionary` containing the custom attributes for the trace switch.</returns>
  public StringDictionary Attributes { get; }

  /// <summary>Gets the default level assigned in the constructor.</summary>
  public SourceLevels DefaultLevel { get; }

  /// <summary>Gets the collection of trace listeners for the trace source.</summary>
  /// <returns>A `System.Diagnostics.TraceListenerCollection` that contains the active trace listeners associated with the source.</returns>
  public TraceListenerCollection Listeners { get; }

  /// <summary>Gets the name of the trace source.</summary>
  /// <returns>The name of the trace source.</returns>
  public string Name { get; }

  /// <summary>Gets or sets the source switch value.</summary>
  /// <exception cref="T:System.ArgumentNullException">`System.Diagnostics.TraceSource.Switch` is set to `null`.</exception>
  /// <returns>A `System.Diagnostics.SourceSwitch` object representing the source switch value.</returns>
  public SourceSwitch Switch { get; set; }

  /// <summary>Occurs when a `System.Diagnostics.TraceSource` needs to be initialized.</summary>
  public static event EventHandler<InitializingTraceSourceEventArgs> Initializing;

  /// <summary>Initializes a new instance of the `System.Diagnostics.TraceSource` class, using the specified name for the source.</summary>
  /// <param name="name">The name of the source (typically, the name of the application).</param>
  /// <exception cref="T:System.ArgumentNullException">`name` is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">`name` is an empty string ("").</exception>
  public TraceSource(string name);

  /// <summary>Initializes a new instance of the `System.Diagnostics.TraceSource` class, using the specified name for the source and the default source level at which tracing is to occur.</summary>
  /// <param name="name">The name of the source, typically the name of the application.</param>
  /// <param name="defaultLevel">A bitwise combination of the enumeration values that specifies the default source level at which to trace.</param>
  /// <exception cref="T:System.ArgumentNullException">`name` is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">`name` is an empty string ("").</exception>
  public TraceSource(string name, SourceLevels defaultLevel);

  /// <summary>Closes all the trace listeners in the trace listener collection.</summary>
  public void Close();

  /// <summary>Flushes all the trace listeners in the trace listener collection.</summary>
  /// <exception cref="T:System.ObjectDisposedException">An attempt was made to trace an event during finalization.</exception>
  public void Flush();

  /// <summary>Writes trace data to the trace listeners in the `System.Diagnostics.TraceSource.Listeners` collection using the specified event type, event identifier, and trace data.</summary>
  /// <param name="eventType">One of the enumeration values that specifies the event type of the trace data.</param>
  /// <param name="id">A numeric identifier for the event.</param>
  /// <param name="data">The trace data.</param>
  /// <exception cref="T:System.ObjectDisposedException">An attempt was made to trace an event during finalization.</exception>
  public void TraceData(TraceEventType eventType, int id, object data);

  /// <summary>Writes trace data to the trace listeners in the `System.Diagnostics.TraceSource.Listeners` collection using the specified event type, event identifier, and trace data array.</summary>
  /// <param name="eventType">One of the enumeration values that specifies the event type of the trace data.</param>
  /// <param name="id">A numeric identifier for the event.</param>
  /// <param name="data">An object array containing the trace data.</param>
  /// <exception cref="T:System.ObjectDisposedException">An attempt was made to trace an event during finalization.</exception>
  public void TraceData(TraceEventType eventType, int id, params object[] data);

  /// <summary>Writes a trace event message to the trace listeners in the `System.Diagnostics.TraceSource.Listeners` collection using the specified event type and event identifier.</summary>
  /// <param name="eventType">One of the enumeration values that specifies the event type of the trace data.</param>
  /// <param name="id">A numeric identifier for the event.</param>
  /// <exception cref="T:System.ObjectDisposedException">An attempt was made to trace an event during finalization.</exception>
  public void TraceEvent(TraceEventType eventType, int id);

  /// <summary>Writes a trace event message to the trace listeners in the `System.Diagnostics.TraceSource.Listeners` collection using the specified event type, event identifier, and message.</summary>
  /// <param name="eventType">One of the enumeration values that specifies the event type of the trace data.</param>
  /// <param name="id">A numeric identifier for the event.</param>
  /// <param name="message">The trace message to write.</param>
  /// <exception cref="T:System.ObjectDisposedException">An attempt was made to trace an event during finalization.</exception>
  public void TraceEvent(TraceEventType eventType, int id, string message);

  /// <summary>Writes a trace event to the trace listeners in the `System.Diagnostics.TraceSource.Listeners` collection using the specified event type, event identifier, and argument array and format.</summary>
  /// <param name="eventType">One of the enumeration values that specifies the event type of the trace data.</param>
  /// <param name="id">A numeric identifier for the event.</param>
  /// <param name="format">A composite format string that contains text intermixed with zero or more format items, which correspond to objects in the `args` array.</param>
  /// <param name="args">An `object` array containing zero or more objects to format.</param>
  /// <exception cref="T:System.ArgumentNullException">`format` is `null`.</exception>
  /// <exception cref="T:System.FormatException">`format` is invalid. -or- The number that indicates an argument to format is less than zero, or greater than or equal to the number of specified objects to format.</exception>
  /// <exception cref="T:System.ObjectDisposedException">An attempt was made to trace an event during finalization.</exception>
  public void TraceEvent(TraceEventType eventType, int id, string format, params object[] args);

  /// <summary>Writes an informational message to the trace listeners in the `System.Diagnostics.TraceSource.Listeners` collection using the specified message.</summary>
  /// <param name="message">The informative message to write.</param>
  /// <exception cref="T:System.ObjectDisposedException">An attempt was made to trace an event during finalization.</exception>
  public void TraceInformation(string message);

  /// <summary>Writes an informational message to the trace listeners in the `System.Diagnostics.TraceSource.Listeners` collection using the specified object array and formatting information.</summary>
  /// <param name="format">A composite format string that contains text intermixed with zero or more format items, which correspond to objects in the `args` array.</param>
  /// <param name="args">An array containing zero or more objects to format.</param>
  /// <exception cref="T:System.ArgumentNullException">`format` is `null`.</exception>
  /// <exception cref="T:System.FormatException">`format` is invalid. -or- The number that indicates an argument to format is less than zero, or greater than or equal to the number of specified objects to format.</exception>
  /// <exception cref="T:System.ObjectDisposedException">An attempt was made to trace an event during finalization.</exception>
  public void TraceInformation(string format, params object[] args);

  /// <summary>Writes a trace transfer message to the trace listeners in the `System.Diagnostics.TraceSource.Listeners` collection using the specified numeric identifier, message, and related activity identifier.</summary>
  /// <param name="id">A numeric identifier for the event.</param>
  /// <param name="message">The trace message to write.</param>
  /// <param name="relatedActivityId">A structure that identifies the related activity.</param>
  public void TraceTransfer(int id, string message, Guid relatedActivityId);
}

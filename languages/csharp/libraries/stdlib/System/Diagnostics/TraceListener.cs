using System.Diagnostics;

/// <summary>Provides the `abstract` base class for the listeners who monitor trace and debug output.</summary>
public class TraceListener : MarshalByRefObject {

  /// <summary>Gets the custom trace listener attributes defined in the application configuration file.</summary>
  /// <returns>A `System.Collections.Specialized.StringDictionary` containing the custom attributes for the trace listener.</returns>
  public StringDictionary Attributes { get; }

  /// <summary>Gets or sets the trace filter for the trace listener.</summary>
  /// <returns>An object derived from the `System.Diagnostics.TraceFilter` base class.</returns>
  public TraceFilter Filter { get; set; }

  /// <summary>Gets or sets the indent level.</summary>
  /// <returns>The indent level. The default is zero.</returns>
  public int IndentLevel { get; set; }

  /// <summary>Gets or sets the number of spaces in an indent.</summary>
  /// <exception cref="T:System.ArgumentOutOfRangeException">Set operation failed because the value is less than zero.</exception>
  /// <returns>The number of spaces in an indent. The default is four spaces.</returns>
  public int IndentSize { get; set; }

  /// <summary>Gets a value indicating whether the trace listener is thread safe.</summary>
  /// <returns>`true` if the trace listener is thread safe; otherwise, `false`. The default is `false`.</returns>
  public bool IsThreadSafe { get; }

  /// <summary>Gets or sets a name for this `System.Diagnostics.TraceListener`.</summary>
  /// <returns>A name for this `System.Diagnostics.TraceListener`. The default is an empty string ("").</returns>
  public string Name { get; set; }

  /// <summary>Gets or sets the trace output options.</summary>
  /// <exception cref="T:System.ArgumentOutOfRangeException">Set operation failed because the value is invalid.</exception>
  /// <returns>A bitwise combination of the enumeration values. The default is `System.Diagnostics.TraceOptions.None`.</returns>
  public TraceOptions TraceOutputOptions { get; set; }

  /// <summary>When overridden in a derived class, closes the output stream so it no longer receives tracing or debugging output.</summary>
  public void Close();

  /// <summary>Releases all resources used by the `System.Diagnostics.TraceListener`.</summary>
  public void Dispose();

  /// <summary>Emits an error message to the listener you create when you implement the `System.Diagnostics.TraceListener` class.</summary>
  /// <param name="message">A message to emit.</param>
  public void Fail(string message);

  /// <summary>Emits an error message and a detailed error message to the listener you create when you implement the `System.Diagnostics.TraceListener` class.</summary>
  /// <param name="message">A message to emit.</param>
  /// <param name="detailMessage">A detailed message to emit.</param>
  public void Fail(string message, string detailMessage);

  /// <summary>When overridden in a derived class, flushes the output buffer.</summary>
  public void Flush();

  /// <summary>Writes trace information, a data object and event information to the listener specific output.</summary>
  /// <param name="eventCache">A `System.Diagnostics.TraceEventCache` object that contains the current process ID, thread ID, and stack trace information.</param>
  /// <param name="source">A name used to identify the output, typically the name of the application that generated the trace event.</param>
  /// <param name="eventType">One of the `System.Diagnostics.TraceEventType` values specifying the type of event that has caused the trace.</param>
  /// <param name="id">A numeric identifier for the event.</param>
  /// <param name="data">The trace data to emit.</param>
  public void TraceData(TraceEventCache eventCache, string source, TraceEventType eventType, int id, object data);

  /// <summary>Writes trace information, an array of data objects and event information to the listener specific output.</summary>
  /// <param name="eventCache">A `System.Diagnostics.TraceEventCache` object that contains the current process ID, thread ID, and stack trace information.</param>
  /// <param name="source">A name used to identify the output, typically the name of the application that generated the trace event.</param>
  /// <param name="eventType">One of the `System.Diagnostics.TraceEventType` values specifying the type of event that has caused the trace.</param>
  /// <param name="id">A numeric identifier for the event.</param>
  /// <param name="data">An array of objects to emit as data.</param>
  public void TraceData(TraceEventCache eventCache, string source, TraceEventType eventType, int id, params object[] data);

  /// <summary>Writes trace and event information to the listener specific output.</summary>
  /// <param name="eventCache">A `System.Diagnostics.TraceEventCache` object that contains the current process ID, thread ID, and stack trace information.</param>
  /// <param name="source">A name used to identify the output, typically the name of the application that generated the trace event.</param>
  /// <param name="eventType">One of the `System.Diagnostics.TraceEventType` values specifying the type of event that has caused the trace.</param>
  /// <param name="id">A numeric identifier for the event.</param>
  public void TraceEvent(TraceEventCache eventCache, string source, TraceEventType eventType, int id);

  /// <summary>Writes trace information, a message, and event information to the listener specific output.</summary>
  /// <param name="eventCache">A `System.Diagnostics.TraceEventCache` object that contains the current process ID, thread ID, and stack trace information.</param>
  /// <param name="source">A name used to identify the output, typically the name of the application that generated the trace event.</param>
  /// <param name="eventType">One of the `System.Diagnostics.TraceEventType` values specifying the type of event that has caused the trace.</param>
  /// <param name="id">A numeric identifier for the event.</param>
  /// <param name="message">A message to write.</param>
  public void TraceEvent(TraceEventCache eventCache, string source, TraceEventType eventType, int id, string message);

  /// <summary>Writes trace information, a formatted array of objects and event information to the listener specific output.</summary>
  /// <param name="eventCache">A `System.Diagnostics.TraceEventCache` object that contains the current process ID, thread ID, and stack trace information.</param>
  /// <param name="source">A name used to identify the output, typically the name of the application that generated the trace event.</param>
  /// <param name="eventType">One of the `System.Diagnostics.TraceEventType` values specifying the type of event that has caused the trace.</param>
  /// <param name="id">A numeric identifier for the event.</param>
  /// <param name="format">A format string that contains zero or more format items, which correspond to objects in the `args` array.</param>
  /// <param name="args">An `object` array containing zero or more objects to format.</param>
  public void TraceEvent(TraceEventCache eventCache, string source, TraceEventType eventType, int id, string format, params object[] args);

  /// <summary>Writes trace information, a message, a related activity identity and event information to the listener specific output.</summary>
  /// <param name="eventCache">A `System.Diagnostics.TraceEventCache` object that contains the current process ID, thread ID, and stack trace information.</param>
  /// <param name="source">A name used to identify the output, typically the name of the application that generated the trace event.</param>
  /// <param name="id">A numeric identifier for the event.</param>
  /// <param name="message">A message to write.</param>
  /// <param name="relatedActivityId">A `System.Guid` object identifying a related activity.</param>
  public void TraceTransfer(TraceEventCache eventCache, string source, int id, string message, Guid relatedActivityId);

  /// <summary>Writes the value of the object's `System.Object.ToString` method to the listener you create when you implement the `System.Diagnostics.TraceListener` class.</summary>
  /// <param name="o">An `System.Object` whose fully qualified class name you want to write.</param>
  public void Write(object o);

  /// <summary>Writes a category name and the value of the object's `System.Object.ToString` method to the listener you create when you implement the `System.Diagnostics.TraceListener` class.</summary>
  /// <param name="o">An `System.Object` whose fully qualified class name you want to write.</param>
  /// <param name="category">A category name used to organize the output.</param>
  public void Write(object o, string category);

  /// <summary>When overridden in a derived class, writes the specified message to the listener you create in the derived class.</summary>
  /// <param name="message">A message to write.</param>
  public void Write(string message);

  /// <summary>Writes a category name and a message to the listener you create when you implement the `System.Diagnostics.TraceListener` class.</summary>
  /// <param name="message">A message to write.</param>
  /// <param name="category">A category name used to organize the output.</param>
  public void Write(string message, string category);

  /// <summary>Writes the value of the object's `System.Object.ToString` method to the listener you create when you implement the `System.Diagnostics.TraceListener` class, followed by a line terminator.</summary>
  /// <param name="o">An `System.Object` whose fully qualified class name you want to write.</param>
  public void WriteLine(object o);

  /// <summary>Writes a category name and the value of the object's `System.Object.ToString` method to the listener you create when you implement the `System.Diagnostics.TraceListener` class, followed by a line terminator.</summary>
  /// <param name="o">An `System.Object` whose fully qualified class name you want to write.</param>
  /// <param name="category">A category name used to organize the output.</param>
  public void WriteLine(object o, string category);

  /// <summary>When overridden in a derived class, writes a message to the listener you create in the derived class, followed by a line terminator.</summary>
  /// <param name="message">A message to write.</param>
  public void WriteLine(string message);

  /// <summary>Writes a category name and a message to the listener you create when you implement the `System.Diagnostics.TraceListener` class, followed by a line terminator.</summary>
  /// <param name="message">A message to write.</param>
  /// <param name="category">A category name used to organize the output.</param>
  public void WriteLine(string message, string category);
}

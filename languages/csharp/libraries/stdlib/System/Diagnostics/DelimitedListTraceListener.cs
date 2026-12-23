using System.Diagnostics;

/// <summary>Directs tracing or debugging output to a text writer, such as a stream writer, or to a stream, such as a file stream.</summary>
public class DelimitedListTraceListener : TextWriterTraceListener {

  /// <summary>Gets or sets the delimiter for the delimited list.</summary>
  /// <exception cref="T:System.ArgumentNullException">`System.Diagnostics.DelimitedListTraceListener.Delimiter` is set to `null`.</exception>
  /// <exception cref="T:System.ArgumentException">`System.Diagnostics.DelimitedListTraceListener.Delimiter` is set to an empty string ("").</exception>
  /// <returns>The delimiter for the delimited list.</returns>
  public string Delimiter { get; set; }

  /// <summary>Initializes a new instance of the `System.Diagnostics.DelimitedListTraceListener` class that writes to the specified output stream.</summary>
  /// <param name="stream">The `System.IO.Stream` to receive the output.</param>
  /// <exception cref="T:System.ArgumentNullException">`stream` is `null`.</exception>
  public DelimitedListTraceListener(Stream stream);

  /// <summary>Initializes a new instance of the `System.Diagnostics.DelimitedListTraceListener` class that writes to the specified output stream and has the specified name.</summary>
  /// <param name="stream">The `System.IO.Stream` to receive the output.</param>
  /// <param name="name">The name of the new instance of the trace listener.</param>
  /// <exception cref="T:System.ArgumentNullException">`stream` is `null`.</exception>
  public DelimitedListTraceListener(Stream stream, string name);

  /// <summary>Initializes a new instance of the `System.Diagnostics.DelimitedListTraceListener` class that writes to the specified text writer.</summary>
  /// <param name="writer">The `System.IO.TextWriter` to receive the output.</param>
  /// <exception cref="T:System.ArgumentNullException">`writer` is `null`.</exception>
  public DelimitedListTraceListener(TextWriter writer);

  /// <summary>Initializes a new instance of the `System.Diagnostics.DelimitedListTraceListener` class that writes to the specified text writer and has the specified name.</summary>
  /// <param name="writer">The `System.IO.TextWriter` to receive the output.</param>
  /// <param name="name">The name of the new instance of the trace listener.</param>
  /// <exception cref="T:System.ArgumentNullException">`writer` is `null`.</exception>
  public DelimitedListTraceListener(TextWriter writer, string name);

  /// <summary>Initializes a new instance of the `System.Diagnostics.DelimitedListTraceListener` class that writes to the specified file.</summary>
  /// <param name="fileName">The name of the file to receive the output.</param>
  /// <exception cref="T:System.ArgumentNullException">`fileName` is `null`.</exception>
  public DelimitedListTraceListener(string fileName);

  /// <summary>Initializes a new instance of the `System.Diagnostics.DelimitedListTraceListener` class that writes to the specified file and has the specified name.</summary>
  /// <param name="fileName">The name of the file to receive the output.</param>
  /// <param name="name">The name of the new instance of the trace listener.</param>
  /// <exception cref="T:System.ArgumentNullException">`fileName` is `null`.</exception>
  public DelimitedListTraceListener(string fileName, string name);

  /// <summary>Writes trace information, a data object, and event information to the output file or stream.</summary>
  /// <param name="eventCache">A `System.Diagnostics.TraceEventCache` object that contains the current process ID, thread ID, and stack trace information.</param>
  /// <param name="source">A name used to identify the output, typically the name of the application that generated the trace event.</param>
  /// <param name="eventType">One of the `System.Diagnostics.TraceEventType` values specifying the type of event that has caused the trace.</param>
  /// <param name="id">A numeric identifier for the event.</param>
  /// <param name="data">A data object to write to the output file or stream.</param>
  public void TraceData(TraceEventCache eventCache, string source, TraceEventType eventType, int id, object data);

  /// <summary>Writes trace information, an array of data objects, and event information to the output file or stream.</summary>
  /// <param name="eventCache">A `System.Diagnostics.TraceEventCache` object that contains the current process ID, thread ID, and stack trace information.</param>
  /// <param name="source">A name used to identify the output, typically the name of the application that generated the trace event.</param>
  /// <param name="eventType">One of the `System.Diagnostics.TraceEventType` values specifying the type of event that has caused the trace.</param>
  /// <param name="id">A numeric identifier for the event.</param>
  /// <param name="data">An array of data objects to write to the output file or stream.</param>
  public void TraceData(TraceEventCache eventCache, string source, TraceEventType eventType, int id, params object[] data);

  /// <summary>Writes trace information, a message, and event information to the output file or stream.</summary>
  /// <param name="eventCache">A `System.Diagnostics.TraceEventCache` object that contains the current process ID, thread ID, and stack trace information.</param>
  /// <param name="source">A name used to identify the output, typically the name of the application that generated the trace event.</param>
  /// <param name="eventType">One of the `System.Diagnostics.TraceEventType` values specifying the type of event that has caused the trace.</param>
  /// <param name="id">A numeric identifier for the event.</param>
  /// <param name="message">The trace message to write to the output file or stream.</param>
  public void TraceEvent(TraceEventCache eventCache, string source, TraceEventType eventType, int id, string message);

  /// <summary>Writes trace information, a formatted array of objects, and event information to the output file or stream.</summary>
  /// <param name="eventCache">A `System.Diagnostics.TraceEventCache` object that contains the current process ID, thread ID, and stack trace information.</param>
  /// <param name="source">A name used to identify the output, typically the name of the application that generated the trace event.</param>
  /// <param name="eventType">One of the `System.Diagnostics.TraceEventType` values specifying the type of event that has caused the trace.</param>
  /// <param name="id">A numeric identifier for the event.</param>
  /// <param name="format">A format string that contains zero or more format items that correspond to objects in the `args` array.</param>
  /// <param name="args">An array containing zero or more objects to format.</param>
  public void TraceEvent(TraceEventCache eventCache, string source, TraceEventType eventType, int id, string format, params object[] args);
}

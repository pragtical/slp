using System.Diagnostics;

/// <summary>Directs tracing or debugging output as XML-encoded data to a `System.IO.TextWriter` or to a `System.IO.Stream`, such as a `System.IO.FileStream`.</summary>
public class XmlWriterTraceListener : TextWriterTraceListener {

  /// <summary>Initializes a new instance of the `System.Diagnostics.XmlWriterTraceListener` class, using the specified stream as the recipient of the debugging and tracing output.</summary>
  /// <param name="stream">A `System.IO.Stream` that represents the stream the trace listener writes to.</param>
  /// <exception cref="T:System.ArgumentNullException">`stream` is `null`.</exception>
  public XmlWriterTraceListener(Stream stream);

  /// <summary>Initializes a new instance of the `System.Diagnostics.XmlWriterTraceListener` class with the specified name, using the specified stream as the recipient of the debugging and tracing output.</summary>
  /// <param name="stream">A `System.IO.Stream` that represents the stream the trace listener writes to.</param>
  /// <param name="name">The name of the new instance.</param>
  /// <exception cref="T:System.ArgumentNullException">`stream` is `null`.</exception>
  public XmlWriterTraceListener(Stream stream, string name);

  /// <summary>Initializes a new instance of the `System.Diagnostics.XmlWriterTraceListener` class using the specified writer as the recipient of the debugging and tracing output.</summary>
  /// <param name="writer">A `System.IO.TextWriter` that receives the output from the trace listener.</param>
  /// <exception cref="T:System.ArgumentNullException">`writer` is `null`.</exception>
  public XmlWriterTraceListener(TextWriter writer);

  /// <summary>Initializes a new instance of the `System.Diagnostics.XmlWriterTraceListener` class with the specified name, using the specified writer as the recipient of the debugging and tracing output.</summary>
  /// <param name="writer">A `System.IO.TextWriter` that receives the output from the trace listener.</param>
  /// <param name="name">The name of the new instance.</param>
  /// <exception cref="T:System.ArgumentNullException">`writer` is `null`.</exception>
  public XmlWriterTraceListener(TextWriter writer, string name);

  /// <summary>Initializes a new instance of the `System.Diagnostics.XmlWriterTraceListener` class, using the specified file as the recipient of the debugging and tracing output.</summary>
  /// <param name="filename">The name of the file to write to.</param>
  /// <exception cref="T:System.ArgumentNullException">`filename` is `null`.</exception>
  public XmlWriterTraceListener(string filename);

  /// <summary>Initializes a new instance of the `System.Diagnostics.XmlWriterTraceListener` class with the specified name, using the specified file as the recipient of the debugging and tracing output.</summary>
  /// <param name="filename">The name of the file to write to.</param>
  /// <param name="name">The name of the new instance.</param>
  public XmlWriterTraceListener(string filename, string name);

  /// <summary>Closes the `System.Diagnostics.TextWriterTraceListener.Writer` for this listener so that it no longer receives tracing or debugging output.</summary>
  public void Close();

  /// <summary>Writes trace information including an error message and a detailed error message to the file or stream.</summary>
  /// <param name="message">The error message to write.</param>
  /// <param name="detailMessage">The detailed error message to append to the error message.</param>
  public void Fail(string message, string detailMessage);

  /// <summary>Writes trace information, a data object, and event information to the file or stream.</summary>
  /// <param name="eventCache">A `System.Diagnostics.TraceEventCache` that contains the current process ID, thread ID, and stack trace information.</param>
  /// <param name="source">The source name.</param>
  /// <param name="eventType">One of the `System.Diagnostics.TraceEventType` values.</param>
  /// <param name="id">A numeric identifier for the event.</param>
  /// <param name="data">A data object to emit.</param>
  public void TraceData(TraceEventCache eventCache, string source, TraceEventType eventType, int id, object data);

  /// <summary>Writes trace information, data objects, and event information to the file or stream.</summary>
  /// <param name="eventCache">A `System.Diagnostics.TraceEventCache` that contains the current process ID, thread ID, and stack trace information.</param>
  /// <param name="source">The source name.</param>
  /// <param name="eventType">One of the `System.Diagnostics.TraceEventType` values.</param>
  /// <param name="id">A numeric identifier for the event.</param>
  /// <param name="data">An array of data objects to emit.</param>
  public void TraceData(TraceEventCache eventCache, string source, TraceEventType eventType, int id, params object[] data);

  /// <summary>Writes trace information, a message, and event information to the file or stream.</summary>
  /// <param name="eventCache">A `System.Diagnostics.TraceEventCache` that contains the current process ID, thread ID, and stack trace information.</param>
  /// <param name="source">The source name.</param>
  /// <param name="eventType">One of the `System.Diagnostics.TraceEventType` values.</param>
  /// <param name="id">A numeric identifier for the event.</param>
  /// <param name="message">The message to write.</param>
  public void TraceEvent(TraceEventCache eventCache, string source, TraceEventType eventType, int id, string message);

  /// <summary>Writes trace information, a formatted message, and event information to the file or stream.</summary>
  /// <param name="eventCache">A `System.Diagnostics.TraceEventCache` that contains the current process ID, thread ID, and stack trace information.</param>
  /// <param name="source">The source name.</param>
  /// <param name="eventType">One of the `System.Diagnostics.TraceEventType` values.</param>
  /// <param name="id">A numeric identifier for the event.</param>
  /// <param name="format">A format string that contains zero or more format items that correspond to objects in the `args` array.</param>
  /// <param name="args">An object array containing zero or more objects to format.</param>
  public void TraceEvent(TraceEventCache eventCache, string source, TraceEventType eventType, int id, string format, params object[] args);

  /// <summary>Writes trace information including the identity of a related activity, a message, and event information to the file or stream.</summary>
  /// <param name="eventCache">A `System.Diagnostics.TraceEventCache` that contains the current process ID, thread ID, and stack trace information.</param>
  /// <param name="source">The source name.</param>
  /// <param name="id">A numeric identifier for the event.</param>
  /// <param name="message">A trace message to write.</param>
  /// <param name="relatedActivityId">A `System.Guid` structure that identifies a related activity.</param>
  public void TraceTransfer(TraceEventCache eventCache, string source, int id, string message, Guid relatedActivityId);

  /// <summary>Writes a verbatim message without any additional context information to the file or stream.</summary>
  /// <param name="message">The message to write.</param>
  public void Write(string message);

  /// <summary>Writes a verbatim message without any additional context information followed by the current line terminator to the file or stream.</summary>
  /// <param name="message">The message to write.</param>
  public void WriteLine(string message);
}

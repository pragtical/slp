using System.Diagnostics;

/// <summary>Directs tracing or debugging output to a `System.IO.TextWriter` or to a `System.IO.Stream`, such as `System.IO.FileStream`.</summary>
public class TextWriterTraceListener : TraceListener {

  /// <summary>Gets or sets the text writer that receives the tracing or debugging output.</summary>
  /// <returns>A `System.IO.TextWriter` that represents the writer that receives the tracing or debugging output.</returns>
  public TextWriter Writer { get; set; }

  /// <summary>Initializes a new instance of the `System.Diagnostics.TextWriterTraceListener` class with `System.IO.TextWriter` as the output recipient.</summary>
  public TextWriterTraceListener();

  /// <summary>Initializes a new instance of the `System.Diagnostics.TextWriterTraceListener` class, using the stream as the recipient of the debugging and tracing output.</summary>
  /// <param name="stream">A `System.IO.Stream` that represents the stream the `System.Diagnostics.TextWriterTraceListener` writes to.</param>
  /// <exception cref="T:System.ArgumentNullException">The stream is `null`.</exception>
  public TextWriterTraceListener(Stream stream);

  /// <summary>Initializes a new instance of the `System.Diagnostics.TextWriterTraceListener` class with the specified name, using the stream as the recipient of the debugging and tracing output.</summary>
  /// <param name="stream">A `System.IO.Stream` that represents the stream the `System.Diagnostics.TextWriterTraceListener` writes to.</param>
  /// <param name="name">The name of the new instance.</param>
  /// <exception cref="T:System.ArgumentNullException">The stream is `null`.</exception>
  public TextWriterTraceListener(Stream stream, string name);

  /// <summary>Initializes a new instance of the `System.Diagnostics.TextWriterTraceListener` class using the specified writer as recipient of the tracing or debugging output.</summary>
  /// <param name="writer">A `System.IO.TextWriter` that receives the output from the `System.Diagnostics.TextWriterTraceListener`.</param>
  /// <exception cref="T:System.ArgumentNullException">The writer is `null`.</exception>
  public TextWriterTraceListener(TextWriter writer);

  /// <summary>Initializes a new instance of the `System.Diagnostics.TextWriterTraceListener` class with the specified name, using the specified writer as recipient of the tracing or debugging output.</summary>
  /// <param name="writer">A `System.IO.TextWriter` that receives the output from the `System.Diagnostics.TextWriterTraceListener`.</param>
  /// <param name="name">The name of the new instance.</param>
  /// <exception cref="T:System.ArgumentNullException">The writer is `null`.</exception>
  public TextWriterTraceListener(TextWriter writer, string name);

  /// <summary>Initializes a new instance of the `System.Diagnostics.TextWriterTraceListener` class, using the file as the recipient of the debugging and tracing output.</summary>
  /// <param name="fileName">The name of the file the `System.Diagnostics.TextWriterTraceListener` writes to.</param>
  /// <exception cref="T:System.ArgumentNullException">The file is `null`.</exception>
  public TextWriterTraceListener(string fileName);

  /// <summary>Initializes a new instance of the `System.Diagnostics.TextWriterTraceListener` class with the specified name, using the file as the recipient of the debugging and tracing output.</summary>
  /// <param name="fileName">The name of the file the `System.Diagnostics.TextWriterTraceListener` writes to.</param>
  /// <param name="name">The name of the new instance.</param>
  /// <exception cref="T:System.ArgumentNullException">The stream is `null`.</exception>
  public TextWriterTraceListener(string fileName, string name);

  /// <summary>Closes the `System.Diagnostics.TextWriterTraceListener.Writer` so that it no longer receives tracing or debugging output.</summary>
  public void Close();

  /// <summary>Flushes the output buffer for the `System.Diagnostics.TextWriterTraceListener.Writer`.</summary>
  public void Flush();

  /// <summary>Writes a message to this instance's `System.Diagnostics.TextWriterTraceListener.Writer`.</summary>
  /// <param name="message">A message to write.</param>
  public void Write(string message);

  /// <summary>Writes a message to this instance's `System.Diagnostics.TextWriterTraceListener.Writer` followed by a line terminator. The default line terminator is a carriage return followed by a line feed (\r\n).</summary>
  /// <param name="message">A message to write.</param>
  public void WriteLine(string message);
}

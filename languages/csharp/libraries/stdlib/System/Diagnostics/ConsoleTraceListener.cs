using System.Diagnostics;

/// <summary>Directs tracing or debugging output to either the standard output or the standard error stream.</summary>
public class ConsoleTraceListener : TextWriterTraceListener {

  /// <summary>Initializes a new instance of the `System.Diagnostics.ConsoleTraceListener` class with trace output written to the standard output stream.</summary>
  public ConsoleTraceListener();

  /// <summary>Initializes a new instance of the `System.Diagnostics.ConsoleTraceListener` class with an option to write trace output to the standard output stream or the standard error stream.</summary>
  /// <param name="useErrorStream">`true` to write tracing and debugging output to the standard error stream; `false` to write tracing and debugging output to the standard output stream.</param>
  public ConsoleTraceListener(bool useErrorStream);

  /// <summary>Closes the output to the stream specified for this trace listener.</summary>
  public void Close();
}

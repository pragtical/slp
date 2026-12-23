using System.Diagnostics;

/// <summary>Provides the default output methods and behavior for tracing.</summary>
public class DefaultTraceListener : TraceListener {

  /// <summary>Gets or sets a value indicating whether the application is running in user-interface mode.</summary>
  /// <returns>`true` if user-interface mode is enabled; otherwise, `false`.</returns>
  public bool AssertUiEnabled { get; set; }

  /// <summary>Gets or sets the name of a log file to write trace or debug messages to.</summary>
  /// <returns>The name of a log file to write trace or debug messages to.</returns>
  public string LogFileName { get; set; }

  /// <summary>Initializes a new instance of the `System.Diagnostics.DefaultTraceListener` class with "Default" as its `System.Diagnostics.TraceListener.Name` property value.</summary>
  public DefaultTraceListener();

  /// <summary>Emits or displays a message and a stack trace for an assertion that always fails.</summary>
  /// <param name="message">The message to emit or display.</param>
  public void Fail(string message);

  /// <summary>Emits or displays detailed messages and a stack trace for an assertion that always fails.</summary>
  /// <param name="message">The message to emit or display.</param>
  /// <param name="detailMessage">The detailed message to emit or display.</param>
  public void Fail(string message, string detailMessage);

  /// <summary>Writes the output to the `OutputDebugString` function and to the `System.Diagnostics.Debugger.Log(System.Int32,System.String,System.String)` method.</summary>
  /// <param name="message">The message to write to `OutputDebugString` and `System.Diagnostics.Debugger.Log(System.Int32,System.String,System.String)`.</param>
  public void Write(string message);

  /// <summary>Writes the output to the `OutputDebugString` function and to the `System.Diagnostics.Debugger.Log(System.Int32,System.String,System.String)` method, followed by a carriage return and line feed (\r\n).</summary>
  /// <param name="message">The message to write to `OutputDebugString` and `System.Diagnostics.Debugger.Log(System.Int32,System.String,System.String)`.</param>
  public void WriteLine(string message);
}

using System.Diagnostics;

/// <summary>Provides a set of methods and properties that help debug your code.</summary>
public class Debug {

  /// <summary>Gets or sets a value indicating whether `System.Diagnostics.Debug.Flush` should be called on the `System.Diagnostics.Debug.Listeners` after every write.</summary>
  /// <returns>`true` if `System.Diagnostics.Debug.Flush` is called on the `System.Diagnostics.Debug.Listeners` after every write; otherwise, `false`.</returns>
  public static bool AutoFlush { get; set; }

  /// <summary>Gets or sets the indent level.</summary>
  /// <returns>The indent level. The default is 0.</returns>
  public static int IndentLevel { get; set; }

  /// <summary>Gets or sets the number of spaces in an indent.</summary>
  /// <returns>The number of spaces in an indent. The default is four.</returns>
  public static int IndentSize { get; set; }

  /// <summary>Checks for a condition; if the condition is `false`, displays a message box that shows the call stack.</summary>
  /// <param name="condition">The conditional expression to evaluate. If the condition is `true`, a failure message is not sent and the message box is not displayed.</param>
  public static void Assert(bool condition);

  /// <summary>Checks for a condition; if the condition is `false`, outputs a specified message and displays a message box that shows the call stack.</summary>
  /// <param name="condition">The conditional expression to evaluate. If the condition is `true`, the specified message is not sent and the message box is not displayed.</param>
  /// <param name="message">The message to send to the `System.Diagnostics.Trace.Listeners` collection.</param>
  public static void Assert(bool condition, ref AssertInterpolatedStringHandler message);

  /// <summary>Checks for a condition; if the condition is `false`, outputs a specified message and displays a message box that shows the call stack.</summary>
  /// <param name="condition">The conditional expression to evaluate. If the condition is `true`, the specified message is not sent and the message box is not displayed.</param>
  /// <param name="message">The message to send to the `System.Diagnostics.Trace.Listeners` collection.</param>
  /// <param name="detailMessage">The detailed message to send to the `System.Diagnostics.Trace.Listeners` collection.</param>
  public static void Assert(bool condition, ref AssertInterpolatedStringHandler message, ref AssertInterpolatedStringHandler detailMessage);

  /// <summary>Checks for a condition; if the condition is `false`, outputs a specified message and displays a message box that shows the call stack.</summary>
  /// <param name="condition">The conditional expression to evaluate. If the condition is `true`, the specified message is not sent and the message box is not displayed.</param>
  /// <param name="message">The message to send to the `System.Diagnostics.Trace.Listeners` collection.</param>
  public static void Assert(bool condition, string message = default);

  /// <summary>Checks for a condition; if the condition is `false`, outputs two specified messages and displays a message box that shows the call stack.</summary>
  /// <param name="condition">The conditional expression to evaluate. If the condition is `true`, the specified messages are not sent and the message box is not displayed.</param>
  /// <param name="message">The message to send to the `System.Diagnostics.Trace.Listeners` collection.</param>
  /// <param name="detailMessage">The detailed message to send to the `System.Diagnostics.Trace.Listeners` collection.</param>
  public static void Assert(bool condition, string message, string detailMessage);

  /// <summary>Checks for a condition; if the condition is `false`, outputs two messages (simple and formatted) and displays a message box that shows the call stack.</summary>
  /// <param name="condition">The conditional expression to evaluate. If the condition is `true`, the specified messages are not sent and the message box is not displayed.</param>
  /// <param name="message">The message to send to the `System.Diagnostics.Trace.Listeners` collection.</param>
  /// <param name="detailMessageFormat">The composite format string to send to the `System.Diagnostics.Trace.Listeners` collection. This message contains text intermixed with zero or more format items, which correspond to objects in the `args` array.</param>
  /// <param name="args">An object array that contains zero or more objects to format.</param>
  public static void Assert(bool condition, string message, string detailMessageFormat, params object[] args);

  /// <summary>Flushes the output buffer and then calls the `Close` method on each of the `System.Diagnostics.Debug.Listeners`.</summary>
  public static void Close();

  /// <summary>Emits the specified error message.</summary>
  /// <param name="message">A message to emit.</param>
  public static void Fail(string message);

  /// <summary>Emits an error message and a detailed error message.</summary>
  /// <param name="message">A message to emit.</param>
  /// <param name="detailMessage">A detailed message to emit.</param>
  public static void Fail(string message, string detailMessage);

  /// <summary>Flushes the output buffer and causes buffered data to write to the `System.Diagnostics.Debug.Listeners` collection.</summary>
  public static void Flush();

  /// <summary>Increases the current `System.Diagnostics.Debug.IndentLevel` by one.</summary>
  public static void Indent();

  /// <summary>Writes a message followed by a line terminator to the trace listeners in the `System.Diagnostics.Debug.Listeners` collection.</summary>
  /// <param name="message">The message to write.</param>
  public static void Print(string message);

  /// <summary>Writes a formatted string followed by a line terminator to the trace listeners in the `System.Diagnostics.Debug.Listeners` collection.</summary>
  /// <param name="format">A composite format string that contains text intermixed with zero or more format items, which correspond to objects in the `args` array.</param>
  /// <param name="args">An object array containing zero or more objects to format.</param>
  /// <exception cref="T:System.ArgumentNullException">`format` is `null`.</exception>
  /// <exception cref="T:System.FormatException">`format` is invalid. -or- The number that indicates an argument to format is less than zero, or greater than or equal to the number of specified objects to format.</exception>
  public static void Print(string format, params object[] args);

  /// <summary>Decreases the current `System.Diagnostics.Debug.IndentLevel` by one.</summary>
  public static void Unindent();

  /// <summary>Writes the value of the object's `System.Object.ToString` method to the trace listeners in the `System.Diagnostics.Debug.Listeners` collection.</summary>
  /// <param name="value">An object whose name is sent to the `System.Diagnostics.Debug.Listeners`.</param>
  public static void Write(object value);

  /// <summary>Writes a category name and the value of the object's `System.Object.ToString` method to the trace listeners in the `System.Diagnostics.Debug.Listeners` collection.</summary>
  /// <param name="value">An object whose name is sent to the `System.Diagnostics.Debug.Listeners`.</param>
  /// <param name="category">A category name used to organize the output.</param>
  public static void Write(object value, string category);

  /// <summary>Writes a message to the trace listeners in the `System.Diagnostics.Debug.Listeners` collection.</summary>
  /// <param name="message">A message to write.</param>
  public static void Write(string message);

  /// <summary>Writes a category name and message to the trace listeners in the `System.Diagnostics.Debug.Listeners` collection.</summary>
  /// <param name="message">A message to write.</param>
  /// <param name="category">A category name used to organize the output.</param>
  public static void Write(string message, string category);

  /// <summary>If `condition` is `true`, writes a category name and message to the trace listeners in the `System.Diagnostics.Debug.Listeners` collection.</summary>
  /// <param name="message">The message to write if `condition` is `true`.</param>
  /// <param name="category">A category name used to organize the output.</param>
  /// <param name="condition">The conditional expression to evaluate. If the condition is `true`, the value is written to the trace listeners in the collection.</param>
  public static void WriteIf(bool condition, ref WriteIfInterpolatedStringHandler message);

  /// <summary>Writes a category name and message to the trace listeners in the `System.Diagnostics.Debug.Listeners` collection if a specified condition is `true`.</summary>
  /// <param name="condition">The conditional expression to evaluate. If the condition is `true`, the message is written to the trace listeners in the collection.</param>
  /// <param name="message">The message to write.</param>
  /// <param name="category">A category name used to organize the output.</param>
  public static void WriteIf(bool condition, ref WriteIfInterpolatedStringHandler message, string category);

  /// <summary>Writes the value of the object's `System.Object.ToString` method to the trace listeners in the `System.Diagnostics.Debug.Listeners` collection if a condition is `true`.</summary>
  /// <param name="condition">The conditional expression to evaluate. If the condition is `true`, the value is written to the trace listeners in the collection.</param>
  /// <param name="value">An object whose name is sent to the `System.Diagnostics.Debug.Listeners`.</param>
  public static void WriteIf(bool condition, object value);

  /// <summary>Writes a category name and the value of the object's `System.Object.ToString` method to the trace listeners in the `System.Diagnostics.Debug.Listeners` collection if a condition is `true`.</summary>
  /// <param name="condition">The conditional expression to evaluate. If the condition is `true`, the category name and value are written to the trace listeners in the collection.</param>
  /// <param name="value">An object whose name is sent to the `System.Diagnostics.Debug.Listeners`.</param>
  /// <param name="category">A category name used to organize the output.</param>
  public static void WriteIf(bool condition, object value, string category);

  /// <summary>Writes a message to the trace listeners in the `System.Diagnostics.Debug.Listeners` collection if a condition is `true`.</summary>
  /// <param name="condition">The conditional expression to evaluate. If the condition is `true`, the message is written to the trace listeners in the collection.</param>
  /// <param name="message">A message to write.</param>
  public static void WriteIf(bool condition, string message);

  /// <summary>Writes a category name and message to the trace listeners in the `System.Diagnostics.Debug.Listeners` collection if a condition is `true`.</summary>
  /// <param name="condition">The conditional expression to evaluate. If the condition is `true`, the category name and message are written to the trace listeners in the collection.</param>
  /// <param name="message">A message to write.</param>
  /// <param name="category">A category name used to organize the output.</param>
  public static void WriteIf(bool condition, string message, string category);

  /// <summary>Writes the value of the object's `System.Object.ToString` method to the trace listeners in the `System.Diagnostics.Debug.Listeners` collection.</summary>
  /// <param name="value">An object whose name is sent to the `System.Diagnostics.Debug.Listeners`.</param>
  public static void WriteLine(object value);

  /// <summary>Writes a category name and the value of the object's `System.Object.ToString` method to the trace listeners in the `System.Diagnostics.Debug.Listeners` collection.</summary>
  /// <param name="value">An object whose name is sent to the `System.Diagnostics.Debug.Listeners`.</param>
  /// <param name="category">A category name used to organize the output.</param>
  public static void WriteLine(object value, string category);

  /// <summary>Writes a message followed by a line terminator to the trace listeners in the `System.Diagnostics.Debug.Listeners` collection.</summary>
  /// <param name="message">A message to write.</param>
  public static void WriteLine(string message);

  /// <summary>Writes a formatted message followed by a line terminator to the trace listeners in the `System.Diagnostics.Debug.Listeners` collection.</summary>
  /// <param name="format">A composite format string that contains text intermixed with zero or more format items, which correspond to objects in the `args` array.</param>
  /// <param name="args">An object array that contains zero or more objects to format.</param>
  public static void WriteLine(string format, params object[] args);

  /// <summary>Writes a category name and message to the trace listeners in the `System.Diagnostics.Debug.Listeners` collection.</summary>
  /// <param name="message">A message to write.</param>
  /// <param name="category">A category name used to organize the output.</param>
  public static void WriteLine(string message, string category);

  /// <summary>Writes a message to the trace listeners in the `System.Diagnostics.Debug.Listeners` collection if a specified condition is `true`.</summary>
  /// <param name="condition">The conditional expression to evaluate. If the condition is `true`, the message is written to the trace listeners in the collection.</param>
  /// <param name="message">The message to write.</param>
  public static void WriteLineIf(bool condition, ref WriteIfInterpolatedStringHandler message);

  /// <summary>Writes a category name and message to the trace listeners in the `System.Diagnostics.Debug.Listeners` collection if a specified condition is `true`.</summary>
  /// <param name="condition">The conditional expression to evaluate. If the condition is `true`, the message and category name are written to the trace listeners in the collection.</param>
  /// <param name="message">The message to write.</param>
  /// <param name="category">A category name used to organize the output.</param>
  public static void WriteLineIf(bool condition, ref WriteIfInterpolatedStringHandler message, string category);

  /// <summary>Writes the value of the object's `System.Object.ToString` method to the trace listeners in the `System.Diagnostics.Debug.Listeners` collection if a condition is `true`.</summary>
  /// <param name="condition">The conditional expression to evaluate. If the condition is `true`, the value is written to the trace listeners in the collection.</param>
  /// <param name="value">An object whose name is sent to the `System.Diagnostics.Debug.Listeners`.</param>
  public static void WriteLineIf(bool condition, object value);

  /// <summary>Writes a category name and the value of the object's `System.Object.ToString` method to the trace listeners in the `System.Diagnostics.Debug.Listeners` collection if a condition is `true`.</summary>
  /// <param name="condition">The conditional expression to evaluate. If the condition is `true`, the category name and value are written to the trace listeners in the collection.</param>
  /// <param name="value">An object whose name is sent to the `System.Diagnostics.Debug.Listeners`.</param>
  /// <param name="category">A category name used to organize the output.</param>
  public static void WriteLineIf(bool condition, object value, string category);

  /// <summary>Writes a message to the trace listeners in the `System.Diagnostics.Debug.Listeners` collection if a condition is `true`.</summary>
  /// <param name="condition">The conditional expression to evaluate. If the condition is `true`, the message is written to the trace listeners in the collection.</param>
  /// <param name="message">The message to write.</param>
  public static void WriteLineIf(bool condition, string message);

  /// <summary>Writes a category name and message to the trace listeners in the `System.Diagnostics.Debug.Listeners` collection if a condition is `true`.</summary>
  /// <param name="condition">The conditional expression to evaluate. If the condition is `true`, the message and cateogry name are written to the trace listeners in the collection.</param>
  /// <param name="message">The message to write.</param>
  /// <param name="category">A category name used to organize the output.</param>
  public static void WriteLineIf(bool condition, string message, string category);

  /// <summary>Provides an interpolated string handler for `System.Diagnostics.Debug.Assert(System.Boolean)` that only performs formatting if the assert fails.</summary>
  public struct AssertInterpolatedStringHandler {

    /// <summary>Creates an instance of the handler.</summary>
    /// <param name="literalLength">The number of constant characters outside of interpolation expressions in the interpolated string.</param>
    /// <param name="formattedCount">The number of interpolation expressions in the interpolated string.</param>
    /// <param name="condition">The condition Boolean passed to the `System.Diagnostics.Debug` method.</param>
    /// <param name="shouldAppend">A value indicating whether formatting should proceed.</param>
    public AssertInterpolatedStringHandler(int literalLength, int formattedCount, bool condition, out bool shouldAppend);

    /// <summary>Writes the specified value to the handler.</summary>
    /// <param name="value">The value to write.</param>
    /// <param name="alignment">Minimum number of characters that should be written for this value. If the value is negative, it indicates left-aligned and the required minimum is the absolute value.</param>
    /// <param name="format">The format string.</param>
    public void AppendFormatted(object value, int alignment = 0, string format = default);

    /// <summary>Writes the specified character span to the handler.</summary>
    /// <param name="value">The span to write.</param>
    public void AppendFormatted(ReadOnlySpan<char> value);

    /// <summary>Writes the specified string of chars to the handler.</summary>
    /// <param name="value">The span to write.</param>
    /// <param name="alignment">Minimum number of characters that should be written for this value. If the value is negative, it indicates left-aligned and the required minimum is the absolute value.</param>
    /// <param name="format">The format string.</param>
    public void AppendFormatted(ReadOnlySpan<char> value, int alignment = 0, string format = default);

    /// <summary>Writes the specified value to the handler.</summary>
    /// <param name="value">The value to write.</param>
    public void AppendFormatted(string value);

    /// <summary>Writes the specified value to the handler.</summary>
    /// <param name="value">The value to write.</param>
    /// <param name="alignment">Minimum number of characters that should be written for this value. If the value is negative, it indicates left-aligned and the required minimum is the absolute value.</param>
    /// <param name="format">The format string.</param>
    public void AppendFormatted(string value, int alignment = 0, string format = default);

    /// <summary>Writes the specified value to the handler.</summary>
    /// <param name="value">The value to write.</param>
    public void AppendFormatted<T>(T value);

    /// <summary>Writes the specified value to the handler.</summary>
    /// <param name="value">The value to write.</param>
    /// <param name="alignment">Minimum number of characters that should be written for this value. If the value is negative, it indicates left-aligned and the required minimum is the absolute value.</param>
    public void AppendFormatted<T>(T value, int alignment);

    /// <summary>Writes the specified value to the handler.</summary>
    /// <param name="value">The value to write.</param>
    /// <param name="alignment">Minimum number of characters that should be written for this value. If the value is negative, it indicates left-aligned and the required minimum is the absolute value.</param>
    /// <param name="format">The format string.</param>
    public void AppendFormatted<T>(T value, int alignment, string format);

    /// <summary>Writes the specified value to the handler.</summary>
    /// <param name="value">The value to write.</param>
    /// <param name="format">The format string.</param>
    public void AppendFormatted<T>(T value, string format);

    /// <summary>Writes the specified string to the handler.</summary>
    /// <param name="value">The string to write.</param>
    public void AppendLiteral(string value);
  }

  /// <summary>Provides an interpolated string handler for `System.Diagnostics.Debug.WriteIf(System.Boolean,System.String)` and `System.Diagnostics.Debug.WriteLineIf(System.Boolean,System.Object)` that only performs formatting if the condition applies.</summary>
  public struct WriteIfInterpolatedStringHandler {

    /// <summary>Creates an instance of the handler.</summary>
    /// <param name="literalLength">The number of constant characters outside of interpolation expressions in the interpolated string.</param>
    /// <param name="formattedCount">The number of interpolation expressions in the interpolated string.</param>
    /// <param name="condition">The condition Boolean passed to the `System.Diagnostics.Debug` method.</param>
    /// <param name="shouldAppend">A value indicating whether formatting should proceed.</param>
    public WriteIfInterpolatedStringHandler(int literalLength, int formattedCount, bool condition, out bool shouldAppend);

    /// <summary>Writes the specified value to the handler.</summary>
    /// <param name="value">The value to write.</param>
    /// <param name="alignment">Minimum number of characters that should be written for this value. If the value is negative, it indicates left-aligned and the required minimum is the absolute value.</param>
    /// <param name="format">The format string.</param>
    public void AppendFormatted(object value, int alignment = 0, string format = default);

    /// <summary>Writes the specified character span to the handler.</summary>
    /// <param name="value">The span to write.</param>
    public void AppendFormatted(ReadOnlySpan<char> value);

    /// <summary>Writes the specified string of chars to the handler.</summary>
    /// <param name="value">The span to write.</param>
    /// <param name="alignment">Minimum number of characters that should be written for this value. If the value is negative, it indicates left-aligned and the required minimum is the absolute value.</param>
    /// <param name="format">The format string.</param>
    public void AppendFormatted(ReadOnlySpan<char> value, int alignment = 0, string format = default);

    /// <summary>Writes the specified value to the handler.</summary>
    /// <param name="value">The value to write.</param>
    public void AppendFormatted(string value);

    /// <summary>Writes the specified value to the handler.</summary>
    /// <param name="value">The value to write.</param>
    /// <param name="alignment">Minimum number of characters that should be written for this value. If the value is negative, it indicates left-aligned and the required minimum is the absolute value.</param>
    /// <param name="format">The format string.</param>
    public void AppendFormatted(string value, int alignment = 0, string format = default);

    /// <summary>Writes the specified value to the handler.</summary>
    /// <param name="value">The value to write.</param>
    public void AppendFormatted<T>(T value);

    /// <summary>Writes the specified value to the handler.</summary>
    /// <param name="value">The value to write.</param>
    /// <param name="alignment">Minimum number of characters that should be written for this value. If the value is negative, it indicates left-aligned and the required minimum is the absolute value.</param>
    public void AppendFormatted<T>(T value, int alignment);

    /// <summary>Writes the specified value to the handler.</summary>
    /// <param name="value">The value to write.</param>
    /// <param name="alignment">Minimum number of characters that should be written for this value. If the value is negative, it indicates left-aligned and the required minimum is the absolute value.</param>
    /// <param name="format">The format string.</param>
    public void AppendFormatted<T>(T value, int alignment, string format);

    /// <summary>Writes the specified value to the handler.</summary>
    /// <param name="value">The value to write.</param>
    /// <param name="format">The format string.</param>
    public void AppendFormatted<T>(T value, string format);

    /// <summary>Writes the specified string to the handler.</summary>
    /// <param name="value">The string to write.</param>
    public void AppendLiteral(string value);
  }
}

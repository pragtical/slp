using System.CodeDom.Compiler;

/// <summary>Provides a text writer that can indent new lines by a tab string token.</summary>
public class IndentedTextWriter : TextWriter {

  /// <summary>Specifies the default tab string. This field is constant.</summary>
  public const string DefaultTabString;

  /// <summary>Gets the encoding for the text writer to use.</summary>
  /// <returns>An `System.Text.Encoding` that indicates the encoding for the text writer to use.</returns>
  public Encoding Encoding { get; }

  /// <summary>Gets or sets the number of spaces to indent.</summary>
  /// <returns>The number of spaces to indent.</returns>
  public int Indent { get; set; }

  /// <summary>Gets the `System.IO.TextWriter` to use.</summary>
  /// <returns>The `System.IO.TextWriter` to use.</returns>
  public TextWriter InnerWriter { get; }

  /// <summary>Gets or sets the new line character to use.</summary>
  /// <returns>The new line character to use.</returns>
  public string NewLine { get; set; }

  /// <summary>Initializes a new instance of the `System.CodeDom.Compiler.IndentedTextWriter` class using the specified text writer and default tab string.</summary>
  /// <param name="writer">The `System.IO.TextWriter` to use for output.</param>
  public IndentedTextWriter(TextWriter writer);

  /// <summary>Initializes a new instance of the `System.CodeDom.Compiler.IndentedTextWriter` class using the specified text writer and tab string.</summary>
  /// <param name="writer">The `System.IO.TextWriter` to use for output.</param>
  /// <param name="tabString">The tab string to use for indentation.</param>
  public IndentedTextWriter(TextWriter writer, string tabString);

  /// <summary>Closes the document being written to.</summary>
  public void Close();

  /// <summary>Performs application-defined tasks associated with freeing, releasing, or resetting unmanaged resources asynchronously.</summary>
  /// <returns>A `System.Threading.Tasks.ValueTask` representing the asynchronous dispose operation.</returns>
  public ValueTask DisposeAsync();

  /// <summary>Flushes the stream.</summary>
  public void Flush();

  /// <summary>Clears all buffers for this `System.CodeDom.Compiler.IndentedTextWriter` asynchronously and causes any buffered data to be written to the underlying device.</summary>
  /// <returns>A `System.Threading.Tasks.Task` representing the asynchronous flush operation.</returns>
  public Task FlushAsync();

  /// <summary>Clears all buffers for this `System.CodeDom.Compiler.IndentedTextWriter` asynchronously and causes any buffered data to be written to the underlying device.</summary>
  /// <param name="cancellationToken">The `System.Threading.CancellationToken` to monitor for cancellation requests.</param>
  /// <exception cref="T:System.OperationCanceledException">The cancellation token was canceled. This exception is stored into the returned task.</exception>
  /// <returns>A `System.Threading.Tasks.Task` representing the asynchronous flush operation.</returns>
  public Task FlushAsync(CancellationToken cancellationToken);

  /// <summary>Writes the text representation of a Boolean value to the text stream.</summary>
  /// <param name="value">The Boolean value to write.</param>
  public void Write(bool value);

  /// <summary>Writes a character to the text stream.</summary>
  /// <param name="value">The character to write.</param>
  public void Write(char value);

  /// <summary>Writes a character array to the text stream.</summary>
  /// <param name="buffer">The character array to write.</param>
  public void Write(char[] buffer);

  /// <summary>Writes a subarray of characters to the text stream.</summary>
  /// <param name="buffer">The character array to write data from.</param>
  /// <param name="index">Starting index in the buffer.</param>
  /// <param name="count">The number of characters to write.</param>
  public void Write(char[] buffer, int index, int count);

  /// <summary>Writes the text representation of a Double to the text stream.</summary>
  /// <param name="value">The `double` to write.</param>
  public void Write(double value);

  /// <summary>Writes the text representation of an integer to the text stream.</summary>
  /// <param name="value">The integer to write.</param>
  public void Write(int value);

  /// <summary>Writes the text representation of an 8-byte integer to the text stream.</summary>
  /// <param name="value">The 8-byte integer to write.</param>
  public void Write(long value);

  /// <summary>Writes the text representation of an object to the text stream.</summary>
  /// <param name="value">The object to write.</param>
  public void Write(object value);

  /// <summary>Writes the text representation of a Single to the text stream.</summary>
  /// <param name="value">The `single` to write.</param>
  public void Write(float value);

  /// <summary>Writes the specified string to the text stream.</summary>
  /// <param name="s">The string to write.</param>
  public void Write(string s);

  /// <summary>Writes out a formatted string, using the same semantics as specified.</summary>
  /// <param name="format">The formatting string.</param>
  /// <param name="arg0">The object to write into the formatted string.</param>
  public void Write(string format, object arg0);

  /// <summary>Writes out a formatted string, using the same semantics as specified.</summary>
  /// <param name="format">The formatting string to use.</param>
  /// <param name="arg0">The first object to write into the formatted string.</param>
  /// <param name="arg1">The second object to write into the formatted string.</param>
  public void Write(string format, object arg0, object arg1);

  /// <summary>Writes out a formatted string, using the same semantics as specified.</summary>
  /// <param name="format">The formatting string to use.</param>
  /// <param name="arg">The argument array to output.</param>
  public void Write(string format, params object[] arg);

  /// <summary>Writes out a formatted string, using the same semantics as specified.</summary>
  /// <param name="format">The formatting string to use.</param>
  /// <param name="arg">The argument span to output.</param>
  public void Write(string format, ReadOnlySpan<object> arg);

  /// <summary>Asynchronously writes the specified `System.Char` to the underlying `System.IO.TextWriter`, inserting tabs at the start of every line.</summary>
  /// <param name="value">The `System.Char` to write.</param>
  /// <returns>A `System.Threading.Tasks.Task` representing the asynchronous operation.</returns>
  public Task WriteAsync(char value);

  /// <summary>Asynchronously writes the specified number of `System.Char`s from the specified buffer to the underlying `System.IO.TextWriter`, starting at the specified index, and outputting tabs at the start of every new line.</summary>
  /// <param name="buffer">The array to write from.</param>
  /// <param name="index">Index in the array to stort writing at.</param>
  /// <param name="count">The number of characters to write.</param>
  /// <returns>A `System.Threading.Tasks.Task` representing the asynchronous operation.</returns>
  public Task WriteAsync(char[] buffer, int index, int count);

  /// <summary>Asynchronously writes the specified characters to the underlying `System.IO.TextWriter`, inserting tabs at the start of every line.</summary>
  /// <param name="buffer">The characters to write.</param>
  /// <param name="cancellationToken">Token for canceling the operation.</param>
  /// <exception cref="T:System.OperationCanceledException">The cancellation token was canceled. This exception is stored into the returned task.</exception>
  /// <returns>A `System.Threading.Tasks.Task` representing the asynchronous operation.</returns>
  public Task WriteAsync(ReadOnlyMemory<char> buffer, CancellationToken cancellationToken = default);

  /// <summary>Asynchronously writes the specified string to the underlying `System.IO.TextWriter`, inserting tabs at the start of every line.</summary>
  /// <param name="value">The string to write.</param>
  /// <returns>A `System.Threading.Tasks.Task` representing the asynchronous operation.</returns>
  public Task WriteAsync(string value);

  /// <summary>Asynchronously writes the contents of the specified `System.Text.StringBuilder` to the underlying `System.IO.TextWriter`, inserting tabs at the start of every line.</summary>
  /// <param name="value">The text to write.</param>
  /// <param name="cancellationToken">Token for canceling the operation.</param>
  /// <exception cref="T:System.OperationCanceledException">The cancellation token was canceled. This exception is stored into the returned task.</exception>
  /// <returns>A `System.Threading.Tasks.Task` representing the asynchronous operation.</returns>
  public Task WriteAsync(StringBuilder value, CancellationToken cancellationToken = default);

  /// <summary>Writes a line terminator.</summary>
  public void WriteLine();

  /// <summary>Writes the text representation of a Boolean, followed by a line terminator, to the text stream.</summary>
  /// <param name="value">The Boolean to write.</param>
  public void WriteLine(bool value);

  /// <summary>Writes a character, followed by a line terminator, to the text stream.</summary>
  /// <param name="value">The character to write.</param>
  public void WriteLine(char value);

  /// <summary>Writes a character array, followed by a line terminator, to the text stream.</summary>
  /// <param name="buffer">The character array to write.</param>
  public void WriteLine(char[] buffer);

  /// <summary>Writes a subarray of characters, followed by a line terminator, to the text stream.</summary>
  /// <param name="buffer">The character array to write data from.</param>
  /// <param name="index">Starting index in the buffer.</param>
  /// <param name="count">The number of characters to write.</param>
  public void WriteLine(char[] buffer, int index, int count);

  /// <summary>Writes the text representation of a Double, followed by a line terminator, to the text stream.</summary>
  /// <param name="value">The `double` to write.</param>
  public void WriteLine(double value);

  /// <summary>Writes the text representation of an integer, followed by a line terminator, to the text stream.</summary>
  /// <param name="value">The integer to write.</param>
  public void WriteLine(int value);

  /// <summary>Writes the text representation of an 8-byte integer, followed by a line terminator, to the text stream.</summary>
  /// <param name="value">The 8-byte integer to write.</param>
  public void WriteLine(long value);

  /// <summary>Writes the text representation of an object, followed by a line terminator, to the text stream.</summary>
  /// <param name="value">The object to write.</param>
  public void WriteLine(object value);

  /// <summary>Writes the text representation of a Single, followed by a line terminator, to the text stream.</summary>
  /// <param name="value">The `single` to write.</param>
  public void WriteLine(float value);

  /// <summary>Writes the specified string, followed by a line terminator, to the text stream.</summary>
  /// <param name="s">The string to write.</param>
  public void WriteLine(string s);

  /// <summary>Writes out a formatted string, followed by a line terminator, using the same semantics as specified.</summary>
  /// <param name="format">The formatting string.</param>
  /// <param name="arg0">The object to write into the formatted string.</param>
  public void WriteLine(string format, object arg0);

  /// <summary>Writes out a formatted string, followed by a line terminator, using the same semantics as specified.</summary>
  /// <param name="format">The formatting string to use.</param>
  /// <param name="arg0">The first object to write into the formatted string.</param>
  /// <param name="arg1">The second object to write into the formatted string.</param>
  public void WriteLine(string format, object arg0, object arg1);

  /// <summary>Writes out a formatted string, followed by a line terminator, using the same semantics as specified.</summary>
  /// <param name="format">The formatting string to use.</param>
  /// <param name="arg">The argument array to output.</param>
  public void WriteLine(string format, params object[] arg);

  /// <summary>Writes out a formatted string, followed by a line terminator, using the same semantics as specified.</summary>
  /// <param name="format">The formatting string to use.</param>
  /// <param name="arg">The argument span to output.</param>
  public void WriteLine(string format, ReadOnlySpan<object> arg);

  /// <summary>Writes the text representation of a UInt32, followed by a line terminator, to the text stream.</summary>
  /// <param name="value">A UInt32 to output.</param>
  public void WriteLine(uint value);

  /// <summary>Asynchronously writes the line terminator to the underlying `System.IO.TextWriter`.</summary>
  /// <returns>A `System.Threading.Tasks.Task` representing the asynchronous line writing operation.</returns>
  public Task WriteLineAsync();

  /// <summary>Asynchronously writes the specified `System.Char` to the underlying `System.IO.TextWriter` followed by a line terminator, inserting tabs at the start of every line.</summary>
  /// <param name="value">The character to write.</param>
  /// <returns>A `System.Threading.Tasks.Task` representing the asynchronous operation.</returns>
  public Task WriteLineAsync(char value);

  /// <summary>Asynchronously writes the specified number of characters from the specified buffer followed by a line terminator, to the underlying `System.IO.TextWriter`, starting at the specified index within the buffer, inserting tabs at the start of every line.</summary>
  /// <param name="buffer">The buffer containing characters to write.</param>
  /// <param name="index">The index within the buffer to start writing at.</param>
  /// <param name="count">The number of characters to write.</param>
  /// <returns>A `System.Threading.Tasks.Task` representing the asynchronous operation.</returns>
  public Task WriteLineAsync(char[] buffer, int index, int count);

  /// <summary>Asynchronously writes the specified characters followed by a line terminator to the underlying `System.IO.TextWriter`, inserting tabs at the start of every line.</summary>
  /// <param name="buffer">The characters to write.</param>
  /// <param name="cancellationToken">Token for canceling the operation.</param>
  /// <exception cref="T:System.OperationCanceledException">The cancellation token was canceled. This exception is stored into the returned task.</exception>
  /// <returns>A `System.Threading.Tasks.Task` representing the asynchronous operation.</returns>
  public Task WriteLineAsync(ReadOnlyMemory<char> buffer, CancellationToken cancellationToken = default);

  /// <summary>Asynchronously writes the specified string followed by a line terminator to the underlying `System.IO.TextWriter`, inserting tabs at the start of every line.</summary>
  /// <param name="value">The string to write.</param>
  /// <returns>A `System.Threading.Tasks.Task` representing the asynchronous operation.</returns>
  public Task WriteLineAsync(string value);

  /// <summary>Asynchronously writes the contents of the specified `System.Text.StringBuilder` followed by a line terminator to the underlying `System.IO.TextWriter`, inserting tabs at the start of every line.</summary>
  /// <param name="value">The text to write.</param>
  /// <param name="cancellationToken">Token for canceling the operation.</param>
  /// <exception cref="T:System.OperationCanceledException">The cancellation token was canceled. This exception is stored into the returned task.</exception>
  /// <returns>A `System.Threading.Tasks.Task` representing the asynchronous operation.</returns>
  public Task WriteLineAsync(StringBuilder value, CancellationToken cancellationToken = default);

  /// <summary>Writes the specified string to a line without tabs.</summary>
  /// <param name="s">The string to write.</param>
  public void WriteLineNoTabs(string s);

  /// <summary>Asynchronously writes the specified string to the underlying `System.IO.TextWriter` without inserting tabs.</summary>
  /// <param name="s">The string to write.</param>
  /// <returns>A `System.Threading.Tasks.Task` representing the asynchronous operation.</returns>
  public Task WriteLineNoTabsAsync(string s);
}

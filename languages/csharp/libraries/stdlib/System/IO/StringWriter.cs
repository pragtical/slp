using System.IO;

/// <summary>Implements a `System.IO.TextWriter` for writing information to a string. The information is stored in an underlying `System.Text.StringBuilder`.</summary>
public class StringWriter : TextWriter {

  /// <summary>Gets the `System.Text.Encoding` in which the output is written.</summary>
  /// <returns>The `Encoding` in which the output is written.</returns>
  public Encoding Encoding { get; }

  /// <summary>Initializes a new instance of the `System.IO.StringWriter` class.</summary>
  public StringWriter();

  /// <summary>Initializes a new instance of the `System.IO.StringWriter` class with the specified format control.</summary>
  /// <param name="formatProvider">An `System.IFormatProvider` object that controls formatting.</param>
  public StringWriter(IFormatProvider formatProvider);

  /// <summary>Initializes a new instance of the `System.IO.StringWriter` class that writes to the specified `System.Text.StringBuilder`.</summary>
  /// <param name="sb">The `System.Text.StringBuilder` object to write to.</param>
  /// <exception cref="T:System.ArgumentNullException">`sb` is `null`.</exception>
  public StringWriter(StringBuilder sb);

  /// <summary>Initializes a new instance of the `System.IO.StringWriter` class that writes to the specified `System.Text.StringBuilder` and has the specified format provider.</summary>
  /// <param name="sb">The `System.Text.StringBuilder` object to write to.</param>
  /// <param name="formatProvider">An `System.IFormatProvider` object that controls formatting.</param>
  /// <exception cref="T:System.ArgumentNullException">`sb` is `null`.</exception>
  public StringWriter(StringBuilder sb, IFormatProvider formatProvider);

  /// <summary>Closes the current `System.IO.StringWriter` and the underlying stream.</summary>
  public void Close();

  /// <summary>Asynchronously clears all buffers for the current writer and causes any buffered data to be written to the underlying device.</summary>
  /// <returns>A task that represents the asynchronous flush operation.</returns>
  public Task FlushAsync();

  /// <summary>Returns the underlying `System.Text.StringBuilder`.</summary>
  /// <returns>The underlying `StringBuilder`.</returns>
  public StringBuilder GetStringBuilder();

  /// <summary>Returns a string containing the characters written to the current `StringWriter` so far.</summary>
  /// <returns>The string containing the characters written to the current `StringWriter`.</returns>
  public string ToString();

  /// <summary>Writes a character to the string.</summary>
  /// <param name="value">The character to write.</param>
  /// <exception cref="T:System.ObjectDisposedException">The writer is closed.</exception>
  public void Write(char value);

  /// <summary>Writes a subarray of characters to the string.</summary>
  /// <param name="buffer">The character array to write data from.</param>
  /// <param name="index">The position in the buffer at which to start reading data.</param>
  /// <param name="count">The maximum number of characters to write.</param>
  /// <exception cref="T:System.ArgumentNullException">`buffer` is `null`.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`index` or `count` is negative.</exception>
  /// <exception cref="T:System.ArgumentException">(`index` + `count`)&gt; `buffer`. `Length`.</exception>
  /// <exception cref="T:System.ObjectDisposedException">The writer is closed.</exception>
  public void Write(char[] buffer, int index, int count);

  /// <summary>Writes the string representation of a span of chars to the current string.</summary>
  /// <param name="buffer">A span of chars to write to the string.</param>
  public void Write(ReadOnlySpan<char> buffer);

  /// <summary>Writes a string to the current string.</summary>
  /// <param name="value">The string to write.</param>
  /// <exception cref="T:System.ObjectDisposedException">The writer is closed.</exception>
  public void Write(string value);

  /// <summary>Writes the string representation of a string builder to the current string.</summary>
  /// <param name="value">The string builder to write to the string.</param>
  public void Write(StringBuilder value);

  /// <summary>Writes a character to the string asynchronously.</summary>
  /// <param name="value">The character to write to the string.</param>
  /// <exception cref="T:System.ObjectDisposedException">The string writer is disposed.</exception>
  /// <exception cref="T:System.InvalidOperationException">The string writer is currently in use by a previous write operation.</exception>
  /// <returns>A task that represents the asynchronous write operation.</returns>
  public Task WriteAsync(char value);

  /// <summary>Writes a subarray of characters to the string asynchronously.</summary>
  /// <param name="buffer">The character array to write data from.</param>
  /// <param name="index">The position in the buffer at which to start reading data.</param>
  /// <param name="count">The maximum number of characters to write.</param>
  /// <exception cref="T:System.ArgumentNullException">`buffer` is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">The `index` plus `count` is greater than the buffer length.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`index` or `count` is negative.</exception>
  /// <exception cref="T:System.ObjectDisposedException">The string writer is disposed.</exception>
  /// <exception cref="T:System.InvalidOperationException">The string writer is currently in use by a previous write operation.</exception>
  /// <returns>A task that represents the asynchronous write operation.</returns>
  public Task WriteAsync(char[] buffer, int index, int count);

  /// <summary>Asynchronously writes a memory region of characters to the string.</summary>
  /// <param name="buffer">The character memory region to write to the string.</param>
  /// <param name="cancellationToken">The token to monitor for cancellation requests. The default value is `System.Threading.CancellationToken.None`.</param>
  /// <exception cref="T:System.OperationCanceledException">The cancellation token was canceled. This exception is stored into the returned task.</exception>
  /// <returns>A task that represents the asynchronous write operation.</returns>
  public Task WriteAsync(ReadOnlyMemory<char> buffer, CancellationToken cancellationToken = default);

  /// <summary>Writes a string to the current string asynchronously.</summary>
  /// <param name="value">The string to write. If `value` is `null`, nothing is written to the text stream.</param>
  /// <exception cref="T:System.ObjectDisposedException">The string writer is disposed.</exception>
  /// <exception cref="T:System.InvalidOperationException">The string writer is currently in use by a previous write operation.</exception>
  /// <returns>A task that represents the asynchronous write operation.</returns>
  public Task WriteAsync(string value);

  /// <summary>Asynchronously writes the text representation of a string builder to the string.</summary>
  /// <param name="value">The string builder to write to the string.</param>
  /// <param name="cancellationToken">The token to monitor for cancellation requests. The default value is `System.Threading.CancellationToken.None`.</param>
  /// <exception cref="T:System.OperationCanceledException">The cancellation token was canceled. This exception is stored into the returned task.</exception>
  /// <returns>A task that represents the asynchronous write operation.</returns>
  public Task WriteAsync(StringBuilder value, CancellationToken cancellationToken = default);

  /// <summary>Writes the text representation a span of characters to the string, followed by a line terminator.</summary>
  /// <param name="buffer">The span of characters to write to the string.</param>
  public void WriteLine(ReadOnlySpan<char> buffer);

  /// <summary>Writes the text representation of a string builder to the string, followed by a line terminator.</summary>
  /// <param name="value">The string, as a string builder, to write to the string.</param>
  public void WriteLine(StringBuilder value);

  /// <summary>Asynchronously writes a character to the string, followed by a line terminator.</summary>
  /// <param name="value">The character to write to the string.</param>
  /// <exception cref="T:System.ObjectDisposedException">The string writer is disposed.</exception>
  /// <exception cref="T:System.InvalidOperationException">The string writer is currently in use by a previous write operation.</exception>
  /// <returns>A task that represents the asynchronous write operation.</returns>
  public Task WriteLineAsync(char value);

  /// <summary>asynchronously writes a subarray of characters to the string, followed by a line terminator.</summary>
  /// <param name="buffer">The character array to write data from.</param>
  /// <param name="index">The position in the buffer at which to start reading data.</param>
  /// <param name="count">The maximum number of characters to write.</param>
  /// <exception cref="T:System.ArgumentNullException">`buffer` is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">The `index` plus `count` is greater than the buffer length.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`index` or `count` is negative.</exception>
  /// <exception cref="T:System.ObjectDisposedException">The string writer is disposed.</exception>
  /// <exception cref="T:System.InvalidOperationException">The string writer is currently in use by a previous write operation.</exception>
  /// <returns>A task that represents the asynchronous write operation.</returns>
  public Task WriteLineAsync(char[] buffer, int index, int count);

  /// <summary>Asynchronously writes the string representation of the memory region of characters to the current string, followed by a line terminator.</summary>
  /// <param name="buffer">A memory region of characters to write to the string.</param>
  /// <param name="cancellationToken">The token to monitor for cancellation requests. The default value is `System.Threading.CancellationToken.None`.</param>
  /// <exception cref="T:System.OperationCanceledException">The cancellation token was canceled. This exception is stored into the returned task.</exception>
  /// <returns>A task that represents the asynchronous write operation.</returns>
  public Task WriteLineAsync(ReadOnlyMemory<char> buffer, CancellationToken cancellationToken = default);

  /// <summary>Asynchronously writes a string to the current string, followed by a line terminator.</summary>
  /// <param name="value">The string to write. If the value is `null`, only a line terminator is written.</param>
  /// <exception cref="T:System.ObjectDisposedException">The string writer is disposed.</exception>
  /// <exception cref="T:System.InvalidOperationException">The string writer is currently in use by a previous write operation.</exception>
  /// <returns>A task that represents the asynchronous write operation.</returns>
  public Task WriteLineAsync(string value);

  /// <summary>Asynchronously writes the string representation of the string builder to the current string, followed by a line terminator.</summary>
  /// <param name="value">The string builder to write to the string.</param>
  /// <param name="cancellationToken">The token to monitor for cancellation requests. The default value is `System.Threading.CancellationToken.None`.</param>
  /// <exception cref="T:System.OperationCanceledException">The cancellation token was canceled. This exception is stored into the returned task.</exception>
  /// <returns>A task that represents the asynchronous write operation.</returns>
  public Task WriteLineAsync(StringBuilder value, CancellationToken cancellationToken = default);
}

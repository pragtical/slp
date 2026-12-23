using System.IO;

/// <summary>Represents a writer that can write a sequential series of characters. This class is abstract.</summary>
public class TextWriter : MarshalByRefObject {

  /// <summary>Provides a `TextWriter` with no backing store that can be written to, but not read from.</summary>
  public static TextWriter Null;

  /// <summary>When overridden in a derived class, returns the character encoding in which the output is written.</summary>
  /// <returns>The character encoding in which the output is written.</returns>
  public Encoding Encoding { get; }

  /// <summary>Gets an object that controls formatting.</summary>
  /// <returns>An `System.IFormatProvider` object for a specific culture, or the formatting of the current culture if no other culture is specified.</returns>
  public IFormatProvider FormatProvider { get; }

  /// <summary>Gets or sets the line terminator string used by the current `TextWriter`.</summary>
  /// <returns>The line terminator string for the current `TextWriter`.</returns>
  public string NewLine { get; set; }

  /// <summary>Closes the current writer and releases any system resources associated with the writer.</summary>
  public void Close();

  /// <summary>Creates an instance of `System.IO.TextWriter` that writes supplied inputs to each of the writers in `writers`.</summary>
  /// <param name="writers">The `System.IO.TextWriter` instances to which all operations should be broadcast (multiplexed).</param>
  /// <exception cref="T:System.ArgumentNullException">`writers` is `null` or it contains a `null`.</exception>
  /// <returns>An instance of `System.IO.TextWriter` that writes supplied inputs to each of the writers in `writers`</returns>
  public static TextWriter CreateBroadcasting(params TextWriter[] writers);

  /// <summary>Releases all resources used by the `System.IO.TextWriter` object.</summary>
  public void Dispose();

  /// <summary>Asynchronously releases all resources used by the `System.IO.TextWriter` object.</summary>
  /// <returns>A task that represents the asynchronous dispose operation.</returns>
  public ValueTask DisposeAsync();

  /// <summary>Clears all buffers for the current writer and causes any buffered data to be written to the underlying device.</summary>
  public void Flush();

  /// <summary>Asynchronously clears all buffers for the current writer and causes any buffered data to be written to the underlying device.</summary>
  /// <exception cref="T:System.ObjectDisposedException">The text writer is disposed.</exception>
  /// <exception cref="T:System.InvalidOperationException">The writer is currently in use by a previous write operation.</exception>
  /// <returns>A task that represents the asynchronous flush operation.</returns>
  public Task FlushAsync();

  /// <summary>Asynchronously clears all buffers for the current writer and causes any buffered data to be written to the underlying device.</summary>
  /// <param name="cancellationToken">The `System.Threading.CancellationToken` to monitor for cancellation requests.</param>
  /// <exception cref="T:System.ObjectDisposedException">The text writer is disposed.</exception>
  /// <exception cref="T:System.InvalidOperationException">The writer is currently in use by a previous write operation.</exception>
  /// <exception cref="T:System.OperationCanceledException">The cancellation token was canceled. This exception is stored into the returned task.</exception>
  /// <returns>A `System.Threading.Tasks.Task` that represents the asynchronous flush operation.</returns>
  public Task FlushAsync(CancellationToken cancellationToken);

  /// <summary>Creates a thread-safe wrapper around the specified `TextWriter`.</summary>
  /// <param name="writer">The `TextWriter` to synchronize.</param>
  /// <exception cref="T:System.ArgumentNullException">`writer` is `null`.</exception>
  /// <returns>A thread-safe wrapper.</returns>
  public static TextWriter Synchronized(TextWriter writer);

  /// <summary>Writes the text representation of a `Boolean` value to the text stream.</summary>
  /// <param name="value">The `Boolean` value to write.</param>
  /// <exception cref="T:System.ObjectDisposedException">The `System.IO.TextWriter` is closed.</exception>
  /// <exception cref="T:System.IO.IOException">An I/O error occurs.</exception>
  public void Write(bool value);

  /// <summary>Writes a character to the text stream.</summary>
  /// <param name="value">The character to write to the text stream.</param>
  /// <exception cref="T:System.ObjectDisposedException">The `System.IO.TextWriter` is closed.</exception>
  /// <exception cref="T:System.IO.IOException">An I/O error occurs.</exception>
  public void Write(char value);

  /// <summary>Call `Write(value)`.</summary>
  public void Write(Rune value);

  /// <summary>Writes a character array to the text stream.</summary>
  /// <param name="buffer">The character array to write to the text stream.</param>
  /// <exception cref="T:System.ObjectDisposedException">The `System.IO.TextWriter` is closed.</exception>
  /// <exception cref="T:System.IO.IOException">An I/O error occurs.</exception>
  public void Write(char[] buffer);

  /// <summary>Writes a subarray of characters to the text stream.</summary>
  /// <param name="buffer">The character array to write data from.</param>
  /// <param name="index">The character position in the buffer at which to start retrieving data.</param>
  /// <param name="count">The number of characters to write.</param>
  /// <exception cref="T:System.ArgumentException">The buffer length minus `index` is less than `count`.</exception>
  /// <exception cref="T:System.ArgumentNullException">The `buffer` parameter is `null`.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`index` or `count` is negative.</exception>
  /// <exception cref="T:System.ObjectDisposedException">The `System.IO.TextWriter` is closed.</exception>
  /// <exception cref="T:System.IO.IOException">An I/O error occurs.</exception>
  public void Write(char[] buffer, int index, int count);

  /// <summary>Writes the text representation of a decimal value to the text stream.</summary>
  /// <param name="value">The decimal value to write.</param>
  /// <exception cref="T:System.ObjectDisposedException">The `System.IO.TextWriter` is closed.</exception>
  /// <exception cref="T:System.IO.IOException">An I/O error occurs.</exception>
  public void Write(decimal value);

  /// <summary>Writes the text representation of an 8-byte floating-point value to the text stream.</summary>
  /// <param name="value">The 8-byte floating-point value to write.</param>
  /// <exception cref="T:System.ObjectDisposedException">The `System.IO.TextWriter` is closed.</exception>
  /// <exception cref="T:System.IO.IOException">An I/O error occurs.</exception>
  public void Write(double value);

  /// <summary>Writes the text representation of a 4-byte signed integer to the text stream.</summary>
  /// <param name="value">The 4-byte signed integer to write.</param>
  /// <exception cref="T:System.ObjectDisposedException">The `System.IO.TextWriter` is closed.</exception>
  /// <exception cref="T:System.IO.IOException">An I/O error occurs.</exception>
  public void Write(int value);

  /// <summary>Writes the text representation of an 8-byte signed integer to the text stream.</summary>
  /// <param name="value">The 8-byte signed integer to write.</param>
  /// <exception cref="T:System.ObjectDisposedException">The `System.IO.TextWriter` is closed.</exception>
  /// <exception cref="T:System.IO.IOException">An I/O error occurs.</exception>
  public void Write(long value);

  /// <summary>Writes the text representation of an object to the text stream by calling the `ToString` method on that object.</summary>
  /// <param name="value">The object to write.</param>
  /// <exception cref="T:System.ObjectDisposedException">The `System.IO.TextWriter` is closed.</exception>
  /// <exception cref="T:System.IO.IOException">An I/O error occurs.</exception>
  public void Write(object value);

  /// <summary>Writes a character span to the text stream.</summary>
  /// <param name="buffer">The character span to write.</param>
  public void Write(ReadOnlySpan<char> buffer);

  /// <summary>Writes the text representation of a 4-byte floating-point value to the text stream.</summary>
  /// <param name="value">The 4-byte floating-point value to write.</param>
  /// <exception cref="T:System.ObjectDisposedException">The `System.IO.TextWriter` is closed.</exception>
  /// <exception cref="T:System.IO.IOException">An I/O error occurs.</exception>
  public void Write(float value);

  /// <summary>Writes a string to the text stream.</summary>
  /// <param name="value">The string to write.</param>
  /// <exception cref="T:System.ObjectDisposedException">The `System.IO.TextWriter` is closed.</exception>
  /// <exception cref="T:System.IO.IOException">An I/O error occurs.</exception>
  public void Write(string value);

  /// <summary>Writes a formatted string to the text stream, using the same semantics as the `System.String.Format(System.String,System.Object)` method.</summary>
  /// <param name="format">A composite format string.</param>
  /// <param name="arg0">The object to format and write.</param>
  /// <exception cref="T:System.ArgumentNullException">`format` is `null`.</exception>
  /// <exception cref="T:System.ObjectDisposedException">The `System.IO.TextWriter` is closed.</exception>
  /// <exception cref="T:System.IO.IOException">An I/O error occurs.</exception>
  /// <exception cref="T:System.FormatException">`format` is not a valid composite format string. -or- The index of a format item is less than 0 (zero), or greater than or equal to the number of objects to be formatted (which, for this method overload, is one).</exception>
  public void Write(string format, object arg0);

  /// <summary>Writes a formatted string to the text stream using the same semantics as the `System.String.Format(System.String,System.Object,System.Object)` method.</summary>
  /// <param name="format">A composite format string.</param>
  /// <param name="arg0">The first object to format and write.</param>
  /// <param name="arg1">The second object to format and write.</param>
  /// <exception cref="T:System.ArgumentNullException">`format` is `null`.</exception>
  /// <exception cref="T:System.ObjectDisposedException">The `System.IO.TextWriter` is closed.</exception>
  /// <exception cref="T:System.IO.IOException">An I/O error occurs.</exception>
  /// <exception cref="T:System.FormatException">`format` is not a valid composite format string. -or- The index of a format item is less than 0 (zero) or greater than or equal to the number of objects to be formatted (which, for this method overload, is two).</exception>
  public void Write(string format, object arg0, object arg1);

  /// <summary>Writes a formatted string to the text stream, using the same semantics as the `System.String.Format(System.String,System.Object,System.Object,System.Object)` method.</summary>
  /// <param name="format">A composite format string.</param>
  /// <param name="arg0">The first object to format and write.</param>
  /// <param name="arg1">The second object to format and write.</param>
  /// <param name="arg2">The third object to format and write.</param>
  /// <exception cref="T:System.ArgumentNullException">`format` is `null`.</exception>
  /// <exception cref="T:System.ObjectDisposedException">The `System.IO.TextWriter` is closed.</exception>
  /// <exception cref="T:System.IO.IOException">An I/O error occurs.</exception>
  /// <exception cref="T:System.FormatException">`format` is not a valid composite format string. -or- The index of a format item is less than 0 (zero), or greater than or equal to the number of objects to be formatted (which, for this method overload, is three).</exception>
  public void Write(string format, object arg0, object arg1, object arg2);

  /// <summary>Writes a formatted string to the text stream, using the same semantics as the `System.String.Format(System.String,System.Object[])` method.</summary>
  /// <param name="format">A composite format string.</param>
  /// <param name="arg">An object array that contains zero or more objects to format and write.</param>
  /// <exception cref="T:System.ArgumentNullException">`format` or `arg` is `null`.</exception>
  /// <exception cref="T:System.ObjectDisposedException">The `System.IO.TextWriter` is closed.</exception>
  /// <exception cref="T:System.IO.IOException">An I/O error occurs.</exception>
  /// <exception cref="T:System.FormatException">`format` is not a valid composite format string. -or- The index of a format item is less than 0 (zero), or greater than or equal to the length of the `arg` array.</exception>
  public void Write(string format, params object[] arg);

  /// <summary>Writes a formatted string to the text stream, using the same semantics as `System.String.Format(System.String,System.ReadOnlySpan{System.Object})`.</summary>
  /// <param name="format">A composite format string.</param>
  /// <param name="arg">An object span that contains zero or more objects to format and write.</param>
  public void Write(string format, ReadOnlySpan<object> arg);

  /// <summary>Writes a string builder to the text stream.</summary>
  /// <param name="value">The string, as a string builder, to write to the text stream.</param>
  public void Write(StringBuilder value);

  /// <summary>Writes the text representation of a 4-byte unsigned integer to the text stream.</summary>
  /// <param name="value">The 4-byte unsigned integer to write.</param>
  /// <exception cref="T:System.ObjectDisposedException">The `System.IO.TextWriter` is closed.</exception>
  /// <exception cref="T:System.IO.IOException">An I/O error occurs.</exception>
  public void Write(uint value);

  /// <summary>Writes the text representation of an 8-byte unsigned integer to the text stream.</summary>
  /// <param name="value">The 8-byte unsigned integer to write.</param>
  /// <exception cref="T:System.ObjectDisposedException">The `System.IO.TextWriter` is closed.</exception>
  /// <exception cref="T:System.IO.IOException">An I/O error occurs.</exception>
  public void Write(ulong value);

  /// <summary>Writes a character to the text stream asynchronously.</summary>
  /// <param name="value">The character to write to the text stream.</param>
  /// <exception cref="T:System.ObjectDisposedException">The text writer is disposed.</exception>
  /// <exception cref="T:System.InvalidOperationException">The text writer is currently in use by a previous write operation.</exception>
  /// <returns>A task that represents the asynchronous write operation.</returns>
  public Task WriteAsync(char value);

  /// <summary>Call `WriteAsync(value)` to obtain a `Task` value.</summary>
  public Task WriteAsync(Rune value);

  /// <summary>Writes a character array to the text stream asynchronously.</summary>
  /// <param name="buffer">The character array to write to the text stream. If `buffer` is `null`, nothing is written.</param>
  /// <exception cref="T:System.ObjectDisposedException">The text writer is disposed.</exception>
  /// <exception cref="T:System.InvalidOperationException">The text writer is currently in use by a previous write operation.</exception>
  /// <returns>A task that represents the asynchronous write operation.</returns>
  public Task WriteAsync(char[] buffer);

  /// <summary>Writes a subarray of characters to the text stream asynchronously.</summary>
  /// <param name="buffer">The character array to write data from.</param>
  /// <param name="index">The character position in the buffer at which to start retrieving data.</param>
  /// <param name="count">The number of characters to write.</param>
  /// <exception cref="T:System.ArgumentNullException">`buffer` is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">The `index` plus `count` is greater than the buffer length.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`index` or `count` is negative.</exception>
  /// <exception cref="T:System.ObjectDisposedException">The text writer is disposed.</exception>
  /// <exception cref="T:System.InvalidOperationException">The text writer is currently in use by a previous write operation.</exception>
  /// <returns>A task that represents the asynchronous write operation.</returns>
  public Task WriteAsync(char[] buffer, int index, int count);

  /// <summary>Asynchronously writes a character memory region to the text stream.</summary>
  /// <param name="buffer">The character memory region to write to the text stream.</param>
  /// <param name="cancellationToken">The token to monitor for cancellation requests. The default value is `System.Threading.CancellationToken.None`.</param>
  /// <exception cref="T:System.OperationCanceledException">The cancellation token was canceled. This exception is stored into the returned task.</exception>
  /// <returns>A task that represents the asynchronous write operation.</returns>
  public Task WriteAsync(ReadOnlyMemory<char> buffer, CancellationToken cancellationToken = default);

  /// <summary>Writes a string to the text stream asynchronously.</summary>
  /// <param name="value">The string to write. If `value` is `null`, nothing is written to the text stream.</param>
  /// <exception cref="T:System.ObjectDisposedException">The text writer is disposed.</exception>
  /// <exception cref="T:System.InvalidOperationException">The text writer is currently in use by a previous write operation.</exception>
  /// <returns>A task that represents the asynchronous write operation.</returns>
  public Task WriteAsync(string value);

  /// <summary>Call `WriteAsync(value, cancellationToken)` to obtain a `Task` value.</summary>
  public Task WriteAsync(string value, CancellationToken cancellationToken);

  /// <summary>Asynchronously writes a string builder to the text stream.</summary>
  /// <param name="value">The string, as a string builder, to write to the text stream.</param>
  /// <param name="cancellationToken">The token to monitor for cancellation requests. The default value is `System.Threading.CancellationToken.None`.</param>
  /// <exception cref="T:System.OperationCanceledException">The cancellation token was canceled. This exception is stored into the returned task.</exception>
  /// <returns>A task that represents the asynchronous write operation.</returns>
  public Task WriteAsync(StringBuilder value, CancellationToken cancellationToken = default);

  /// <summary>Writes a line terminator to the text stream.</summary>
  /// <exception cref="T:System.ObjectDisposedException">The `System.IO.TextWriter` is closed.</exception>
  /// <exception cref="T:System.IO.IOException">An I/O error occurs.</exception>
  public void WriteLine();

  /// <summary>Writes the text representation of a `Boolean` value to the text stream, followed by a line terminator.</summary>
  /// <param name="value">The `Boolean` value to write.</param>
  /// <exception cref="T:System.ObjectDisposedException">The `System.IO.TextWriter` is closed.</exception>
  /// <exception cref="T:System.IO.IOException">An I/O error occurs.</exception>
  public void WriteLine(bool value);

  /// <summary>Writes a character to the text stream, followed by a line terminator.</summary>
  /// <param name="value">The character to write to the text stream.</param>
  /// <exception cref="T:System.ObjectDisposedException">The `System.IO.TextWriter` is closed.</exception>
  /// <exception cref="T:System.IO.IOException">An I/O error occurs.</exception>
  public void WriteLine(char value);

  /// <summary>Call `WriteLine(value)`.</summary>
  public void WriteLine(Rune value);

  /// <summary>Writes an array of characters to the text stream, followed by a line terminator.</summary>
  /// <param name="buffer">The character array from which data is read.</param>
  /// <exception cref="T:System.ObjectDisposedException">The `System.IO.TextWriter` is closed.</exception>
  /// <exception cref="T:System.IO.IOException">An I/O error occurs.</exception>
  public void WriteLine(char[] buffer);

  /// <summary>Writes a subarray of characters to the text stream, followed by a line terminator.</summary>
  /// <param name="buffer">The character array from which data is read.</param>
  /// <param name="index">The character position in `buffer` at which to start reading data.</param>
  /// <param name="count">The maximum number of characters to write.</param>
  /// <exception cref="T:System.ArgumentException">The buffer length minus `index` is less than `count`.</exception>
  /// <exception cref="T:System.ArgumentNullException">The `buffer` parameter is `null`.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`index` or `count` is negative.</exception>
  /// <exception cref="T:System.ObjectDisposedException">The `System.IO.TextWriter` is closed.</exception>
  /// <exception cref="T:System.IO.IOException">An I/O error occurs.</exception>
  public void WriteLine(char[] buffer, int index, int count);

  /// <summary>Writes the text representation of a decimal value to the text stream, followed by a line terminator.</summary>
  /// <param name="value">The decimal value to write.</param>
  /// <exception cref="T:System.ObjectDisposedException">The `System.IO.TextWriter` is closed.</exception>
  /// <exception cref="T:System.IO.IOException">An I/O error occurs.</exception>
  public void WriteLine(decimal value);

  /// <summary>Writes the text representation of a 8-byte floating-point value to the text stream, followed by a line terminator.</summary>
  /// <param name="value">The 8-byte floating-point value to write.</param>
  /// <exception cref="T:System.ObjectDisposedException">The `System.IO.TextWriter` is closed.</exception>
  /// <exception cref="T:System.IO.IOException">An I/O error occurs.</exception>
  public void WriteLine(double value);

  /// <summary>Writes the text representation of a 4-byte signed integer to the text stream, followed by a line terminator.</summary>
  /// <param name="value">The 4-byte signed integer to write.</param>
  /// <exception cref="T:System.ObjectDisposedException">The `System.IO.TextWriter` is closed.</exception>
  /// <exception cref="T:System.IO.IOException">An I/O error occurs.</exception>
  public void WriteLine(int value);

  /// <summary>Writes the text representation of an 8-byte signed integer to the text stream, followed by a line terminator.</summary>
  /// <param name="value">The 8-byte signed integer to write.</param>
  /// <exception cref="T:System.ObjectDisposedException">The `System.IO.TextWriter` is closed.</exception>
  /// <exception cref="T:System.IO.IOException">An I/O error occurs.</exception>
  public void WriteLine(long value);

  /// <summary>Writes the text representation of an object to the text stream, by calling the `ToString` method on that object, followed by a line terminator.</summary>
  /// <param name="value">The object to write. If `value` is `null`, only the line terminator is written.</param>
  /// <exception cref="T:System.ObjectDisposedException">The `System.IO.TextWriter` is closed.</exception>
  /// <exception cref="T:System.IO.IOException">An I/O error occurs.</exception>
  public void WriteLine(object value);

  /// <summary>Writes the text representation of a character span to the text stream, followed by a line terminator.</summary>
  /// <param name="buffer">The char span value to write to the text stream.</param>
  public void WriteLine(ReadOnlySpan<char> buffer);

  /// <summary>Writes the text representation of a 4-byte floating-point value to the text stream, followed by a line terminator.</summary>
  /// <param name="value">The 4-byte floating-point value to write.</param>
  /// <exception cref="T:System.ObjectDisposedException">The `System.IO.TextWriter` is closed.</exception>
  /// <exception cref="T:System.IO.IOException">An I/O error occurs.</exception>
  public void WriteLine(float value);

  /// <summary>Writes a string to the text stream, followed by a line terminator.</summary>
  /// <param name="value">The string to write. If `value` is `null`, only the line terminator is written.</param>
  /// <exception cref="T:System.ObjectDisposedException">The `System.IO.TextWriter` is closed.</exception>
  /// <exception cref="T:System.IO.IOException">An I/O error occurs.</exception>
  public void WriteLine(string value);

  /// <summary>Writes a formatted string and a new line to the text stream, using the same semantics as the `System.String.Format(System.String,System.Object)` method.</summary>
  /// <param name="format">A composite format string.</param>
  /// <param name="arg0">The object to format and write.</param>
  /// <exception cref="T:System.ArgumentNullException">`format` is `null`.</exception>
  /// <exception cref="T:System.ObjectDisposedException">The `System.IO.TextWriter` is closed.</exception>
  /// <exception cref="T:System.IO.IOException">An I/O error occurs.</exception>
  /// <exception cref="T:System.FormatException">`format` is not a valid composite format string. -or- The index of a format item is less than 0 (zero), or greater than or equal to the number of objects to be formatted (which, for this method overload, is one).</exception>
  public void WriteLine(string format, object arg0);

  /// <summary>Writes a formatted string and a new line to the text stream, using the same semantics as the `System.String.Format(System.String,System.Object,System.Object)` method.</summary>
  /// <param name="format">A composite format string.</param>
  /// <param name="arg0">The first object to format and write.</param>
  /// <param name="arg1">The second object to format and write.</param>
  /// <exception cref="T:System.ArgumentNullException">`format` is `null`.</exception>
  /// <exception cref="T:System.ObjectDisposedException">The `System.IO.TextWriter` is closed.</exception>
  /// <exception cref="T:System.IO.IOException">An I/O error occurs.</exception>
  /// <exception cref="T:System.FormatException">`format` is not a valid composite format string. -or- The index of a format item is less than 0 (zero), or greater than or equal to the number of objects to be formatted (which, for this method overload, is two).</exception>
  public void WriteLine(string format, object arg0, object arg1);

  /// <summary>Writes out a formatted string and a new line to the text stream, using the same semantics as `System.String.Format(System.String,System.Object)`.</summary>
  /// <param name="format">A composite format string.</param>
  /// <param name="arg0">The first object to format and write.</param>
  /// <param name="arg1">The second object to format and write.</param>
  /// <param name="arg2">The third object to format and write.</param>
  /// <exception cref="T:System.ArgumentNullException">`format` is `null`.</exception>
  /// <exception cref="T:System.ObjectDisposedException">The `System.IO.TextWriter` is closed.</exception>
  /// <exception cref="T:System.IO.IOException">An I/O error occurs.</exception>
  /// <exception cref="T:System.FormatException">`format` is not a valid composite format string. -or- The index of a format item is less than 0 (zero), or greater than or equal to the number of objects to be formatted (which, for this method overload, is three).</exception>
  public void WriteLine(string format, object arg0, object arg1, object arg2);

  /// <summary>Writes out a formatted string and a new line to the text stream, using the same semantics as `System.String.Format(System.String,System.Object)`.</summary>
  /// <param name="format">A composite format string.</param>
  /// <param name="arg">An object array that contains zero or more objects to format and write.</param>
  /// <exception cref="T:System.ArgumentNullException">A string or object is passed in as `null`.</exception>
  /// <exception cref="T:System.ObjectDisposedException">The `System.IO.TextWriter` is closed.</exception>
  /// <exception cref="T:System.IO.IOException">An I/O error occurs.</exception>
  /// <exception cref="T:System.FormatException">`format` is not a valid composite format string. -or- The index of a format item is less than 0 (zero), or greater than or equal to the length of the `arg` array.</exception>
  public void WriteLine(string format, params object[] arg);

  /// <summary>Writes out a formatted string and a new line to the text stream, using the same semantics as `System.String.Format(System.String,System.ReadOnlySpan{System.Object})`.</summary>
  /// <param name="format">A composite format string.</param>
  /// <param name="arg">An object span that contains zero or more objects to format and write.</param>
  public void WriteLine(string format, ReadOnlySpan<object> arg);

  /// <summary>Writes the text representation of a string builder to the text stream, followed by a line terminator.</summary>
  /// <param name="value">The string, as a string builder, to write to the text stream.</param>
  public void WriteLine(StringBuilder value);

  /// <summary>Writes the text representation of a 4-byte unsigned integer to the text stream, followed by a line terminator.</summary>
  /// <param name="value">The 4-byte unsigned integer to write.</param>
  /// <exception cref="T:System.ObjectDisposedException">The `System.IO.TextWriter` is closed.</exception>
  /// <exception cref="T:System.IO.IOException">An I/O error occurs.</exception>
  public void WriteLine(uint value);

  /// <summary>Writes the text representation of an 8-byte unsigned integer to the text stream, followed by a line terminator.</summary>
  /// <param name="value">The 8-byte unsigned integer to write.</param>
  /// <exception cref="T:System.ObjectDisposedException">The `System.IO.TextWriter` is closed.</exception>
  /// <exception cref="T:System.IO.IOException">An I/O error occurs.</exception>
  public void WriteLine(ulong value);

  /// <summary>Asynchronously writes a line terminator to the text stream.</summary>
  /// <exception cref="T:System.ObjectDisposedException">The text writer is disposed.</exception>
  /// <exception cref="T:System.InvalidOperationException">The text writer is currently in use by a previous write operation.</exception>
  /// <returns>A task that represents the asynchronous write operation.</returns>
  public Task WriteLineAsync();

  /// <summary>Call `WriteLineAsync(cancellationToken)` to obtain a `Task` value.</summary>
  public Task WriteLineAsync(CancellationToken cancellationToken);

  /// <summary>Asynchronously writes a character to the text stream, followed by a line terminator.</summary>
  /// <param name="value">The character to write to the text stream.</param>
  /// <exception cref="T:System.ObjectDisposedException">The text writer is disposed.</exception>
  /// <exception cref="T:System.InvalidOperationException">The text writer is currently in use by a previous write operation.</exception>
  /// <returns>A task that represents the asynchronous write operation.</returns>
  public Task WriteLineAsync(char value);

  /// <summary>Call `WriteLineAsync(value)` to obtain a `Task` value.</summary>
  public Task WriteLineAsync(Rune value);

  /// <summary>Asynchronously writes an array of characters to the text stream, followed by a line terminator.</summary>
  /// <param name="buffer">The character array to write to the text stream. If the character array is `null`, only the line terminator is written.</param>
  /// <exception cref="T:System.ObjectDisposedException">The text writer is disposed.</exception>
  /// <exception cref="T:System.InvalidOperationException">The text writer is currently in use by a previous write operation.</exception>
  /// <returns>A task that represents the asynchronous write operation.</returns>
  public Task WriteLineAsync(char[] buffer);

  /// <summary>Asynchronously writes a subarray of characters to the text stream, followed by a line terminator.</summary>
  /// <param name="buffer">The character array to write data from.</param>
  /// <param name="index">The character position in the buffer at which to start retrieving data.</param>
  /// <param name="count">The number of characters to write.</param>
  /// <exception cref="T:System.ArgumentNullException">`buffer` is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">The `index` plus `count` is greater than the buffer length.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`index` or `count` is negative.</exception>
  /// <exception cref="T:System.ObjectDisposedException">The text writer is disposed.</exception>
  /// <exception cref="T:System.InvalidOperationException">The text writer is currently in use by a previous write operation.</exception>
  /// <returns>A task that represents the asynchronous write operation.</returns>
  public Task WriteLineAsync(char[] buffer, int index, int count);

  /// <summary>Asynchronously writes the text representation of a character memory region to the text stream, followed by a line terminator.</summary>
  /// <param name="buffer">The character memory region to write to the text stream.</param>
  /// <param name="cancellationToken">The token to monitor for cancellation requests. The default value is `System.Threading.CancellationToken.None`.</param>
  /// <exception cref="T:System.OperationCanceledException">The cancellation token was canceled. This exception is stored into the returned task.</exception>
  /// <returns>A task that represents the asynchronous write operation.</returns>
  public Task WriteLineAsync(ReadOnlyMemory<char> buffer, CancellationToken cancellationToken = default);

  /// <summary>Asynchronously writes a string to the text stream, followed by a line terminator.</summary>
  /// <param name="value">The string to write. If the value is `null`, only a line terminator is written.</param>
  /// <exception cref="T:System.ObjectDisposedException">The text writer is disposed.</exception>
  /// <exception cref="T:System.InvalidOperationException">The text writer is currently in use by a previous write operation.</exception>
  /// <returns>A task that represents the asynchronous write operation.</returns>
  public Task WriteLineAsync(string value);

  /// <summary>Call `WriteLineAsync(value, cancellationToken)` to obtain a `Task` value.</summary>
  public Task WriteLineAsync(string value, CancellationToken cancellationToken);

  /// <summary>Asynchronously writes the text representation of a string builder to the text stream, followed by a line terminator.</summary>
  /// <param name="value">The string, as a string builder, to write to the text stream.</param>
  /// <param name="cancellationToken">The token to monitor for cancellation requests. The default value is `System.Threading.CancellationToken.None`.</param>
  /// <exception cref="T:System.OperationCanceledException">The cancellation token was canceled. This exception is stored into the returned task.</exception>
  /// <returns>A task that represents the asynchronous write operation.</returns>
  public Task WriteLineAsync(StringBuilder value, CancellationToken cancellationToken = default);
}

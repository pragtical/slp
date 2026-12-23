using System.IO;

/// <summary>Implements a `System.IO.TextWriter` for writing characters to a stream in a particular encoding.</summary>
public class StreamWriter : TextWriter {

  /// <summary>Provides a `StreamWriter` with no backing store that can be written to, but not read from.</summary>
  public static StreamWriter Null;

  /// <summary>Gets or sets a value indicating whether the `System.IO.StreamWriter` will flush its buffer to the underlying stream after every call to `System.IO.StreamWriter.Write(System.Char)`.</summary>
  /// <returns>`true` to force `System.IO.StreamWriter` to flush its buffer; otherwise, `false`.</returns>
  public bool AutoFlush { get; set; }

  /// <summary>Gets the underlying stream that interfaces with a backing store.</summary>
  /// <returns>The stream this `StreamWriter` is writing to.</returns>
  public Stream BaseStream { get; }

  /// <summary>Gets the `System.Text.Encoding` in which the output is written.</summary>
  /// <returns>The `System.Text.Encoding` specified in the constructor for the current instance, or `System.Text.UTF8Encoding` if an encoding was not specified.</returns>
  public Encoding Encoding { get; }

  /// <summary>Initializes a new instance of the `System.IO.StreamWriter` class for the specified stream by using UTF-8 encoding and the default buffer size.</summary>
  /// <param name="stream">The stream to write to.</param>
  /// <exception cref="T:System.ArgumentException">`stream` is not writable.</exception>
  /// <exception cref="T:System.ArgumentNullException">`stream` is `null`.</exception>
  public StreamWriter(Stream stream);

  /// <summary>Initializes a new instance of the `System.IO.StreamWriter` class for the specified stream by using the specified encoding and the default buffer size.</summary>
  /// <param name="stream">The stream to write to.</param>
  /// <param name="encoding">The character encoding to use.</param>
  /// <exception cref="T:System.ArgumentNullException">`stream` or `encoding` is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">`stream` is not writable.</exception>
  public StreamWriter(Stream stream, Encoding encoding);

  /// <summary>Initializes a new instance of the `System.IO.StreamWriter` class for the specified stream by using the specified encoding and buffer size.</summary>
  /// <param name="stream">The stream to write to.</param>
  /// <param name="encoding">The character encoding to use.</param>
  /// <param name="bufferSize">The buffer size, in characters.</param>
  /// <exception cref="T:System.ArgumentNullException">`stream` or `encoding` is `null`.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`bufferSize` is less than or equal to zero, except for -1, which is allowed to indicate the default buffer size.</exception>
  /// <exception cref="T:System.ArgumentException">`stream` is not writable.</exception>
  public StreamWriter(Stream stream, Encoding encoding, int bufferSize);

  /// <summary>Initializes a new instance of the `System.IO.StreamWriter` class for the specified stream by using the specified encoding and buffer size, and optionally leaves the stream open.</summary>
  /// <param name="stream">The stream to write to.</param>
  /// <param name="encoding">The character encoding to use.</param>
  /// <param name="bufferSize">The buffer size, in characters.</param>
  /// <param name="leaveOpen">`true` to leave the stream open after the `System.IO.StreamWriter` object is disposed; otherwise, `false`.</param>
  /// <exception cref="T:System.ArgumentNullException">`stream` or `encoding` is `null`.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`bufferSize` is less than or equal to zero, except for -1, which is allowed to indicate the default buffer size.</exception>
  /// <exception cref="T:System.ArgumentException">`stream` is not writable.</exception>
  public StreamWriter(Stream stream, Encoding encoding = default, int bufferSize = -1, bool leaveOpen = false);

  /// <summary>Initializes a new instance of the `System.IO.StreamWriter` class for the specified file by using the default encoding and buffer size.</summary>
  /// <param name="path">The complete file path to write to. `path` can be a file name.</param>
  /// <exception cref="T:System.UnauthorizedAccessException">Access is denied.</exception>
  /// <exception cref="T:System.ArgumentException">`path` is an empty string (""). -or- `path` contains the name of a system device (com1, com2, and so on).</exception>
  /// <exception cref="T:System.ArgumentNullException">`path` is `null`.</exception>
  /// <exception cref="T:System.IO.DirectoryNotFoundException">The specified path is invalid (for example, it is on an unmapped drive).</exception>
  /// <exception cref="T:System.IO.PathTooLongException">The specified path, file name, or both exceed the system-defined maximum length.</exception>
  /// <exception cref="T:System.IO.IOException">`path` includes an incorrect or invalid syntax for file name, directory name, or volume label syntax.</exception>
  /// <exception cref="T:System.Security.SecurityException">The caller does not have the required permission.</exception>
  public StreamWriter(string path);

  /// <summary>Initializes a new instance of the `System.IO.StreamWriter` class for the specified file by using the default encoding and buffer size. If the file exists, it can be either overwritten or appended to. If the file does not exist, this constructor creates a new file.</summary>
  /// <param name="path">The complete file path to write to.</param>
  /// <param name="append">`true` to append data to the file; `false` to overwrite the file. If the specified file does not exist, this parameter has no effect, and the constructor creates a new file.</param>
  /// <exception cref="T:System.UnauthorizedAccessException">Access is denied.</exception>
  /// <exception cref="T:System.ArgumentException">`path` is empty. -or- `path` contains the name of a system device (com1, com2, and so on).</exception>
  /// <exception cref="T:System.ArgumentNullException">`path` is `null`.</exception>
  /// <exception cref="T:System.IO.DirectoryNotFoundException">The specified path is invalid (for example, it is on an unmapped drive).</exception>
  /// <exception cref="T:System.IO.IOException">`path` includes an incorrect or invalid syntax for file name, directory name, or volume label syntax.</exception>
  /// <exception cref="T:System.IO.PathTooLongException">The specified path, file name, or both exceed the system-defined maximum length.</exception>
  /// <exception cref="T:System.Security.SecurityException">The caller does not have the required permission.</exception>
  public StreamWriter(string path, bool append);

  /// <summary>Initializes a new instance of the `System.IO.StreamWriter` class for the specified file by using the specified encoding and default buffer size. If the file exists, it can be either overwritten or appended to. If the file does not exist, this constructor creates a new file.</summary>
  /// <param name="path">The complete file path to write to.</param>
  /// <param name="append">`true` to append data to the file; `false` to overwrite the file. If the specified file does not exist, this parameter has no effect, and the constructor creates a new file.</param>
  /// <param name="encoding">The character encoding to use.</param>
  /// <exception cref="T:System.UnauthorizedAccessException">Access is denied.</exception>
  /// <exception cref="T:System.ArgumentException">`path` is empty. -or- `path` contains the name of a system device (com1, com2, and so on).</exception>
  /// <exception cref="T:System.ArgumentNullException">`path` is `null`.</exception>
  /// <exception cref="T:System.IO.DirectoryNotFoundException">The specified path is invalid (for example, it is on an unmapped drive).</exception>
  /// <exception cref="T:System.IO.IOException">`path` includes an incorrect or invalid syntax for file name, directory name, or volume label syntax.</exception>
  /// <exception cref="T:System.IO.PathTooLongException">The specified path, file name, or both exceed the system-defined maximum length.</exception>
  /// <exception cref="T:System.Security.SecurityException">The caller does not have the required permission.</exception>
  public StreamWriter(string path, bool append, Encoding encoding);

  /// <summary>Initializes a new instance of the `System.IO.StreamWriter` class for the specified file on the specified path, using the specified encoding and buffer size. If the file exists, it can be either overwritten or appended to. If the file does not exist, this constructor creates a new file.</summary>
  /// <param name="path">The complete file path to write to.</param>
  /// <param name="append">`true` to append data to the file; `false` to overwrite the file. If the specified file does not exist, this parameter has no effect, and the constructor creates a new file.</param>
  /// <param name="encoding">The character encoding to use.</param>
  /// <param name="bufferSize">The buffer size, in characters.</param>
  /// <exception cref="T:System.ArgumentException">`path` is an empty string (""). -or- `path` contains the name of a system device (com1, com2, and so on).</exception>
  /// <exception cref="T:System.ArgumentNullException">`path` or `encoding` is `null`.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`bufferSize` is less than or equal to zero, except for -1, which is allowed to indicate the default buffer size.</exception>
  /// <exception cref="T:System.IO.IOException">`path` includes an incorrect or invalid syntax for file name, directory name, or volume label syntax.</exception>
  /// <exception cref="T:System.Security.SecurityException">The caller does not have the required permission.</exception>
  /// <exception cref="T:System.UnauthorizedAccessException">Access is denied.</exception>
  /// <exception cref="T:System.IO.DirectoryNotFoundException">The specified path is invalid (for example, it is on an unmapped drive).</exception>
  /// <exception cref="T:System.IO.PathTooLongException">The specified path, file name, or both exceed the system-defined maximum length.</exception>
  public StreamWriter(string path, bool append, Encoding encoding, int bufferSize);

  /// <summary>Initializes a new instance of the `System.IO.StreamWriter` class for the specified file, using the default encoding, and configured with the specified `System.IO.FileStreamOptions` object.</summary>
  /// <param name="path">The complete file path to write to.</param>
  /// <param name="options">An object that specifies the configuration options for the underlying `System.IO.FileStream`.</param>
  /// <exception cref="T:System.ArgumentNullException">`options` is `null` .</exception>
  /// <exception cref="T:System.ArgumentException">`path` is not writable.</exception>
  public StreamWriter(string path, FileStreamOptions options);

  /// <summary>Initializes a new instance of the `System.IO.StreamWriter` class for the specified file, using the specified encoding, and configured with the specified `System.IO.FileStreamOptions` object.</summary>
  /// <param name="path">The complete file path to write to.</param>
  /// <param name="encoding">The character encoding to use.</param>
  /// <param name="options">An object that specifies the configuration options for the underlying `System.IO.FileStream`.</param>
  /// <exception cref="T:System.ArgumentNullException">`options` is `null` .</exception>
  /// <exception cref="T:System.ArgumentException">`path` is not writable.</exception>
  public StreamWriter(string path, Encoding encoding, FileStreamOptions options);

  /// <summary>Closes the current `StreamWriter` object and the underlying stream.</summary>
  /// <exception cref="T:System.Text.EncoderFallbackException">The current encoding does not support displaying half of a Unicode surrogate pair.</exception>
  public void Close();

  /// <summary>Asynchronously writes any buffered data to the underlying stream and releases the unmanaged resources used by the `System.IO.StreamWriter`.</summary>
  /// <returns>A task that represents the asynchronous dispose operation.</returns>
  public ValueTask DisposeAsync();

  /// <summary>Clears all buffers for the current writer and causes any buffered data to be written to the underlying stream.</summary>
  /// <exception cref="T:System.ObjectDisposedException">The current writer is closed.</exception>
  /// <exception cref="T:System.IO.IOException">An I/O error has occurred.</exception>
  /// <exception cref="T:System.Text.EncoderFallbackException">The current encoding does not support displaying half of a Unicode surrogate pair.</exception>
  public void Flush();

  /// <summary>Clears all buffers for this stream asynchronously and causes any buffered data to be written to the underlying device.</summary>
  /// <exception cref="T:System.ObjectDisposedException">The stream has been disposed.</exception>
  /// <returns>A task that represents the asynchronous flush operation.</returns>
  public Task FlushAsync();

  /// <summary>Clears all buffers for this stream asynchronously and causes any buffered data to be written to the underlying device.</summary>
  /// <param name="cancellationToken">The `System.Threading.CancellationToken` to monitor for cancellation requests.</param>
  /// <exception cref="T:System.OperationCanceledException">The cancellation token was canceled. This exception is stored into the returned task.</exception>
  /// <returns>A `System.Threading.Tasks.Task` that represents the asynchronous flush operation.</returns>
  public Task FlushAsync(CancellationToken cancellationToken);

  /// <summary>Writes a character to the stream.</summary>
  /// <param name="value">The character to write to the stream.</param>
  /// <exception cref="T:System.IO.IOException">An I/O error occurs.</exception>
  /// <exception cref="T:System.ObjectDisposedException">`System.IO.StreamWriter.AutoFlush` is true or the `System.IO.StreamWriter` buffer is full, and current writer is closed.</exception>
  /// <exception cref="T:System.NotSupportedException">`System.IO.StreamWriter.AutoFlush` is true or the `System.IO.StreamWriter` buffer is full, and the contents of the buffer cannot be written to the underlying fixed size stream because the `System.IO.StreamWriter` is at the end the stream.</exception>
  public void Write(char value);

  /// <summary>Writes a character array to the stream.</summary>
  /// <param name="buffer">A character array containing the data to write. If `buffer` is `null`, nothing is written.</param>
  /// <exception cref="T:System.IO.IOException">An I/O error occurs.</exception>
  /// <exception cref="T:System.ObjectDisposedException">`System.IO.StreamWriter.AutoFlush` is true or the `System.IO.StreamWriter` buffer is full, and current writer is closed.</exception>
  /// <exception cref="T:System.NotSupportedException">`System.IO.StreamWriter.AutoFlush` is true or the `System.IO.StreamWriter` buffer is full, and the contents of the buffer cannot be written to the underlying fixed size stream because the `System.IO.StreamWriter` is at the end the stream.</exception>
  public void Write(char[] buffer);

  /// <summary>Writes a subarray of characters to the stream.</summary>
  /// <param name="buffer">A character array that contains the data to write.</param>
  /// <param name="index">The character position in the buffer at which to start reading data.</param>
  /// <param name="count">The maximum number of characters to write.</param>
  /// <exception cref="T:System.ArgumentNullException">`buffer` is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">The buffer length minus `index` is less than `count`.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`index` or `count` is negative.</exception>
  /// <exception cref="T:System.IO.IOException">An I/O error occurs.</exception>
  /// <exception cref="T:System.ObjectDisposedException">`System.IO.StreamWriter.AutoFlush` is true or the `System.IO.StreamWriter` buffer is full, and current writer is closed.</exception>
  /// <exception cref="T:System.NotSupportedException">`System.IO.StreamWriter.AutoFlush` is true or the `System.IO.StreamWriter` buffer is full, and the contents of the buffer cannot be written to the underlying fixed size stream because the `System.IO.StreamWriter` is at the end the stream.</exception>
  public void Write(char[] buffer, int index, int count);

  /// <summary>Writes a character span to the stream.</summary>
  /// <param name="buffer">The character span to write.</param>
  public void Write(ReadOnlySpan<char> buffer);

  /// <summary>Writes a string to the stream.</summary>
  /// <param name="value">The string to write to the stream. If `value` is null, nothing is written.</param>
  /// <exception cref="T:System.ObjectDisposedException">`System.IO.StreamWriter.AutoFlush` is true or the `System.IO.StreamWriter` buffer is full, and current writer is closed.</exception>
  /// <exception cref="T:System.NotSupportedException">`System.IO.StreamWriter.AutoFlush` is true or the `System.IO.StreamWriter` buffer is full, and the contents of the buffer cannot be written to the underlying fixed size stream because the `System.IO.StreamWriter` is at the end the stream.</exception>
  /// <exception cref="T:System.IO.IOException">An I/O error occurs.</exception>
  public void Write(string value);

  /// <summary>Writes a formatted string to the stream, using the same semantics as the `System.String.Format(System.String,System.Object)` method.</summary>
  /// <param name="format">A composite format string.</param>
  /// <param name="arg0">The object to format and write.</param>
  public void Write(string format, object arg0);

  /// <summary>Writes a formatted string to the stream using the same semantics as the `System.String.Format(System.String,System.Object,System.Object)` method.</summary>
  /// <param name="format">A composite format string.</param>
  /// <param name="arg0">The first object to format and write.</param>
  /// <param name="arg1">The second object to format and write.</param>
  public void Write(string format, object arg0, object arg1);

  /// <summary>Writes a formatted string to the stream, using the same semantics as the `System.String.Format(System.String,System.Object,System.Object,System.Object)` method.</summary>
  /// <param name="format">A composite format string.</param>
  /// <param name="arg0">The first object to format and write.</param>
  /// <param name="arg1">The second object to format and write.</param>
  /// <param name="arg2">The third object to format and write.</param>
  public void Write(string format, object arg0, object arg1, object arg2);

  /// <summary>Writes a formatted string to the stream, using the same semantics as the `System.String.Format(System.String,System.Object[])` method.</summary>
  /// <param name="format">A composite format string.</param>
  /// <param name="arg">An object array that contains zero or more objects to format and write.</param>
  public void Write(string format, params object[] arg);

  /// <summary>Writes a formatted string to the stream, using the same semantics as `System.String.Format(System.String,System.ReadOnlySpan{System.Object})`.</summary>
  /// <param name="format">A composite format string.</param>
  /// <param name="arg">An object span that contains zero or more objects to format and write.</param>
  public void Write(string format, ReadOnlySpan<object> arg);

  /// <summary>Asynchronously writes a character to the stream.</summary>
  /// <param name="value">The character to write to the stream.</param>
  /// <exception cref="T:System.ObjectDisposedException">The stream writer is disposed.</exception>
  /// <exception cref="T:System.InvalidOperationException">The stream writer is currently in use by a previous write operation.</exception>
  /// <returns>A task that represents the asynchronous write operation.</returns>
  public Task WriteAsync(char value);

  /// <summary>Asynchronously writes a subarray of characters to the stream.</summary>
  /// <param name="buffer">A character array that contains the data to write.</param>
  /// <param name="index">The character position in the buffer at which to begin reading data.</param>
  /// <param name="count">The maximum number of characters to write.</param>
  /// <exception cref="T:System.ArgumentNullException">`buffer` is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">The `index` plus `count` is greater than the buffer length.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`index` or `count` is negative.</exception>
  /// <exception cref="T:System.ObjectDisposedException">The stream writer is disposed.</exception>
  /// <exception cref="T:System.InvalidOperationException">The stream writer is currently in use by a previous write operation.</exception>
  /// <returns>A task that represents the asynchronous write operation.</returns>
  public Task WriteAsync(char[] buffer, int index, int count);

  /// <summary>Asynchronously writes a character memory region to the stream.</summary>
  /// <param name="buffer">The character memory region to write to the stream.</param>
  /// <param name="cancellationToken">The token to monitor for cancellation requests. The default value is `System.Threading.CancellationToken.None`.</param>
  /// <exception cref="T:System.OperationCanceledException">The cancellation token was canceled. This exception is stored into the returned task.</exception>
  /// <returns>A task that represents the asynchronous write operation.</returns>
  public Task WriteAsync(ReadOnlyMemory<char> buffer, CancellationToken cancellationToken = default);

  /// <summary>Asynchronously writes a string to the stream.</summary>
  /// <param name="value">The string to write to the stream. If `value` is `null`, nothing is written.</param>
  /// <exception cref="T:System.ObjectDisposedException">The stream writer is disposed.</exception>
  /// <exception cref="T:System.InvalidOperationException">The stream writer is currently in use by a previous write operation.</exception>
  /// <returns>A task that represents the asynchronous write operation.</returns>
  public Task WriteAsync(string value);

  /// <summary>Writes the text representation of a character span to the stream, followed by a line terminator.</summary>
  /// <param name="buffer">The character span to write to the stream.</param>
  public void WriteLine(ReadOnlySpan<char> buffer);

  /// <summary>Writes a string to the stream, followed by a line terminator.</summary>
  /// <param name="value">The string to write. If `value` is `null`, only the line terminator is written.</param>
  public void WriteLine(string value);

  /// <summary>Writes a formatted string and a new line to the stream, using the same semantics as the `System.String.Format(System.String,System.Object)` method.</summary>
  /// <param name="format">A composite format string.</param>
  /// <param name="arg0">The object to format and write.</param>
  public void WriteLine(string format, object arg0);

  /// <summary>Writes a formatted string and a new line to the stream, using the same semantics as the `System.String.Format(System.String,System.Object,System.Object)` method.</summary>
  /// <param name="format">A composite format string.</param>
  /// <param name="arg0">The first object to format and write.</param>
  /// <param name="arg1">The second object to format and write.</param>
  public void WriteLine(string format, object arg0, object arg1);

  /// <summary>Writes out a formatted string and a new line to the stream, using the same semantics as `System.String.Format(System.String,System.Object)`.</summary>
  /// <param name="format">A composite format string.</param>
  /// <param name="arg0">The first object to format and write.</param>
  /// <param name="arg1">The second object to format and write.</param>
  /// <param name="arg2">The third object to format and write.</param>
  public void WriteLine(string format, object arg0, object arg1, object arg2);

  /// <summary>Writes out a formatted string and a new line to the stream, using the same semantics as `System.String.Format(System.String,System.Object)`.</summary>
  /// <param name="format">A composite format string.</param>
  /// <param name="arg">An object array that contains zero or more objects to format and write.</param>
  public void WriteLine(string format, params object[] arg);

  /// <summary>Writes out a formatted string and a new line to the stream, using the same semantics as `System.String.Format(System.String,System.ReadOnlySpan{System.Object})`.</summary>
  /// <param name="format">A composite format string.</param>
  /// <param name="arg">An object span that contains zero or more objects to format and write.</param>
  public void WriteLine(string format, ReadOnlySpan<object> arg);

  /// <summary>Asynchronously writes a line terminator to the stream.</summary>
  /// <exception cref="T:System.ObjectDisposedException">The stream writer is disposed.</exception>
  /// <exception cref="T:System.InvalidOperationException">The stream writer is currently in use by a previous write operation.</exception>
  /// <returns>A task that represents the asynchronous write operation.</returns>
  public Task WriteLineAsync();

  /// <summary>Asynchronously writes a character to the stream, followed by a line terminator.</summary>
  /// <param name="value">The character to write to the stream.</param>
  /// <exception cref="T:System.ObjectDisposedException">The stream writer is disposed.</exception>
  /// <exception cref="T:System.InvalidOperationException">The stream writer is currently in use by a previous write operation.</exception>
  /// <returns>A task that represents the asynchronous write operation.</returns>
  public Task WriteLineAsync(char value);

  /// <summary>Asynchronously writes a subarray of characters to the stream, followed by a line terminator.</summary>
  /// <param name="buffer">The character array to write data from.</param>
  /// <param name="index">The character position in the buffer at which to start reading data.</param>
  /// <param name="count">The maximum number of characters to write.</param>
  /// <exception cref="T:System.ArgumentNullException">`buffer` is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">The `index` plus `count` is greater than the buffer length.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`index` or `count` is negative.</exception>
  /// <exception cref="T:System.ObjectDisposedException">The stream writer is disposed.</exception>
  /// <exception cref="T:System.InvalidOperationException">The stream writer is currently in use by a previous write operation.</exception>
  /// <returns>A task that represents the asynchronous write operation.</returns>
  public Task WriteLineAsync(char[] buffer, int index, int count);

  /// <summary>Asynchronously writes the text representation of a character memory region to the stream, followed by a line terminator.</summary>
  /// <param name="buffer">The character memory region to write to the stream.</param>
  /// <param name="cancellationToken">The token to monitor for cancellation requests. The default value is `System.Threading.CancellationToken.None`.</param>
  /// <exception cref="T:System.OperationCanceledException">The cancellation token was canceled. This exception is stored into the returned task.</exception>
  /// <returns>A task that represents the asynchronous write operation.</returns>
  public Task WriteLineAsync(ReadOnlyMemory<char> buffer, CancellationToken cancellationToken = default);

  /// <summary>Asynchronously writes a string to the stream, followed by a line terminator.</summary>
  /// <param name="value">The string to write. If the value is `null`, only a line terminator is written.</param>
  /// <exception cref="T:System.ObjectDisposedException">The stream writer is disposed.</exception>
  /// <exception cref="T:System.InvalidOperationException">The stream writer is currently in use by a previous write operation.</exception>
  /// <returns>A task that represents the asynchronous write operation.</returns>
  public Task WriteLineAsync(string value);
}

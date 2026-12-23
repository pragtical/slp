using System.IO;

/// <summary>Represents a reader that can read a sequential series of characters.</summary>
public class TextReader : MarshalByRefObject {

  /// <summary>Provides a `TextReader` with no data to read from.</summary>
  public static TextReader Null;

  /// <summary>Closes the `System.IO.TextReader` and releases any system resources associated with the `TextReader`.</summary>
  public void Close();

  /// <summary>Releases all resources used by the `System.IO.TextReader` object.</summary>
  public void Dispose();

  /// <summary>Reads the next character without changing the state of the reader or the character source. Returns the next available character without actually reading it from the reader.</summary>
  /// <exception cref="T:System.ObjectDisposedException">The `System.IO.TextReader` is closed.</exception>
  /// <exception cref="T:System.IO.IOException">An I/O error occurs.</exception>
  /// <returns>An integer representing the next character to be read, or -1 if no more characters are available or the reader does not support seeking.</returns>
  public int Peek();

  /// <summary>Reads the next character from the text reader and advances the character position by one character.</summary>
  /// <exception cref="T:System.ObjectDisposedException">The `System.IO.TextReader` is closed.</exception>
  /// <exception cref="T:System.IO.IOException">An I/O error occurs.</exception>
  /// <returns>The next character from the text reader, or -1 if no more characters are available. The default implementation returns -1.</returns>
  public int Read();

  /// <summary>Reads a specified maximum number of characters from the current reader and writes the data to a buffer, beginning at the specified index.</summary>
  /// <param name="buffer">When this method returns, contains the specified character array with the values between `index` and (`index` + `count` - 1) replaced by the characters read from the current source.</param>
  /// <param name="index">The position in `buffer` at which to begin writing.</param>
  /// <param name="count">The maximum number of characters to read. If the end of the reader is reached before the specified number of characters is read into the buffer, the method returns.</param>
  /// <exception cref="T:System.ArgumentNullException">`buffer` is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">The buffer length minus `index` is less than `count`.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`index` or `count` is negative.</exception>
  /// <exception cref="T:System.ObjectDisposedException">The `System.IO.TextReader` is closed.</exception>
  /// <exception cref="T:System.IO.IOException">An I/O error occurs.</exception>
  /// <returns>The number of characters that have been read. The number will be less than or equal to `count`, depending on whether the data is available within the reader. This method returns 0 (zero) if it is called when no more characters are left to read.</returns>
  public int Read(char[] buffer, int index, int count);

  /// <summary>Reads the characters from the current reader and writes the data to the specified buffer.</summary>
  /// <param name="buffer">When this method returns, contains the specified span of characters replaced by the characters read from the current source.</param>
  /// <exception cref="T:System.ArgumentNullException">`buffer` is `null`.</exception>
  /// <exception cref="T:System.IO.IOException">The number of characters read from the stream is larger than the length of the `buffer`.</exception>
  /// <returns>The number of characters that have been read. The number will be less than or equal to the `buffer` length, depending on whether the data is available within the reader. This method returns 0 (zero) if it is called when no more characters are left to read.</returns>
  public int Read(Span<char> buffer);

  /// <summary>Reads a specified maximum number of characters from the current text reader asynchronously and writes the data to a buffer, beginning at the specified index.</summary>
  /// <param name="buffer">When this method returns, contains the specified character array with the values between `index` and (`index` + `count` - 1) replaced by the characters read from the current source.</param>
  /// <param name="index">The position in `buffer` at which to begin writing.</param>
  /// <param name="count">The maximum number of characters to read. If the end of the text is reached before the specified number of characters is read into the buffer, the current method returns.</param>
  /// <exception cref="T:System.ArgumentNullException">`buffer` is `null`.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`index` or `count` is negative.</exception>
  /// <exception cref="T:System.ArgumentException">The sum of `index` and `count` is larger than the buffer length.</exception>
  /// <exception cref="T:System.ObjectDisposedException">The text reader has been disposed.</exception>
  /// <exception cref="T:System.InvalidOperationException">The reader is currently in use by a previous read operation.</exception>
  /// <returns>A task that represents the asynchronous read operation. The value of the `TResult` parameter contains the total number of bytes read into the buffer. The result value can be less than the number of bytes requested if the number of bytes currently available is less than the requested number, or it can be 0 (zero) if the end of the text has been reached.</returns>
  public Task<int> ReadAsync(char[] buffer, int index, int count);

  /// <summary>Asynchronously reads the characters from the current stream into a memory block.</summary>
  /// <param name="buffer">When this method returns, contains the specified memory block of characters replaced by the characters read from the current source.</param>
  /// <param name="cancellationToken">The token to monitor for cancellation requests. The default value is `System.Threading.CancellationToken.None`.</param>
  /// <exception cref="T:System.OperationCanceledException">The cancellation token was canceled. This exception is stored into the returned task.</exception>
  /// <returns>A value task that represents the asynchronous read operation. The value of the type parameter contains the number of characters that have been read, or 0 if at the end of the stream and no data was read. The number will be less than or equal to the `buffer` length, depending on whether the data is available within the stream.</returns>
  public ValueTask<int> ReadAsync(Memory<char> buffer, CancellationToken cancellationToken = default);

  /// <summary>Reads a specified maximum number of characters from the current text reader and writes the data to a buffer, beginning at the specified index.</summary>
  /// <param name="buffer">When this method returns, this parameter contains the specified character array with the values between `index` and (`index` + `count` -1) replaced by the characters read from the current source.</param>
  /// <param name="index">The position in `buffer` at which to begin writing.</param>
  /// <param name="count">The maximum number of characters to read.</param>
  /// <exception cref="T:System.ArgumentNullException">`buffer` is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">The buffer length minus `index` is less than `count`.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`index` or `count` is negative.</exception>
  /// <exception cref="T:System.ObjectDisposedException">The `System.IO.TextReader` is closed.</exception>
  /// <exception cref="T:System.IO.IOException">An I/O error occurs.</exception>
  /// <returns>The number of characters that have been read. The number will be less than or equal to `count`, depending on whether all input characters have been read.</returns>
  public int ReadBlock(char[] buffer, int index, int count);

  /// <summary>Reads the characters from the current stream and writes the data to a buffer.</summary>
  /// <param name="buffer">When this method returns, contains the specified span of characters replaced by the characters read from the current source.</param>
  /// <exception cref="T:System.ArgumentNullException">`buffer` is `null`.</exception>
  /// <exception cref="T:System.ObjectDisposedException">The `System.IO.StreamReader` is closed.</exception>
  /// <exception cref="T:System.IO.IOException">An I/O error occurred.</exception>
  /// <returns>The number of characters that have been read. The number will be less than or equal to the `buffer` length, depending on whether all input characters have been read.</returns>
  public int ReadBlock(Span<char> buffer);

  /// <summary>Reads a specified maximum number of characters from the current text reader asynchronously and writes the data to a buffer, beginning at the specified index.</summary>
  /// <param name="buffer">When this method returns, contains the specified character array with the values between `index` and (`index` + `count` - 1) replaced by the characters read from the current source.</param>
  /// <param name="index">The position in `buffer` at which to begin writing.</param>
  /// <param name="count">The maximum number of characters to read. If the end of the text is reached before the specified number of characters is read into the buffer, the current method returns.</param>
  /// <exception cref="T:System.ArgumentNullException">`buffer` is `null`.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`index` or `count` is negative.</exception>
  /// <exception cref="T:System.ArgumentException">The sum of `index` and `count` is larger than the buffer length.</exception>
  /// <exception cref="T:System.ObjectDisposedException">The text reader has been disposed.</exception>
  /// <exception cref="T:System.InvalidOperationException">The reader is currently in use by a previous read operation.</exception>
  /// <returns>A task that represents the asynchronous read operation. The value of the `TResult` parameter contains the total number of bytes read into the buffer. The result value can be less than the number of bytes requested if the number of bytes currently available is less than the requested number, or it can be 0 (zero) if the end of the text has been reached.</returns>
  public Task<int> ReadBlockAsync(char[] buffer, int index, int count);

  /// <summary>Asynchronously reads the characters from the current stream and writes the data to a buffer.</summary>
  /// <param name="buffer">When this method returns, contains the specified memory block of characters replaced by the characters read from the current source.</param>
  /// <param name="cancellationToken">The token to monitor for cancellation requests. The default value is `System.Threading.CancellationToken.None`.</param>
  /// <exception cref="T:System.OperationCanceledException">The cancellation token was canceled. This exception is stored into the returned task.</exception>
  /// <returns>A value task that represents the asynchronous read operation. The value of the type parameter contains the total number of characters read into the buffer. The result value can be less than the number of characters requested if the number of characters currently available is less than the requested number, or it can be 0 (zero) if the end of the stream has been reached.</returns>
  public ValueTask<int> ReadBlockAsync(Memory<char> buffer, CancellationToken cancellationToken = default);

  /// <summary>Reads a line of characters from the text reader and returns the data as a string.</summary>
  /// <exception cref="T:System.IO.IOException">An I/O error occurs.</exception>
  /// <exception cref="T:System.OutOfMemoryException">There is insufficient memory to allocate a buffer for the returned string.</exception>
  /// <exception cref="T:System.ObjectDisposedException">The `System.IO.TextReader` is closed.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">The number of characters in the next line is larger than `System.Int32.MaxValue`</exception>
  /// <returns>The next line from the reader, or `null` if all characters have been read.</returns>
  public string ReadLine();

  /// <summary>Reads a line of characters asynchronously and returns the data as a string.</summary>
  /// <exception cref="T:System.ArgumentOutOfRangeException">The number of characters in the next line is larger than `System.Int32.MaxValue`.</exception>
  /// <exception cref="T:System.ObjectDisposedException">The text reader has been disposed.</exception>
  /// <exception cref="T:System.InvalidOperationException">The reader is currently in use by a previous read operation.</exception>
  /// <returns>A task that represents the asynchronous read operation. The value of the `TResult` parameter contains the next line from the text reader, or is `null` if all of the characters have been read.</returns>
  public Task<string> ReadLineAsync();

  /// <summary>Reads a line of characters asynchronously and returns the data as a string.</summary>
  /// <param name="cancellationToken">The token to monitor for cancellation requests.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">The number of characters in the next line is larger than `System.Int32.MaxValue`.</exception>
  /// <exception cref="T:System.ObjectDisposedException">The text reader has been disposed.</exception>
  /// <exception cref="T:System.InvalidOperationException">The reader is currently in use by a previous read operation.</exception>
  /// <exception cref="T:System.OperationCanceledException">The cancellation token was canceled. This exception is stored into the returned task.</exception>
  /// <returns>A value task that represents the asynchronous read operation. The value of the `TResult` parameter contains the next line from the text reader, or is `null` if all of the characters have been read.</returns>
  public ValueTask<string> ReadLineAsync(CancellationToken cancellationToken);

  /// <summary>Reads all characters from the current position to the end of the text reader and returns them as one string.</summary>
  /// <exception cref="T:System.IO.IOException">An I/O error occurs.</exception>
  /// <exception cref="T:System.ObjectDisposedException">The `System.IO.TextReader` is closed.</exception>
  /// <exception cref="T:System.OutOfMemoryException">There is insufficient memory to allocate a buffer for the returned string.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">The number of characters in the next line is larger than `System.Int32.MaxValue`</exception>
  /// <returns>A string that contains all characters from the current position to the end of the text reader.</returns>
  public string ReadToEnd();

  /// <summary>Reads all characters from the current position to the end of the text reader asynchronously and returns them as one string.</summary>
  /// <exception cref="T:System.ArgumentOutOfRangeException">The number of characters is larger than `System.Int32.MaxValue`.</exception>
  /// <exception cref="T:System.ObjectDisposedException">The text reader has been disposed.</exception>
  /// <exception cref="T:System.InvalidOperationException">The reader is currently in use by a previous read operation.</exception>
  /// <returns>A task that represents the asynchronous read operation. The value of the `TResult` parameter contains a string with the characters from the current position to the end of the text reader.</returns>
  public Task<string> ReadToEndAsync();

  /// <summary>Reads all characters from the current position to the end of the text reader asynchronously and returns them as one string.</summary>
  /// <param name="cancellationToken">The token to monitor for cancellation requests.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">The number of characters is larger than `System.Int32.MaxValue`.</exception>
  /// <exception cref="T:System.ObjectDisposedException">The text reader has been disposed.</exception>
  /// <exception cref="T:System.InvalidOperationException">The reader is currently in use by a previous read operation.</exception>
  /// <exception cref="T:System.OperationCanceledException">The cancellation token was canceled. This exception is stored into the returned task.</exception>
  /// <returns>A task that represents the asynchronous read operation. The value of the `TResult` parameter contains a string with the characters from the current position to the end of the text reader.</returns>
  public Task<string> ReadToEndAsync(CancellationToken cancellationToken);

  /// <summary>Creates a thread-safe wrapper around the specified `TextReader`.</summary>
  /// <param name="reader">The `TextReader` to synchronize.</param>
  /// <exception cref="T:System.ArgumentNullException">`reader` is `null`.</exception>
  /// <returns>A thread-safe `System.IO.TextReader`.</returns>
  public static TextReader Synchronized(TextReader reader);
}

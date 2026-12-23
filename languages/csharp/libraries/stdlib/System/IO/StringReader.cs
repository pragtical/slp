using System.IO;

/// <summary>Implements a `System.IO.TextReader` that reads from a string.</summary>
public class StringReader : TextReader {

  /// <summary>Initializes a new instance of the `System.IO.StringReader` class that reads from the specified string.</summary>
  /// <param name="s">The string to which the `System.IO.StringReader` should be initialized.</param>
  /// <exception cref="T:System.ArgumentNullException">The `s` parameter is `null`.</exception>
  public StringReader(string s);

  /// <summary>Closes the `System.IO.StringReader`.</summary>
  public void Close();

  /// <summary>Returns the next available character but does not consume it.</summary>
  /// <exception cref="T:System.ObjectDisposedException">The current reader is closed.</exception>
  /// <returns>An integer representing the next character to be read, or -1 if no more characters are available or the stream does not support seeking.</returns>
  public int Peek();

  /// <summary>Reads the next character from the input string and advances the character position by one character.</summary>
  /// <exception cref="T:System.ObjectDisposedException">The current reader is closed.</exception>
  /// <returns>The next character from the underlying string, or -1 if no more characters are available.</returns>
  public int Read();

  /// <summary>Reads a block of characters from the input string and advances the character position by `count`.</summary>
  /// <param name="buffer">When this method returns, contains the specified character array with the values between `index` and (`index` + `count` - 1) replaced by the characters read from the current source.</param>
  /// <param name="index">The starting index in the buffer.</param>
  /// <param name="count">The number of characters to read.</param>
  /// <exception cref="T:System.ArgumentNullException">`buffer` is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">The buffer length minus `index` is less than `count`.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`index` or `count` is negative.</exception>
  /// <exception cref="T:System.ObjectDisposedException">The current reader is closed.</exception>
  /// <returns>The total number of characters read into the buffer. This can be less than the number of characters requested if that many characters are not currently available, or zero if the end of the underlying string has been reached.</returns>
  public int Read(char[] buffer, int index, int count);

  /// <summary>Reads all the characters from the input string, starting at the current position, and advances the current position to the end of the input string.</summary>
  /// <param name="buffer">When this method returns, contains the characters read from the current source. If the total number of characters read is zero, the span remains unmodified.</param>
  /// <exception cref="T:System.ObjectDisposedException">The current string reader instance is closed.</exception>
  /// <returns>The total number of characters read into the buffer.</returns>
  public int Read(Span<char> buffer);

  /// <summary>Reads a specified maximum number of characters from the current string asynchronously and writes the data to a buffer, beginning at the specified index.</summary>
  /// <param name="buffer">When this method returns, contains the specified character array with the values between `index` and (`index` + `count` - 1) replaced by the characters read from the current source.</param>
  /// <param name="index">The position in `buffer` at which to begin writing.</param>
  /// <param name="count">The maximum number of characters to read. If the end of the string is reached before the specified number of characters is written into the buffer, the method returns.</param>
  /// <exception cref="T:System.ArgumentNullException">`buffer` is `null`.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`index` or `count` is negative.</exception>
  /// <exception cref="T:System.ArgumentException">The sum of `index` and `count` is larger than the buffer length.</exception>
  /// <exception cref="T:System.ObjectDisposedException">The string reader has been disposed.</exception>
  /// <exception cref="T:System.InvalidOperationException">The reader is currently in use by a previous read operation.</exception>
  /// <returns>A task that represents the asynchronous read operation. The value of the `TResult` parameter contains the total number of bytes read into the buffer. The result value can be less than the number of bytes requested if the number of bytes currently available is less than the requested number, or it can be 0 (zero) if the end of the string has been reached.</returns>
  public Task<int> ReadAsync(char[] buffer, int index, int count);

  /// <summary>Asynchronously reads all the characters from the input string, starting at the current position, and advances the current position to the end of the input string.</summary>
  /// <param name="buffer">When this method returns, contains the characters read from the current source.</param>
  /// <param name="cancellationToken">The token to monitor for cancellation requests. The default value is `System.Threading.CancellationToken.None`.</param>
  /// <exception cref="T:System.OperationCanceledException">The cancellation token was canceled. This exception is stored into the returned task.</exception>
  /// <returns>A task that represents the asynchronous read operation. The value of the `TResult` parameter contains the total number of characters read into the buffer.</returns>
  public ValueTask<int> ReadAsync(Memory<char> buffer, CancellationToken cancellationToken = default);

  /// <summary>Reads all the characters from the input string starting at the current position and advances the current position to the end of the input string.</summary>
  /// <param name="buffer">When this method returns, contains the characters read from the current source. If the total number of characters read is zero, the span remains unmodified.</param>
  /// <exception cref="T:System.ObjectDisposedException">The current string reader instance is closed.</exception>
  /// <returns>The total number of characters read into the buffer.</returns>
  public int ReadBlock(Span<char> buffer);

  /// <summary>Reads a specified maximum number of characters from the current string asynchronously and writes the data to a buffer, beginning at the specified index.</summary>
  /// <param name="buffer">When this method returns, contains the specified character array with the values between `index` and (`index` + `count` - 1) replaced by the characters read from the current source.</param>
  /// <param name="index">The position in `buffer` at which to begin writing.</param>
  /// <param name="count">The maximum number of characters to read. If the end of the string is reached before the specified number of characters is written into the buffer, the method returns.</param>
  /// <exception cref="T:System.ArgumentNullException">`buffer` is `null`.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`index` or `count` is negative.</exception>
  /// <exception cref="T:System.ArgumentException">The sum of `index` and `count` is larger than the buffer length.</exception>
  /// <exception cref="T:System.ObjectDisposedException">The string reader has been disposed.</exception>
  /// <exception cref="T:System.InvalidOperationException">The reader is currently in use by a previous read operation.</exception>
  /// <returns>A task that represents the asynchronous read operation. The value of the `TResult` parameter contains the total number of bytes read into the buffer. The result value can be less than the number of bytes requested if the number of bytes currently available is less than the requested number, or it can be 0 (zero) if the end of the string has been reached.</returns>
  public Task<int> ReadBlockAsync(char[] buffer, int index, int count);

  /// <summary>Asynchronously reads all the characters from the input string starting at the current position and advances the current position to the end of the input string.</summary>
  /// <param name="buffer">When this method returns, contains the characters read from the current source. If the total number of characters read is zero, the span remains unmodified.</param>
  /// <param name="cancellationToken">The token to monitor for cancellation requests. The default value is `System.Threading.CancellationToken.None`.</param>
  /// <exception cref="T:System.OperationCanceledException">The cancellation token was canceled. This exception is stored into the returned task.</exception>
  /// <returns>A task representing the asynchronous read operation. The value of the `TResult` parameter contains the total number of characters read into the buffer.</returns>
  public ValueTask<int> ReadBlockAsync(Memory<char> buffer, CancellationToken cancellationToken = default);

  /// <summary>Reads a line of characters from the current string and returns the data as a string.</summary>
  /// <exception cref="T:System.ObjectDisposedException">The current reader is closed.</exception>
  /// <exception cref="T:System.OutOfMemoryException">There is insufficient memory to allocate a buffer for the returned string.</exception>
  /// <returns>The next line from the current string, or `null` if the end of the string is reached.</returns>
  public string ReadLine();

  /// <summary>Reads a line of characters asynchronously from the current string and returns the data as a string.</summary>
  /// <exception cref="T:System.ArgumentOutOfRangeException">The number of characters in the next line is larger than `System.Int32.MaxValue`.</exception>
  /// <exception cref="T:System.ObjectDisposedException">The string reader has been disposed.</exception>
  /// <exception cref="T:System.InvalidOperationException">The reader is currently in use by a previous read operation.</exception>
  /// <returns>A task that represents the asynchronous read operation. The value of the `TResult` parameter contains the next line from the string reader, or is `null` if all the characters have been read.</returns>
  public Task<string> ReadLineAsync();

  /// <summary>Reads a line of characters asynchronously from the current string and returns the data as a string.</summary>
  /// <param name="cancellationToken">The token to monitor for cancellation requests.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">The number of characters in the next line is larger than `System.Int32.MaxValue`.</exception>
  /// <exception cref="T:System.ObjectDisposedException">The string reader has been disposed.</exception>
  /// <exception cref="T:System.InvalidOperationException">The reader is currently in use by a previous read operation.</exception>
  /// <exception cref="T:System.OperationCanceledException">The cancellation token was canceled. This exception is stored into the returned task.</exception>
  /// <returns>A value task that represents the asynchronous read operation. The value of the `TResult` parameter contains the next line from the string reader, or is `null` if all of the characters have been read.</returns>
  public ValueTask<string> ReadLineAsync(CancellationToken cancellationToken);

  /// <summary>Reads all characters from the current position to the end of the string and returns them as a single string.</summary>
  /// <exception cref="T:System.OutOfMemoryException">There is insufficient memory to allocate a buffer for the returned string.</exception>
  /// <exception cref="T:System.ObjectDisposedException">The current reader is closed.</exception>
  /// <returns>The content from the current position to the end of the underlying string.</returns>
  public string ReadToEnd();

  /// <summary>Reads all characters from the current position to the end of the string asynchronously and returns them as a single string.</summary>
  /// <exception cref="T:System.ArgumentOutOfRangeException">The number of characters is larger than `System.Int32.MaxValue`.</exception>
  /// <exception cref="T:System.ObjectDisposedException">The string reader has been disposed.</exception>
  /// <exception cref="T:System.InvalidOperationException">The reader is currently in use by a previous read operation.</exception>
  /// <returns>A task that represents the asynchronous read operation. The value of the `TResult` parameter contains a string with the characters from the current position to the end of the string.</returns>
  public Task<string> ReadToEndAsync();

  /// <summary>Reads all characters from the current position to the end of the string asynchronously and returns them as a single string.</summary>
  /// <param name="cancellationToken">The token to monitor for cancellation requests.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">The number of characters is larger than `System.Int32.MaxValue`.</exception>
  /// <exception cref="T:System.ObjectDisposedException">The string reader has been disposed.</exception>
  /// <exception cref="T:System.InvalidOperationException">The reader is currently in use by a previous read operation.</exception>
  /// <exception cref="T:System.OperationCanceledException">The cancellation token was canceled. This exception is stored into the returned task.</exception>
  /// <returns>A task that represents the asynchronous read operation. The value of the `TResult` parameter contains a string with the characters from the current position to the end of the string.</returns>
  public Task<string> ReadToEndAsync(CancellationToken cancellationToken);
}

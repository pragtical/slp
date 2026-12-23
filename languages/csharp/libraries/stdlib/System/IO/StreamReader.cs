using System.IO;

/// <summary>Implements a `System.IO.TextReader` that reads characters from a byte stream in a particular encoding.</summary>
public class StreamReader : TextReader {

  /// <summary>A `System.IO.StreamReader` object around an empty stream.</summary>
  public static StreamReader Null;

  /// <summary>Returns the underlying stream.</summary>
  /// <returns>The underlying stream.</returns>
  public Stream BaseStream { get; }

  /// <summary>Gets the current character encoding that the current `System.IO.StreamReader` object is using.</summary>
  /// <returns>The current character encoding used by the current reader. The value can be different after the first call to any `erload:System.IO.StreamReader.Read` method of `System.IO.StreamReader`, since encoding autodetection is not done until the first call to a `erload:System.IO.StreamReader.Read` method.</returns>
  public Encoding CurrentEncoding { get; }

  /// <summary>Gets a value that indicates whether the current stream position is at the end of the stream.</summary>
  /// <exception cref="T:System.ObjectDisposedException">The underlying stream has been disposed.</exception>
  /// <returns>`true` if the current stream position is at the end of the stream; otherwise `false`.</returns>
  public bool EndOfStream { get; }

  /// <summary>Initializes a new instance of the `System.IO.StreamReader` class for the specified stream.</summary>
  /// <param name="stream">The stream to be read.</param>
  /// <exception cref="T:System.ArgumentException">`stream` does not support reading.</exception>
  /// <exception cref="T:System.ArgumentNullException">`stream` is `null`.</exception>
  public StreamReader(Stream stream);

  /// <summary>Initializes a new instance of the `System.IO.StreamReader` class for the specified stream, with the specified byte order mark detection option.</summary>
  /// <param name="stream">The stream to be read.</param>
  /// <param name="detectEncodingFromByteOrderMarks">Indicates whether to look for byte order marks at the beginning of the file.</param>
  /// <exception cref="T:System.ArgumentException">`stream` does not support reading.</exception>
  /// <exception cref="T:System.ArgumentNullException">`stream` is `null`.</exception>
  public StreamReader(Stream stream, bool detectEncodingFromByteOrderMarks);

  /// <summary>Initializes a new instance of the `System.IO.StreamReader` class for the specified stream, with the specified character encoding.</summary>
  /// <param name="stream">The stream to be read.</param>
  /// <param name="encoding">The character encoding to use.</param>
  /// <exception cref="T:System.ArgumentException">`stream` does not support reading.</exception>
  /// <exception cref="T:System.ArgumentNullException">`stream` or `encoding` is `null`.</exception>
  public StreamReader(Stream stream, Encoding encoding);

  /// <summary>Initializes a new instance of the `System.IO.StreamReader` class for the specified stream, with the specified character encoding and byte order mark detection option.</summary>
  /// <param name="stream">The stream to be read.</param>
  /// <param name="encoding">The character encoding to use.</param>
  /// <param name="detectEncodingFromByteOrderMarks">Indicates whether to look for byte order marks at the beginning of the file.</param>
  /// <exception cref="T:System.ArgumentException">`stream` does not support reading.</exception>
  /// <exception cref="T:System.ArgumentNullException">`stream` or `encoding` is `null`.</exception>
  public StreamReader(Stream stream, Encoding encoding, bool detectEncodingFromByteOrderMarks);

  /// <summary>Initializes a new instance of the `System.IO.StreamReader` class for the specified stream, with the specified character encoding, byte order mark detection option, and buffer size.</summary>
  /// <param name="stream">The stream to be read.</param>
  /// <param name="encoding">The character encoding to use.</param>
  /// <param name="detectEncodingFromByteOrderMarks">Indicates whether to look for byte order marks at the beginning of the file.</param>
  /// <param name="bufferSize">The minimum buffer size, in bytes.</param>
  /// <exception cref="T:System.ArgumentException">The stream does not support reading.</exception>
  /// <exception cref="T:System.ArgumentNullException">`stream` or `encoding` is `null`.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`bufferSize` is less than or equal to zero, except for -1, which is allowed to indicate the default buffer size.</exception>
  public StreamReader(Stream stream, Encoding encoding, bool detectEncodingFromByteOrderMarks, int bufferSize);

  /// <summary>Initializes a new instance of the `System.IO.StreamReader` class for the specified stream based on the specified character encoding, byte order mark detection option, and buffer size, and optionally leaves the stream open.</summary>
  /// <param name="stream">The stream to read.</param>
  /// <param name="encoding">The character encoding to use.</param>
  /// <param name="detectEncodingFromByteOrderMarks">`true` to look for byte order marks at the beginning of the file; otherwise, `false`.</param>
  /// <param name="bufferSize">The minimum buffer size, in bytes.</param>
  /// <param name="leaveOpen">`true` to leave the stream open after the `System.IO.StreamReader` object is disposed; otherwise, `false`.</param>
  public StreamReader(Stream stream, Encoding encoding = default, bool detectEncodingFromByteOrderMarks = true, int bufferSize = -1, bool leaveOpen = false);

  /// <summary>Initializes a new instance of the `System.IO.StreamReader` class for the specified file name.</summary>
  /// <param name="path">The complete file path to be read.</param>
  /// <exception cref="T:System.ArgumentException">`path` is an empty string ("").</exception>
  /// <exception cref="T:System.ArgumentNullException">`path` is `null`.</exception>
  /// <exception cref="T:System.IO.FileNotFoundException">The file cannot be found.</exception>
  /// <exception cref="T:System.IO.DirectoryNotFoundException">The specified path is invalid, such as being on an unmapped drive.</exception>
  /// <exception cref="T:System.IO.IOException">`path` includes an incorrect or invalid syntax for file name, directory name, or volume label.</exception>
  public StreamReader(string path);

  /// <summary>Initializes a new instance of the `System.IO.StreamReader` class for the specified file name, with the specified byte order mark detection option.</summary>
  /// <param name="path">The complete file path to be read.</param>
  /// <param name="detectEncodingFromByteOrderMarks">Indicates whether to look for byte order marks at the beginning of the file.</param>
  /// <exception cref="T:System.ArgumentException">`path` is an empty string ("").</exception>
  /// <exception cref="T:System.ArgumentNullException">`path` is `null`.</exception>
  /// <exception cref="T:System.IO.FileNotFoundException">The file cannot be found.</exception>
  /// <exception cref="T:System.IO.DirectoryNotFoundException">The specified path is invalid, such as being on an unmapped drive.</exception>
  /// <exception cref="T:System.IO.IOException">`path` includes an incorrect or invalid syntax for file name, directory name, or volume label.</exception>
  public StreamReader(string path, bool detectEncodingFromByteOrderMarks);

  /// <summary>Initializes a new instance of the `System.IO.StreamReader` class for the specified file path, using the default encoding, enabling detection of byte order marks at the beginning of the file, and configured with the specified `System.IO.FileStreamOptions` object.</summary>
  /// <param name="path">The complete file path to be read.</param>
  /// <param name="options">An object that specifies the configuration options for the underlying `System.IO.FileStream`.</param>
  /// <exception cref="T:System.ArgumentException">`path` is not readable. -or- `path` is an empty string ("").</exception>
  /// <exception cref="T:System.ArgumentNullException">`path` or `options` is `null`.</exception>
  /// <exception cref="T:System.IO.FileNotFoundException">The file cannot be found.</exception>
  /// <exception cref="T:System.IO.DirectoryNotFoundException">The specified path is invalid, such as being on an unmapped drive.</exception>
  /// <exception cref="T:System.IO.IOException">`path` includes an incorrect or invalid syntax for file name, directory name, or volume label.</exception>
  public StreamReader(string path, FileStreamOptions options);

  /// <summary>Initializes a new instance of the `System.IO.StreamReader` class for the specified file name, with the specified character encoding.</summary>
  /// <param name="path">The complete file path to be read.</param>
  /// <param name="encoding">The character encoding to use.</param>
  /// <exception cref="T:System.ArgumentException">`path` is an empty string ("").</exception>
  /// <exception cref="T:System.ArgumentNullException">`path` or `encoding` is `null`.</exception>
  /// <exception cref="T:System.IO.FileNotFoundException">The file cannot be found.</exception>
  /// <exception cref="T:System.IO.DirectoryNotFoundException">The specified path is invalid, such as being on an unmapped drive.</exception>
  /// <exception cref="T:System.NotSupportedException">`path` includes an incorrect or invalid syntax for file name, directory name, or volume label.</exception>
  public StreamReader(string path, Encoding encoding);

  /// <summary>Initializes a new instance of the `System.IO.StreamReader` class for the specified file name, with the specified character encoding and byte order mark detection option.</summary>
  /// <param name="path">The complete file path to be read.</param>
  /// <param name="encoding">The character encoding to use.</param>
  /// <param name="detectEncodingFromByteOrderMarks">Indicates whether to look for byte order marks at the beginning of the file.</param>
  /// <exception cref="T:System.ArgumentException">`path` is an empty string ("").</exception>
  /// <exception cref="T:System.ArgumentNullException">`path` or `encoding` is `null`.</exception>
  /// <exception cref="T:System.IO.FileNotFoundException">The file cannot be found.</exception>
  /// <exception cref="T:System.IO.DirectoryNotFoundException">The specified path is invalid, such as being on an unmapped drive.</exception>
  /// <exception cref="T:System.NotSupportedException">`path` includes an incorrect or invalid syntax for file name, directory name, or volume label.</exception>
  public StreamReader(string path, Encoding encoding, bool detectEncodingFromByteOrderMarks);

  /// <summary>Initializes a new instance of the `System.IO.StreamReader` class for the specified file name, with the specified character encoding, byte order mark detection option, and buffer size.</summary>
  /// <param name="path">The complete file path to be read.</param>
  /// <param name="encoding">The character encoding to use.</param>
  /// <param name="detectEncodingFromByteOrderMarks">Indicates whether to look for byte order marks at the beginning of the file.</param>
  /// <param name="bufferSize">The minimum buffer size, in bytes.</param>
  /// <exception cref="T:System.ArgumentException">`path` is an empty string ("").</exception>
  /// <exception cref="T:System.ArgumentNullException">`path` or `encoding` is `null`.</exception>
  /// <exception cref="T:System.IO.FileNotFoundException">The file cannot be found.</exception>
  /// <exception cref="T:System.IO.DirectoryNotFoundException">The specified path is invalid, such as being on an unmapped drive.</exception>
  /// <exception cref="T:System.NotSupportedException">`path` includes an incorrect or invalid syntax for file name, directory name, or volume label.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`bufferSize` is less than or equal to zero, except for -1, which is allowed to indicate the default buffer size.</exception>
  public StreamReader(string path, Encoding encoding, bool detectEncodingFromByteOrderMarks, int bufferSize);

  /// <summary>Initializes a new instance of the `System.IO.StreamReader` class for the specified file path, with the specified character encoding, byte order mark detection option, and configured with the specified `System.IO.FileStreamOptions` object.</summary>
  /// <param name="path">The complete file path to be read.</param>
  /// <param name="encoding">The character encoding to use.</param>
  /// <param name="detectEncodingFromByteOrderMarks">Indicates whether to look for byte order marks at the beginning of the file.</param>
  /// <param name="options">An object that specifies the configuration options for the underlying `System.IO.FileStream`.</param>
  /// <exception cref="T:System.ArgumentException">`path` is not readable. -or- `path` is an empty string ("").</exception>
  /// <exception cref="T:System.ArgumentNullException">`path` or `encoding` or `options` is `null`.</exception>
  /// <exception cref="T:System.IO.FileNotFoundException">The file cannot be found.</exception>
  /// <exception cref="T:System.IO.DirectoryNotFoundException">The specified path is invalid, such as being on an unmapped drive.</exception>
  /// <exception cref="T:System.NotSupportedException">`path` includes an incorrect or invalid syntax for file name, directory name, or volume label.</exception>
  public StreamReader(string path, Encoding encoding, bool detectEncodingFromByteOrderMarks, FileStreamOptions options);

  /// <summary>Closes the `System.IO.StreamReader` object and the underlying stream, and releases any system resources associated with the reader.</summary>
  public void Close();

  /// <summary>Clears the internal buffer.</summary>
  public void DiscardBufferedData();

  /// <summary>Returns the next available character but does not consume it.</summary>
  /// <exception cref="T:System.IO.IOException">An I/O error occurs.</exception>
  /// <returns>An integer representing the next character to be read, or -1 if there are no characters to be read or if the stream does not support seeking.</returns>
  public int Peek();

  /// <summary>Reads the next character from the input stream and advances the character position by one character.</summary>
  /// <exception cref="T:System.IO.IOException">An I/O error occurs.</exception>
  /// <returns>The next character from the input stream represented as an `System.Int32` object, or -1 if no more characters are available.</returns>
  public int Read();

  /// <summary>Reads a specified maximum of characters from the current stream into a buffer, beginning at the specified index.</summary>
  /// <param name="buffer">When this method returns, contains the specified character array with the values between `index` and (`index + count - 1`) replaced by the characters read from the current source.</param>
  /// <param name="index">The index of `buffer` at which to begin writing.</param>
  /// <param name="count">The maximum number of characters to read.</param>
  /// <exception cref="T:System.ArgumentException">The buffer length minus `index` is less than `count`.</exception>
  /// <exception cref="T:System.ArgumentNullException">`buffer` is `null`.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`index` or `count` is negative.</exception>
  /// <exception cref="T:System.IO.IOException">An I/O error occurs, such as the stream is closed.</exception>
  /// <returns>The number of characters that have been read, or 0 if at the end of the stream and no data was read. The number will be less than or equal to the `count` parameter, depending on whether the data is available within the stream.</returns>
  public int Read(char[] buffer, int index, int count);

  /// <summary>Reads the characters from the current stream into a span.</summary>
  /// <param name="buffer">When this method returns, contains the specified span of characters replaced by the characters read from the current source.</param>
  /// <exception cref="T:System.IO.IOException">The number of characters read from the stream is larger than the `buffer` length.</exception>
  /// <exception cref="T:System.ArgumentNullException">`buffer` is `null`.</exception>
  /// <returns>The number of characters that have been read, or 0 if at the end of the stream and no data was read. The number will be less than or equal to the `buffer` length, depending on whether the data is available within the stream.</returns>
  public int Read(Span<char> buffer);

  /// <summary>Reads a specified maximum number of characters from the current stream asynchronously and writes the data to a buffer, beginning at the specified index.</summary>
  /// <param name="buffer">When this method returns, contains the specified character array with the values between `index` and (`index` + `count` - 1) replaced by the characters read from the current source.</param>
  /// <param name="index">The position in `buffer` at which to begin writing.</param>
  /// <param name="count">The maximum number of characters to read. If the end of the stream is reached before the specified number of characters is written into the buffer, the current method returns.</param>
  /// <exception cref="T:System.ArgumentNullException">`buffer` is `null`.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`index` or `count` is negative.</exception>
  /// <exception cref="T:System.ArgumentException">The sum of `index` and `count` is larger than the buffer length.</exception>
  /// <exception cref="T:System.ObjectDisposedException">The stream has been disposed.</exception>
  /// <exception cref="T:System.InvalidOperationException">The reader is currently in use by a previous read operation.</exception>
  /// <returns>A task that represents the asynchronous read operation. The value of the `TResult` parameter contains the total number of characters read into the buffer. The result value can be less than the number of characters requested if the number of characters currently available is less than the requested number, or it can be 0 (zero) if the end of the stream has been reached.</returns>
  public Task<int> ReadAsync(char[] buffer, int index, int count);

  /// <summary>Asynchronously reads the characters from the current stream into a memory block.</summary>
  /// <param name="buffer">When this method returns, contains the specified memory block of characters replaced by the characters read from the current source.</param>
  /// <param name="cancellationToken">The token to monitor for cancellation requests. The default value is `System.Threading.CancellationToken.None`.</param>
  /// <exception cref="T:System.OperationCanceledException">The cancellation token was canceled. This exception is stored into the returned task.</exception>
  /// <returns>A value task that represents the asynchronous read operation. The value of the type parameter of the value task contains the number of characters that have been read, or 0 if at the end of the stream and no data was read. The number will be less than or equal to the `buffer` length, depending on whether the data is available within the stream.</returns>
  public ValueTask<int> ReadAsync(Memory<char> buffer, CancellationToken cancellationToken = default);

  /// <summary>Reads a specified maximum number of characters from the current stream and writes the data to a buffer, beginning at the specified index.</summary>
  /// <param name="buffer">When this method returns, contains the specified character array with the values between `index` and (`index + count - 1`) replaced by the characters read from the current source.</param>
  /// <param name="index">The position in `buffer` at which to begin writing.</param>
  /// <param name="count">The maximum number of characters to read.</param>
  /// <exception cref="T:System.ArgumentNullException">`buffer` is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">The buffer length minus `index` is less than `count`.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`index` or `count` is negative.</exception>
  /// <exception cref="T:System.ObjectDisposedException">The `System.IO.StreamReader` is closed.</exception>
  /// <exception cref="T:System.IO.IOException">An I/O error occurred.</exception>
  /// <returns>The number of characters that have been read. The number will be less than or equal to `count`, depending on whether all input characters have been read.</returns>
  public int ReadBlock(char[] buffer, int index, int count);

  /// <summary>Reads the characters from the current stream and writes the data to a buffer.</summary>
  /// <param name="buffer">When this method returns, contains the specified span of characters replaced by the characters read from the current source.</param>
  /// <exception cref="T:System.ArgumentNullException">`buffer` is `null`.</exception>
  /// <exception cref="T:System.ObjectDisposedException">The `System.IO.StreamReader` is closed.</exception>
  /// <exception cref="T:System.IO.IOException">An I/O error occurred.</exception>
  /// <returns>The number of characters that have been read. The number will be less than or equal to the `buffer` length, depending on whether all input characters have been read.</returns>
  public int ReadBlock(Span<char> buffer);

  /// <summary>Reads a specified maximum number of characters from the current stream asynchronously and writes the data to a buffer, beginning at the specified index.</summary>
  /// <param name="buffer">When this method returns, contains the specified character array with the values between `index` and (`index` + `count` - 1) replaced by the characters read from the current source.</param>
  /// <param name="index">The position in `buffer` at which to begin writing.</param>
  /// <param name="count">The maximum number of characters to read. If the end of the stream is reached before the specified number of characters is written into the buffer, the method returns.</param>
  /// <exception cref="T:System.ArgumentNullException">`buffer` is `null`.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`index` or `count` is negative.</exception>
  /// <exception cref="T:System.ArgumentException">The sum of `index` and `count` is larger than the buffer length.</exception>
  /// <exception cref="T:System.ObjectDisposedException">The stream has been disposed.</exception>
  /// <exception cref="T:System.InvalidOperationException">The reader is currently in use by a previous read operation.</exception>
  /// <returns>A task that represents the asynchronous read operation. The value of the `TResult` parameter contains the total number of characters read into the buffer. The result value can be less than the number of characters requested if the number of characters currently available is less than the requested number, or it can be 0 (zero) if the end of the stream has been reached.</returns>
  public Task<int> ReadBlockAsync(char[] buffer, int index, int count);

  /// <summary>Asynchronously reads the characters from the current stream and writes the data to a buffer.</summary>
  /// <param name="buffer">When this method returns, contains the specified memory block of characters replaced by the characters read from the current source.</param>
  /// <param name="cancellationToken">The token to monitor for cancellation requests. The default value is `System.Threading.CancellationToken.None`.</param>
  /// <exception cref="T:System.OperationCanceledException">The cancellation token was canceled. This exception is stored into the returned task.</exception>
  /// <returns>A value task that represents the asynchronous read operation. The value of the type parameter of the value task contains the total number of characters read into the buffer. The result value can be less than the number of characters requested if the number of characters currently available is less than the requested number, or it can be 0 (zero) if the end of the stream has been reached.</returns>
  public ValueTask<int> ReadBlockAsync(Memory<char> buffer, CancellationToken cancellationToken = default);

  /// <summary>Reads a line of characters from the current stream and returns the data as a string.</summary>
  /// <exception cref="T:System.OutOfMemoryException">There is insufficient memory to allocate a buffer for the returned string.</exception>
  /// <exception cref="T:System.IO.IOException">An I/O error occurs.</exception>
  /// <returns>The next line from the input stream, or `null` if the end of the input stream is reached.</returns>
  public string ReadLine();

  /// <summary>Reads a line of characters asynchronously from the current stream and returns the data as a string.</summary>
  /// <exception cref="T:System.ArgumentOutOfRangeException">The number of characters in the next line is larger than `System.Int32.MaxValue`.</exception>
  /// <exception cref="T:System.ObjectDisposedException">The stream has been disposed.</exception>
  /// <exception cref="T:System.InvalidOperationException">The reader is currently in use by a previous read operation.</exception>
  /// <returns>A task that represents the asynchronous read operation. The value of the `TResult` parameter contains the next line from the stream, or is `null` if all the characters have been read.</returns>
  public Task<string> ReadLineAsync();

  /// <summary>Reads a line of characters asynchronously from the current stream and returns the data as a string.</summary>
  /// <param name="cancellationToken">The token to monitor for cancellation requests.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">The number of characters in the next line is larger than `System.Int32.MaxValue`.</exception>
  /// <exception cref="T:System.ObjectDisposedException">The stream reader has been disposed.</exception>
  /// <exception cref="T:System.InvalidOperationException">The reader is currently in use by a previous read operation.</exception>
  /// <exception cref="T:System.OperationCanceledException">The cancellation token was canceled. This exception is stored into the returned task.</exception>
  /// <returns>A value task that represents the asynchronous read operation. The value of the `TResult` parameter contains the next line from the stream, or is `null` if all of the characters have been read.</returns>
  public ValueTask<string> ReadLineAsync(CancellationToken cancellationToken);

  /// <summary>Reads all characters from the current position to the end of the stream.</summary>
  /// <exception cref="T:System.OutOfMemoryException">There is insufficient memory to allocate a buffer for the returned string.</exception>
  /// <exception cref="T:System.IO.IOException">An I/O error occurs.</exception>
  /// <returns>The rest of the stream as a string, from the current position to the end. If the current position is at the end of the stream, returns an empty string ("").</returns>
  public string ReadToEnd();

  /// <summary>Reads all characters from the current position to the end of the stream asynchronously and returns them as one string.</summary>
  /// <exception cref="T:System.ArgumentOutOfRangeException">The number of characters is larger than `System.Int32.MaxValue`.</exception>
  /// <exception cref="T:System.ObjectDisposedException">The stream has been disposed.</exception>
  /// <exception cref="T:System.InvalidOperationException">The reader is currently in use by a previous read operation.</exception>
  /// <returns>A task that represents the asynchronous read operation. The value of the `TResult` parameter contains a string with the characters from the current position to the end of the stream.</returns>
  public Task<string> ReadToEndAsync();

  /// <summary>Reads all characters from the current position to the end of the stream asynchronously and returns them as one string.</summary>
  /// <param name="cancellationToken">The token to monitor for cancellation requests.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">The number of characters is larger than `System.Int32.MaxValue`.</exception>
  /// <exception cref="T:System.ObjectDisposedException">The stream reader has been disposed.</exception>
  /// <exception cref="T:System.InvalidOperationException">The reader is currently in use by a previous read operation.</exception>
  /// <exception cref="T:System.OperationCanceledException">The cancellation token was canceled. This exception is stored into the returned task.</exception>
  /// <returns>A task that represents the asynchronous read operation. The value of the `TResult` parameter contains a string with the characters from the current position to the end of the stream.</returns>
  public Task<string> ReadToEndAsync(CancellationToken cancellationToken);
}

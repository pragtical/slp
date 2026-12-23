using System.Net.Sockets;

/// <summary>Represents an element in a `System.Net.Sockets.SendPacketsElement` array.</summary>
public class SendPacketsElement {

  /// <summary>Gets the buffer to be sent if the `System.Net.Sockets.SendPacketsElement` object was initialized with a `buffer` parameter.</summary>
  /// <returns>The byte buffer to send if the `System.Net.Sockets.SendPacketsElement` object was initialized with a `buffer` parameter.</returns>
  public byte[] Buffer { get; }

  /// <summary>Gets the count of bytes to be sent.</summary>
  /// <returns>The count of bytes to send if the `System.Net.Sockets.SendPacketsElement` class was initialized with a `count` parameter.</returns>
  public int Count { get; }

  /// <summary>Gets a Boolean value that indicates if this element should not be combined with the next element in a single send request from the sockets layer to the transport.</summary>
  /// <returns>A Boolean value that indicates if this element should not be combined with the next element in a single send request.</returns>
  public bool EndOfPacket { get; }

  /// <summary>Gets the filename of the file to send if the `System.Net.Sockets.SendPacketsElement` object was initialized with a `filepath` parameter.</summary>
  /// <returns>The filename of the file to send if the `System.Net.Sockets.SendPacketsElement` object was initialized with a `filepath` parameter.</returns>
  public string FilePath { get; }

  /// <summary>Gets the object representation of the file to send if the `System.Net.Sockets.SendPacketsElement` object was initialized with a `System.IO.FileStream` parameter.</summary>
  /// <returns>An object representation of the file to send if the `System.Net.Sockets.SendPacketsElement` object was initialized with a `System.IO.FileStream` parameter.</returns>
  public FileStream FileStream { get; }

  /// <summary>Gets the buffer to be sent if the `System.Net.Sockets.SendPacketsElement` object was initialized with a `buffer` parameter.</summary>
  /// <returns>The `System.ReadOnlyMemory` of bytes to be sent if the `System.Net.Sockets.SendPacketsElement` object was initialized with a `buffer` parameter.</returns>
  public Nullable<ReadOnlyMemory<byte>> MemoryBuffer { get; }

  /// <summary>Gets the offset, in bytes, from the beginning of the data buffer or file to the location in the buffer or file to start sending the data.</summary>
  /// <returns>The offset, in bytes, from the beginning of the data buffer or file to the location in the buffer or file to start sending the data.</returns>
  public int Offset { get; }

  /// <summary>Gets the offset, in bytes, from the beginning of the data buffer or file to the location in the buffer or file to start sending the data.</summary>
  /// <returns>The offset, in bytes, from the beginning of the data buffer or file to the location in the buffer or file to start sending the data.</returns>
  public long OffsetLong { get; }

  /// <summary>Initializes a new instance of the `System.Net.Sockets.SendPacketsElement` class using the specified buffer.</summary>
  /// <param name="buffer">A byte array of data to send using the `System.Net.Sockets.Socket.SendPacketsAsync(System.Net.Sockets.SocketAsyncEventArgs)` method.</param>
  /// <exception cref="T:System.ArgumentNullException">The `buffer` parameter cannot be null.</exception>
  public SendPacketsElement(byte[] buffer);

  /// <summary>Initializes a new instance of the `System.Net.Sockets.SendPacketsElement` class using the specified range of the buffer.</summary>
  /// <param name="buffer">A byte array of data to send using the `System.Net.Sockets.Socket.SendPacketsAsync(System.Net.Sockets.SocketAsyncEventArgs)` method.</param>
  /// <param name="offset">The offset, in bytes, from the beginning of the `buffer` to the location in the `buffer` to start sending the data specified in the `buffer` parameter.</param>
  /// <param name="count">The number of bytes to send starting from the `offset` parameter. If `count` is zero, no bytes are sent.</param>
  /// <exception cref="T:System.ArgumentNullException">The `buffer` parameter cannot be null.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">The `offset` and `count` parameters must be greater than or equal to zero. The `offset` and `count` must be less than the size of the buffer.</exception>
  public SendPacketsElement(byte[] buffer, int offset, int count);

  /// <summary>Initializes a new instance of the `System.Net.Sockets.SendPacketsElement` class using the specified range of the buffer with an option to combine this element with the next element in a single send request from the sockets layer to the transport.</summary>
  /// <param name="buffer">A byte array of data to send using the `System.Net.Sockets.Socket.SendPacketsAsync(System.Net.Sockets.SocketAsyncEventArgs)` method.</param>
  /// <param name="offset">The offset, in bytes, from the beginning of the `buffer` to the location in the `buffer` to start sending the data specified in the `buffer` parameter.</param>
  /// <param name="count">The number bytes to send starting from the `offset` parameter. If `count` is zero, no bytes are sent.</param>
  /// <param name="endOfPacket">A Boolean value that specifies that this element should not be combined with the next element in a single send request from the sockets layer to the transport. This flag is used for granular control of the content of each message on a datagram or message-oriented socket.</param>
  /// <exception cref="T:System.ArgumentNullException">The `buffer` parameter cannot be null.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">The `offset` and `count` parameters must be greater than or equal to zero. The `offset` and `count` must be less than the size of the buffer.</exception>
  public SendPacketsElement(byte[] buffer, int offset, int count, bool endOfPacket);

  /// <summary>Initializes a new instance of the `System.Net.Sockets.SendPacketsElement` class using the specified `System.IO.FileStream` object.</summary>
  /// <param name="fileStream">The file to be transmitted using the `System.Net.Sockets.Socket.SendPacketsAsync(System.Net.Sockets.SocketAsyncEventArgs)` method.</param>
  /// <exception cref="T:System.ArgumentException">`fileStream` is not open for asynchronous reading and writing.</exception>
  /// <exception cref="T:System.ArgumentNullException">`fileStream` cannot be null.</exception>
  public SendPacketsElement(FileStream fileStream);

  /// <summary>Initializes a new instance of the `System.Net.Sockets.SendPacketsElement` class using the specified range of a `System.IO.FileStream` object.</summary>
  /// <param name="fileStream">The file to be transmitted using the `System.Net.Sockets.Socket.SendPacketsAsync(System.Net.Sockets.SocketAsyncEventArgs)` method.</param>
  /// <param name="offset">The offset, in bytes, from the beginning of the file to the location in the file to start sending the bytes in the file.</param>
  /// <param name="count">The number of bytes to send starting from the `offset`. If `count` is zero, the entire file is sent.</param>
  /// <exception cref="T:System.ArgumentException">The `fileStream` parameter must have been opened for asynchronous reading and writing.</exception>
  /// <exception cref="T:System.ArgumentNullException">The `fileStream` parameter cannot be `null`.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">The `offset` and `count` parameters must be greater than or equal to zero.</exception>
  public SendPacketsElement(FileStream fileStream, long offset, int count);

  /// <summary>Initializes a new instance of the `System.Net.Sockets.SendPacketsElement` class using the specified range of a `System.IO.FileStream` object with an option to combine this element with the next element in a single send request from the sockets layer to the transport.</summary>
  /// <param name="fileStream">The file to be transmitted using the `System.Net.Sockets.Socket.SendPacketsAsync(System.Net.Sockets.SocketAsyncEventArgs)` method.</param>
  /// <param name="offset">TThe offset, in bytes, from the beginning of the file to the location in the file to start sending the bytes in the file.</param>
  /// <param name="count">The number of bytes to send starting from the offset parameter. If count is zero, the entire file is sent.</param>
  /// <param name="endOfPacket">Specifies that this element should not be combined with the next element in a single send request from the sockets layer to the transport. This flag is used for granular control of the content of each message on a datagram or message-oriented socket.</param>
  /// <exception cref="T:System.ArgumentException">The `fileStream` parameter must have been opened for asynchronous reading and writing.</exception>
  /// <exception cref="T:System.ArgumentNullException">The `fileStream` parameter cannot be `null`.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">The `offset` and `count` parameters must be greater than or equal to zero.</exception>
  public SendPacketsElement(FileStream fileStream, long offset, int count, bool endOfPacket);

  /// <summary>Initializes a new instance of the `System.Net.Sockets.SendPacketsElement` class using the specified buffer.</summary>
  /// <param name="buffer">A `System.ReadOnlyMemory` of bytes to send using the `System.Net.Sockets.Socket.SendPacketsAsync(System.Net.Sockets.SocketAsyncEventArgs)` method.</param>
  public SendPacketsElement(ReadOnlyMemory<byte> buffer);

  /// <summary>Initializes a new instance of the `System.Net.Sockets.SendPacketsElement` class using the specified buffer with an option to combine this element with the next element in a single send request from the sockets layer to the transport.</summary>
  /// <param name="buffer">A `System.ReadOnlyMemory` of bytes to send using the `System.Net.Sockets.Socket.SendPacketsAsync(System.Net.Sockets.SocketAsyncEventArgs)` method.</param>
  /// <param name="endOfPacket">Specifies that this element should not be combined with the next element in a single send request from the sockets layer to the transport. This flag is used for granular control of the content of each message on a datagram or message-oriented socket.</param>
  public SendPacketsElement(ReadOnlyMemory<byte> buffer, bool endOfPacket);

  /// <summary>Initializes a new instance of the `System.Net.Sockets.SendPacketsElement` class using the specified file.</summary>
  /// <param name="filepath">The filename of the file to be transmitted using the `System.Net.Sockets.Socket.SendPacketsAsync(System.Net.Sockets.SocketAsyncEventArgs)` method.</param>
  /// <exception cref="T:System.ArgumentNullException">The `filepath` parameter cannot be null.</exception>
  public SendPacketsElement(string filepath);

  /// <summary>Initializes a new instance of the `System.Net.Sockets.SendPacketsElement` class using the specified range of the file.</summary>
  /// <param name="filepath">The filename of the file to be transmitted using the `System.Net.Sockets.Socket.SendPacketsAsync(System.Net.Sockets.SocketAsyncEventArgs)` method.</param>
  /// <param name="offset">The offset, in bytes, from the beginning of the file to the location in the file to start sending the file specified in the `filepath` parameter.</param>
  /// <param name="count">The number of bytes to send starting from the `offset` parameter. If `count` is zero, the entire file is sent.</param>
  /// <exception cref="T:System.ArgumentNullException">The `filepath` parameter cannot be null.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">The `offset` and `count` parameters must be greater than or equal to zero.</exception>
  public SendPacketsElement(string filepath, int offset, int count);

  /// <summary>Initializes a new instance of the `System.Net.Sockets.SendPacketsElement` class using the specified range of the file with an option to combine this element with the next element in a single send request from the sockets layer to the transport.</summary>
  /// <param name="filepath">The filename of the file to be transmitted using the `System.Net.Sockets.Socket.SendPacketsAsync(System.Net.Sockets.SocketAsyncEventArgs)` method.</param>
  /// <param name="offset">The offset, in bytes, from the beginning of the file to the location in the file to start sending the file specified in the `filepath` parameter.</param>
  /// <param name="count">The number of bytes to send starting from the `offset` parameter. If `count` is zero, the entire file is sent.</param>
  /// <param name="endOfPacket">A Boolean value that specifies that this element should not be combined with the next element in a single send request from the sockets layer to the transport. This flag is used for granular control of the content of each message on a datagram or message-oriented socket.</param>
  /// <exception cref="T:System.ArgumentNullException">The `filepath` parameter cannot be null.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">The `offset` and `count` parameters must be greater than or equal to zero.</exception>
  public SendPacketsElement(string filepath, int offset, int count, bool endOfPacket);

  /// <summary>Initializes a new instance of the `System.Net.Sockets.SendPacketsElement` class using the specified range of the file.</summary>
  /// <param name="filepath">The filename of the file to be transmitted using the `System.Net.Sockets.Socket.SendPacketsAsync(System.Net.Sockets.SocketAsyncEventArgs)` method.</param>
  /// <param name="offset">The offset, in bytes, from the beginning of the file to the location in the file to start sending the file specified in the `filepath` parameter.</param>
  /// <param name="count">The number of bytes to send starting from the `offset`. If `count` is zero, the entire file is sent.</param>
  /// <exception cref="T:System.ArgumentNullException">The `filepath` parameter cannot be `null`.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">The `offset` and `count` parameters must be greater than or equal to zero.</exception>
  public SendPacketsElement(string filepath, long offset, int count);

  /// <summary>Initializes a new instance of the `System.Net.Sockets.SendPacketsElement` class using the specified range of the file with an option to combine this element with the next element in a single send request from the sockets layer to the transport.</summary>
  /// <param name="filepath">The filename of the file to be transmitted using the `System.Net.Sockets.Socket.SendPacketsAsync(System.Net.Sockets.SocketAsyncEventArgs)` method.</param>
  /// <param name="offset">The offset, in bytes, from the beginning of the file to the location in the file to start sending the file specified in the `filepath` parameter.</param>
  /// <param name="count">The number of bytes to send starting from the `offset` parameter. If `count` is zero, the entire file is sent.</param>
  /// <param name="endOfPacket">Specifies that this element should not be combined with the next element in a single send request from the sockets layer to the transport. This flag is used for granular control of the content of each message on a datagram or message-oriented socket.</param>
  /// <exception cref="T:System.ArgumentNullException">The `filepath` parameter cannot be `null`.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">The `offset` and `count` parameters must be greater than or equal to zero.</exception>
  public SendPacketsElement(string filepath, long offset, int count, bool endOfPacket);
}

using System.Net.Sockets;

/// <summary>Implements the Berkeley sockets interface.</summary>
public class Socket {

  /// <summary>Gets the address family of the `System.Net.Sockets.Socket`.</summary>
  /// <returns>One of the `System.Net.Sockets.AddressFamily` values.</returns>
  public AddressFamily AddressFamily { get; }

  /// <summary>Gets the amount of data that has been received from the network and is available to be read.</summary>
  /// <exception cref="T:System.Net.Sockets.SocketException">An error occurred when attempting to access the socket.</exception>
  /// <exception cref="T:System.ObjectDisposedException">The `System.Net.Sockets.Socket` has been closed.</exception>
  /// <returns>The number of bytes of data received from the network and available to be read.</returns>
  public int Available { get; }

  /// <summary>Gets or sets a value that indicates whether the `System.Net.Sockets.Socket` is in blocking mode.</summary>
  /// <exception cref="T:System.Net.Sockets.SocketException">An error occurred when attempting to access the socket.</exception>
  /// <exception cref="T:System.ObjectDisposedException">The `System.Net.Sockets.Socket` has been closed.</exception>
  /// <returns>`true` if the `System.Net.Sockets.Socket` will block; otherwise, `false`. The default is `true`.</returns>
  public bool Blocking { get; set; }

  /// <summary>Gets a value that indicates whether a `System.Net.Sockets.Socket` is connected to a remote host as of the last `erload:System.Net.Sockets.Socket.Send` or `erload:System.Net.Sockets.Socket.Receive` operation.</summary>
  /// <returns>`true` if the `System.Net.Sockets.Socket` was connected to a remote resource as of the most recent operation; otherwise, `false`.</returns>
  public bool Connected { get; }

  /// <summary>Gets or sets a value that specifies whether the `System.Net.Sockets.Socket` allows Internet Protocol (IP) datagrams to be fragmented.</summary>
  /// <exception cref="T:System.NotSupportedException">The socket is not in the `System.Net.Sockets.AddressFamily.InterNetwork` family.</exception>
  /// <exception cref="T:System.Net.Sockets.SocketException">An error occurred when attempting to access the socket.</exception>
  /// <exception cref="T:System.ObjectDisposedException">The `System.Net.Sockets.Socket` has been closed.</exception>
  /// <returns>`true` if the `System.Net.Sockets.Socket` doesn't allow datagram fragmentation; otherwise, `false`. The default is `true`.</returns>
  public bool DontFragment { get; set; }

  /// <summary>Gets or sets a value that specifies whether the `System.Net.Sockets.Socket` is a dual-mode socket used for both IPv4 and IPv6.</summary>
  /// <exception cref="T:System.NotSupportedException">The socket is not in the `System.Net.Sockets.AddressFamily.InterNetworkV6` address family.</exception>
  /// <returns>`true` if the `System.Net.Sockets.Socket` is a dual-mode socket; otherwise, `false`. The default is `true` if the socket was created by calling the `System.Net.Sockets.Socket.#ctor(System.Net.Sockets.SocketType,System.Net.Sockets.ProtocolType)` constructor and the operating system supports IPv6; otherwise, the default is `false`.</returns>
  public bool DualMode { get; set; }

  /// <summary>Gets or sets a `System.Boolean` value that specifies whether the `System.Net.Sockets.Socket` can send broadcast packets.</summary>
  /// <exception cref="T:System.Net.Sockets.SocketException">This option is valid for a datagram socket only.</exception>
  /// <exception cref="T:System.ObjectDisposedException">The `System.Net.Sockets.Socket` has been closed.</exception>
  /// <returns>`true` if the `System.Net.Sockets.Socket` allows sending broadcast packets; otherwise, `false`. The default is `false`.</returns>
  public bool EnableBroadcast { get; set; }

  /// <summary>Gets or sets a value that indicates whether the `System.Net.Sockets.Socket` allows only one process to bind to a port.</summary>
  /// <exception cref="T:System.Net.Sockets.SocketException">An error occurred when attempting to access the socket.</exception>
  /// <exception cref="T:System.ObjectDisposedException">The `System.Net.Sockets.Socket` has been closed.</exception>
  /// <exception cref="T:System.InvalidOperationException">`System.Net.Sockets.Socket.Bind(System.Net.EndPoint)` has been called for this `System.Net.Sockets.Socket`.</exception>
  /// <returns>`true` if the `System.Net.Sockets.Socket` allows only one socket to bind to a specific port; otherwise, `false`. The default is `true` for Windows Server 2003 and Windows XP and newer versions.</returns>
  public bool ExclusiveAddressUse { get; set; }

  /// <summary>Gets the operating system handle for the `System.Net.Sockets.Socket`.</summary>
  /// <returns>An `System.IntPtr` that represents the operating system handle for the `System.Net.Sockets.Socket`.</returns>
  public IntPtr Handle { get; }

  /// <summary>Gets a value that indicates whether the `System.Net.Sockets.Socket` is bound to a specific local port.</summary>
  /// <returns>`true` if the `System.Net.Sockets.Socket` is bound to a local port; otherwise, `false`.</returns>
  public bool IsBound { get; }

  /// <summary>Gets or sets a value that specifies whether the `System.Net.Sockets.Socket` will delay closing a socket in an attempt to send all pending data.</summary>
  /// <exception cref="T:System.Net.Sockets.SocketException">An error occurred when attempting to access the socket.</exception>
  /// <exception cref="T:System.ObjectDisposedException">The `System.Net.Sockets.Socket` has been closed.</exception>
  /// <returns>A `System.Net.Sockets.LingerOption` that specifies how to linger while closing a socket.</returns>
  public LingerOption LingerState { get; set; }

  /// <summary>Gets the local endpoint.</summary>
  /// <exception cref="T:System.Net.Sockets.SocketException">An error occurred when attempting to access the socket.</exception>
  /// <exception cref="T:System.ObjectDisposedException">The `System.Net.Sockets.Socket` has been closed.</exception>
  /// <returns>The `System.Net.EndPoint` that the `System.Net.Sockets.Socket` is using for communications.</returns>
  public EndPoint LocalEndPoint { get; }

  /// <summary>Gets or sets a value that specifies whether outgoing multicast packets are delivered to the sending application.</summary>
  /// <exception cref="T:System.Net.Sockets.SocketException">An error occurred when attempting to access the socket.</exception>
  /// <exception cref="T:System.ObjectDisposedException">The `System.Net.Sockets.Socket` has been closed.</exception>
  /// <exception cref="T:System.NotSupportedException">The `System.Net.Sockets.Socket` is not in the `System.Net.Sockets.AddressFamily.InterNetwork` or `System.Net.Sockets.AddressFamily.InterNetworkV6` families.</exception>
  /// <returns>`true` if the `System.Net.Sockets.Socket` receives outgoing multicast packets; otherwise, `false`.</returns>
  public bool MulticastLoopback { get; set; }

  /// <summary>Gets or sets a `System.Boolean` value that specifies whether the stream `System.Net.Sockets.Socket` is using the Nagle algorithm.</summary>
  /// <exception cref="T:System.Net.Sockets.SocketException">An error occurred when attempting to access the `System.Net.Sockets.Socket`.</exception>
  /// <exception cref="T:System.ObjectDisposedException">The `System.Net.Sockets.Socket` has been closed.</exception>
  /// <returns>`false` if the `System.Net.Sockets.Socket` uses the Nagle algorithm; otherwise, `true`. The default is `false`.</returns>
  public bool NoDelay { get; set; }

  /// <summary>Indicates whether the underlying operating system and network adaptors support Internet Protocol version 4 (IPv4).</summary>
  /// <returns>`true` if the operating system and network adaptors support the IPv4 protocol; otherwise, `false`.</returns>
  public static bool OSSupportsIPv4 { get; }

  /// <summary>Indicates whether the underlying operating system and network adaptors support Internet Protocol version 6 (IPv6).</summary>
  /// <returns>`true` if the operating system and network adaptors support the IPv6 protocol; otherwise, `false`.</returns>
  public static bool OSSupportsIPv6 { get; }

  /// <summary>Indicates whether the underlying operating system support the Unix domain sockets.</summary>
  /// <returns>`true` if the operating system support the Unix domain sockets; otherwise, `false`.</returns>
  public static bool OSSupportsUnixDomainSockets { get; }

  /// <summary>Gets the protocol type of the `System.Net.Sockets.Socket`.</summary>
  /// <returns>One of the `System.Net.Sockets.ProtocolType` values.</returns>
  public ProtocolType ProtocolType { get; }

  /// <summary>Gets or sets a value that specifies the size of the receive buffer of the `System.Net.Sockets.Socket`.</summary>
  /// <exception cref="T:System.Net.Sockets.SocketException">An error occurred when attempting to access the socket.</exception>
  /// <exception cref="T:System.ObjectDisposedException">The `System.Net.Sockets.Socket` has been closed.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">The value specified for a set operation is less than 0.</exception>
  /// <returns>An `System.Int32` that contains the size, in bytes, of the receive buffer. The default value depends on the operating system.</returns>
  public int ReceiveBufferSize { get; set; }

  /// <summary>Gets or sets a value that specifies the amount of time after which a synchronous `erload:System.Net.Sockets.Socket.Receive` call will time out.</summary>
  /// <exception cref="T:System.Net.Sockets.SocketException">An error occurred when attempting to access the socket.</exception>
  /// <exception cref="T:System.ObjectDisposedException">The `System.Net.Sockets.Socket` has been closed.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">The value specified for a set operation is less than -1.</exception>
  /// <returns>The time-out value, in milliseconds. The default value is 0, which indicates an infinite time-out period. Specifying -1 also indicates an infinite time-out period.</returns>
  public int ReceiveTimeout { get; set; }

  /// <summary>Gets the remote endpoint.</summary>
  /// <exception cref="T:System.Net.Sockets.SocketException">An error occurred when attempting to access the socket.</exception>
  /// <exception cref="T:System.ObjectDisposedException">The `System.Net.Sockets.Socket` has been closed.</exception>
  /// <returns>The `System.Net.EndPoint` with which the `System.Net.Sockets.Socket` is communicating.</returns>
  public EndPoint RemoteEndPoint { get; }

  /// <summary>Gets a `System.Net.Sockets.SafeSocketHandle` that represents the socket handle that the current `System.Net.Sockets.Socket` object encapsulates.</summary>
  /// <returns>A socket handle exposed in a safe manner for the socket that the current `System.Net.Sockets.Socket` object encapsulates.</returns>
  public SafeSocketHandle SafeHandle { get; }

  /// <summary>Gets or sets a value that specifies the size of the send buffer of the `System.Net.Sockets.Socket`.</summary>
  /// <exception cref="T:System.Net.Sockets.SocketException">An error occurred when attempting to access the socket.</exception>
  /// <exception cref="T:System.ObjectDisposedException">The `System.Net.Sockets.Socket` has been closed.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">The value specified for a set operation is less than 0.</exception>
  /// <returns>An `System.Int32` that contains the size, in bytes, of the send buffer. The default value depends on the operating system.</returns>
  public int SendBufferSize { get; set; }

  /// <summary>Gets or sets a value that specifies the amount of time after which a synchronous `erload:System.Net.Sockets.Socket.Send` call will time out.</summary>
  /// <exception cref="T:System.Net.Sockets.SocketException">An error occurred when attempting to access the socket.</exception>
  /// <exception cref="T:System.ObjectDisposedException">The `System.Net.Sockets.Socket` has been closed.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">The value specified for a set operation is less than -1.</exception>
  /// <returns>The time-out value, in milliseconds. If you set the property with a value between 1 and 499, the value will be changed to 500. The default value is 0, which indicates an infinite time-out period. Specifying -1 also indicates an infinite time-out period.</returns>
  public int SendTimeout { get; set; }

  /// <summary>Gets the type of the `System.Net.Sockets.Socket`.</summary>
  /// <returns>One of the `System.Net.Sockets.SocketType` values.</returns>
  public SocketType SocketType { get; }

  /// <summary>Gets a value indicating whether IPv4 support is available and enabled on the current host.</summary>
  /// <returns>`true` if the current host supports the IPv4 protocol; otherwise, `false`.</returns>
  public static bool SupportsIPv4 { get; }

  /// <summary>Gets a value that indicates whether the Framework supports IPv6 for certain obsolete `System.Net.Dns` members.</summary>
  /// <returns>`true` if the Framework supports IPv6 for certain obsolete `System.Net.Dns` methods; otherwise, `false`.</returns>
  public static bool SupportsIPv6 { get; }

  /// <summary>Gets or sets a value that specifies the Time To Live (TTL) value of Internet Protocol (IP) packets sent by the `System.Net.Sockets.Socket`.</summary>
  /// <exception cref="T:System.ArgumentOutOfRangeException">The TTL value is a negative number.</exception>
  /// <exception cref="T:System.NotSupportedException">The socket is not in the `System.Net.Sockets.AddressFamily.InterNetwork` or `System.Net.Sockets.AddressFamily.InterNetworkV6` families.</exception>
  /// <exception cref="T:System.Net.Sockets.SocketException">An error occurred when attempting to access the socket. This error is also returned when an attempt was made to set TTL to a value higher than 255.</exception>
  /// <exception cref="T:System.ObjectDisposedException">The `System.Net.Sockets.Socket` has been closed.</exception>
  /// <returns>The TTL value.</returns>
  public short Ttl { get; set; }

  /// <summary>Gets or sets a value that specifies whether the socket should only use Overlapped I/O mode. On .NET 5+ (including .NET Core versions), the value is always `false`.</summary>
  /// <exception cref="T:System.InvalidOperationException">The socket has been bound to a completion port.</exception>
  /// <returns>`true` on .NET Framework if the `System.Net.Sockets.Socket` uses only overlapped I/O; otherwise, `false`. The default is `false`.</returns>
  public bool UseOnlyOverlappedIO { get; set; }

  /// <summary>Initializes a new instance of the `System.Net.Sockets.Socket` class using the specified address family, socket type and protocol.</summary>
  /// <param name="addressFamily">One of the `System.Net.Sockets.AddressFamily` values.</param>
  /// <param name="socketType">One of the `System.Net.Sockets.SocketType` values.</param>
  /// <param name="protocolType">One of the `System.Net.Sockets.ProtocolType` values.</param>
  /// <exception cref="T:System.Net.Sockets.SocketException">The combination of `addressFamily`, `socketType`, and `protocolType` results in an invalid socket.</exception>
  public Socket(AddressFamily addressFamily, SocketType socketType, ProtocolType protocolType);

  /// <summary>Initializes a new instance of the `System.Net.Sockets.Socket` class for the specified socket handle.</summary>
  /// <param name="handle">The socket handle for the socket that the `System.Net.Sockets.Socket` object will encapsulate.</param>
  /// <exception cref="T:System.ArgumentNullException">`handle` is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">`handle` is invalid.</exception>
  /// <exception cref="T:System.Net.Sockets.SocketException">`handle` is not a socket or information about the socket could not be accessed.</exception>
  public Socket(SafeSocketHandle handle);

  /// <summary>Initializes a new instance of the `System.Net.Sockets.Socket` class using the specified value returned from `System.Net.Sockets.Socket.DuplicateAndClose(System.Int32)`.</summary>
  /// <param name="socketInformation">The socket information returned by `System.Net.Sockets.Socket.DuplicateAndClose(System.Int32)`.</param>
  public Socket(SocketInformation socketInformation);

  /// <summary>Initializes a new instance of the `System.Net.Sockets.Socket` class using the specified socket type and protocol. If the operating system supports IPv6, this constructor creates a dual-mode socket; otherwise, it creates an IPv4 socket.</summary>
  /// <param name="socketType">One of the `System.Net.Sockets.SocketType` values.</param>
  /// <param name="protocolType">One of the `System.Net.Sockets.ProtocolType` values.</param>
  /// <exception cref="T:System.Net.Sockets.SocketException">The combination of `socketType` and `protocolType` results in an invalid socket.</exception>
  public Socket(SocketType socketType, ProtocolType protocolType);

  /// <summary>Creates a new `System.Net.Sockets.Socket` for a newly created connection.</summary>
  /// <exception cref="T:System.Net.Sockets.SocketException">An error occurred when attempting to access the socket.</exception>
  /// <exception cref="T:System.ObjectDisposedException">The `System.Net.Sockets.Socket` has been closed.</exception>
  /// <exception cref="T:System.InvalidOperationException">The accepting socket is not listening for connections. You must call `System.Net.Sockets.Socket.Bind(System.Net.EndPoint)` and `System.Net.Sockets.Socket.Listen(System.Int32)` before calling `System.Net.Sockets.Socket.Accept`.</exception>
  /// <returns>A `System.Net.Sockets.Socket` for a newly created connection.</returns>
  public Socket Accept();

  /// <summary>Accepts an incoming connection.</summary>
  /// <exception cref="T:System.InvalidOperationException">An invalid operation was requested. This exception occurs if the accepting `System.Net.Sockets.Socket` is not listening for connections or the accepted socket is bound. You must call the `System.Net.Sockets.Socket.Bind(System.Net.EndPoint)` and `System.Net.Sockets.Socket.Listen(System.Int32)` method before calling the `System.Net.Sockets.Socket.AcceptAsync(System.Net.Sockets.SocketAsyncEventArgs)` method.</exception>
  /// <exception cref="T:System.Net.Sockets.SocketException">An error occurred when attempting to access the socket.</exception>
  /// <exception cref="T:System.ObjectDisposedException">The `System.Net.Sockets.Socket` has been closed.</exception>
  /// <returns>An asynchronous task that completes with the accepted Socket.</returns>
  public Task<Socket> AcceptAsync();

  /// <summary>Accepts an incoming connection.</summary>
  /// <param name="acceptSocket">The socket to use for accepting the connection.</param>
  /// <exception cref="T:System.InvalidOperationException">An invalid operation was requested. This exception occurs if the accepting `System.Net.Sockets.Socket` is not listening for connections or the accepted socket is bound. You must call the `System.Net.Sockets.Socket.Bind(System.Net.EndPoint)` and `System.Net.Sockets.Socket.Listen(System.Int32)` method before calling the `System.Net.Sockets.Socket.AcceptAsync(System.Net.Sockets.SocketAsyncEventArgs)` method.</exception>
  /// <exception cref="T:System.Net.Sockets.SocketException">An error occurred when attempting to access the socket.</exception>
  /// <exception cref="T:System.ObjectDisposedException">The `System.Net.Sockets.Socket` has been closed.</exception>
  /// <returns>An asynchronous task that completes with the accepted Socket.</returns>
  public Task<Socket> AcceptAsync(Socket acceptSocket);

  /// <summary>Accepts an incoming connection.</summary>
  /// <param name="acceptSocket">The socket to use for accepting the connection.</param>
  /// <param name="cancellationToken">A cancellation token that can be used to cancel the asynchronous operation.</param>
  /// <exception cref="T:System.InvalidOperationException">An invalid operation was requested. This exception occurs if the accepting `System.Net.Sockets.Socket` is not listening for connections or the accepted socket is bound. You must call the `System.Net.Sockets.Socket.Bind(System.Net.EndPoint)` and `System.Net.Sockets.Socket.Listen(System.Int32)` method before calling the `System.Net.Sockets.Socket.AcceptAsync(System.Net.Sockets.SocketAsyncEventArgs)` method.</exception>
  /// <exception cref="T:System.Net.Sockets.SocketException">An error occurred when attempting to access the socket.</exception>
  /// <exception cref="T:System.ObjectDisposedException">The `System.Net.Sockets.Socket` has been closed.</exception>
  /// <exception cref="T:System.OperationCanceledException">The cancellation token was canceled. This exception is stored into the returned task.</exception>
  /// <returns>An asynchronous task that completes with the accepted Socket.</returns>
  public ValueTask<Socket> AcceptAsync(Socket acceptSocket, CancellationToken cancellationToken);

  /// <summary>Begins an asynchronous operation to accept an incoming connection attempt.</summary>
  /// <param name="e">The `System.Net.Sockets.SocketAsyncEventArgs` object to use for this asynchronous socket operation.</param>
  /// <exception cref="T:System.ArgumentException">An argument is not valid. This exception occurs if the buffer provided is not large enough. The buffer must be at least 2 * (sizeof(SOCKADDR_STORAGE + 16)) bytes. This exception also occurs if multiple buffers are specified, the `System.Net.Sockets.SocketAsyncEventArgs.BufferList` property is not null.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">An argument is out of range. The exception occurs if the `System.Net.Sockets.SocketAsyncEventArgs.Count` is less than 0.</exception>
  /// <exception cref="T:System.InvalidOperationException">An invalid operation was requested. This exception occurs if the accepting `System.Net.Sockets.Socket` is not listening for connections or the accepted socket is bound. You must call the `System.Net.Sockets.Socket.Bind(System.Net.EndPoint)` and `System.Net.Sockets.Socket.Listen(System.Int32)` method before calling the `System.Net.Sockets.Socket.AcceptAsync(System.Net.Sockets.SocketAsyncEventArgs)` method. This exception also occurs if the socket is already connected or a socket operation was already in progress using the specified `e` parameter.</exception>
  /// <exception cref="T:System.Net.Sockets.SocketException">An error occurred when attempting to access the socket.</exception>
  /// <exception cref="T:System.ObjectDisposedException">The `System.Net.Sockets.Socket` has been closed.</exception>
  /// <returns>`true` if the I/O operation is pending. The `System.Net.Sockets.SocketAsyncEventArgs.Completed` event on the `e` parameter will be raised upon completion of the operation. `false` if the I/O operation completed synchronously. The `System.Net.Sockets.SocketAsyncEventArgs.Completed` event on the `e` parameter will not be raised and the `e` object passed as a parameter may be examined immediately after the method call returns to retrieve the result of the operation.</returns>
  public bool AcceptAsync(SocketAsyncEventArgs e);

  /// <summary>Accepts an incoming connection.</summary>
  /// <param name="cancellationToken">A cancellation token that can be used to cancel the asynchronous operation.</param>
  /// <exception cref="T:System.InvalidOperationException">An invalid operation was requested. This exception occurs if the accepting `System.Net.Sockets.Socket` is not listening for connections or the accepted socket is bound. You must call the `System.Net.Sockets.Socket.Bind(System.Net.EndPoint)` and `System.Net.Sockets.Socket.Listen(System.Int32)` method before calling the `System.Net.Sockets.Socket.AcceptAsync(System.Net.Sockets.SocketAsyncEventArgs)` method.</exception>
  /// <exception cref="T:System.Net.Sockets.SocketException">An error occurred when attempting to access the socket.</exception>
  /// <exception cref="T:System.ObjectDisposedException">The `System.Net.Sockets.Socket` has been closed.</exception>
  /// <exception cref="T:System.OperationCanceledException">The cancellation token was canceled. This exception is stored into the returned task.</exception>
  /// <returns>An asynchronous task that completes with the accepted Socket.</returns>
  public ValueTask<Socket> AcceptAsync(CancellationToken cancellationToken);

  /// <summary>Begins an asynchronous operation to accept an incoming connection attempt.</summary>
  /// <param name="callback">The `System.AsyncCallback` delegate.</param>
  /// <param name="state">An object that contains state information for this request.</param>
  /// <exception cref="T:System.ObjectDisposedException">The `System.Net.Sockets.Socket` object has been closed.</exception>
  /// <exception cref="T:System.InvalidOperationException">The accepting socket is not listening for connections. You must call `System.Net.Sockets.Socket.Bind(System.Net.EndPoint)` and `System.Net.Sockets.Socket.Listen(System.Int32)` before calling `System.Net.Sockets.Socket.BeginAccept(System.AsyncCallback,System.Object)`. -or- The accepted socket is bound.</exception>
  /// <exception cref="T:System.Net.Sockets.SocketException">.NET Framework and .NET 5 and earlier only: An error occurred when attempting to access the socket.</exception>
  /// <returns>An `System.IAsyncResult` that references the asynchronous `System.Net.Sockets.Socket` creation.</returns>
  public IAsyncResult BeginAccept(AsyncCallback callback, object state);

  /// <summary>Begins an asynchronous operation to accept an incoming connection attempt and receives the first block of data sent by the client application.</summary>
  /// <param name="receiveSize">The number of bytes to accept from the sender.</param>
  /// <param name="callback">The `System.AsyncCallback` delegate.</param>
  /// <param name="state">An object that contains state information for this request.</param>
  /// <exception cref="T:System.ObjectDisposedException">The `System.Net.Sockets.Socket` object has been closed.</exception>
  /// <exception cref="T:System.InvalidOperationException">The accepting socket is not listening for connections. You must call `System.Net.Sockets.Socket.Bind(System.Net.EndPoint)` and `System.Net.Sockets.Socket.Listen(System.Int32)` before calling `System.Net.Sockets.Socket.BeginAccept(System.AsyncCallback,System.Object)`. -or- The accepted socket is bound.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`receiveSize` is less than 0.</exception>
  /// <exception cref="T:System.Net.Sockets.SocketException">.NET Framework and .NET 5 and earlier only: An error occurred when attempting to access the socket.</exception>
  /// <returns>An `System.IAsyncResult` that references the asynchronous `System.Net.Sockets.Socket` creation.</returns>
  public IAsyncResult BeginAccept(int receiveSize, AsyncCallback callback, object state);

  /// <summary>Begins an asynchronous operation to accept an incoming connection attempt from a specified socket and receives the first block of data sent by the client application.</summary>
  /// <param name="acceptSocket">The accepted `System.Net.Sockets.Socket` object. This value may be `null`.</param>
  /// <param name="receiveSize">The maximum number of bytes to receive.</param>
  /// <param name="callback">The `System.AsyncCallback` delegate.</param>
  /// <param name="state">An object that contains state information for this request.</param>
  /// <exception cref="T:System.ObjectDisposedException">The `System.Net.Sockets.Socket` object has been closed.</exception>
  /// <exception cref="T:System.InvalidOperationException">The accepting socket is not listening for connections. You must call `System.Net.Sockets.Socket.Bind(System.Net.EndPoint)` and `System.Net.Sockets.Socket.Listen(System.Int32)` before calling `System.Net.Sockets.Socket.BeginAccept(System.AsyncCallback,System.Object)`. -or- The accepted socket is bound.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`receiveSize` is less than 0.</exception>
  /// <exception cref="T:System.Net.Sockets.SocketException">.NET Framework and .NET 5 and earlier only: An error occurred when attempting to access the socket.</exception>
  /// <returns>An `System.IAsyncResult` object that references the asynchronous `System.Net.Sockets.Socket` object creation.</returns>
  public IAsyncResult BeginAccept(Socket acceptSocket, int receiveSize, AsyncCallback callback, object state);

  /// <summary>Begins an asynchronous request for a remote host connection.</summary>
  /// <param name="remoteEP">An `System.Net.EndPoint` that represents the remote host.</param>
  /// <param name="callback">The `System.AsyncCallback` delegate.</param>
  /// <param name="state">An object that contains state information for this request.</param>
  /// <exception cref="T:System.ArgumentNullException">`remoteEP` is `null`.</exception>
  /// <exception cref="T:System.Net.Sockets.SocketException">.NET Framework and .NET 5 and earlier only: An error occurred when attempting to access the socket.</exception>
  /// <exception cref="T:System.ObjectDisposedException">The `System.Net.Sockets.Socket` has been closed.</exception>
  /// <exception cref="T:System.Security.SecurityException">A caller higher in the call stack does not have permission for the requested operation.</exception>
  /// <exception cref="T:System.InvalidOperationException">The `System.Net.Sockets.Socket` has been placed in a listening state by calling `System.Net.Sockets.Socket.Listen(System.Int32)`, or an asynchronous operation is already in progress.</exception>
  /// <returns>An `System.IAsyncResult` that references the asynchronous connection.</returns>
  public IAsyncResult BeginConnect(EndPoint remoteEP, AsyncCallback callback, object state);

  /// <summary>Begins an asynchronous request for a remote host connection. The host is specified by an `System.Net.IPAddress` and a port number.</summary>
  /// <param name="address">The `System.Net.IPAddress` of the remote host.</param>
  /// <param name="port">The port number of the remote host.</param>
  /// <param name="requestCallback">An `System.AsyncCallback` delegate that references the method to invoke when the connect operation is complete.</param>
  /// <param name="state">A user-defined object that contains information about the connect operation. This object is passed to the `requestCallback` delegate when the operation is complete.</param>
  /// <exception cref="T:System.ArgumentNullException">`address` is `null`.</exception>
  /// <exception cref="T:System.Net.Sockets.SocketException">.NET Framework and .NET 5 and earlier only: An error occurred when attempting to access the socket.</exception>
  /// <exception cref="T:System.ObjectDisposedException">The `System.Net.Sockets.Socket` has been closed.</exception>
  /// <exception cref="T:System.NotSupportedException">The `System.Net.Sockets.Socket` is not in the socket family.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">The port number is not valid.</exception>
  /// <exception cref="T:System.ArgumentException">The length of `address` is zero.</exception>
  /// <exception cref="T:System.InvalidOperationException">The `System.Net.Sockets.Socket` has been placed in a listening state by calling `System.Net.Sockets.Socket.Listen(System.Int32)`, or an asynchronous operation is already in progress.</exception>
  /// <returns>An `System.IAsyncResult` that references the asynchronous connection.</returns>
  public IAsyncResult BeginConnect(IPAddress address, int port, AsyncCallback requestCallback, object state);

  /// <summary>Begins an asynchronous request for a remote host connection. The host is specified by an `System.Net.IPAddress` array and a port number.</summary>
  /// <param name="addresses">At least one `System.Net.IPAddress`, designating the remote host.</param>
  /// <param name="port">The port number of the remote host.</param>
  /// <param name="requestCallback">An `System.AsyncCallback` delegate that references the method to invoke when the connect operation is complete.</param>
  /// <param name="state">A user-defined object that contains information about the connect operation. This object is passed to the `requestCallback` delegate when the operation is complete.</param>
  /// <exception cref="T:System.ArgumentNullException">`addresses` is `null`.</exception>
  /// <exception cref="T:System.Net.Sockets.SocketException">.NET Framework and .NET 5 and earlier only: An error occurred when attempting to access the socket.</exception>
  /// <exception cref="T:System.ObjectDisposedException">The `System.Net.Sockets.Socket` has been closed.</exception>
  /// <exception cref="T:System.NotSupportedException">This method is valid for sockets that use `System.Net.Sockets.AddressFamily.InterNetwork` or `System.Net.Sockets.AddressFamily.InterNetworkV6`.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">The port number is not valid.</exception>
  /// <exception cref="T:System.ArgumentException">The length of `addresses` is zero.</exception>
  /// <exception cref="T:System.InvalidOperationException">The `System.Net.Sockets.Socket` has been placed in a listening state by calling `System.Net.Sockets.Socket.Listen(System.Int32)`, or an asynchronous operation is already in progress.</exception>
  /// <returns>An `System.IAsyncResult` that references the asynchronous connections.</returns>
  public IAsyncResult BeginConnect(IPAddress[] addresses, int port, AsyncCallback requestCallback, object state);

  /// <summary>Begins an asynchronous request for a remote host connection. The host is specified by a host name and a port number.</summary>
  /// <param name="host">The name of the remote host.</param>
  /// <param name="port">The port number of the remote host.</param>
  /// <param name="requestCallback">An `System.AsyncCallback` delegate that references the method to invoke when the connect operation is complete.</param>
  /// <param name="state">A user-defined object that contains information about the connect operation. This object is passed to the `requestCallback` delegate when the operation is complete.</param>
  /// <exception cref="T:System.ArgumentNullException">`host` is `null`.</exception>
  /// <exception cref="T:System.ObjectDisposedException">The `System.Net.Sockets.Socket` has been closed.</exception>
  /// <exception cref="T:System.NotSupportedException">This method is valid for sockets in the `System.Net.Sockets.AddressFamily.InterNetwork` or `System.Net.Sockets.AddressFamily.InterNetworkV6` families.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">The port number is not valid.</exception>
  /// <exception cref="T:System.InvalidOperationException">The `System.Net.Sockets.Socket` has been placed in a listening state by calling `System.Net.Sockets.Socket.Listen(System.Int32)`, or an asynchronous operation is already in progress.</exception>
  /// <returns>An `System.IAsyncResult` that references the asynchronous connection.</returns>
  public IAsyncResult BeginConnect(string host, int port, AsyncCallback requestCallback, object state);

  /// <summary>Begins an asynchronous request to disconnect from a remote endpoint.</summary>
  /// <param name="reuseSocket">`true` if this socket can be reused after the connection is closed; otherwise, `false`.</param>
  /// <param name="callback">The `System.AsyncCallback` delegate.</param>
  /// <param name="state">An object that contains state information for this request.</param>
  /// <exception cref="T:System.ObjectDisposedException">The `System.Net.Sockets.Socket` object has been closed.</exception>
  /// <exception cref="T:System.Net.Sockets.SocketException">.NET Framework and .NET 5 and earlier only: An error occurred when attempting to access the socket.</exception>
  /// <returns>An `System.IAsyncResult` object that references the asynchronous operation.</returns>
  public IAsyncResult BeginDisconnect(bool reuseSocket, AsyncCallback callback, object state);

  /// <summary>Begins to asynchronously receive data from a connected `System.Net.Sockets.Socket`.</summary>
  /// <param name="buffer">An array of type `System.Byte` that is the storage location for the received data.</param>
  /// <param name="offset">The zero-based position in the `buffer` parameter at which to store the received data.</param>
  /// <param name="size">The number of bytes to receive.</param>
  /// <param name="socketFlags">A bitwise combination of the `System.Net.Sockets.SocketFlags` values.</param>
  /// <param name="callback">An `System.AsyncCallback` delegate that references the method to invoke when the operation is complete.</param>
  /// <param name="state">A user-defined object that contains information about the receive operation. This object is passed to the `System.Net.Sockets.Socket.EndReceive(System.IAsyncResult)` delegate when the operation is complete.</param>
  /// <exception cref="T:System.ArgumentNullException">`buffer` is `null`.</exception>
  /// <exception cref="T:System.Net.Sockets.SocketException">.NET Framework and .NET 5 and earlier only: An error occurred when attempting to access the socket.</exception>
  /// <exception cref="T:System.ObjectDisposedException">`System.Net.Sockets.Socket` has been closed.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`offset` is less than 0. -or- `offset` is greater than the length of `buffer`. -or- `size` is less than 0. -or- `size` is greater than the length of `buffer` minus the value of the `offset` parameter.</exception>
  /// <returns>An `System.IAsyncResult` that references the asynchronous read.</returns>
  public IAsyncResult BeginReceive(byte[] buffer, int offset, int size, SocketFlags socketFlags, AsyncCallback callback, object state);

  /// <summary>Begins to asynchronously receive data from a connected `System.Net.Sockets.Socket`.</summary>
  /// <param name="buffer">An array of type `System.Byte` that is the storage location for the received data.</param>
  /// <param name="offset">The location in `buffer` to store the received data.</param>
  /// <param name="size">The number of bytes to receive.</param>
  /// <param name="socketFlags">A bitwise combination of the `System.Net.Sockets.SocketFlags` values.</param>
  /// <param name="errorCode">A `System.Net.Sockets.SocketError` object that stores the socket error.</param>
  /// <param name="callback">An `System.AsyncCallback` delegate that references the method to invoke when the operation is complete.</param>
  /// <param name="state">A user-defined object that contains information about the receive operation. This object is passed to the `System.Net.Sockets.Socket.EndReceive(System.IAsyncResult)` delegate when the operation is complete.</param>
  /// <exception cref="T:System.ArgumentNullException">`buffer` is `null`.</exception>
  /// <exception cref="T:System.Net.Sockets.SocketException">.NET Framework and .NET 5 and earlier only: An error occurred when attempting to access the socket.</exception>
  /// <exception cref="T:System.ObjectDisposedException">`System.Net.Sockets.Socket` has been closed.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`offset` is less than 0. -or- `offset` is greater than the length of `buffer`. -or- `size` is less than 0. -or- `size` is greater than the length of `buffer` minus the value of the `offset` parameter.</exception>
  /// <returns>An `System.IAsyncResult` that references the asynchronous read.</returns>
  public IAsyncResult BeginReceive(byte[] buffer, int offset, int size, SocketFlags socketFlags, out SocketError errorCode, AsyncCallback callback, object state);

  /// <summary>Begins to asynchronously receive data from a connected `System.Net.Sockets.Socket`.</summary>
  /// <param name="buffers">An array of type `System.Byte` that is the storage location for the received data.</param>
  /// <param name="socketFlags">A bitwise combination of the `System.Net.Sockets.SocketFlags` values.</param>
  /// <param name="callback">An `System.AsyncCallback` delegate that references the method to invoke when the operation is complete.</param>
  /// <param name="state">A user-defined object that contains information about the receive operation. This object is passed to the `System.Net.Sockets.Socket.EndReceive(System.IAsyncResult)` delegate when the operation is complete.</param>
  /// <exception cref="T:System.ArgumentNullException">`buffers` is `null`.</exception>
  /// <exception cref="T:System.Net.Sockets.SocketException">.NET Framework and .NET 5 and earlier only: An error occurred when attempting to access the socket.</exception>
  /// <exception cref="T:System.ObjectDisposedException">`System.Net.Sockets.Socket` has been closed.</exception>
  /// <returns>An `System.IAsyncResult` that references the asynchronous read.</returns>
  public IAsyncResult BeginReceive(IList<ArraySegment<byte>> buffers, SocketFlags socketFlags, AsyncCallback callback, object state);

  /// <summary>Begins to asynchronously receive data from a connected `System.Net.Sockets.Socket`.</summary>
  /// <param name="buffers">An array of type `System.Byte` that is the storage location for the received data.</param>
  /// <param name="socketFlags">A bitwise combination of the `System.Net.Sockets.SocketFlags` values.</param>
  /// <param name="errorCode">A `System.Net.Sockets.SocketError` object that stores the socket error.</param>
  /// <param name="callback">An `System.AsyncCallback` delegate that references the method to invoke when the operation is complete.</param>
  /// <param name="state">A user-defined object that contains information about the receive operation. This object is passed to the `System.Net.Sockets.Socket.EndReceive(System.IAsyncResult)` delegate when the operation is complete.</param>
  /// <exception cref="T:System.ArgumentNullException">`buffers` is `null`.</exception>
  /// <exception cref="T:System.Net.Sockets.SocketException">.NET Framework and .NET 5 and earlier only: An error occurred when attempting to access the socket.</exception>
  /// <exception cref="T:System.ObjectDisposedException">`System.Net.Sockets.Socket` has been closed.</exception>
  /// <returns>An `System.IAsyncResult` that references the asynchronous read.</returns>
  public IAsyncResult BeginReceive(IList<ArraySegment<byte>> buffers, SocketFlags socketFlags, out SocketError errorCode, AsyncCallback callback, object state);

  /// <summary>Begins to asynchronously receive data from a specified network device.</summary>
  /// <param name="buffer">An array of type `System.Byte` that is the storage location for the received data.</param>
  /// <param name="offset">The zero-based position in the `buffer` parameter at which to store the data.</param>
  /// <param name="size">The number of bytes to receive.</param>
  /// <param name="socketFlags">A bitwise combination of the `System.Net.Sockets.SocketFlags` values.</param>
  /// <param name="remoteEP">A reference to an `System.Net.EndPoint` of the same type as the endpoint of the remote host to be updated on synchronous receive.</param>
  /// <param name="callback">The `System.AsyncCallback` delegate.</param>
  /// <param name="state">An object that contains state information for this request.</param>
  /// <exception cref="T:System.ArgumentNullException">`buffer` is `null`. -or- `remoteEP` is `null`.</exception>
  /// <exception cref="T:System.Net.Sockets.SocketException">.NET Framework and .NET 5 and earlier only: An error occurred when attempting to access the socket.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`offset` is less than 0. -or- `offset` is greater than the length of `buffer`. -or- `size` is less than 0. -or- `size` is greater than the length of `buffer` minus the value of the `offset` parameter.</exception>
  /// <exception cref="T:System.ObjectDisposedException">The `System.Net.Sockets.Socket` has been closed.</exception>
  /// <exception cref="T:System.Security.SecurityException">A caller higher in the call stack does not have permission for the requested operation.</exception>
  /// <returns>An `System.IAsyncResult` that references the asynchronous read.</returns>
  public IAsyncResult BeginReceiveFrom(byte[] buffer, int offset, int size, SocketFlags socketFlags, ref EndPoint remoteEP, AsyncCallback callback, object state);

  /// <summary>Begins to asynchronously receive the specified number of bytes of data into the specified location of the data buffer, using the specified `System.Net.Sockets.SocketFlags`, and stores the endpoint and packet information.</summary>
  /// <param name="buffer">An array of type `System.Byte` that is the storage location for the received data.</param>
  /// <param name="offset">The zero-based position in the `buffer` parameter at which to store the data.</param>
  /// <param name="size">The number of bytes to receive.</param>
  /// <param name="socketFlags">A bitwise combination of the `System.Net.Sockets.SocketFlags` values.</param>
  /// <param name="remoteEP">A reference to an `System.Net.EndPoint` of the same type as the endpoint of the remote host to be updated on synchronous receive.</param>
  /// <param name="callback">The `System.AsyncCallback` delegate.</param>
  /// <param name="state">An object that contains state information for this request.</param>
  /// <exception cref="T:System.ArgumentNullException">`buffer` is `null`. -or- `remoteEP` is `null`.</exception>
  /// <exception cref="T:System.Net.Sockets.SocketException">.NET Framework and .NET 5 and earlier only: An error occurred when attempting to access the socket.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`offset` is less than 0. -or- `offset` is greater than the length of `buffer`. -or- `size` is less than 0. -or- `size` is greater than the length of `buffer` minus the value of the `offset` parameter.</exception>
  /// <exception cref="T:System.ObjectDisposedException">The `System.Net.Sockets.Socket` has been closed.</exception>
  /// <returns>An `System.IAsyncResult` that references the asynchronous read.</returns>
  public IAsyncResult BeginReceiveMessageFrom(byte[] buffer, int offset, int size, SocketFlags socketFlags, ref EndPoint remoteEP, AsyncCallback callback, object state);

  /// <summary>Sends data asynchronously to a connected `System.Net.Sockets.Socket`.</summary>
  /// <param name="buffer">An array of type `System.Byte` that contains the data to send.</param>
  /// <param name="offset">The zero-based position in the `buffer` parameter at which to begin sending data.</param>
  /// <param name="size">The number of bytes to send.</param>
  /// <param name="socketFlags">A bitwise combination of the `System.Net.Sockets.SocketFlags` values.</param>
  /// <param name="callback">The `System.AsyncCallback` delegate.</param>
  /// <param name="state">An object that contains state information for this request.</param>
  /// <exception cref="T:System.ArgumentNullException">`buffer` is `null`.</exception>
  /// <exception cref="T:System.Net.Sockets.SocketException">.NET Framework and .NET 5 and earlier only: An error occurred when attempting to access the socket. See remarks section below.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`offset` is less than 0. -or- `offset` is less than the length of `buffer`. -or- `size` is less than 0. -or- `size` is greater than the length of `buffer` minus the value of the `offset` parameter.</exception>
  /// <exception cref="T:System.ObjectDisposedException">The `System.Net.Sockets.Socket` has been closed.</exception>
  /// <returns>An `System.IAsyncResult` that references the asynchronous send.</returns>
  public IAsyncResult BeginSend(byte[] buffer, int offset, int size, SocketFlags socketFlags, AsyncCallback callback, object state);

  /// <summary>Sends data asynchronously to a connected `System.Net.Sockets.Socket`.</summary>
  /// <param name="buffer">An array of type `System.Byte` that contains the data to send.</param>
  /// <param name="offset">The zero-based position in the `buffer` parameter at which to begin sending data.</param>
  /// <param name="size">The number of bytes to send.</param>
  /// <param name="socketFlags">A bitwise combination of the `System.Net.Sockets.SocketFlags` values.</param>
  /// <param name="errorCode">A `System.Net.Sockets.SocketError` object that stores the socket error.</param>
  /// <param name="callback">The `System.AsyncCallback` delegate.</param>
  /// <param name="state">An object that contains state information for this request.</param>
  /// <exception cref="T:System.ArgumentNullException">`buffer` is `null`.</exception>
  /// <exception cref="T:System.Net.Sockets.SocketException">.NET Framework and .NET 5 and earlier only: An error occurred when attempting to access the socket. See remarks section below.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`offset` is less than 0. -or- `offset` is less than the length of `buffer`. -or- `size` is less than 0. -or- `size` is greater than the length of `buffer` minus the value of the `offset` parameter.</exception>
  /// <exception cref="T:System.ObjectDisposedException">The `System.Net.Sockets.Socket` has been closed.</exception>
  /// <returns>An `System.IAsyncResult` that references the asynchronous send.</returns>
  public IAsyncResult BeginSend(byte[] buffer, int offset, int size, SocketFlags socketFlags, out SocketError errorCode, AsyncCallback callback, object state);

  /// <summary>Sends data asynchronously to a connected `System.Net.Sockets.Socket`.</summary>
  /// <param name="buffers">An array of type `System.Byte` that contains the data to send.</param>
  /// <param name="socketFlags">A bitwise combination of the `System.Net.Sockets.SocketFlags` values.</param>
  /// <param name="callback">The `System.AsyncCallback` delegate.</param>
  /// <param name="state">An object that contains state information for this request.</param>
  /// <exception cref="T:System.ArgumentNullException">`buffers` is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">`buffers` is empty.</exception>
  /// <exception cref="T:System.Net.Sockets.SocketException">.NET Framework and .NET 5 and earlier only: An error occurred when attempting to access the socket. See remarks section below.</exception>
  /// <exception cref="T:System.ObjectDisposedException">The `System.Net.Sockets.Socket` has been closed.</exception>
  /// <returns>An `System.IAsyncResult` that references the asynchronous send.</returns>
  public IAsyncResult BeginSend(IList<ArraySegment<byte>> buffers, SocketFlags socketFlags, AsyncCallback callback, object state);

  /// <summary>Sends data asynchronously to a connected `System.Net.Sockets.Socket`.</summary>
  /// <param name="buffers">An array of type `System.Byte` that contains the data to send.</param>
  /// <param name="socketFlags">A bitwise combination of the `System.Net.Sockets.SocketFlags` values.</param>
  /// <param name="errorCode">A `System.Net.Sockets.SocketError` object that stores the socket error.</param>
  /// <param name="callback">The `System.AsyncCallback` delegate.</param>
  /// <param name="state">An object that contains state information for this request.</param>
  /// <exception cref="T:System.ArgumentNullException">`buffers` is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">`buffers` is empty.</exception>
  /// <exception cref="T:System.Net.Sockets.SocketException">.NET Framework and .NET 5 and earlier only: An error occurred when attempting to access the socket. See remarks section below.</exception>
  /// <exception cref="T:System.ObjectDisposedException">The `System.Net.Sockets.Socket` has been closed.</exception>
  /// <returns>An `System.IAsyncResult` that references the asynchronous send.</returns>
  public IAsyncResult BeginSend(IList<ArraySegment<byte>> buffers, SocketFlags socketFlags, out SocketError errorCode, AsyncCallback callback, object state);

  /// <summary>Sends the file `fileName` to a connected `System.Net.Sockets.Socket` object using the `System.Net.Sockets.TransmitFileOptions.UseDefaultWorkerThread` flag.</summary>
  /// <param name="fileName">A string that contains the path and name of the file to send. This parameter can be `null`.</param>
  /// <param name="callback">The `System.AsyncCallback` delegate.</param>
  /// <param name="state">An object that contains state information for this request.</param>
  /// <exception cref="T:System.ObjectDisposedException">The `System.Net.Sockets.Socket` object has been closed.</exception>
  /// <exception cref="T:System.NotSupportedException">The socket is not connected to a remote host.</exception>
  /// <exception cref="T:System.IO.FileNotFoundException">The file `fileName` was not found.</exception>
  /// <exception cref="T:System.Net.Sockets.SocketException">.NET Framework and .NET 5 and earlier only: An error occurred when attempting to access the socket. See remarks section below.</exception>
  /// <returns>An `System.IAsyncResult` object that represents the asynchronous send.</returns>
  public IAsyncResult BeginSendFile(string fileName, AsyncCallback callback, object state);

  /// <summary>Sends a file and buffers of data asynchronously to a connected `System.Net.Sockets.Socket` object.</summary>
  /// <param name="fileName">A string that contains the path and name of the file to be sent. This parameter can be `null`.</param>
  /// <param name="preBuffer">The data to be sent before the file is sent. This parameter can be `null`.</param>
  /// <param name="postBuffer">The data to be sent after the file is sent. This parameter can be `null`.</param>
  /// <param name="flags">A bitwise combination of the enumeration values.</param>
  /// <param name="callback">An `System.AsyncCallback` delegate to be invoked when this operation completes. This parameter can be `null`.</param>
  /// <param name="state">A user-defined object that contains state information for this request. This parameter can be `null`.</param>
  /// <exception cref="T:System.ObjectDisposedException">The `System.Net.Sockets.Socket` object has been closed.</exception>
  /// <exception cref="T:System.Net.Sockets.SocketException">.NET Framework and .NET 5 and earlier only: An error occurred when attempting to access the socket. See remarks section below.</exception>
  /// <exception cref="T:System.NotSupportedException">The operating system is not Windows NT or later. -or- The socket is not connected to a remote host.</exception>
  /// <exception cref="T:System.IO.FileNotFoundException">The file `fileName` was not found.</exception>
  /// <returns>An `System.IAsyncResult` object that represents the asynchronous operation.</returns>
  public IAsyncResult BeginSendFile(string fileName, byte[] preBuffer, byte[] postBuffer, TransmitFileOptions flags, AsyncCallback callback, object state);

  /// <summary>Sends data asynchronously to a specific remote host.</summary>
  /// <param name="buffer">An array of type `System.Byte` that contains the data to send.</param>
  /// <param name="offset">The zero-based position in `buffer` at which to begin sending data.</param>
  /// <param name="size">The number of bytes to send.</param>
  /// <param name="socketFlags">A bitwise combination of the `System.Net.Sockets.SocketFlags` values.</param>
  /// <param name="remoteEP">An `System.Net.EndPoint` that represents the remote device.</param>
  /// <param name="callback">The `System.AsyncCallback` delegate.</param>
  /// <param name="state">An object that contains state information for this request.</param>
  /// <exception cref="T:System.ArgumentNullException">`buffer` is `null`. -or- `remoteEP` is `null`.</exception>
  /// <exception cref="T:System.Net.Sockets.SocketException">.NET Framework and .NET 5 and earlier only: An error occurred when attempting to access the socket.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`offset` is less than 0. -or- `offset` is greater than the length of `buffer`. -or- `size` is less than 0. -or- `size` is greater than the length of `buffer` minus the value of the `offset` parameter.</exception>
  /// <exception cref="T:System.ObjectDisposedException">The `System.Net.Sockets.Socket` has been closed.</exception>
  /// <exception cref="T:System.Security.SecurityException">A caller higher in the call stack does not have permission for the requested operation.</exception>
  /// <returns>An `System.IAsyncResult` that references the asynchronous send.</returns>
  public IAsyncResult BeginSendTo(byte[] buffer, int offset, int size, SocketFlags socketFlags, EndPoint remoteEP, AsyncCallback callback, object state);

  /// <summary>Associates a `System.Net.Sockets.Socket` with a local endpoint.</summary>
  /// <param name="localEP">The local `System.Net.EndPoint` to associate with the `System.Net.Sockets.Socket`.</param>
  /// <exception cref="T:System.ArgumentNullException">`localEP` is `null`.</exception>
  /// <exception cref="T:System.Net.Sockets.SocketException">An error occurred when attempting to access the socket.</exception>
  /// <exception cref="T:System.ObjectDisposedException">The `System.Net.Sockets.Socket` has been closed.</exception>
  /// <exception cref="T:System.Security.SecurityException">A caller higher in the call stack does not have permission for the requested operation.</exception>
  public void Bind(EndPoint localEP);

  /// <summary>Cancels an asynchronous request for a remote host connection.</summary>
  /// <param name="e">The `System.Net.Sockets.SocketAsyncEventArgs` object used to request the connection to the remote host by calling one of the `System.Net.Sockets.Socket.ConnectAsync(System.Net.Sockets.SocketType,System.Net.Sockets.ProtocolType,System.Net.Sockets.SocketAsyncEventArgs)` methods.</param>
  /// <exception cref="T:System.ArgumentNullException">The `e` parameter cannot be null and the `System.Net.Sockets.SocketAsyncEventArgs.RemoteEndPoint` cannot be null.</exception>
  /// <exception cref="T:System.Net.Sockets.SocketException">An error occurred when attempting to access the socket.</exception>
  /// <exception cref="T:System.ObjectDisposedException">The `System.Net.Sockets.Socket` has been closed.</exception>
  /// <exception cref="T:System.Security.SecurityException">A caller higher in the call stack does not have permission for the requested operation.</exception>
  public static void CancelConnectAsync(SocketAsyncEventArgs e);

  /// <summary>Closes the `System.Net.Sockets.Socket` connection and releases all associated resources.</summary>
  public void Close();

  /// <summary>Closes the `System.Net.Sockets.Socket` connection and releases all associated resources with a specified timeout to allow queued data to be sent.</summary>
  /// <param name="timeout">Wait up to `timeout` milliseconds to send any remaining data, then close the socket.</param>
  public void Close(int timeout);

  /// <summary>Establishes a connection to a remote host.</summary>
  /// <param name="remoteEP">An `System.Net.EndPoint` that represents the remote device.</param>
  /// <exception cref="T:System.ArgumentNullException">`remoteEP` is `null`.</exception>
  /// <exception cref="T:System.Net.Sockets.SocketException">An error occurred when attempting to access the socket.</exception>
  /// <exception cref="T:System.ObjectDisposedException">The `System.Net.Sockets.Socket` has been closed.</exception>
  /// <exception cref="T:System.Security.SecurityException">A caller higher in the call stack does not have permission for the requested operation.</exception>
  /// <exception cref="T:System.InvalidOperationException">The `System.Net.Sockets.Socket` has been placed in a listening state by calling `System.Net.Sockets.Socket.Listen(System.Int32)`.</exception>
  public void Connect(EndPoint remoteEP);

  /// <summary>Establishes a connection to a remote host. The host is specified by an IP address and a port number.</summary>
  /// <param name="address">The IP address of the remote host.</param>
  /// <param name="port">The port number of the remote host.</param>
  /// <exception cref="T:System.ArgumentNullException">`address` is `null`.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">The port number is not valid.</exception>
  /// <exception cref="T:System.Net.Sockets.SocketException">An error occurred when attempting to access the socket.</exception>
  /// <exception cref="T:System.ObjectDisposedException">The `System.Net.Sockets.Socket` has been closed.</exception>
  /// <exception cref="T:System.NotSupportedException">This method is valid for sockets in the `System.Net.Sockets.AddressFamily.InterNetwork` or `System.Net.Sockets.AddressFamily.InterNetworkV6` families.</exception>
  /// <exception cref="T:System.ArgumentException">The length of `address` is zero.</exception>
  /// <exception cref="T:System.InvalidOperationException">The `System.Net.Sockets.Socket` has been placed in a listening state by calling `System.Net.Sockets.Socket.Listen(System.Int32)`.</exception>
  public void Connect(IPAddress address, int port);

  /// <summary>Establishes a connection to a remote host. The host is specified by an array of IP addresses and a port number.</summary>
  /// <param name="addresses">The IP addresses of the remote host.</param>
  /// <param name="port">The port number of the remote host.</param>
  /// <exception cref="T:System.ArgumentNullException">`addresses` is `null`.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">The port number is not valid.</exception>
  /// <exception cref="T:System.Net.Sockets.SocketException">An error occurred when attempting to access the socket.</exception>
  /// <exception cref="T:System.ObjectDisposedException">The `System.Net.Sockets.Socket` has been closed.</exception>
  /// <exception cref="T:System.NotSupportedException">The socket is not in the `System.Net.Sockets.AddressFamily.InterNetwork` or `System.Net.Sockets.AddressFamily.InterNetworkV6` families.</exception>
  /// <exception cref="T:System.ArgumentException">The length of `addresses` is zero.</exception>
  /// <exception cref="T:System.InvalidOperationException">The `System.Net.Sockets.Socket` has been placed in a listening state by calling `System.Net.Sockets.Socket.Listen(System.Int32)`.</exception>
  public void Connect(IPAddress[] addresses, int port);

  /// <summary>Establishes a connection to a remote host. The host is specified by a host name and a port number.</summary>
  /// <param name="host">The name of the remote host.</param>
  /// <param name="port">The port number of the remote host.</param>
  /// <exception cref="T:System.ArgumentNullException">`host` is `null`.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">The port number is not valid.</exception>
  /// <exception cref="T:System.Net.Sockets.SocketException">An error occurred when attempting to access the socket.</exception>
  /// <exception cref="T:System.ObjectDisposedException">The `System.Net.Sockets.Socket` has been closed.</exception>
  /// <exception cref="T:System.NotSupportedException">The socket is not in the `System.Net.Sockets.AddressFamily.InterNetwork` or `System.Net.Sockets.AddressFamily.InterNetworkV6` families.</exception>
  /// <exception cref="T:System.InvalidOperationException">The `System.Net.Sockets.Socket` has been placed in a listening state by calling `System.Net.Sockets.Socket.Listen(System.Int32)`.</exception>
  public void Connect(string host, int port);

  /// <summary>Establishes a connection to a remote host.</summary>
  /// <param name="remoteEP">The endpoint to connect to.</param>
  /// <exception cref="T:System.ArgumentNullException">The `remoteEP` parameter cannot be null.</exception>
  /// <exception cref="T:System.InvalidOperationException">The `System.Net.Sockets.Socket` is listening.</exception>
  /// <exception cref="T:System.Net.Sockets.SocketException">An error occurred when attempting to access the socket.</exception>
  /// <exception cref="T:System.NotSupportedException">The local endpoint and the `remoteEP` parameter are not the same address family.</exception>
  /// <exception cref="T:System.ObjectDisposedException">The `System.Net.Sockets.Socket` has been closed.</exception>
  /// <exception cref="T:System.Security.SecurityException">A caller higher in the call stack does not have permission for the requested operation.</exception>
  /// <returns>An asynchronous task that completes when the connection is established.</returns>
  public Task ConnectAsync(EndPoint remoteEP);

  /// <summary>Establishes a connection to a remote host.</summary>
  /// <param name="remoteEP">The endpoint to connect to.</param>
  /// <param name="cancellationToken">A cancellation token that can be used to cancel the asynchronous operation.</param>
  /// <exception cref="T:System.ArgumentNullException">The `remoteEP` parameter cannot be null.</exception>
  /// <exception cref="T:System.InvalidOperationException">The `System.Net.Sockets.Socket` is listening.</exception>
  /// <exception cref="T:System.Net.Sockets.SocketException">An error occurred when attempting to access the socket.</exception>
  /// <exception cref="T:System.NotSupportedException">The local endpoint and the `remoteEP` parameter are not the same address family.</exception>
  /// <exception cref="T:System.ObjectDisposedException">The `System.Net.Sockets.Socket` has been closed.</exception>
  /// <exception cref="T:System.Security.SecurityException">A caller higher in the call stack does not have permission for the requested operation.</exception>
  /// <exception cref="T:System.OperationCanceledException">The cancellation token was canceled. This exception is stored into the returned task.</exception>
  /// <returns>An asynchronous task that completes when the connection is established.</returns>
  public ValueTask ConnectAsync(EndPoint remoteEP, CancellationToken cancellationToken);

  /// <summary>Establishes a connection to a remote host.</summary>
  /// <param name="address">The IPAddress of the remote host to connect to.</param>
  /// <param name="port">The port on the remote host to connect to.</param>
  /// <exception cref="T:System.ArgumentNullException">The `address` parameter cannot be null.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`port` is less than `System.Net.IPEndPoint.MinPort`. -or- `port` is greater than `System.Net.IPEndPoint.MaxPort`.</exception>
  /// <exception cref="T:System.InvalidOperationException">The `System.Net.Sockets.Socket` is listening.</exception>
  /// <exception cref="T:System.NotSupportedException">The socket is not in the `System.Net.Sockets.AddressFamily.InterNetwork` or `System.Net.Sockets.AddressFamily.InterNetworkV6` families.</exception>
  /// <exception cref="T:System.Net.Sockets.SocketException">An error occurred when attempting to access the socket.</exception>
  /// <exception cref="T:System.ObjectDisposedException">The `System.Net.Sockets.Socket` has been closed.</exception>
  /// <exception cref="T:System.Security.SecurityException">A caller higher in the call stack does not have permission for the requested operation.</exception>
  /// <returns>An asynchronous task that completes when the connection is established.</returns>
  public Task ConnectAsync(IPAddress address, int port);

  /// <summary>Establishes a connection to a remote host.</summary>
  /// <param name="address">The IPAddress of the remote host to connect to.</param>
  /// <param name="port">The port on the remote host to connect to.</param>
  /// <param name="cancellationToken">A cancellation token that can be used to cancel the asynchronous operation.</param>
  /// <exception cref="T:System.ArgumentNullException">The `address` parameter cannot be null.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`port` is less than `System.Net.IPEndPoint.MinPort`. -or- `port` is greater than `System.Net.IPEndPoint.MaxPort`.</exception>
  /// <exception cref="T:System.InvalidOperationException">The `System.Net.Sockets.Socket` is listening.</exception>
  /// <exception cref="T:System.Net.Sockets.SocketException">An error occurred when attempting to access the socket.</exception>
  /// <exception cref="T:System.ObjectDisposedException">The `System.Net.Sockets.Socket` has been closed.</exception>
  /// <exception cref="T:System.Security.SecurityException">A caller higher in the call stack does not have permission for the requested operation.</exception>
  /// <exception cref="T:System.OperationCanceledException">The cancellation token was canceled. This exception is stored into the returned task.</exception>
  /// <returns>An asynchronous task that completes when the connection is established.</returns>
  public ValueTask ConnectAsync(IPAddress address, int port, CancellationToken cancellationToken);

  /// <summary>Establishes a connection to a remote host.</summary>
  /// <param name="addresses">A list of IPAddresses for the remote host that will be used to attempt to connect to the remote host.</param>
  /// <param name="port">The port on the remote host to connect to.</param>
  /// <exception cref="T:System.ArgumentNullException">The `addresses` parameter cannot be null.</exception>
  /// <exception cref="T:System.ArgumentException">The `addresses` parameter cannot be empty array.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`port` is less than `System.Net.IPEndPoint.MinPort`. -or- `port` is greater than `System.Net.IPEndPoint.MaxPort`.</exception>
  /// <exception cref="T:System.InvalidOperationException">The `System.Net.Sockets.Socket` is listening.</exception>
  /// <exception cref="T:System.NotSupportedException">The socket is not in the `System.Net.Sockets.AddressFamily.InterNetwork` or `System.Net.Sockets.AddressFamily.InterNetworkV6` families.</exception>
  /// <exception cref="T:System.Net.Sockets.SocketException">An error occurred when attempting to access the socket.</exception>
  /// <exception cref="T:System.ObjectDisposedException">The `System.Net.Sockets.Socket` has been closed.</exception>
  /// <exception cref="T:System.Security.SecurityException">A caller higher in the call stack does not have permission for the requested operation.</exception>
  /// <returns>An asynchronous task that completes when the connection is established.</returns>
  public Task ConnectAsync(IPAddress[] addresses, int port);

  /// <summary>Establishes a connection to a remote host.</summary>
  /// <param name="addresses">A list of IPAddresses for the remote host that will be used to attempt to connect to the remote host.</param>
  /// <param name="port">The port on the remote host to connect to.</param>
  /// <param name="cancellationToken">A cancellation token that can be used to cancel the asynchronous operation.</param>
  /// <exception cref="T:System.ArgumentNullException">The `addresses` parameter cannot be null.</exception>
  /// <exception cref="T:System.ArgumentException">The `addresses` parameter cannot be empty array.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`port` is less than `System.Net.IPEndPoint.MinPort`. -or- `port` is greater than `System.Net.IPEndPoint.MaxPort`.</exception>
  /// <exception cref="T:System.InvalidOperationException">The `System.Net.Sockets.Socket` is listening.</exception>
  /// <exception cref="T:System.NotSupportedException">The socket is not in the `System.Net.Sockets.AddressFamily.InterNetwork` or `System.Net.Sockets.AddressFamily.InterNetworkV6` families.</exception>
  /// <exception cref="T:System.Net.Sockets.SocketException">An error occurred when attempting to access the socket.</exception>
  /// <exception cref="T:System.ObjectDisposedException">The `System.Net.Sockets.Socket` has been closed.</exception>
  /// <exception cref="T:System.Security.SecurityException">A caller higher in the call stack does not have permission for the requested operation.</exception>
  /// <exception cref="T:System.OperationCanceledException">The cancellation token was canceled. This exception is stored into the returned task.</exception>
  /// <returns>An asynchronous task that completes when the connection is established.</returns>
  public ValueTask ConnectAsync(IPAddress[] addresses, int port, CancellationToken cancellationToken);

  /// <summary>Begins an asynchronous request for a connection to a remote host.</summary>
  /// <param name="e">The `System.Net.Sockets.SocketAsyncEventArgs` object to use for this asynchronous socket operation.</param>
  /// <exception cref="T:System.ArgumentException">An argument is not valid. This exception occurs if multiple buffers are specified, the `System.Net.Sockets.SocketAsyncEventArgs.BufferList` property is not null.</exception>
  /// <exception cref="T:System.ArgumentNullException">The `e` parameter cannot be null and the `System.Net.Sockets.SocketAsyncEventArgs.RemoteEndPoint` cannot be null.</exception>
  /// <exception cref="T:System.InvalidOperationException">The `System.Net.Sockets.Socket` is listening or a socket operation was already in progress using the `System.Net.Sockets.SocketAsyncEventArgs` object specified in the `e` parameter.</exception>
  /// <exception cref="T:System.Net.Sockets.SocketException">An error occurred when attempting to access the socket.</exception>
  /// <exception cref="T:System.NotSupportedException">The local endpoint and the `System.Net.Sockets.SocketAsyncEventArgs.RemoteEndPoint` are not the same address family.</exception>
  /// <exception cref="T:System.ObjectDisposedException">The `System.Net.Sockets.Socket` has been closed.</exception>
  /// <exception cref="T:System.Security.SecurityException">A caller higher in the call stack does not have permission for the requested operation.</exception>
  /// <returns>`true` if the I/O operation is pending. The `System.Net.Sockets.SocketAsyncEventArgs.Completed` event on the `e` parameter will be raised upon completion of the operation. `false` if the I/O operation completed synchronously. In this case, The `System.Net.Sockets.SocketAsyncEventArgs.Completed` event on the `e` parameter will not be raised and the `e` object passed as a parameter may be examined immediately after the method call returns to retrieve the result of the operation.</returns>
  public bool ConnectAsync(SocketAsyncEventArgs e);

  /// <summary>Begins an asynchronous request for a connection to a remote host.</summary>
  /// <param name="socketType">One of the `System.Net.Sockets.SocketType` values.</param>
  /// <param name="protocolType">One of the `System.Net.Sockets.ProtocolType` values.</param>
  /// <param name="e">The `System.Net.Sockets.SocketAsyncEventArgs` object to use for this asynchronous socket operation.</param>
  /// <exception cref="T:System.ArgumentException">An argument is not valid. This exception occurs if multiple buffers are specified, the `System.Net.Sockets.SocketAsyncEventArgs.BufferList` property is not null.</exception>
  /// <exception cref="T:System.ArgumentNullException">The `e` parameter cannot be null and the `System.Net.Sockets.SocketAsyncEventArgs.RemoteEndPoint` cannot be null.</exception>
  /// <exception cref="T:System.InvalidOperationException">The `System.Net.Sockets.Socket` is listening or a socket operation was already in progress using the `System.Net.Sockets.SocketAsyncEventArgs` object specified in the `e` parameter.</exception>
  /// <exception cref="T:System.Net.Sockets.SocketException">An error occurred when attempting to access the socket.</exception>
  /// <exception cref="T:System.NotSupportedException">The local endpoint and the `System.Net.Sockets.SocketAsyncEventArgs.RemoteEndPoint` are not the same address family.</exception>
  /// <exception cref="T:System.ObjectDisposedException">The `System.Net.Sockets.Socket` has been closed.</exception>
  /// <exception cref="T:System.Security.SecurityException">A caller higher in the call stack does not have permission for the requested operation.</exception>
  /// <returns>`true` if the I/O operation is pending. The `System.Net.Sockets.SocketAsyncEventArgs.Completed` event on the `e` parameter will be raised upon completion of the operation. `false` if the I/O operation completed synchronously. In this case, The `System.Net.Sockets.SocketAsyncEventArgs.Completed` event on the `e` parameter will not be raised and the `e` object passed as a parameter may be examined immediately after the method call returns to retrieve the result of the operation.</returns>
  public static bool ConnectAsync(SocketType socketType, ProtocolType protocolType, SocketAsyncEventArgs e);

  /// <summary>Call `Socket.ConnectAsync(socketType, protocolType, e, connectAlgorithm)` to obtain a `bool` value.</summary>
  public static bool ConnectAsync(SocketType socketType, ProtocolType protocolType, SocketAsyncEventArgs e, ConnectAlgorithm connectAlgorithm);

  /// <summary>Establishes a connection to a remote host.</summary>
  /// <param name="host">The hostname of the remote host to connect to.</param>
  /// <param name="port">The port on the remote host to connect to.</param>
  /// <exception cref="T:System.ArgumentNullException">The `host` parameter cannot be null.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`port` is less than `System.Net.IPEndPoint.MinPort`. -or- `port` is greater than `System.Net.IPEndPoint.MaxPort`.</exception>
  /// <exception cref="T:System.InvalidOperationException">The `System.Net.Sockets.Socket` is listening.</exception>
  /// <exception cref="T:System.NotSupportedException">The socket is not in the `System.Net.Sockets.AddressFamily.InterNetwork` or `System.Net.Sockets.AddressFamily.InterNetworkV6` families.</exception>
  /// <exception cref="T:System.Net.Sockets.SocketException">An error occurred when attempting to access the socket.</exception>
  /// <exception cref="T:System.ObjectDisposedException">The `System.Net.Sockets.Socket` has been closed.</exception>
  /// <exception cref="T:System.Security.SecurityException">A caller higher in the call stack does not have permission for the requested operation.</exception>
  /// <returns>An asynchronous task that completes when the connection is established.</returns>
  public Task ConnectAsync(string host, int port);

  /// <summary>Establishes a connection to a remote host.</summary>
  /// <param name="host">The hostname of the remote host to connect to.</param>
  /// <param name="port">The port on the remote host to connect to.</param>
  /// <param name="cancellationToken">A cancellation token that can be used to cancel the asynchronous operation.</param>
  /// <exception cref="T:System.ArgumentNullException">The `host` parameter cannot be null.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`port` is less than `System.Net.IPEndPoint.MinPort`. -or- `port` is greater than `System.Net.IPEndPoint.MaxPort`.</exception>
  /// <exception cref="T:System.InvalidOperationException">The `System.Net.Sockets.Socket` is listening.</exception>
  /// <exception cref="T:System.NotSupportedException">The socket is not in the `System.Net.Sockets.AddressFamily.InterNetwork` or `System.Net.Sockets.AddressFamily.InterNetworkV6` families.</exception>
  /// <exception cref="T:System.Net.Sockets.SocketException">An error occurred when attempting to access the socket.</exception>
  /// <exception cref="T:System.ObjectDisposedException">The `System.Net.Sockets.Socket` has been closed.</exception>
  /// <exception cref="T:System.Security.SecurityException">A caller higher in the call stack does not have permission for the requested operation.</exception>
  /// <exception cref="T:System.OperationCanceledException">The cancellation token was canceled. This exception is stored into the returned task.</exception>
  /// <returns>An asynchronous task that completes when the connection is established.</returns>
  public ValueTask ConnectAsync(string host, int port, CancellationToken cancellationToken);

  /// <summary>Closes the socket connection and allows reuse of the socket.</summary>
  /// <param name="reuseSocket">`true` if this socket can be reused after the current connection is closed; otherwise, `false`.</param>
  /// <exception cref="T:System.ObjectDisposedException">The `System.Net.Sockets.Socket` object has been closed.</exception>
  /// <exception cref="T:System.Net.Sockets.SocketException">An error occurred when attempting to access the socket.</exception>
  public void Disconnect(bool reuseSocket);

  /// <summary>Disconnects a connected socket from the remote host.</summary>
  /// <param name="reuseSocket">Indicates whether the socket should be available for reuse after disconnect.</param>
  /// <param name="cancellationToken">A cancellation token that can be used to cancel the asynchronous operation.</param>
  /// <exception cref="T:System.ObjectDisposedException">The `System.Net.Sockets.Socket` object has been closed.</exception>
  /// <exception cref="T:System.Net.Sockets.SocketException">An error occurred when attempting to access the socket.</exception>
  /// <exception cref="T:System.OperationCanceledException">The cancellation token was canceled. This exception is stored into the returned task.</exception>
  /// <returns>An asynchronous task that completes when the socket is disconnected.</returns>
  public ValueTask DisconnectAsync(bool reuseSocket, CancellationToken cancellationToken = default);

  /// <summary>Begins an asynchronous request to disconnect from a remote endpoint.</summary>
  /// <param name="e">The `System.Net.Sockets.SocketAsyncEventArgs` object to use for this asynchronous socket operation.</param>
  /// <exception cref="T:System.ArgumentNullException">The `e` parameter cannot be null.</exception>
  /// <exception cref="T:System.InvalidOperationException">A socket operation was already in progress using the `System.Net.Sockets.SocketAsyncEventArgs` object specified in the `e` parameter.</exception>
  /// <exception cref="T:System.ObjectDisposedException">The `System.Net.Sockets.Socket` has been closed.</exception>
  /// <exception cref="T:System.Net.Sockets.SocketException">An error occurred when attempting to access the socket.</exception>
  /// <returns>`true` if the I/O operation is pending. The `System.Net.Sockets.SocketAsyncEventArgs.Completed` event on the `e` parameter will be raised upon completion of the operation. `false` if the I/O operation completed synchronously. In this case, The `System.Net.Sockets.SocketAsyncEventArgs.Completed` event on the `e` parameter will not be raised and the `e` object passed as a parameter may be examined immediately after the method call returns to retrieve the result of the operation.</returns>
  public bool DisconnectAsync(SocketAsyncEventArgs e);

  /// <summary>Releases all resources used by the current instance of the `System.Net.Sockets.Socket` class.</summary>
  public void Dispose();

  /// <summary>Duplicates the socket reference for the target process, and closes the socket for this process.</summary>
  /// <param name="targetProcessId">The ID of the target process where a duplicate of the socket reference is created.</param>
  /// <exception cref="T:System.PlatformNotSupportedException">.NET Core on any OS and .NET 5+ on Unix-based OS only: The current platform is not supported.</exception>
  /// <exception cref="T:System.Net.Sockets.SocketException">`targetProcessId` is not a valid process id. -or- Duplication of the socket reference failed.</exception>
  /// <returns>The socket reference to be passed to the target process.</returns>
  public SocketInformation DuplicateAndClose(int targetProcessId);

  /// <summary>Asynchronously accepts an incoming connection attempt and creates a new `System.Net.Sockets.Socket` object to handle remote host communication. This method returns a buffer that contains the initial data transferred.</summary>
  /// <param name="buffer">An array of type `System.Byte` that contains the bytes transferred.</param>
  /// <param name="asyncResult">An `System.IAsyncResult` object that stores state information for this asynchronous operation as well as any user defined data.</param>
  /// <exception cref="T:System.ObjectDisposedException">.NET Framework, .NET Core, and .NET 5-6 only: The `System.Net.Sockets.Socket` has been closed.</exception>
  /// <exception cref="T:System.ArgumentNullException">`asyncResult` is empty.</exception>
  /// <exception cref="T:System.ArgumentException">`asyncResult` was not created by a call to `System.Net.Sockets.Socket.BeginAccept(System.AsyncCallback,System.Object)`.</exception>
  /// <exception cref="T:System.InvalidOperationException">`System.Net.Sockets.Socket.EndAccept(System.IAsyncResult)` method was previously called.</exception>
  /// <exception cref="T:System.Net.Sockets.SocketException">An error occurred when attempting to access the socket. -or- .NET 7+ only: The `System.Net.Sockets.Socket` has been closed.</exception>
  /// <returns>A `System.Net.Sockets.Socket` object to handle communication with the remote host.</returns>
  public Socket EndAccept(out byte[] buffer, IAsyncResult asyncResult);

  /// <summary>Asynchronously accepts an incoming connection attempt and creates a new `System.Net.Sockets.Socket` object to handle remote host communication. This method returns a buffer that contains the initial data and the number of bytes transferred.</summary>
  /// <param name="buffer">An array of type `System.Byte` that contains the bytes transferred.</param>
  /// <param name="bytesTransferred">The number of bytes transferred.</param>
  /// <param name="asyncResult">An `System.IAsyncResult` object that stores state information for this asynchronous operation as well as any user defined data.</param>
  /// <exception cref="T:System.ObjectDisposedException">.NET Framework, .NET Core, and .NET 5-6 only: The `System.Net.Sockets.Socket` has been closed.</exception>
  /// <exception cref="T:System.ArgumentNullException">`asyncResult` is empty.</exception>
  /// <exception cref="T:System.ArgumentException">`asyncResult` was not created by a call to `System.Net.Sockets.Socket.BeginAccept(System.AsyncCallback,System.Object)`.</exception>
  /// <exception cref="T:System.InvalidOperationException">`System.Net.Sockets.Socket.EndAccept(System.IAsyncResult)` method was previously called.</exception>
  /// <exception cref="T:System.Net.Sockets.SocketException">An error occurred when attempting to access the socket. -or- .NET 7+ only: The `System.Net.Sockets.Socket` has been closed.</exception>
  /// <returns>A `System.Net.Sockets.Socket` object to handle communication with the remote host.</returns>
  public Socket EndAccept(out byte[] buffer, out int bytesTransferred, IAsyncResult asyncResult);

  /// <summary>Asynchronously accepts an incoming connection attempt and creates a new `System.Net.Sockets.Socket` to handle remote host communication.</summary>
  /// <param name="asyncResult">An `System.IAsyncResult` that stores state information for this asynchronous operation as well as any user defined data.</param>
  /// <exception cref="T:System.ArgumentNullException">`asyncResult` is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">`asyncResult` was not created by a call to `System.Net.Sockets.Socket.BeginAccept(System.AsyncCallback,System.Object)`.</exception>
  /// <exception cref="T:System.Net.Sockets.SocketException">An error occurred when attempting to access the socket. -or- .NET 7+ only: The `System.Net.Sockets.Socket` has been closed.</exception>
  /// <exception cref="T:System.ObjectDisposedException">.NET Framework, .NET Core, and .NET 5-6 only: The `System.Net.Sockets.Socket` has been closed.</exception>
  /// <exception cref="T:System.InvalidOperationException">`System.Net.Sockets.Socket.EndAccept(System.IAsyncResult)` method was previously called.</exception>
  /// <returns>A `System.Net.Sockets.Socket` to handle communication with the remote host.</returns>
  public Socket EndAccept(IAsyncResult asyncResult);

  /// <summary>Ends a pending asynchronous connection request.</summary>
  /// <param name="asyncResult">An `System.IAsyncResult` that stores state information and any user defined data for this asynchronous operation.</param>
  /// <exception cref="T:System.ArgumentNullException">`asyncResult` is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">`asyncResult` was not returned by a call to the `System.Net.Sockets.Socket.BeginConnect(System.Net.EndPoint,System.AsyncCallback,System.Object)` method.</exception>
  /// <exception cref="T:System.InvalidOperationException">`System.Net.Sockets.Socket.EndConnect(System.IAsyncResult)` was previously called for the asynchronous connection.</exception>
  /// <exception cref="T:System.Net.Sockets.SocketException">An error occurred when attempting to access the socket. -or- .NET 7+ only: The `System.Net.Sockets.Socket` has been closed.</exception>
  /// <exception cref="T:System.ObjectDisposedException">.NET Framework, .NET Core, and .NET 5-6 only: The `System.Net.Sockets.Socket` has been closed.</exception>
  public void EndConnect(IAsyncResult asyncResult);

  /// <summary>Ends a pending asynchronous disconnect request.</summary>
  /// <param name="asyncResult">An `System.IAsyncResult` object that stores state information and any user-defined data for this asynchronous operation.</param>
  /// <exception cref="T:System.ObjectDisposedException">.NET Framework, .NET Core, and .NET 5-6 only: The `System.Net.Sockets.Socket` has been closed.</exception>
  /// <exception cref="T:System.ArgumentNullException">`asyncResult` is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">`asyncResult` was not returned by a call to the `System.Net.Sockets.Socket.BeginDisconnect(System.Boolean,System.AsyncCallback,System.Object)` method.</exception>
  /// <exception cref="T:System.InvalidOperationException">`System.Net.Sockets.Socket.EndDisconnect(System.IAsyncResult)` was previously called for the asynchronous connection.</exception>
  /// <exception cref="T:System.Net.Sockets.SocketException">An error occurred when attempting to access the socket. -or- .NET 7+ only: The `System.Net.Sockets.Socket` has been closed.</exception>
  /// <exception cref="T:System.Net.WebException">The disconnect request has timed out.</exception>
  public void EndDisconnect(IAsyncResult asyncResult);

  /// <summary>Ends a pending asynchronous read.</summary>
  /// <param name="asyncResult">An `System.IAsyncResult` that stores state information and any user defined data for this asynchronous operation.</param>
  /// <exception cref="T:System.ArgumentNullException">`asyncResult` is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">`asyncResult` was not returned by a call to the `System.Net.Sockets.Socket.BeginReceive(System.Byte[],System.Int32,System.Int32,System.Net.Sockets.SocketFlags,System.AsyncCallback,System.Object)` method.</exception>
  /// <exception cref="T:System.InvalidOperationException">`System.Net.Sockets.Socket.EndReceive(System.IAsyncResult)` was previously called for the asynchronous read.</exception>
  /// <exception cref="T:System.Net.Sockets.SocketException">An error occurred when attempting to access the socket. -or- .NET 7+ only: The `System.Net.Sockets.Socket` has been closed.</exception>
  /// <exception cref="T:System.ObjectDisposedException">.NET Framework, .NET Core, and .NET 5-6 only: The `System.Net.Sockets.Socket` has been closed.</exception>
  /// <returns>The total number of bytes received. The method returns zero (0) only if zero bytes were requested or if no more bytes are available because the peer socket performed a graceful shutdown. If zero bytes are requested, receive operations may complete immediately or may not complete until at least one byte is available (but without consuming any data).</returns>
  public int EndReceive(IAsyncResult asyncResult);

  /// <summary>Ends a pending asynchronous read.</summary>
  /// <param name="asyncResult">An `System.IAsyncResult` that stores state information and any user defined data for this asynchronous operation.</param>
  /// <param name="errorCode">A `System.Net.Sockets.SocketError` object that stores the socket error.</param>
  /// <exception cref="T:System.ArgumentNullException">`asyncResult` is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">`asyncResult` was not returned by a call to the `System.Net.Sockets.Socket.BeginReceive(System.Byte[],System.Int32,System.Int32,System.Net.Sockets.SocketFlags,System.AsyncCallback,System.Object)` method.</exception>
  /// <exception cref="T:System.InvalidOperationException">`System.Net.Sockets.Socket.EndReceive(System.IAsyncResult)` was previously called for the asynchronous read.</exception>
  /// <exception cref="T:System.Net.Sockets.SocketException">An error occurred when attempting to access the socket. -or- .NET 7+ only: The `System.Net.Sockets.Socket` has been closed.</exception>
  /// <exception cref="T:System.ObjectDisposedException">.NET Framework, .NET Core, and .NET 5-6 only: The `System.Net.Sockets.Socket` has been closed.</exception>
  /// <returns>The total number of bytes received. The method returns zero (0) only if zero bytes were requested or if no more bytes are available because the peer socket performed a graceful shutdown. If zero bytes are requested, receive operations may complete immediately or may not complete until at least one byte is available (but without consuming any data).</returns>
  public int EndReceive(IAsyncResult asyncResult, out SocketError errorCode);

  /// <summary>Ends a pending asynchronous read from a specific endpoint.</summary>
  /// <param name="asyncResult">An `System.IAsyncResult` that stores state information and any user defined data for this asynchronous operation.</param>
  /// <param name="endPoint">The source `System.Net.EndPoint`.</param>
  /// <exception cref="T:System.ArgumentNullException">`asyncResult` is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">`asyncResult` was not returned by a call to the `System.Net.Sockets.Socket.BeginReceiveFrom(System.Byte[],System.Int32,System.Int32,System.Net.Sockets.SocketFlags,System.Net.EndPoint@,System.AsyncCallback,System.Object)` method.</exception>
  /// <exception cref="T:System.InvalidOperationException">`System.Net.Sockets.Socket.EndReceiveFrom(System.IAsyncResult,System.Net.EndPoint@)` was previously called for the asynchronous read.</exception>
  /// <exception cref="T:System.Net.Sockets.SocketException">An error occurred when attempting to access the socket. -or- .NET 7+ only: The `System.Net.Sockets.Socket` has been closed.</exception>
  /// <exception cref="T:System.ObjectDisposedException">.NET Framework, .NET Core, and .NET 5-6 only: The `System.Net.Sockets.Socket` has been closed.</exception>
  /// <returns>If successful, the number of bytes received. If unsuccessful, returns 0.</returns>
  public int EndReceiveFrom(IAsyncResult asyncResult, ref EndPoint endPoint);

  /// <summary>Ends a pending asynchronous read from a specific endpoint. This method also reveals more information about the packet than `System.Net.Sockets.Socket.EndReceiveFrom(System.IAsyncResult,System.Net.EndPoint@)`.</summary>
  /// <param name="asyncResult">An `System.IAsyncResult` that stores state information and any user defined data for this asynchronous operation.</param>
  /// <param name="socketFlags">A bitwise combination of the `System.Net.Sockets.SocketFlags` values for the received packet.</param>
  /// <param name="endPoint">The source `System.Net.EndPoint`.</param>
  /// <param name="ipPacketInformation">The `System.Net.IPAddress` and interface of the received packet.</param>
  /// <exception cref="T:System.ArgumentNullException">`asyncResult` is `null` -or- `endPoint` is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">`asyncResult` was not returned by a call to the `System.Net.Sockets.Socket.BeginReceiveMessageFrom(System.Byte[],System.Int32,System.Int32,System.Net.Sockets.SocketFlags,System.Net.EndPoint@,System.AsyncCallback,System.Object)` method.</exception>
  /// <exception cref="T:System.InvalidOperationException">`System.Net.Sockets.Socket.EndReceiveMessageFrom(System.IAsyncResult,System.Net.Sockets.SocketFlags@,System.Net.EndPoint@,System.Net.Sockets.IPPacketInformation@)` was previously called for the asynchronous read.</exception>
  /// <exception cref="T:System.Net.Sockets.SocketException">An error occurred when attempting to access the socket. -or- .NET 7+ only: The `System.Net.Sockets.Socket` has been closed.</exception>
  /// <exception cref="T:System.ObjectDisposedException">.NET Framework, .NET Core, and .NET 5-6 only: The `System.Net.Sockets.Socket` has been closed.</exception>
  /// <returns>If successful, the number of bytes received. If unsuccessful, returns 0.</returns>
  public int EndReceiveMessageFrom(IAsyncResult asyncResult, ref SocketFlags socketFlags, ref EndPoint endPoint, out IPPacketInformation ipPacketInformation);

  /// <summary>Ends a pending asynchronous send.</summary>
  /// <param name="asyncResult">An `System.IAsyncResult` that stores state information for this asynchronous operation.</param>
  /// <exception cref="T:System.ArgumentNullException">`asyncResult` is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">`asyncResult` was not returned by a call to the `System.Net.Sockets.Socket.BeginSend(System.Byte[],System.Int32,System.Int32,System.Net.Sockets.SocketFlags,System.AsyncCallback,System.Object)` method.</exception>
  /// <exception cref="T:System.InvalidOperationException">`System.Net.Sockets.Socket.EndSend(System.IAsyncResult)` was previously called for the asynchronous send.</exception>
  /// <exception cref="T:System.Net.Sockets.SocketException">An error occurred when attempting to access the socket. -or- .NET 7+ only: The `System.Net.Sockets.Socket` has been closed.</exception>
  /// <exception cref="T:System.ObjectDisposedException">.NET Framework, .NET Core, and .NET 5-6 only: The `System.Net.Sockets.Socket` has been closed.</exception>
  /// <returns>If successful, the number of bytes sent to the `System.Net.Sockets.Socket`; otherwise, an invalid `System.Net.Sockets.Socket` error.</returns>
  public int EndSend(IAsyncResult asyncResult);

  /// <summary>Ends a pending asynchronous send.</summary>
  /// <param name="asyncResult">An `System.IAsyncResult` that stores state information for this asynchronous operation.</param>
  /// <param name="errorCode">A `System.Net.Sockets.SocketError` object that stores the socket error.</param>
  /// <exception cref="T:System.ArgumentNullException">`asyncResult` is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">`asyncResult` was not returned by a call to the `System.Net.Sockets.Socket.BeginSend(System.Byte[],System.Int32,System.Int32,System.Net.Sockets.SocketFlags,System.AsyncCallback,System.Object)` method.</exception>
  /// <exception cref="T:System.InvalidOperationException">`System.Net.Sockets.Socket.EndSend(System.IAsyncResult)` was previously called for the asynchronous send.</exception>
  /// <exception cref="T:System.Net.Sockets.SocketException">An error occurred when attempting to access the socket. -or- .NET 7+ only: The `System.Net.Sockets.Socket` has been closed.</exception>
  /// <exception cref="T:System.ObjectDisposedException">.NET Framework, .NET Core, and .NET 5-6 only: The `System.Net.Sockets.Socket` has been closed.</exception>
  /// <returns>If successful, the number of bytes sent to the `System.Net.Sockets.Socket`; otherwise, an invalid `System.Net.Sockets.Socket` error.</returns>
  public int EndSend(IAsyncResult asyncResult, out SocketError errorCode);

  /// <summary>Ends a pending asynchronous send of a file.</summary>
  /// <param name="asyncResult">An `System.IAsyncResult` object that stores state information for this asynchronous operation.</param>
  /// <exception cref="T:System.NotSupportedException">.NET 8+ only: The socket is not connected to a remote host.</exception>
  /// <exception cref="T:System.ObjectDisposedException">.NET Framework, .NET Core, and .NET 5-6 only: The `System.Net.Sockets.Socket` has been closed.</exception>
  /// <exception cref="T:System.ArgumentNullException">`asyncResult` is empty.</exception>
  /// <exception cref="T:System.ArgumentException">`asyncResult` was not returned by a call to the `System.Net.Sockets.Socket.BeginSendFile(System.String,System.AsyncCallback,System.Object)` method.</exception>
  /// <exception cref="T:System.InvalidOperationException">`System.Net.Sockets.Socket.EndSendFile(System.IAsyncResult)` was previously called for the asynchronous `System.Net.Sockets.Socket.BeginSendFile(System.String,System.AsyncCallback,System.Object)`.</exception>
  /// <exception cref="T:System.Net.Sockets.SocketException">An error occurred when attempting to access the socket. -or- .NET 7+ only: The `System.Net.Sockets.Socket` has been closed.</exception>
  public void EndSendFile(IAsyncResult asyncResult);

  /// <summary>Ends a pending asynchronous send to a specific location.</summary>
  /// <param name="asyncResult">An `System.IAsyncResult` that stores state information and any user defined data for this asynchronous operation.</param>
  /// <exception cref="T:System.ArgumentNullException">`asyncResult` is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">`asyncResult` was not returned by a call to the `System.Net.Sockets.Socket.BeginSendTo(System.Byte[],System.Int32,System.Int32,System.Net.Sockets.SocketFlags,System.Net.EndPoint,System.AsyncCallback,System.Object)` method.</exception>
  /// <exception cref="T:System.InvalidOperationException">`System.Net.Sockets.Socket.EndSendTo(System.IAsyncResult)` was previously called for the asynchronous send.</exception>
  /// <exception cref="T:System.Net.Sockets.SocketException">An error occurred when attempting to access the socket. -or- .NET 7+ only: The `System.Net.Sockets.Socket` has been closed.</exception>
  /// <exception cref="T:System.ObjectDisposedException">.NET Framework, .NET Core, and .NET 5-6 only: The `System.Net.Sockets.Socket` has been closed.</exception>
  /// <returns>If successful, the number of bytes sent; otherwise, an invalid `System.Net.Sockets.Socket` error.</returns>
  public int EndSendTo(IAsyncResult asyncResult);

  /// <summary>Gets a socket option value using platform-specific level and name identifiers.</summary>
  /// <param name="optionLevel">The platform-defined option level.</param>
  /// <param name="optionName">The platform-defined option name.</param>
  /// <param name="optionValue">The span into which the retrieved option value should be stored.</param>
  /// <exception cref="T:System.ObjectDisposedException">The `System.Net.Sockets.Socket` has been closed.</exception>
  /// <exception cref="T:System.Net.Sockets.SocketException">An error occurred when attempting to access the socket.</exception>
  /// <returns>The number of bytes written into `optionValue` for a successfully retrieved value.</returns>
  public int GetRawSocketOption(int optionLevel, int optionName, Span<byte> optionValue);

  /// <summary>Returns the value of a specified `System.Net.Sockets.Socket` option, represented as an object.</summary>
  /// <param name="optionLevel">One of the `System.Net.Sockets.SocketOptionLevel` values.</param>
  /// <param name="optionName">One of the `System.Net.Sockets.SocketOptionName` values.</param>
  /// <exception cref="T:System.Net.Sockets.SocketException">An error occurred when attempting to access the socket. -or- `optionName` was set to the unsupported value `System.Net.Sockets.SocketOptionName.MaxConnections`.</exception>
  /// <exception cref="T:System.ObjectDisposedException">The `System.Net.Sockets.Socket` has been closed.</exception>
  /// <returns>An object that represents the value of the option. When the `optionName` parameter is set to `System.Net.Sockets.SocketOptionName.Linger` the return value is an instance of the `System.Net.Sockets.LingerOption` class. When `optionName` is set to `System.Net.Sockets.SocketOptionName.AddMembership` or `System.Net.Sockets.SocketOptionName.DropMembership`, the return value is an instance of the `System.Net.Sockets.MulticastOption` class. When `optionName` is any other value, the return value is an integer.</returns>
  public object GetSocketOption(SocketOptionLevel optionLevel, SocketOptionName optionName);

  /// <summary>Returns the specified `System.Net.Sockets.Socket` option setting, represented as a byte array.</summary>
  /// <param name="optionLevel">One of the `System.Net.Sockets.SocketOptionLevel` values.</param>
  /// <param name="optionName">One of the `System.Net.Sockets.SocketOptionName` values.</param>
  /// <param name="optionValue">An array of type `System.Byte` that is to receive the option setting.</param>
  /// <exception cref="T:System.Net.Sockets.SocketException">An error occurred when attempting to access the socket. -or- In .NET Compact Framework applications, the Windows CE default buffer space is set to 32768 bytes. You can change the per socket buffer space by calling `erload:System.Net.Sockets.Socket.SetSocketOption`.</exception>
  /// <exception cref="T:System.ObjectDisposedException">The `System.Net.Sockets.Socket` has been closed.</exception>
  public void GetSocketOption(SocketOptionLevel optionLevel, SocketOptionName optionName, byte[] optionValue);

  /// <summary>Returns the value of the specified `System.Net.Sockets.Socket` option in an array.</summary>
  /// <param name="optionLevel">One of the `System.Net.Sockets.SocketOptionLevel` values.</param>
  /// <param name="optionName">One of the `System.Net.Sockets.SocketOptionName` values.</param>
  /// <param name="optionLength">The length, in bytes, of the expected return value.</param>
  /// <exception cref="T:System.Net.Sockets.SocketException">An error occurred when attempting to access the socket. -or- In .NET Compact Framework applications, the Windows CE default buffer space is set to 32768 bytes. You can change the per socket buffer space by calling `erload:System.Net.Sockets.Socket.SetSocketOption`.</exception>
  /// <exception cref="T:System.ObjectDisposedException">The `System.Net.Sockets.Socket` has been closed.</exception>
  /// <returns>An array of type `System.Byte` that contains the value of the socket option.</returns>
  public byte[] GetSocketOption(SocketOptionLevel optionLevel, SocketOptionName optionName, int optionLength);

  /// <summary>Sets low-level operating modes for the `System.Net.Sockets.Socket` using numerical control codes.</summary>
  /// <param name="ioControlCode">An `System.Int32` value that specifies the control code of the operation to perform.</param>
  /// <param name="optionInValue">A `System.Byte` array that contains the input data required by the operation.</param>
  /// <param name="optionOutValue">A `System.Byte` array that contains the output data returned by the operation.</param>
  /// <exception cref="T:System.Net.Sockets.SocketException">An error occurred when attempting to access the socket.</exception>
  /// <exception cref="T:System.ObjectDisposedException">The `System.Net.Sockets.Socket` has been closed.</exception>
  /// <exception cref="T:System.InvalidOperationException">An attempt was made to change the blocking mode without using the `System.Net.Sockets.Socket.Blocking` property.</exception>
  /// <exception cref="T:System.Security.SecurityException">A caller in the call stack does not have the required permissions.</exception>
  /// <returns>The number of bytes in the `optionOutValue` parameter.</returns>
  public int IOControl(int ioControlCode, byte[] optionInValue, byte[] optionOutValue);

  /// <summary>Sets low-level operating modes for the `System.Net.Sockets.Socket` using the `System.Net.Sockets.IOControlCode` enumeration to specify control codes.</summary>
  /// <param name="ioControlCode">A `System.Net.Sockets.IOControlCode` value that specifies the control code of the operation to perform.</param>
  /// <param name="optionInValue">An array of type `System.Byte` that contains the input data required by the operation.</param>
  /// <param name="optionOutValue">An array of type `System.Byte` that contains the output data returned by the operation.</param>
  /// <exception cref="T:System.Net.Sockets.SocketException">An error occurred when attempting to access the socket.</exception>
  /// <exception cref="T:System.ObjectDisposedException">The `System.Net.Sockets.Socket` has been closed.</exception>
  /// <exception cref="T:System.InvalidOperationException">An attempt was made to change the blocking mode without using the `System.Net.Sockets.Socket.Blocking` property.</exception>
  /// <returns>The number of bytes in the `optionOutValue` parameter.</returns>
  public int IOControl(IOControlCode ioControlCode, byte[] optionInValue, byte[] optionOutValue);

  /// <summary>Places a `System.Net.Sockets.Socket` in a listening state.</summary>
  public void Listen();

  /// <summary>Places a `System.Net.Sockets.Socket` in a listening state.</summary>
  /// <param name="backlog">The maximum length of the pending connections queue.</param>
  /// <exception cref="T:System.Net.Sockets.SocketException">An error occurred when attempting to access the socket.</exception>
  /// <exception cref="T:System.ObjectDisposedException">The `System.Net.Sockets.Socket` has been closed.</exception>
  public void Listen(int backlog);

  /// <summary>Determines the status of the `System.Net.Sockets.Socket`.</summary>
  /// <param name="microSeconds">The time to wait for a response, in microseconds.</param>
  /// <param name="mode">One of the `System.Net.Sockets.SelectMode` values.</param>
  /// <exception cref="T:System.NotSupportedException">The `mode` parameter is not one of the `System.Net.Sockets.SelectMode` values.</exception>
  /// <exception cref="T:System.Net.Sockets.SocketException">An error occurred when attempting to access the socket. See remarks below.</exception>
  /// <exception cref="T:System.ObjectDisposedException">The `System.Net.Sockets.Socket` has been closed.</exception>
  /// <returns>The status of the `System.Net.Sockets.Socket` based on the polling mode value passed in the `mode` parameter. ``For `System.Net.Sockets.SelectMode.SelectRead`, it returns `true` if `System.Net.Sockets.Socket.Listen` has been called and a connection is pending, if data is available for reading, or if the connection has been closed, reset, or terminated.``For `System.Net.Sockets.SelectMode.SelectWrite`, it returns `true` if processing a `erload:System.Net.Sockets.Socket.Connect` and the connection has succeeded or if data can be sent.``For `System.Net.Sockets.SelectMode.SelectError`, it returns `true` if processing a `erload:System.Net.Sockets.Socket.Connect` that does not block and the connection has failed, or if `System.Net.Sockets.SocketOptionName.OutOfBandInline` is not set and out-of-band data is available.``Otherwise, it returns `false`.``</returns>
  public bool Poll(int microSeconds, SelectMode mode);

  /// <summary>Determines the status of the `System.Net.Sockets.Socket`.</summary>
  /// <param name="timeout">The time to wait for a response.</param>
  /// <param name="mode">One of the `System.Net.Sockets.SelectMode` values.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`timeout` is less than -1 milliseconds or greater than `System.Int32.MaxValue` milliseconds.</exception>
  /// <exception cref="T:System.Net.Sockets.SocketException">An error occurred when attempting to access the socket.</exception>
  /// <exception cref="T:System.ObjectDisposedException">The `System.Net.Sockets.Socket` has been closed.</exception>
  /// <returns>The status of the `System.Net.Sockets.Socket` based on the polling mode value passed in the `mode` parameter. Returns `true` if any of the following conditions occur before the `timeout` expires, otherwise, `false`. ``For `System.Net.Sockets.SelectMode.SelectRead`, it returns `true` if `System.Net.Sockets.Socket.Listen` has been called and a connection is pending, if data is available for reading, or if the connection has been closed, reset, or terminated.``For `System.Net.Sockets.SelectMode.SelectWrite`, it returns `true` if processing a `erload:System.Net.Sockets.Socket.Connect` and the connection has succeeded or if data can be sent.``For `System.Net.Sockets.SelectMode.SelectError`, it returns `true` if processing a `erload:System.Net.Sockets.Socket.Connect` that does not block and the connection has failed, or if `System.Net.Sockets.SocketOptionName.OutOfBandInline` is not set and out-of-band data is available.``Otherwise, it returns `false`.``</returns>
  public bool Poll(TimeSpan timeout, SelectMode mode);

  /// <summary>Receives data from a bound `System.Net.Sockets.Socket` into a receive buffer.</summary>
  /// <param name="buffer">An array of type `System.Byte` that is the storage location for the received data.</param>
  /// <exception cref="T:System.ArgumentNullException">`buffer` is `null`.</exception>
  /// <exception cref="T:System.Net.Sockets.SocketException">An error occurred when attempting to access the socket.</exception>
  /// <exception cref="T:System.ObjectDisposedException">The `System.Net.Sockets.Socket` has been closed.</exception>
  /// <exception cref="T:System.Security.SecurityException">A caller in the call stack does not have the required permissions.</exception>
  /// <returns>The total number of bytes received. The method returns zero (0) only if zero bytes were requested or if no more bytes are available because the peer socket performed a graceful shutdown.</returns>
  public int Receive(byte[] buffer);

  /// <summary>Receives the specified number of bytes from a bound `System.Net.Sockets.Socket` into the specified offset position of the receive buffer, using the specified `System.Net.Sockets.SocketFlags`.</summary>
  /// <param name="buffer">An array of type `System.Byte` that is the storage location for received data.</param>
  /// <param name="offset">The location in `buffer` to store the received data.</param>
  /// <param name="size">The number of bytes to receive.</param>
  /// <param name="socketFlags">A bitwise combination of the `System.Net.Sockets.SocketFlags` values.</param>
  /// <exception cref="T:System.ArgumentNullException">`buffer` is `null`.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`offset` is less than 0. -or- `offset` is greater than the length of `buffer`. -or- `size` is less than 0. -or- `size` is greater than the length of `buffer` minus the value of the `offset` parameter.</exception>
  /// <exception cref="T:System.Net.Sockets.SocketException">`socketFlags` is not a valid combination of values. -or- The `System.Net.Sockets.Socket.LocalEndPoint` property was not set. -or- An operating system error occurs while accessing the `System.Net.Sockets.Socket`.</exception>
  /// <exception cref="T:System.ObjectDisposedException">The `System.Net.Sockets.Socket` has been closed.</exception>
  /// <exception cref="T:System.Security.SecurityException">A caller in the call stack does not have the required permissions.</exception>
  /// <returns>The total number of bytes received. The method returns zero (0) only if zero bytes were requested or if no more bytes are available because the peer socket performed a graceful shutdown.</returns>
  public int Receive(byte[] buffer, int offset, int size, SocketFlags socketFlags);

  /// <summary>Receives data from a bound `System.Net.Sockets.Socket` into a receive buffer, using the specified `System.Net.Sockets.SocketFlags`.</summary>
  /// <param name="buffer">An array of type `System.Byte` that is the storage location for the received data.</param>
  /// <param name="offset">The position in the `buffer` parameter to store the received data.</param>
  /// <param name="size">The number of bytes to receive.</param>
  /// <param name="socketFlags">A bitwise combination of the `System.Net.Sockets.SocketFlags` values.</param>
  /// <param name="errorCode">A `System.Net.Sockets.SocketError` object that stores the socket error.</param>
  /// <exception cref="T:System.ArgumentNullException">`buffer` is `null`.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`offset` is less than 0. -or- `offset` is greater than the length of `buffer`. -or- `size` is less than 0. -or- `size` is greater than the length of `buffer` minus the value of the `offset` parameter.</exception>
  /// <exception cref="T:System.ObjectDisposedException">The `System.Net.Sockets.Socket` has been closed.</exception>
  /// <exception cref="T:System.Security.SecurityException">A caller in the call stack does not have the required permissions.</exception>
  /// <returns>The total number of bytes received. The method returns zero (0) only if zero bytes were requested or if no more bytes are available because the peer socket performed a graceful shutdown.</returns>
  public int Receive(byte[] buffer, int offset, int size, SocketFlags socketFlags, out SocketError errorCode);

  /// <summary>Receives the specified number of bytes of data from a bound `System.Net.Sockets.Socket` into a receive buffer, using the specified `System.Net.Sockets.SocketFlags`.</summary>
  /// <param name="buffer">An array of type `System.Byte` that is the storage location for the received data.</param>
  /// <param name="size">The number of bytes to receive.</param>
  /// <param name="socketFlags">A bitwise combination of the `System.Net.Sockets.SocketFlags` values.</param>
  /// <exception cref="T:System.ArgumentNullException">`buffer` is `null`.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`size` exceeds the size of `buffer`.</exception>
  /// <exception cref="T:System.Net.Sockets.SocketException">An error occurred when attempting to access the socket.</exception>
  /// <exception cref="T:System.ObjectDisposedException">The `System.Net.Sockets.Socket` has been closed.</exception>
  /// <exception cref="T:System.Security.SecurityException">A caller in the call stack does not have the required permissions.</exception>
  /// <returns>The total number of bytes received. The method returns zero (0) only if zero bytes were requested or if no more bytes are available because the peer socket performed a graceful shutdown.</returns>
  public int Receive(byte[] buffer, int size, SocketFlags socketFlags);

  /// <summary>Receives data from a bound `System.Net.Sockets.Socket` into a receive buffer, using the specified `System.Net.Sockets.SocketFlags`.</summary>
  /// <param name="buffer">An array of type `System.Byte` that is the storage location for the received data.</param>
  /// <param name="socketFlags">A bitwise combination of the `System.Net.Sockets.SocketFlags` values.</param>
  /// <exception cref="T:System.ArgumentNullException">`buffer` is `null`.</exception>
  /// <exception cref="T:System.Net.Sockets.SocketException">An error occurred when attempting to access the socket.</exception>
  /// <exception cref="T:System.ObjectDisposedException">The `System.Net.Sockets.Socket` has been closed.</exception>
  /// <exception cref="T:System.Security.SecurityException">A caller in the call stack does not have the required permissions.</exception>
  /// <returns>The total number of bytes received. The method returns zero (0) only if zero bytes were requested or if no more bytes are available because the peer socket performed a graceful shutdown.</returns>
  public int Receive(byte[] buffer, SocketFlags socketFlags);

  /// <summary>Receives data from a bound `System.Net.Sockets.Socket` into the list of receive buffers.</summary>
  /// <param name="buffers">A list of `System.ArraySegment`s of type `System.Byte` that contains the received data.</param>
  /// <exception cref="T:System.ArgumentNullException">The `buffers` parameter is `null`.</exception>
  /// <exception cref="T:System.Net.Sockets.SocketException">An error occurred while attempting to access the socket.</exception>
  /// <exception cref="T:System.ObjectDisposedException">The `System.Net.Sockets.Socket` has been closed.</exception>
  /// <returns>The total number of bytes received. The method returns zero (0) only if zero bytes were requested or if no more bytes are available because the peer socket performed a graceful shutdown.</returns>
  public int Receive(IList<ArraySegment<byte>> buffers);

  /// <summary>Receives data from a bound `System.Net.Sockets.Socket` into the list of receive buffers, using the specified `System.Net.Sockets.SocketFlags`.</summary>
  /// <param name="buffers">A list of `System.ArraySegment`s of type `System.Byte` that contains the received data.</param>
  /// <param name="socketFlags">A bitwise combination of the `System.Net.Sockets.SocketFlags` values.</param>
  /// <exception cref="T:System.ArgumentNullException">`buffers` is `null`. -or- `buffers`.Count is zero.</exception>
  /// <exception cref="T:System.Net.Sockets.SocketException">An error occurred while attempting to access the socket.</exception>
  /// <exception cref="T:System.ObjectDisposedException">The `System.Net.Sockets.Socket` has been closed.</exception>
  /// <returns>The total number of bytes received. The method returns zero (0) only if zero bytes were requested or if no more bytes are available because the peer socket performed a graceful shutdown.</returns>
  public int Receive(IList<ArraySegment<byte>> buffers, SocketFlags socketFlags);

  /// <summary>Receives data from a bound `System.Net.Sockets.Socket` into the list of receive buffers, using the specified `System.Net.Sockets.SocketFlags`.</summary>
  /// <param name="buffers">A list of `System.ArraySegment`s of type `System.Byte` that contains the received data.</param>
  /// <param name="socketFlags">A bitwise combination of the `System.Net.Sockets.SocketFlags` values.</param>
  /// <param name="errorCode">A `System.Net.Sockets.SocketError` object that stores the socket error.</param>
  /// <exception cref="T:System.ArgumentNullException">`buffers` is `null`. -or- `buffers`.Count is zero.</exception>
  /// <exception cref="T:System.Net.Sockets.SocketException">An error occurred while attempting to access the socket.</exception>
  /// <exception cref="T:System.ObjectDisposedException">The `System.Net.Sockets.Socket` has been closed.</exception>
  /// <returns>The total number of bytes received. The method returns zero (0) only if zero bytes were requested or if no more bytes are available because the peer socket performed a graceful shutdown.</returns>
  public int Receive(IList<ArraySegment<byte>> buffers, SocketFlags socketFlags, out SocketError errorCode);

  /// <summary>Receives data from a bound `System.Net.Sockets.Socket` into a receive buffer.</summary>
  /// <param name="buffer">A span of bytes that is the storage location for the received data.</param>
  /// <exception cref="T:System.Net.Sockets.SocketException">An error occurred when attempting to access the socket.</exception>
  /// <exception cref="T:System.ObjectDisposedException">The `System.Net.Sockets.Socket` has been closed.</exception>
  /// <exception cref="T:System.Security.SecurityException">A caller in the call stack does not have the required permissions.</exception>
  /// <returns>The total number of bytes received. The method returns zero (0) only if zero bytes were requested or if no more bytes are available because the peer socket performed a graceful shutdown.</returns>
  public int Receive(Span<byte> buffer);

  /// <summary>Receives data from a bound `System.Net.Sockets.Socket` into a receive buffer, using the specified `System.Net.Sockets.SocketFlags`.</summary>
  /// <param name="buffer">A span of bytes that is the storage location for the received data.</param>
  /// <param name="socketFlags">A bitwise combination of the enumeration values that specifies send and receive behaviors.</param>
  /// <exception cref="T:System.Net.Sockets.SocketException">An error occurred when attempting to access the socket.</exception>
  /// <exception cref="T:System.ObjectDisposedException">The `System.Net.Sockets.Socket` has been closed.</exception>
  /// <exception cref="T:System.Security.SecurityException">A caller in the call stack does not have the required permissions.</exception>
  /// <returns>The total number of bytes received. The method returns zero (0) only if zero bytes were requested or if no more bytes are available because the peer socket performed a graceful shutdown.</returns>
  public int Receive(Span<byte> buffer, SocketFlags socketFlags);

  /// <summary>Receives data from a bound `System.Net.Sockets.Socket` into a receive buffer, using the specified `System.Net.Sockets.SocketFlags`.</summary>
  /// <param name="buffer">A span of bytes that is the storage location for the received data.</param>
  /// <param name="socketFlags">A bitwise combination of the enumeration values that specifies send and receive behaviors.</param>
  /// <param name="errorCode">When this method returns, contains one of the enumeration values that defines error codes for the socket.</param>
  /// <exception cref="T:System.Net.Sockets.SocketException">An error occurred when attempting to access the socket.</exception>
  /// <exception cref="T:System.ObjectDisposedException">The `System.Net.Sockets.Socket` has been closed.</exception>
  /// <exception cref="T:System.Security.SecurityException">A caller in the call stack does not have the required permissions.</exception>
  /// <returns>The total number of bytes received. The method returns zero (0) only if zero bytes were requested or if no more bytes are available because the peer socket performed a graceful shutdown.</returns>
  public int Receive(Span<byte> buffer, SocketFlags socketFlags, out SocketError errorCode);

  /// <summary>Receives data from a connected socket.</summary>
  /// <param name="buffer">The buffer for the received data.</param>
  /// <exception cref="T:System.ObjectDisposedException">The `System.Net.Sockets.Socket` has been closed.</exception>
  /// <exception cref="T:System.Net.Sockets.SocketException">An error occurred when attempting to access the socket.</exception>
  /// <returns>A task that represents the asynchronous receive operation. The value of its `System.Threading.Tasks.Task.Result` property contains the total number of bytes read into `buffer` between zero (0) and the number of bytes requested. The result value is zero (0) only if zero bytes were requested or if no more bytes are available because the peer socket performed a graceful shutdown. If zero bytes are requested, reeceive operations may complete immediately or may not complete until at least one byte is available (but without consuming any data).</returns>
  public Task<int> ReceiveAsync(ArraySegment<byte> buffer);

  /// <summary>Receives data from a connected socket.</summary>
  /// <param name="buffer">The buffer for the received data.</param>
  /// <param name="socketFlags">A bitwise combination of SocketFlags values that will be used when receiving the data.</param>
  /// <exception cref="T:System.ObjectDisposedException">The `System.Net.Sockets.Socket` has been closed.</exception>
  /// <exception cref="T:System.Net.Sockets.SocketException">An error occurred when attempting to access the socket.</exception>
  /// <returns>A task that represents the asynchronous receive operation. The value of its `System.Threading.Tasks.Task.Result` property contains the total number of bytes read into `buffer` between zero (0) and the number of bytes requested. The result value is zero (0) only if zero bytes were requested or if no more bytes are available because the peer socket performed a graceful shutdown. If zero bytes are requested, reeceive operations may complete immediately or may not complete until at least one byte is available (but without consuming any data).</returns>
  public Task<int> ReceiveAsync(ArraySegment<byte> buffer, SocketFlags socketFlags);

  /// <summary>Receives data from a connected socket.</summary>
  /// <param name="buffers">A list of buffers for the received data.</param>
  /// <exception cref="T:System.ArgumentNullException">The `buffers` parameter was null.</exception>
  /// <exception cref="T:System.ObjectDisposedException">The `System.Net.Sockets.Socket` has been closed.</exception>
  /// <exception cref="T:System.Net.Sockets.SocketException">An error occurred when attempting to access the socket.</exception>
  /// <returns>A task that represents the asynchronous receive operation. The value of its `System.Threading.Tasks.Task.Result` property contains the total number of bytes read into the buffers between zero (0) and the number of bytes requested. The result value is zero (0) only if zero bytes were requested or if no more bytes are available because the peer socket performed a graceful shutdown. If zero bytes are requested, reeceive operations may complete immediately or may not complete until at least one byte is available (but without consuming any data).</returns>
  public Task<int> ReceiveAsync(IList<ArraySegment<byte>> buffers);

  /// <summary>Receives data from a connected socket.</summary>
  /// <param name="buffers">A list of buffers for the received data.</param>
  /// <param name="socketFlags">A bitwise combination of SocketFlags values that will be used when receiving the data.</param>
  /// <exception cref="T:System.ArgumentNullException">The `buffers` parameter was null.</exception>
  /// <exception cref="T:System.ObjectDisposedException">The `System.Net.Sockets.Socket` has been closed.</exception>
  /// <exception cref="T:System.Net.Sockets.SocketException">An error occurred when attempting to access the socket.</exception>
  /// <returns>A task that represents the asynchronous receive operation. The value of its `System.Threading.Tasks.Task.Result` property contains the total number of bytes read into `buffer` between zero (0) and the number of bytes requested. The result value is zero (0) only if zero bytes were requested or if no more bytes are available because the peer socket performed a graceful shutdown. If zero bytes are requested, reeceive operations may complete immediately or may not complete until at least one byte is available (but without consuming any data).</returns>
  public Task<int> ReceiveAsync(IList<ArraySegment<byte>> buffers, SocketFlags socketFlags);

  /// <summary>Receives data from a connected socket.</summary>
  /// <param name="buffer">The buffer for the received data.</param>
  /// <param name="socketFlags">A bitwise combination of SocketFlags values that will be used when receiving the data.</param>
  /// <param name="cancellationToken">A cancellation token that can be used to cancel the asynchronous operation.</param>
  /// <exception cref="T:System.ObjectDisposedException">The `System.Net.Sockets.Socket` has been closed.</exception>
  /// <exception cref="T:System.Net.Sockets.SocketException">An error occurred when attempting to access the socket.</exception>
  /// <exception cref="T:System.OperationCanceledException">The cancellation token was canceled. This exception is stored into the returned task.</exception>
  /// <returns>A `System.Threading.Tasks.ValueTask` that represents the asynchronous receive operation. The value of its `System.Threading.Tasks.ValueTask.Result` property contains the total number of bytes read into `buffer` between zero (0) and the number of bytes requested. The result value is zero (0) only if zero bytes were requested or if no more bytes are available because the peer socket performed a graceful shutdown. If zero bytes are requested, receive operations may complete immediately or may not complete until at least one byte is available (but without consuming any data).</returns>
  public ValueTask<int> ReceiveAsync(Memory<byte> buffer, SocketFlags socketFlags, CancellationToken cancellationToken = default);

  /// <summary>Receives data from a connected socket.</summary>
  /// <param name="buffer">The buffer for the received data.</param>
  /// <param name="cancellationToken">A cancellation token that can be used to cancel the asynchronous operation.</param>
  /// <exception cref="T:System.ObjectDisposedException">The `System.Net.Sockets.Socket` has been closed.</exception>
  /// <exception cref="T:System.Net.Sockets.SocketException">An error occurred when attempting to access the socket.</exception>
  /// <exception cref="T:System.OperationCanceledException">The cancellation token was canceled. This exception is stored into the returned task.</exception>
  /// <returns>A `System.Threading.Tasks.ValueTask` that represents the asynchronous receive operation. The value of its `System.Threading.Tasks.ValueTask.Result` property contains the total number of bytes read into `buffer` between zero (0) and the number of bytes requested. The result value is zero (0) only if zero bytes were requested or if no more bytes are available because the peer socket performed a graceful shutdown. If zero bytes are requested, receive operations may complete immediately or may not complete until at least one byte is available (but without consuming any data).</returns>
  public ValueTask<int> ReceiveAsync(Memory<byte> buffer, CancellationToken cancellationToken = default);

  /// <summary>Begins an asynchronous request to receive data from a connected `System.Net.Sockets.Socket` object.</summary>
  /// <param name="e">The `System.Net.Sockets.SocketAsyncEventArgs` object to use for this asynchronous socket operation.</param>
  /// <exception cref="T:System.ArgumentException">An argument was invalid. The `System.Net.Sockets.SocketAsyncEventArgs.Buffer` or `System.Net.Sockets.SocketAsyncEventArgs.BufferList` properties on the `e` parameter must reference valid buffers. One or the other of these properties may be set, but not both at the same time.</exception>
  /// <exception cref="T:System.InvalidOperationException">A socket operation was already in progress using the `System.Net.Sockets.SocketAsyncEventArgs` object specified in the `e` parameter.</exception>
  /// <exception cref="T:System.ObjectDisposedException">The `System.Net.Sockets.Socket` has been closed.</exception>
  /// <exception cref="T:System.Net.Sockets.SocketException">An error occurred when attempting to access the socket.</exception>
  /// <returns>`true` if the I/O operation is pending. The `System.Net.Sockets.SocketAsyncEventArgs.Completed` event on the `e` parameter will be raised upon completion of the operation. `false` if the I/O operation completed synchronously. In this case, The `System.Net.Sockets.SocketAsyncEventArgs.Completed` event on the `e` parameter will not be raised and the `e` object passed as a parameter may be examined immediately after the method call returns to retrieve the result of the operation.</returns>
  public bool ReceiveAsync(SocketAsyncEventArgs e);

  /// <summary>Receives the specified number of bytes of data into the specified location of the data buffer, using the specified `System.Net.Sockets.SocketFlags`, and stores the endpoint.</summary>
  /// <param name="buffer">An array of type `System.Byte` that is the storage location for received data.</param>
  /// <param name="offset">The position in the `buffer` parameter to store the received data.</param>
  /// <param name="size">The number of bytes to receive.</param>
  /// <param name="socketFlags">A bitwise combination of the `System.Net.Sockets.SocketFlags` values.</param>
  /// <param name="remoteEP">A reference to an `System.Net.EndPoint` of the same type as the endpoint of the remote host to be updated on successful receive.</param>
  /// <exception cref="T:System.ArgumentNullException">`buffer` is `null`. -or- `remoteEP` is `null`.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`offset` is less than 0. -or- `offset` is greater than the length of `buffer`. -or- `size` is less than 0. -or- `size` is greater than the length of the `buffer` minus the value of the offset parameter.</exception>
  /// <exception cref="T:System.Net.Sockets.SocketException">`socketFlags` is not a valid combination of values. -or- The `System.Net.Sockets.Socket.LocalEndPoint` property was not set. -or- An error occurred when attempting to access the socket.</exception>
  /// <exception cref="T:System.ObjectDisposedException">The `System.Net.Sockets.Socket` has been closed.</exception>
  /// <returns>The number of bytes received.</returns>
  public int ReceiveFrom(byte[] buffer, int offset, int size, SocketFlags socketFlags, ref EndPoint remoteEP);

  /// <summary>Receives the specified number of bytes into the data buffer, using the specified `System.Net.Sockets.SocketFlags`, and stores the endpoint.</summary>
  /// <param name="buffer">An array of type `System.Byte` that is the storage location for received data.</param>
  /// <param name="size">The number of bytes to receive.</param>
  /// <param name="socketFlags">A bitwise combination of the `System.Net.Sockets.SocketFlags` values.</param>
  /// <param name="remoteEP">A reference to an `System.Net.EndPoint` of the same type as the endpoint of the remote host to be updated on successful receive.</param>
  /// <exception cref="T:System.ArgumentNullException">`buffer` is `null`. -or- `remoteEP` is `null`.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`size` is less than 0. -or- `size` is greater than the length of `buffer`.</exception>
  /// <exception cref="T:System.Net.Sockets.SocketException">`socketFlags` is not a valid combination of values. -or- The `System.Net.Sockets.Socket.LocalEndPoint` property was not set. -or- An operating system error occurs while accessing the `System.Net.Sockets.Socket`.</exception>
  /// <exception cref="T:System.ObjectDisposedException">The `System.Net.Sockets.Socket` has been closed.</exception>
  /// <exception cref="T:System.Security.SecurityException">A caller in the call stack does not have the required permissions.</exception>
  /// <returns>The number of bytes received.</returns>
  public int ReceiveFrom(byte[] buffer, int size, SocketFlags socketFlags, ref EndPoint remoteEP);

  /// <summary>Receives a datagram into the data buffer and stores the endpoint.</summary>
  /// <param name="buffer">An array of type `System.Byte` that is the storage location for received data.</param>
  /// <param name="remoteEP">A reference to an `System.Net.EndPoint` of the same type as the endpoint of the remote host to be updated on successful receive.</param>
  /// <exception cref="T:System.ArgumentNullException">`buffer` is `null`. -or- `remoteEP` is `null`.</exception>
  /// <exception cref="T:System.Net.Sockets.SocketException">An error occurred when attempting to access the socket.</exception>
  /// <exception cref="T:System.ObjectDisposedException">The `System.Net.Sockets.Socket` has been closed.</exception>
  /// <exception cref="T:System.Security.SecurityException">A caller in the call stack does not have the required permissions.</exception>
  /// <returns>The number of bytes received.</returns>
  public int ReceiveFrom(byte[] buffer, ref EndPoint remoteEP);

  /// <summary>Receives a datagram into the data buffer, using the specified `System.Net.Sockets.SocketFlags`, and stores the endpoint.</summary>
  /// <param name="buffer">An array of type `System.Byte` that is the storage location for the received data.</param>
  /// <param name="socketFlags">A bitwise combination of the `System.Net.Sockets.SocketFlags` values.</param>
  /// <param name="remoteEP">A reference to an `System.Net.EndPoint` of the same type as the endpoint of the remote host to be updated on successful receive.</param>
  /// <exception cref="T:System.ArgumentNullException">`buffer` is `null`. -or- `remoteEP` is `null`.</exception>
  /// <exception cref="T:System.Net.Sockets.SocketException">An error occurred when attempting to access the socket.</exception>
  /// <exception cref="T:System.ObjectDisposedException">The `System.Net.Sockets.Socket` has been closed.</exception>
  /// <exception cref="T:System.Security.SecurityException">A caller in the call stack does not have the required permissions.</exception>
  /// <returns>The number of bytes received.</returns>
  public int ReceiveFrom(byte[] buffer, SocketFlags socketFlags, ref EndPoint remoteEP);

  /// <summary>Receives a datagram into the data buffer and stores the endpoint.</summary>
  /// <param name="buffer">A span of bytes that is the storage location for received data.</param>
  /// <param name="remoteEP">A reference to an `System.Net.EndPoint` of the same type as the endpoint of the remote host to be updated on successful receive.</param>
  /// <exception cref="T:System.ArgumentNullException">`remoteEP` is `null`.</exception>
  /// <exception cref="T:System.Net.Sockets.SocketException">An error occurred when attempting to access the socket.</exception>
  /// <exception cref="T:System.ObjectDisposedException">The `System.Net.Sockets.Socket` has been closed.</exception>
  /// <returns>The number of bytes received.</returns>
  public int ReceiveFrom(Span<byte> buffer, ref EndPoint remoteEP);

  /// <summary>Receives a datagram into the data buffer, using the specified `System.Net.Sockets.SocketFlags`, and stores the endpoint.</summary>
  /// <param name="buffer">A span of bytes that is the storage location for received data.</param>
  /// <param name="socketFlags">A bitwise combination of the `System.Net.Sockets.SocketFlags` values.</param>
  /// <param name="remoteEP">A reference to an `System.Net.EndPoint` of the same type as the endpoint of the remote host to be updated on successful receive.</param>
  /// <exception cref="T:System.ArgumentNullException">`remoteEP` is `null`.</exception>
  /// <exception cref="T:System.Net.Sockets.SocketException">An error occurred when attempting to access the socket.</exception>
  /// <exception cref="T:System.ObjectDisposedException">The `System.Net.Sockets.Socket` has been closed.</exception>
  /// <returns>The number of bytes received.</returns>
  public int ReceiveFrom(Span<byte> buffer, SocketFlags socketFlags, ref EndPoint remoteEP);

  /// <summary>Receives a datagram into the data buffer, using the specified `System.Net.Sockets.SocketFlags`, and stores the endpoint.</summary>
  /// <param name="buffer">A span of bytes that is the storage location for received data.</param>
  /// <param name="socketFlags">A bitwise combination of the `System.Net.Sockets.SocketFlags` values.</param>
  /// <param name="receivedAddress">A `System.Net.SocketAddress` instance that gets updated with the value of the remote peer when this method returns.</param>
  /// <exception cref="T:System.ArgumentNullException">`receivedAddress` is `null`.</exception>
  /// <exception cref="T:System.Net.Sockets.SocketException">An error occurred when attempting to access the socket.</exception>
  /// <exception cref="T:System.ObjectDisposedException">The `System.Net.Sockets.Socket` has been closed.</exception>
  /// <returns>The number of bytes received.</returns>
  public int ReceiveFrom(Span<byte> buffer, SocketFlags socketFlags, SocketAddress receivedAddress);

  /// <summary>Receives data and returns the endpoint of the sending host.</summary>
  /// <param name="buffer">The buffer for the received data.</param>
  /// <param name="remoteEndPoint">An endpoint of the same type as the endpoint of the remote host.</param>
  /// <exception cref="T:System.ArgumentNullException">`remoteEndPoint` is `null`.</exception>
  /// <exception cref="T:System.Net.Sockets.SocketException">An error occurred when attempting to access the socket.</exception>
  /// <exception cref="T:System.ObjectDisposedException">The `System.Net.Sockets.Socket` has been closed.</exception>
  /// <exception cref="T:System.Security.SecurityException">A caller in the call stack does not have the required permissions.</exception>
  /// <returns>An asynchronous task that completes with a `System.Net.Sockets.SocketReceiveFromResult` containing the number of bytes received and the endpoint of the sending host.</returns>
  public Task<SocketReceiveFromResult> ReceiveFromAsync(ArraySegment<byte> buffer, EndPoint remoteEndPoint);

  /// <summary>Receives data and returns the endpoint of the sending host.</summary>
  /// <param name="buffer">The buffer for the received data.</param>
  /// <param name="socketFlags">A bitwise combination of SocketFlags values that will be used when receiving the data.</param>
  /// <param name="remoteEndPoint">An endpoint of the same type as the endpoint of the remote host.</param>
  /// <exception cref="T:System.ArgumentNullException">`remoteEndPoint` is `null`.</exception>
  /// <exception cref="T:System.Net.Sockets.SocketException">An error occurred when attempting to access the socket.</exception>
  /// <exception cref="T:System.ObjectDisposedException">The `System.Net.Sockets.Socket` has been closed.</exception>
  /// <exception cref="T:System.Security.SecurityException">A caller in the call stack does not have the required permissions.</exception>
  /// <returns>An asynchronous task that completes with a `System.Net.Sockets.SocketReceiveFromResult` containing the number of bytes received and the endpoint of the sending host.</returns>
  public Task<SocketReceiveFromResult> ReceiveFromAsync(ArraySegment<byte> buffer, SocketFlags socketFlags, EndPoint remoteEndPoint);

  /// <summary>Receives data and returns the endpoint of the sending host.</summary>
  /// <param name="buffer">The buffer for the received data.</param>
  /// <param name="remoteEndPoint">An endpoint of the same type as the endpoint of the remote host.</param>
  /// <param name="cancellationToken">A cancellation token that can be used to signal the asynchronous operation should be canceled.</param>
  /// <exception cref="T:System.ArgumentNullException">`remoteEndPoint` is `null`.</exception>
  /// <exception cref="T:System.Net.Sockets.SocketException">An error occurred when attempting to access the socket.</exception>
  /// <exception cref="T:System.ObjectDisposedException">The `System.Net.Sockets.Socket` has been closed.</exception>
  /// <exception cref="T:System.Security.SecurityException">A caller in the call stack does not have the required permissions.</exception>
  /// <exception cref="T:System.OperationCanceledException">The cancellation token was canceled. This exception is stored into the returned task.</exception>
  /// <returns>An asynchronous task that completes with a `System.Net.Sockets.SocketReceiveFromResult` containing the number of bytes received and the endpoint of the sending host.</returns>
  public ValueTask<SocketReceiveFromResult> ReceiveFromAsync(Memory<byte> buffer, EndPoint remoteEndPoint, CancellationToken cancellationToken = default);

  /// <summary>Receives data and returns the endpoint of the sending host.</summary>
  /// <param name="buffer">The buffer for the received data.</param>
  /// <param name="socketFlags">A bitwise combination of SocketFlags values that will be used when receiving the data.</param>
  /// <param name="remoteEndPoint">An endpoint of the same type as the endpoint of the remote host.</param>
  /// <param name="cancellationToken">A cancellation token that can be used to signal the asynchronous operation should be canceled.</param>
  /// <exception cref="T:System.ArgumentNullException">`remoteEndPoint` is `null`.</exception>
  /// <exception cref="T:System.Net.Sockets.SocketException">An error occurred when attempting to access the socket.</exception>
  /// <exception cref="T:System.ObjectDisposedException">The `System.Net.Sockets.Socket` has been closed.</exception>
  /// <exception cref="T:System.Security.SecurityException">A caller in the call stack does not have the required permissions.</exception>
  /// <exception cref="T:System.OperationCanceledException">The cancellation token was canceled. This exception is stored into the returned task.</exception>
  /// <returns>An asynchronous task that completes with a `System.Net.Sockets.SocketReceiveFromResult` containing the number of bytes received and the endpoint of the sending host.</returns>
  public ValueTask<SocketReceiveFromResult> ReceiveFromAsync(Memory<byte> buffer, SocketFlags socketFlags, EndPoint remoteEndPoint, CancellationToken cancellationToken = default);

  /// <summary>Receives a datagram into the data buffer, using the specified `System.Net.Sockets.SocketFlags`, and stores the endpoint.</summary>
  /// <param name="buffer">The buffer for the received data.</param>
  /// <param name="socketFlags">A bitwise combination of the `System.Net.Sockets.SocketFlags` values that will be used when receiving the data.</param>
  /// <param name="receivedAddress">A `System.Net.SocketAddress` instance that gets updated with the value of the remote peer when this method returns.</param>
  /// <param name="cancellationToken">A cancellation token that can be used to signal the asynchronous operation should be canceled.</param>
  /// <exception cref="T:System.ArgumentNullException">`receivedAddress` is `null`.</exception>
  /// <exception cref="T:System.Net.Sockets.SocketException">An error occurred when attempting to access the socket.</exception>
  /// <exception cref="T:System.ObjectDisposedException">The `System.Net.Sockets.Socket` has been closed.</exception>
  /// <exception cref="T:System.OperationCanceledException">The cancellation token was canceled. This exception is stored into the returned task.</exception>
  /// <returns>An asynchronous task that completes with a `System.Net.Sockets.SocketReceiveFromResult` containing the number of bytes received and the endpoint of the sending host.</returns>
  public ValueTask<int> ReceiveFromAsync(Memory<byte> buffer, SocketFlags socketFlags, SocketAddress receivedAddress, CancellationToken cancellationToken = default);

  /// <summary>Begins to asynchronously receive data from a specified network device.</summary>
  /// <param name="e">The `System.Net.Sockets.SocketAsyncEventArgs` object to use for this asynchronous socket operation.</param>
  /// <exception cref="T:System.ArgumentNullException">The `System.Net.Sockets.SocketAsyncEventArgs.RemoteEndPoint` cannot be null.</exception>
  /// <exception cref="T:System.InvalidOperationException">A socket operation was already in progress using the `System.Net.Sockets.SocketAsyncEventArgs` object specified in the `e` parameter.</exception>
  /// <exception cref="T:System.ObjectDisposedException">The `System.Net.Sockets.Socket` has been closed.</exception>
  /// <exception cref="T:System.Net.Sockets.SocketException">An error occurred when attempting to access the socket.</exception>
  /// <returns>`true` if the I/O operation is pending. The `System.Net.Sockets.SocketAsyncEventArgs.Completed` event on the `e` parameter will be raised upon completion of the operation. `false` if the I/O operation completed synchronously. In this case, The `System.Net.Sockets.SocketAsyncEventArgs.Completed` event on the `e` parameter will not be raised and the `e` object passed as a parameter may be examined immediately after the method call returns to retrieve the result of the operation.</returns>
  public bool ReceiveFromAsync(SocketAsyncEventArgs e);

  /// <summary>Receives the specified number of bytes of data into the specified location of the data buffer, using the specified `System.Net.Sockets.SocketFlags`, and stores the endpoint and packet information.</summary>
  /// <param name="buffer">An array of type `System.Byte` that is the storage location for received data.</param>
  /// <param name="offset">The position in the `buffer` parameter to store the received data.</param>
  /// <param name="size">The number of bytes to receive.</param>
  /// <param name="socketFlags">A bitwise combination of the `System.Net.Sockets.SocketFlags` values.</param>
  /// <param name="remoteEP">A reference to an `System.Net.EndPoint` of the same type as the endpoint of the remote host to be updated on successful receive.</param>
  /// <param name="ipPacketInformation">An `System.Net.Sockets.IPPacketInformation` holding address and interface information.</param>
  /// <exception cref="T:System.ArgumentNullException">`buffer` is `null`. -or- `remoteEP` is `null`.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`offset` is less than 0. -or- `offset` is greater than the length of `buffer`. -or- `size` is less than 0. -or- `size` is greater than the length of the `buffer` minus the value of the offset parameter.</exception>
  /// <exception cref="T:System.Net.Sockets.SocketException">`socketFlags` is not a valid combination of values. -or- The `System.Net.Sockets.Socket.LocalEndPoint` property was not set. -or- The .NET Framework is running on an AMD 64-bit processor. -or- An error occurred when attempting to access the socket.</exception>
  /// <exception cref="T:System.ObjectDisposedException">The `System.Net.Sockets.Socket` has been closed.</exception>
  /// <returns>The number of bytes received.</returns>
  public int ReceiveMessageFrom(byte[] buffer, int offset, int size, ref SocketFlags socketFlags, ref EndPoint remoteEP, out IPPacketInformation ipPacketInformation);

  /// <summary>Receives the specified number of bytes of data into the specified location of the data buffer, using the specified `socketFlags`, and stores the endpoint and packet information.</summary>
  /// <param name="buffer">An `System.Span` of type `System.Byte` that is the storage location for received data.</param>
  /// <param name="socketFlags">A bitwise combination of the `System.Net.Sockets.SocketFlags` values.</param>
  /// <param name="remoteEP">A reference to an `System.Net.EndPoint` of the same type as the endpoint of the remote host to be updated on successful receive.</param>
  /// <param name="ipPacketInformation">An `System.Net.Sockets.IPPacketInformation` holding address and interface information.</param>
  /// <exception cref="T:System.ObjectDisposedException">The `System.Net.Sockets.Socket` object has been closed.</exception>
  /// <exception cref="T:System.ArgumentNullException">The `System.Net.EndPoint` remoteEP is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">The `System.Net.Sockets.Socket.AddressFamily` of the `System.Net.EndPoint` used in `System.Net.Sockets.Socket.ReceiveMessageFrom(System.Span{System.Byte},System.Net.Sockets.SocketFlags@,System.Net.EndPoint@,System.Net.Sockets.IPPacketInformation@)` needs to match the `System.Net.Sockets.Socket.AddressFamily` of the `System.Net.EndPoint` used in SendTo.</exception>
  /// <exception cref="T:System.InvalidOperationException">The `System.Net.Sockets.Socket` object is not in blocking mode and cannot accept this synchronous call. You must call the Bind method before performing this operation.</exception>
  /// <returns>The number of bytes received.</returns>
  public int ReceiveMessageFrom(Span<byte> buffer, ref SocketFlags socketFlags, ref EndPoint remoteEP, out IPPacketInformation ipPacketInformation);

  /// <summary>Receives data and returns additional information about the sender of the message.</summary>
  /// <param name="buffer">The buffer for the received data.</param>
  /// <param name="remoteEndPoint">An endpoint of the same type as the endpoint of the remote host.</param>
  /// <exception cref="T:System.ObjectDisposedException">The `System.Net.Sockets.Socket` object has been closed.</exception>
  /// <exception cref="T:System.ArgumentNullException">`remoteEndPoint` is `null`.</exception>
  /// <exception cref="T:System.InvalidOperationException">You must call the Bind method before performing this operation.</exception>
  /// <returns>An asynchronous task that completes with a `System.Net.Sockets.SocketReceiveMessageFromResult` containing the number of bytes received and additional information about the sending host.</returns>
  public Task<SocketReceiveMessageFromResult> ReceiveMessageFromAsync(ArraySegment<byte> buffer, EndPoint remoteEndPoint);

  /// <summary>Receives data and returns additional information about the sender of the message.</summary>
  /// <param name="buffer">The buffer for the received data.</param>
  /// <param name="socketFlags">A bitwise combination of SocketFlags values that will be used when receiving the data.</param>
  /// <param name="remoteEndPoint">An endpoint of the same type as the endpoint of the remote host.</param>
  /// <exception cref="T:System.ObjectDisposedException">The `System.Net.Sockets.Socket` object has been closed.</exception>
  /// <exception cref="T:System.ArgumentNullException">`remoteEndPoint` is `null`.</exception>
  /// <exception cref="T:System.InvalidOperationException">You must call the Bind method before performing this operation.</exception>
  /// <returns>An asynchronous task that completes with a `System.Net.Sockets.SocketReceiveMessageFromResult` containing the number of bytes received and additional information about the sending host.</returns>
  public Task<SocketReceiveMessageFromResult> ReceiveMessageFromAsync(ArraySegment<byte> buffer, SocketFlags socketFlags, EndPoint remoteEndPoint);

  /// <summary>Receives data and returns additional information about the sender of the message.</summary>
  /// <param name="buffer">The buffer for the received data.</param>
  /// <param name="remoteEndPoint">An endpoint of the same type as the endpoint of the remote host.</param>
  /// <param name="cancellationToken">A cancellation token that can be used to signal the asynchronous operation should be canceled.</param>
  /// <exception cref="T:System.ObjectDisposedException">The `System.Net.Sockets.Socket` object has been closed.</exception>
  /// <exception cref="T:System.ArgumentNullException">`remoteEndPoint` is `null`.</exception>
  /// <exception cref="T:System.InvalidOperationException">You must call the Bind method before performing this operation.</exception>
  /// <exception cref="T:System.OperationCanceledException">The cancellation token was canceled. This exception is stored into the returned task.</exception>
  /// <returns>An asynchronous task that completes with a `System.Net.Sockets.SocketReceiveMessageFromResult` containing the number of bytes received and additional information about the sending host.</returns>
  public ValueTask<SocketReceiveMessageFromResult> ReceiveMessageFromAsync(Memory<byte> buffer, EndPoint remoteEndPoint, CancellationToken cancellationToken = default);

  /// <summary>Receives data and returns additional information about the sender of the message.</summary>
  /// <param name="buffer">The buffer for the received data.</param>
  /// <param name="socketFlags">A bitwise combination of SocketFlags values that will be used when receiving the data.</param>
  /// <param name="remoteEndPoint">An endpoint of the same type as the endpoint of the remote host.</param>
  /// <param name="cancellationToken">A cancellation token that can be used to signal the asynchronous operation should be canceled.</param>
  /// <exception cref="T:System.ObjectDisposedException">The `System.Net.Sockets.Socket` object has been closed.</exception>
  /// <exception cref="T:System.ArgumentNullException">`remoteEndPoint` is `null`.</exception>
  /// <exception cref="T:System.InvalidOperationException">You must call the Bind method before performing this operation.</exception>
  /// <exception cref="T:System.OperationCanceledException">The cancellation token was canceled. This exception is stored into the returned task.</exception>
  /// <returns>An asynchronous task that completes with a `System.Net.Sockets.SocketReceiveMessageFromResult` containing the number of bytes received and additional information about the sending host.</returns>
  public ValueTask<SocketReceiveMessageFromResult> ReceiveMessageFromAsync(Memory<byte> buffer, SocketFlags socketFlags, EndPoint remoteEndPoint, CancellationToken cancellationToken = default);

  /// <summary>Begins to asynchronously receive the specified number of bytes of data into the specified location in the data buffer, using the specified `System.Net.Sockets.SocketAsyncEventArgs.SocketFlags`, and stores the endpoint and packet information.</summary>
  /// <param name="e">The `System.Net.Sockets.SocketAsyncEventArgs` object to use for this asynchronous socket operation.</param>
  /// <exception cref="T:System.ArgumentNullException">The `System.Net.Sockets.SocketAsyncEventArgs.RemoteEndPoint` cannot be null.</exception>
  /// <exception cref="T:System.ObjectDisposedException">The `System.Net.Sockets.Socket` has been closed.</exception>
  /// <exception cref="T:System.Net.Sockets.SocketException">An error occurred when attempting to access the socket.</exception>
  /// <returns>`true` if the I/O operation is pending. The `System.Net.Sockets.SocketAsyncEventArgs.Completed` event on the `e` parameter will be raised upon completion of the operation. `false` if the I/O operation completed synchronously. In this case, The `System.Net.Sockets.SocketAsyncEventArgs.Completed` event on the `e` parameter will not be raised and the `e` object passed as a parameter may be examined immediately after the method call returns to retrieve the result of the operation.</returns>
  public bool ReceiveMessageFromAsync(SocketAsyncEventArgs e);

  /// <summary>Determines the status of one or more sockets.</summary>
  /// <param name="checkRead">An `System.Collections.IList` of `System.Net.Sockets.Socket` instances to check for readability.</param>
  /// <param name="checkWrite">An `System.Collections.IList` of `System.Net.Sockets.Socket` instances to check for writability.</param>
  /// <param name="checkError">An `System.Collections.IList` of `System.Net.Sockets.Socket` instances to check for errors.</param>
  /// <param name="microSeconds">The time-out value, in microseconds. A -1 value indicates an infinite time-out.</param>
  /// <exception cref="T:System.ArgumentNullException">The `checkRead`, `checkWrite`, and `checkError` parameters are all `null` or empty. At least one of `checkRead`, `checkWrite`, or `checkError` must contain at least one `System.Net.Sockets.Socket`.</exception>
  /// <exception cref="T:System.Net.Sockets.SocketException">An error occurred when attempting to access the socket.</exception>
  /// <exception cref="T:System.ObjectDisposedException">.NET 5 and later: One or more sockets are disposed.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">The `checkRead`, `checkWrite`, or `checkError` parameter contains too many sockets.</exception>
  public static void Select(IList checkRead, IList checkWrite, IList checkError, int microSeconds);

  /// <summary>Determines the status of one or more sockets.</summary>
  /// <param name="checkRead">An `System.Collections.IList` of `System.Net.Sockets.Socket` instances to check for readability.</param>
  /// <param name="checkWrite">An `System.Collections.IList` of `System.Net.Sockets.Socket` instances to check for writability.</param>
  /// <param name="checkError">An `System.Collections.IList` of `System.Net.Sockets.Socket` instances to check for errors.</param>
  /// <param name="timeout">The timeout value. A value equal to -1 microseconds indicates an infinite timeout.</param>
  /// <exception cref="T:System.ArgumentNullException">The `checkRead`, `checkWrite`, and `checkError` parameters are all `null` or empty. At least one of `checkRead`, `checkWrite`, or `checkError` must contain at least one `System.Net.Sockets.Socket`.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">The `checkRead`, `checkWrite`, or `checkError` parameter contains too many sockets.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">The `timeout` was less than -1 microseconds or greater than `System.Int32.MaxValue` microseconds</exception>
  /// <exception cref="T:System.Net.Sockets.SocketException">An error occurred when attempting to access the socket.</exception>
  /// <exception cref="T:System.ObjectDisposedException">One or more sockets was disposed.</exception>
  public static void Select(IList checkRead, IList checkWrite, IList checkError, TimeSpan timeout);

  /// <summary>Sends data to a connected `System.Net.Sockets.Socket`.</summary>
  /// <param name="buffer">An array of type `System.Byte` that contains the data to be sent.</param>
  /// <exception cref="T:System.ArgumentNullException">`buffer` is `null`.</exception>
  /// <exception cref="T:System.Net.Sockets.SocketException">An error occurred when attempting to access the socket.</exception>
  /// <exception cref="T:System.ObjectDisposedException">The `System.Net.Sockets.Socket` has been closed.</exception>
  /// <returns>The number of bytes sent to the `System.Net.Sockets.Socket`.</returns>
  public int Send(byte[] buffer);

  /// <summary>Sends the specified number of bytes of data to a connected `System.Net.Sockets.Socket`, starting at the specified offset, and using the specified `System.Net.Sockets.SocketFlags`.</summary>
  /// <param name="buffer">An array of type `System.Byte` that contains the data to be sent.</param>
  /// <param name="offset">The position in the data buffer at which to begin sending data.</param>
  /// <param name="size">The number of bytes to send.</param>
  /// <param name="socketFlags">A bitwise combination of the `System.Net.Sockets.SocketFlags` values.</param>
  /// <exception cref="T:System.ArgumentNullException">`buffer` is `null`.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`offset` is less than 0. -or- `offset` is greater than the length of `buffer`. -or- `size` is less than 0. -or- `size` is greater than the length of `buffer` minus the value of the `offset` parameter.</exception>
  /// <exception cref="T:System.Net.Sockets.SocketException">`socketFlags` is not a valid combination of values. -or- An operating system error occurs while accessing the `System.Net.Sockets.Socket`.</exception>
  /// <exception cref="T:System.ObjectDisposedException">The `System.Net.Sockets.Socket` has been closed.</exception>
  /// <returns>The number of bytes sent to the `System.Net.Sockets.Socket`.</returns>
  public int Send(byte[] buffer, int offset, int size, SocketFlags socketFlags);

  /// <summary>Sends the specified number of bytes of data to a connected `System.Net.Sockets.Socket`, starting at the specified offset, and using the specified `System.Net.Sockets.SocketFlags`.</summary>
  /// <param name="buffer">An array of type `System.Byte` that contains the data to be sent.</param>
  /// <param name="offset">The position in the data buffer at which to begin sending data.</param>
  /// <param name="size">The number of bytes to send.</param>
  /// <param name="socketFlags">A bitwise combination of the `System.Net.Sockets.SocketFlags` values.</param>
  /// <param name="errorCode">A `System.Net.Sockets.SocketError` object that stores the socket error.</param>
  /// <exception cref="T:System.ArgumentNullException">`buffer` is `null`.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`offset` is less than 0. -or- `offset` is greater than the length of `buffer`. -or- `size` is less than 0. -or- `size` is greater than the length of `buffer` minus the value of the `offset` parameter.</exception>
  /// <exception cref="T:System.Net.Sockets.SocketException">`socketFlags` is not a valid combination of values. -or- An operating system error occurs while accessing the `System.Net.Sockets.Socket`.</exception>
  /// <exception cref="T:System.ObjectDisposedException">The `System.Net.Sockets.Socket` has been closed.</exception>
  /// <returns>The number of bytes sent to the `System.Net.Sockets.Socket`.</returns>
  public int Send(byte[] buffer, int offset, int size, SocketFlags socketFlags, out SocketError errorCode);

  /// <summary>Sends the specified number of bytes of data to a connected `System.Net.Sockets.Socket`, using the specified `System.Net.Sockets.SocketFlags`.</summary>
  /// <param name="buffer">An array of type `System.Byte` that contains the data to be sent.</param>
  /// <param name="size">The number of bytes to send.</param>
  /// <param name="socketFlags">A bitwise combination of the `System.Net.Sockets.SocketFlags` values.</param>
  /// <exception cref="T:System.ArgumentNullException">`buffer` is `null`.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`size` is less than 0 or exceeds the size of the buffer.</exception>
  /// <exception cref="T:System.Net.Sockets.SocketException">`socketFlags` is not a valid combination of values. -or- An operating system error occurs while accessing the socket.</exception>
  /// <exception cref="T:System.ObjectDisposedException">The `System.Net.Sockets.Socket` has been closed.</exception>
  /// <returns>The number of bytes sent to the `System.Net.Sockets.Socket`.</returns>
  public int Send(byte[] buffer, int size, SocketFlags socketFlags);

  /// <summary>Sends data to a connected `System.Net.Sockets.Socket` using the specified `System.Net.Sockets.SocketFlags`.</summary>
  /// <param name="buffer">An array of type `System.Byte` that contains the data to be sent.</param>
  /// <param name="socketFlags">A bitwise combination of the `System.Net.Sockets.SocketFlags` values.</param>
  /// <exception cref="T:System.ArgumentNullException">`buffer` is `null`.</exception>
  /// <exception cref="T:System.Net.Sockets.SocketException">An error occurred when attempting to access the socket.</exception>
  /// <exception cref="T:System.ObjectDisposedException">The `System.Net.Sockets.Socket` has been closed.</exception>
  /// <returns>The number of bytes sent to the `System.Net.Sockets.Socket`.</returns>
  public int Send(byte[] buffer, SocketFlags socketFlags);

  /// <summary>Sends the set of buffers in the list to a connected `System.Net.Sockets.Socket`.</summary>
  /// <param name="buffers">A list of `System.ArraySegment`s of type `System.Byte` that contains the data to be sent.</param>
  /// <exception cref="T:System.ArgumentNullException">`buffers` is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">`buffers` is empty.</exception>
  /// <exception cref="T:System.Net.Sockets.SocketException">An error occurred when attempting to access the socket. See remarks section below.</exception>
  /// <exception cref="T:System.ObjectDisposedException">The `System.Net.Sockets.Socket` has been closed.</exception>
  /// <returns>The number of bytes sent to the `System.Net.Sockets.Socket`.</returns>
  public int Send(IList<ArraySegment<byte>> buffers);

  /// <summary>Sends the set of buffers in the list to a connected `System.Net.Sockets.Socket`, using the specified `System.Net.Sockets.SocketFlags`.</summary>
  /// <param name="buffers">A list of `System.ArraySegment`s of type `System.Byte` that contains the data to be sent.</param>
  /// <param name="socketFlags">A bitwise combination of the `System.Net.Sockets.SocketFlags` values.</param>
  /// <exception cref="T:System.ArgumentNullException">`buffers` is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">`buffers` is empty.</exception>
  /// <exception cref="T:System.Net.Sockets.SocketException">An error occurred when attempting to access the socket.</exception>
  /// <exception cref="T:System.ObjectDisposedException">The `System.Net.Sockets.Socket` has been closed.</exception>
  /// <returns>The number of bytes sent to the `System.Net.Sockets.Socket`.</returns>
  public int Send(IList<ArraySegment<byte>> buffers, SocketFlags socketFlags);

  /// <summary>Sends the set of buffers in the list to a connected `System.Net.Sockets.Socket`, using the specified `System.Net.Sockets.SocketFlags`.</summary>
  /// <param name="buffers">A list of `System.ArraySegment`s of type `System.Byte` that contains the data to be sent.</param>
  /// <param name="socketFlags">A bitwise combination of the `System.Net.Sockets.SocketFlags` values.</param>
  /// <param name="errorCode">A `System.Net.Sockets.SocketError` object that stores the socket error.</param>
  /// <exception cref="T:System.ArgumentNullException">`buffers` is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">`buffers` is empty.</exception>
  /// <exception cref="T:System.Net.Sockets.SocketException">An error occurred when attempting to access the socket.</exception>
  /// <exception cref="T:System.ObjectDisposedException">The `System.Net.Sockets.Socket` has been closed.</exception>
  /// <returns>The number of bytes sent to the `System.Net.Sockets.Socket`.</returns>
  public int Send(IList<ArraySegment<byte>> buffers, SocketFlags socketFlags, out SocketError errorCode);

  /// <summary>Sends data to a connected `System.Net.Sockets.Socket`.</summary>
  /// <param name="buffer">A span of bytes that contains the data to be sent.</param>
  /// <exception cref="T:System.Net.Sockets.SocketException">An error occurred when attempting to access the socket.</exception>
  /// <exception cref="T:System.ObjectDisposedException">The `System.Net.Sockets.Socket` has been closed.</exception>
  /// <returns>The number of bytes sent to the `System.Net.Sockets.Socket`.</returns>
  public int Send(ReadOnlySpan<byte> buffer);

  /// <summary>Sends data to a connected `System.Net.Sockets.Socket` using the specified `System.Net.Sockets.SocketFlags`.</summary>
  /// <param name="buffer">A span of bytes that contains the data to be sent.</param>
  /// <param name="socketFlags">A bitwise combination of the enumeration values that specifies send and receive behaviors.</param>
  /// <exception cref="T:System.Net.Sockets.SocketException">An error occurred when attempting to access the socket.</exception>
  /// <exception cref="T:System.ObjectDisposedException">The `System.Net.Sockets.Socket` has been closed.</exception>
  /// <returns>The number of bytes sent to the `System.Net.Sockets.Socket`.</returns>
  public int Send(ReadOnlySpan<byte> buffer, SocketFlags socketFlags);

  /// <summary>Sends data to a connected `System.Net.Sockets.Socket` using the specified `System.Net.Sockets.SocketFlags`.</summary>
  /// <param name="buffer">A span of bytes that contains the data to be sent.</param>
  /// <param name="socketFlags">A bitwise combination of the enumeration values that specifies send and receive behaviors.</param>
  /// <param name="errorCode">When this method returns, contains one of the enumeration values that defines error codes for the socket.</param>
  /// <exception cref="T:System.Net.Sockets.SocketException">An error occurred when attempting to access the socket.</exception>
  /// <exception cref="T:System.ObjectDisposedException">The `System.Net.Sockets.Socket` has been closed.</exception>
  /// <returns>The number of bytes sent to the `System.Net.Sockets.Socket`.</returns>
  public int Send(ReadOnlySpan<byte> buffer, SocketFlags socketFlags, out SocketError errorCode);

  /// <summary>Sends data on a connected socket.</summary>
  /// <param name="buffer">The buffer for the data to send.</param>
  /// <exception cref="T:System.Net.Sockets.SocketException">An error occurred when attempting to access the socket.</exception>
  /// <exception cref="T:System.ObjectDisposedException">The `System.Net.Sockets.Socket` has been closed.</exception>
  /// <returns>An asynchronous task that completes with the number of bytes sent.</returns>
  public Task<int> SendAsync(ArraySegment<byte> buffer);

  /// <summary>Sends data on a connected socket.</summary>
  /// <param name="buffer">The buffer for the data to send.</param>
  /// <param name="socketFlags">A bitwise combination of SocketFlags values that will be used when sending the data.</param>
  /// <exception cref="T:System.Net.Sockets.SocketException">An error occurred when attempting to access the socket.</exception>
  /// <exception cref="T:System.ObjectDisposedException">The `System.Net.Sockets.Socket` has been closed.</exception>
  /// <returns>An asynchronous task that completes with the number of bytes sent.</returns>
  public Task<int> SendAsync(ArraySegment<byte> buffer, SocketFlags socketFlags);

  /// <summary>Sends data on a connected socket.</summary>
  /// <param name="buffers">A list of buffers for the data to send.</param>
  /// <exception cref="T:System.ArgumentNullException">`buffers` is `null`.</exception>
  /// <exception cref="T:System.Net.Sockets.SocketException">An error occurred when attempting to access the socket.</exception>
  /// <exception cref="T:System.ObjectDisposedException">The `System.Net.Sockets.Socket` has been closed.</exception>
  /// <returns>An asynchronous task that completes with the number of bytes sent.</returns>
  public Task<int> SendAsync(IList<ArraySegment<byte>> buffers);

  /// <summary>Sends data on a connected socket.</summary>
  /// <param name="buffers">A list of buffers for the data to send.</param>
  /// <param name="socketFlags">A bitwise combination of SocketFlags values that will be used when sending the data.</param>
  /// <exception cref="T:System.ArgumentNullException">`buffers` is `null`.</exception>
  /// <exception cref="T:System.Net.Sockets.SocketException">An error occurred when attempting to access the socket.</exception>
  /// <exception cref="T:System.ObjectDisposedException">The `System.Net.Sockets.Socket` has been closed.</exception>
  /// <returns>An asynchronous task that completes with the number of bytes sent.</returns>
  public Task<int> SendAsync(IList<ArraySegment<byte>> buffers, SocketFlags socketFlags);

  /// <summary>Sends data asynchronously to a connected `System.Net.Sockets.Socket` object.</summary>
  /// <param name="e">The `System.Net.Sockets.SocketAsyncEventArgs` object to use for this asynchronous socket operation.</param>
  /// <exception cref="T:System.ArgumentException">The `System.Net.Sockets.SocketAsyncEventArgs.Buffer` or `System.Net.Sockets.SocketAsyncEventArgs.BufferList` properties on the `e` parameter must reference valid buffers. One or the other of these properties may be set, but not both at the same time.</exception>
  /// <exception cref="T:System.InvalidOperationException">A socket operation was already in progress using the `System.Net.Sockets.SocketAsyncEventArgs` object specified in the `e` parameter.</exception>
  /// <exception cref="T:System.ObjectDisposedException">The `System.Net.Sockets.Socket` has been closed.</exception>
  /// <exception cref="T:System.Net.Sockets.SocketException">The `System.Net.Sockets.Socket` is not yet connected or was not obtained via an `System.Net.Sockets.Socket.Accept`, `System.Net.Sockets.Socket.AcceptAsync(System.Net.Sockets.SocketAsyncEventArgs)`,or `erload:System.Net.Sockets.Socket.BeginAccept`, method.</exception>
  /// <returns>`true` if the I/O operation is pending. The `System.Net.Sockets.SocketAsyncEventArgs.Completed` event on the `e` parameter will be raised upon completion of the operation. `false` if the I/O operation completed synchronously. In this case, The `System.Net.Sockets.SocketAsyncEventArgs.Completed` event on the `e` parameter will not be raised and the `e` object passed as a parameter may be examined immediately after the method call returns to retrieve the result of the operation.</returns>
  public bool SendAsync(SocketAsyncEventArgs e);

  /// <summary>Sends data on a connected socket.</summary>
  /// <param name="buffer">The buffer for the data to send.</param>
  /// <param name="socketFlags">A bitwise combination of SocketFlags values that will be used when sending the data.</param>
  /// <param name="cancellationToken">A cancellation token that can be used to cancel the asynchronous operation.</param>
  /// <exception cref="T:System.Net.Sockets.SocketException">An error occurred when attempting to access the socket.</exception>
  /// <exception cref="T:System.ObjectDisposedException">The `System.Net.Sockets.Socket` has been closed.</exception>
  /// <exception cref="T:System.OperationCanceledException">The cancellation token was canceled. This exception is stored into the returned task.</exception>
  /// <returns>An asynchronous task that completes with the number of bytes sent.</returns>
  public ValueTask<int> SendAsync(ReadOnlyMemory<byte> buffer, SocketFlags socketFlags, CancellationToken cancellationToken = default);

  /// <summary>Sends data on a connected socket.</summary>
  /// <param name="buffer">The buffer for the data to send.</param>
  /// <param name="cancellationToken">A cancellation token that can be used to cancel the asynchronous operation.</param>
  /// <exception cref="T:System.OperationCanceledException">The cancellation token was canceled. This exception is stored into the returned task.</exception>
  /// <returns>An asynchronous task that completes with the number of bytes sent.</returns>
  public ValueTask<int> SendAsync(ReadOnlyMemory<byte> buffer, CancellationToken cancellationToken = default);

  /// <summary>Sends the file `fileName` to a connected `System.Net.Sockets.Socket` object with the `System.Net.Sockets.TransmitFileOptions.UseDefaultWorkerThread` transmit flag.</summary>
  /// <param name="fileName">A `System.String` that contains the path and name of the file to be sent. This parameter can be `null`.</param>
  /// <exception cref="T:System.NotSupportedException">The socket is not connected to a remote host.</exception>
  /// <exception cref="T:System.ObjectDisposedException">The `System.Net.Sockets.Socket` object has been closed.</exception>
  /// <exception cref="T:System.InvalidOperationException">The `System.Net.Sockets.Socket` object is not in blocking mode and cannot accept this synchronous call.</exception>
  /// <exception cref="T:System.IO.FileNotFoundException">The file `fileName` was not found.</exception>
  /// <exception cref="T:System.Net.Sockets.SocketException">An error occurred when attempting to access the socket.</exception>
  public void SendFile(string fileName);

  /// <summary>Sends the file `fileName` and buffers of data to a connected `System.Net.Sockets.Socket` object using the specified `System.Net.Sockets.TransmitFileOptions` value.</summary>
  /// <param name="fileName">The path and name of the file to be sent. This parameter can be `null`.</param>
  /// <param name="preBuffer">The data to be sent before the file is sent. This parameter can be `null`.</param>
  /// <param name="postBuffer">The data to be sent after the file is sent. This parameter can be `null`.</param>
  /// <param name="flags">A bitwise combination of the enumeration values that specifies how the file is transferred.</param>
  /// <exception cref="T:System.NotSupportedException">The operating system is not Windows NT or later. -or- The socket is not connected to a remote host.</exception>
  /// <exception cref="T:System.ObjectDisposedException">The `System.Net.Sockets.Socket` object has been closed.</exception>
  /// <exception cref="T:System.InvalidOperationException">The `System.Net.Sockets.Socket` object is not in blocking mode and cannot accept this synchronous call.</exception>
  /// <exception cref="T:System.IO.FileNotFoundException">The file `fileName` was not found.</exception>
  /// <exception cref="T:System.Net.Sockets.SocketException">An error occurred when attempting to access the socket.</exception>
  public void SendFile(string fileName, byte[] preBuffer, byte[] postBuffer, TransmitFileOptions flags);

  /// <summary>Sends the file `fileName` and buffers of data to a connected `System.Net.Sockets.Socket` object using the specified `System.Net.Sockets.TransmitFileOptions` value.</summary>
  /// <param name="fileName">A `System.String` that contains the path and name of the file to be sent. This parameter can be `null`.</param>
  /// <param name="preBuffer">A `System.ReadOnlySpan` that contains data to be sent before the file is sent. This buffer can be empty.</param>
  /// <param name="postBuffer">A `System.ReadOnlySpan` that contains data to be sent after the file is sent. This buffer can be empty.</param>
  /// <param name="flags">One or more of `System.Net.Sockets.TransmitFileOptions` values.</param>
  /// <exception cref="T:System.ObjectDisposedException">The `System.Net.Sockets.Socket` object has been closed.</exception>
  /// <exception cref="T:System.NotSupportedException">The `System.Net.Sockets.Socket` object is not connected to a remote host.</exception>
  /// <exception cref="T:System.InvalidOperationException">The `System.Net.Sockets.Socket` object is not in blocking mode and cannot accept this synchronous call.</exception>
  /// <exception cref="T:System.IO.FileNotFoundException">The file `fileName` was not found.</exception>
  /// <exception cref="T:System.Net.Sockets.SocketException">An error occurred when attempting to access the socket.</exception>
  public void SendFile(string fileName, ReadOnlySpan<byte> preBuffer, ReadOnlySpan<byte> postBuffer, TransmitFileOptions flags);

  /// <summary>Sends the file `fileName` and buffers of data to a connected `System.Net.Sockets.Socket` object using the specified `System.Net.Sockets.TransmitFileOptions` value.</summary>
  /// <param name="fileName">A `System.String` that contains the path and name of the file to be sent. This parameter can be `null`.</param>
  /// <param name="preBuffer">A `System.Byte` array that contains data to be sent before the file is sent. This parameter can be `null`.</param>
  /// <param name="postBuffer">A `System.Byte` array that contains data to be sent after the file is sent. This parameter can be `null`.</param>
  /// <param name="flags">One or more of `System.Net.Sockets.TransmitFileOptions` values.</param>
  /// <param name="cancellationToken">A cancellation token that can be used to cancel the asynchronous operation.</param>
  /// <exception cref="T:System.ObjectDisposedException">The `System.Net.Sockets.Socket` object has been closed.</exception>
  /// <exception cref="T:System.NotSupportedException">The `System.Net.Sockets.Socket` object is not connected to a remote host.</exception>
  /// <exception cref="T:System.IO.FileNotFoundException">The file `fileName` was not found.</exception>
  /// <exception cref="T:System.Net.Sockets.SocketException">An error occurred when attempting to access the socket.</exception>
  /// <exception cref="T:System.OperationCanceledException">The cancellation token was canceled. This exception is stored into the returned task.</exception>
  /// <returns>A value task that represents the asynchronous send file operation.</returns>
  public ValueTask SendFileAsync(string fileName, ReadOnlyMemory<byte> preBuffer, ReadOnlyMemory<byte> postBuffer, TransmitFileOptions flags, CancellationToken cancellationToken = default);

  /// <summary>Sends the file `fileName` to a connected `System.Net.Sockets.Socket` object.</summary>
  /// <param name="fileName">A `System.String` that contains the path and name of the file to be sent. This parameter can be `null`.</param>
  /// <param name="cancellationToken">A cancellation token that can be used to cancel the asynchronous operation.</param>
  /// <exception cref="T:System.ObjectDisposedException">The `System.Net.Sockets.Socket` object has been closed.</exception>
  /// <exception cref="T:System.NotSupportedException">The `System.Net.Sockets.Socket` object is not connected to a remote host.</exception>
  /// <exception cref="T:System.IO.FileNotFoundException">The file `fileName` was not found.</exception>
  /// <exception cref="T:System.Net.Sockets.SocketException">An error occurred when attempting to access the socket.</exception>
  /// <exception cref="T:System.OperationCanceledException">The cancellation token was canceled. This exception is stored into the returned task.</exception>
  /// <returns>A value task that represents the asynchronous send file operation.</returns>
  public ValueTask SendFileAsync(string fileName, CancellationToken cancellationToken = default);

  /// <summary>Sends a collection of files or in memory data buffers asynchronously to a connected `System.Net.Sockets.Socket` object.</summary>
  /// <param name="e">The `System.Net.Sockets.SocketAsyncEventArgs` object to use for this asynchronous socket operation.</param>
  /// <exception cref="T:System.IO.FileNotFoundException">The file specified in the `System.Net.Sockets.SendPacketsElement.FilePath` property was not found.</exception>
  /// <exception cref="T:System.InvalidOperationException">A socket operation was already in progress using the `System.Net.Sockets.SocketAsyncEventArgs` object specified in the `e` parameter.</exception>
  /// <exception cref="T:System.NotSupportedException">The `System.Net.Sockets.Socket` is not connected to a remote host.</exception>
  /// <exception cref="T:System.ObjectDisposedException">The `System.Net.Sockets.Socket` has been closed.</exception>
  /// <exception cref="T:System.Net.Sockets.SocketException">A connectionless `System.Net.Sockets.Socket` is being used and the file being sent exceeds the maximum packet size of the underlying transport.</exception>
  /// <returns>`true` if the I/O operation is pending. The `System.Net.Sockets.SocketAsyncEventArgs.Completed` event on the `e` parameter will be raised upon completion of the operation. `false` if the I/O operation completed synchronously. In this case, The `System.Net.Sockets.SocketAsyncEventArgs.Completed` event on the `e` parameter will not be raised and the `e` object passed as a parameter may be examined immediately after the method call returns to retrieve the result of the operation.</returns>
  public bool SendPacketsAsync(SocketAsyncEventArgs e);

  /// <summary>Sends the specified number of bytes of data to the specified endpoint, starting at the specified location in the buffer, and using the specified `System.Net.Sockets.SocketFlags`.</summary>
  /// <param name="buffer">An array of type `System.Byte` that contains the data to be sent.</param>
  /// <param name="offset">The position in the data buffer at which to begin sending data.</param>
  /// <param name="size">The number of bytes to send.</param>
  /// <param name="socketFlags">A bitwise combination of the `System.Net.Sockets.SocketFlags` values.</param>
  /// <param name="remoteEP">The `System.Net.EndPoint` that represents the destination location for the data.</param>
  /// <exception cref="T:System.ArgumentNullException">`buffer` is `null`. -or- `remoteEP` is `null`.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`offset` is less than 0. -or- `offset` is greater than the length of `buffer`. -or- `size` is less than 0. -or- `size` is greater than the length of `buffer` minus the value of the `offset` parameter.</exception>
  /// <exception cref="T:System.Net.Sockets.SocketException">`socketFlags` is not a valid combination of values. -or- An operating system error occurs while accessing the `System.Net.Sockets.Socket`.</exception>
  /// <exception cref="T:System.ObjectDisposedException">The `System.Net.Sockets.Socket` has been closed.</exception>
  /// <exception cref="T:System.Security.SecurityException">A caller in the call stack does not have the required permissions.</exception>
  /// <returns>The number of bytes sent.</returns>
  public int SendTo(byte[] buffer, int offset, int size, SocketFlags socketFlags, EndPoint remoteEP);

  /// <summary>Sends the specified number of bytes of data to the specified endpoint using the specified `System.Net.Sockets.SocketFlags`.</summary>
  /// <param name="buffer">An array of type `System.Byte` that contains the data to be sent.</param>
  /// <param name="size">The number of bytes to send.</param>
  /// <param name="socketFlags">A bitwise combination of the `System.Net.Sockets.SocketFlags` values.</param>
  /// <param name="remoteEP">The `System.Net.EndPoint` that represents the destination location for the data.</param>
  /// <exception cref="T:System.ArgumentNullException">`buffer` is `null`. -or- `remoteEP` is `null`.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">The specified `size` exceeds the size of `buffer`.</exception>
  /// <exception cref="T:System.Net.Sockets.SocketException">An error occurred when attempting to access the socket.</exception>
  /// <exception cref="T:System.ObjectDisposedException">The `System.Net.Sockets.Socket` has been closed.</exception>
  /// <returns>The number of bytes sent.</returns>
  public int SendTo(byte[] buffer, int size, SocketFlags socketFlags, EndPoint remoteEP);

  /// <summary>Sends data to the specified endpoint.</summary>
  /// <param name="buffer">An array of type `System.Byte` that contains the data to be sent.</param>
  /// <param name="remoteEP">The `System.Net.EndPoint` that represents the destination for the data.</param>
  /// <exception cref="T:System.ArgumentNullException">`buffer` is `null`. -or- `remoteEP` is `null`.</exception>
  /// <exception cref="T:System.Net.Sockets.SocketException">An error occurred when attempting to access the socket.</exception>
  /// <exception cref="T:System.ObjectDisposedException">The `System.Net.Sockets.Socket` has been closed.</exception>
  /// <returns>The number of bytes sent.</returns>
  public int SendTo(byte[] buffer, EndPoint remoteEP);

  /// <summary>Sends data to a specific endpoint using the specified `System.Net.Sockets.SocketFlags`.</summary>
  /// <param name="buffer">An array of type `System.Byte` that contains the data to be sent.</param>
  /// <param name="socketFlags">A bitwise combination of the `System.Net.Sockets.SocketFlags` values.</param>
  /// <param name="remoteEP">The `System.Net.EndPoint` that represents the destination location for the data.</param>
  /// <exception cref="T:System.ArgumentNullException">`buffer` is `null`. -or- `remoteEP` is `null`.</exception>
  /// <exception cref="T:System.Net.Sockets.SocketException">An error occurred when attempting to access the socket.</exception>
  /// <exception cref="T:System.ObjectDisposedException">The `System.Net.Sockets.Socket` has been closed.</exception>
  /// <returns>The number of bytes sent.</returns>
  public int SendTo(byte[] buffer, SocketFlags socketFlags, EndPoint remoteEP);

  /// <summary>Sends data to the specified endpoint.</summary>
  /// <param name="buffer">A span of bytes that contains the data to be sent.</param>
  /// <param name="remoteEP">The `System.Net.EndPoint` that represents the destination for the data.</param>
  /// <exception cref="T:System.ArgumentNullException">`remoteEP` is `null`.</exception>
  /// <exception cref="T:System.Net.Sockets.SocketException">An error occurred when attempting to access the socket.</exception>
  /// <exception cref="T:System.ObjectDisposedException">The `System.Net.Sockets.Socket` has been closed.</exception>
  /// <returns>The number of bytes sent.</returns>
  public int SendTo(ReadOnlySpan<byte> buffer, EndPoint remoteEP);

  /// <summary>Sends data to a specific endpoint using the specified `System.Net.Sockets.SocketFlags`.</summary>
  /// <param name="buffer">A span of bytes that contains the data to be sent.</param>
  /// <param name="socketFlags">A bitwise combination of the `System.Net.Sockets.SocketFlags` values.</param>
  /// <param name="remoteEP">The `System.Net.EndPoint` that represents the destination for the data.</param>
  /// <exception cref="T:System.ArgumentNullException">`remoteEP` is `null`.</exception>
  /// <exception cref="T:System.Net.Sockets.SocketException">An error occurred when attempting to access the socket.</exception>
  /// <exception cref="T:System.ObjectDisposedException">The `System.Net.Sockets.Socket` has been closed.</exception>
  /// <returns>The number of bytes sent.</returns>
  public int SendTo(ReadOnlySpan<byte> buffer, SocketFlags socketFlags, EndPoint remoteEP);

  /// <summary>Sends data to a specific endpoint using the specified `System.Net.Sockets.SocketFlags`.</summary>
  /// <param name="buffer">A span of bytes that contains the data to be sent.</param>
  /// <param name="socketFlags">A bitwise combination of the `System.Net.Sockets.SocketFlags` values that will be used when sending the data.</param>
  /// <param name="socketAddress">The `System.Net.SocketAddress` that represents the destination for the data.</param>
  /// <exception cref="T:System.ArgumentNullException">`socketAddress` is `null`.</exception>
  /// <exception cref="T:System.Net.Sockets.SocketException">An error occurred when attempting to access the socket.</exception>
  /// <exception cref="T:System.ObjectDisposedException">The `System.Net.Sockets.Socket` has been closed.</exception>
  /// <returns>The number of bytes sent.</returns>
  public int SendTo(ReadOnlySpan<byte> buffer, SocketFlags socketFlags, SocketAddress socketAddress);

  /// <summary>Sends data to the specified remote host.</summary>
  /// <param name="buffer">The buffer for the data to send.</param>
  /// <param name="remoteEP">The remote host to which to send the data.</param>
  /// <exception cref="T:System.ArgumentNullException">`remoteEP` is `null`.</exception>
  /// <exception cref="T:System.Net.Sockets.SocketException">An error occurred when attempting to access the socket.</exception>
  /// <exception cref="T:System.ObjectDisposedException">The `System.Net.Sockets.Socket` has been closed.</exception>
  /// <returns>An asynchronous task that completes with the number of bytes sent.</returns>
  public Task<int> SendToAsync(ArraySegment<byte> buffer, EndPoint remoteEP);

  /// <summary>Sends data to the specified remote host.</summary>
  /// <param name="buffer">The buffer for the data to send.</param>
  /// <param name="socketFlags">A bitwise combination of SocketFlags values that will be used when sending the data.</param>
  /// <param name="remoteEP">The remote host to which to send the data.</param>
  /// <exception cref="T:System.ArgumentNullException">`remoteEP` is `null`.</exception>
  /// <exception cref="T:System.Net.Sockets.SocketException">An error occurred when attempting to access the socket.</exception>
  /// <exception cref="T:System.ObjectDisposedException">The `System.Net.Sockets.Socket` has been closed.</exception>
  /// <returns>An asynchronous task that completes with the number of bytes sent.</returns>
  public Task<int> SendToAsync(ArraySegment<byte> buffer, SocketFlags socketFlags, EndPoint remoteEP);

  /// <summary>Sends data asynchronously to a specific remote host.</summary>
  /// <param name="e">The `System.Net.Sockets.SocketAsyncEventArgs` object to use for this asynchronous socket operation.</param>
  /// <exception cref="T:System.ArgumentNullException">The `System.Net.Sockets.SocketAsyncEventArgs.RemoteEndPoint` cannot be null.</exception>
  /// <exception cref="T:System.InvalidOperationException">A socket operation was already in progress using the `System.Net.Sockets.SocketAsyncEventArgs` object specified in the `e` parameter.</exception>
  /// <exception cref="T:System.ObjectDisposedException">The `System.Net.Sockets.Socket` has been closed.</exception>
  /// <exception cref="T:System.Net.Sockets.SocketException">The protocol specified is connection-oriented, but the `System.Net.Sockets.Socket` is not yet connected.</exception>
  /// <returns>`true` if the I/O operation is pending. The `System.Net.Sockets.SocketAsyncEventArgs.Completed` event on the `e` parameter will be raised upon completion of the operation. `false` if the I/O operation completed synchronously. In this case, The `System.Net.Sockets.SocketAsyncEventArgs.Completed` event on the `e` parameter will not be raised and the `e` object passed as a parameter may be examined immediately after the method call returns to retrieve the result of the operation.</returns>
  public bool SendToAsync(SocketAsyncEventArgs e);

  /// <summary>Sends data to the specified remote host.</summary>
  /// <param name="buffer">The buffer for the data to send.</param>
  /// <param name="remoteEP">The remote host to which to send the data.</param>
  /// <param name="cancellationToken">A cancellation token that can be used to cancel the asynchronous operation.</param>
  /// <exception cref="T:System.ArgumentNullException">`remoteEP` is `null`.</exception>
  /// <exception cref="T:System.Net.Sockets.SocketException">An error occurred when attempting to access the socket.</exception>
  /// <exception cref="T:System.ObjectDisposedException">The `System.Net.Sockets.Socket` has been closed.</exception>
  /// <exception cref="T:System.OperationCanceledException">The cancellation token was canceled. This exception is stored into the returned task.</exception>
  /// <returns>An asynchronous task that completes with the number of bytes sent.</returns>
  public ValueTask<int> SendToAsync(ReadOnlyMemory<byte> buffer, EndPoint remoteEP, CancellationToken cancellationToken = default);

  /// <summary>Sends data to the specified remote host.</summary>
  /// <param name="buffer">The buffer for the data to send.</param>
  /// <param name="socketFlags">A bitwise combination of SocketFlags values that will be used when sending the data.</param>
  /// <param name="remoteEP">The remote host to which to send the data.</param>
  /// <param name="cancellationToken">A cancellation token that can be used to cancel the asynchronous operation.</param>
  /// <exception cref="T:System.ArgumentNullException">`remoteEP` is `null`.</exception>
  /// <exception cref="T:System.Net.Sockets.SocketException">An error occurred when attempting to access the socket.</exception>
  /// <exception cref="T:System.ObjectDisposedException">The `System.Net.Sockets.Socket` has been closed.</exception>
  /// <exception cref="T:System.OperationCanceledException">The cancellation token was canceled. This exception is stored into the returned task.</exception>
  /// <returns>An asynchronous task that completes with the number of bytes sent.</returns>
  public ValueTask<int> SendToAsync(ReadOnlyMemory<byte> buffer, SocketFlags socketFlags, EndPoint remoteEP, CancellationToken cancellationToken = default);

  /// <summary>Sends data to a specific endpoint using the specified `System.Net.Sockets.SocketFlags`.</summary>
  /// <param name="buffer">The buffer for the data to send.</param>
  /// <param name="socketFlags">A bitwise combination of `System.Net.Sockets.SocketFlags` values that will be used when sending the data.</param>
  /// <param name="socketAddress">The `System.Net.SocketAddress` that represents the destination for the data.</param>
  /// <param name="cancellationToken">A cancellation token that can be used to cancel the asynchronous operation.</param>
  /// <exception cref="T:System.ArgumentNullException">`socketAddress` is `null`.</exception>
  /// <exception cref="T:System.Net.Sockets.SocketException">An error occurred when attempting to access the socket.</exception>
  /// <exception cref="T:System.ObjectDisposedException">The `System.Net.Sockets.Socket` has been closed.</exception>
  /// <exception cref="T:System.OperationCanceledException">The cancellation token was canceled. This exception is stored into the returned task.</exception>
  /// <returns>An asynchronous task that completes with the number of bytes sent.</returns>
  public ValueTask<int> SendToAsync(ReadOnlyMemory<byte> buffer, SocketFlags socketFlags, SocketAddress socketAddress, CancellationToken cancellationToken = default);

  /// <summary>Sets the IP protection level on a socket.</summary>
  /// <param name="level">The IP protection level to set on this socket.</param>
  /// <exception cref="T:System.ArgumentException">The `level` argument is set to `System.Net.Sockets.IPProtectionLevel.Unspecified`.</exception>
  /// <exception cref="T:System.NotSupportedException">The socket is not in the `System.Net.Sockets.AddressFamily.InterNetworkV6` or `System.Net.Sockets.AddressFamily.InterNetwork` address families.</exception>
  public void SetIPProtectionLevel(IPProtectionLevel level);

  /// <summary>Sets a socket option value using platform-specific level and name identifiers.</summary>
  /// <param name="optionLevel">The platform-defined option level.</param>
  /// <param name="optionName">The platform-defined option name.</param>
  /// <param name="optionValue">The value to which the option should be set.</param>
  /// <exception cref="T:System.ObjectDisposedException">The `System.Net.Sockets.Socket` has been closed.</exception>
  /// <exception cref="T:System.Net.Sockets.SocketException">An error occurred when attempting to access the socket.</exception>
  public void SetRawSocketOption(int optionLevel, int optionName, ReadOnlySpan<byte> optionValue);

  /// <summary>Sets the specified `System.Net.Sockets.Socket` option to the specified `System.Boolean` value.</summary>
  /// <param name="optionLevel">One of the `System.Net.Sockets.SocketOptionLevel` values.</param>
  /// <param name="optionName">One of the `System.Net.Sockets.SocketOptionName` values.</param>
  /// <param name="optionValue">The value of the option, represented as a `System.Boolean`.</param>
  /// <exception cref="T:System.ObjectDisposedException">The `System.Net.Sockets.Socket` object has been closed.</exception>
  /// <exception cref="T:System.Net.Sockets.SocketException">An error occurred when attempting to access the socket.</exception>
  public void SetSocketOption(SocketOptionLevel optionLevel, SocketOptionName optionName, bool optionValue);

  /// <summary>Sets the specified `System.Net.Sockets.Socket` option to the specified value, represented as a byte array.</summary>
  /// <param name="optionLevel">One of the `System.Net.Sockets.SocketOptionLevel` values.</param>
  /// <param name="optionName">One of the `System.Net.Sockets.SocketOptionName` values.</param>
  /// <param name="optionValue">An array of type `System.Byte` that represents the value of the option.</param>
  /// <exception cref="T:System.Net.Sockets.SocketException">An error occurred when attempting to access the socket.</exception>
  /// <exception cref="T:System.ObjectDisposedException">The `System.Net.Sockets.Socket` has been closed.</exception>
  public void SetSocketOption(SocketOptionLevel optionLevel, SocketOptionName optionName, byte[] optionValue);

  /// <summary>Sets the specified `System.Net.Sockets.Socket` option to the specified integer value.</summary>
  /// <param name="optionLevel">One of the `System.Net.Sockets.SocketOptionLevel` values.</param>
  /// <param name="optionName">One of the `System.Net.Sockets.SocketOptionName` values.</param>
  /// <param name="optionValue">A value of the option.</param>
  /// <exception cref="T:System.Net.Sockets.SocketException">An error occurred when attempting to access the socket.</exception>
  /// <exception cref="T:System.ObjectDisposedException">The `System.Net.Sockets.Socket` has been closed.</exception>
  public void SetSocketOption(SocketOptionLevel optionLevel, SocketOptionName optionName, int optionValue);

  /// <summary>Sets the specified `System.Net.Sockets.Socket` option to the specified value, represented as an object.</summary>
  /// <param name="optionLevel">One of the `System.Net.Sockets.SocketOptionLevel` values.</param>
  /// <param name="optionName">One of the `System.Net.Sockets.SocketOptionName` values.</param>
  /// <param name="optionValue">A `System.Net.Sockets.LingerOption` or `System.Net.Sockets.MulticastOption` that contains the value of the option.</param>
  /// <exception cref="T:System.ArgumentNullException">`optionValue` is `null`.</exception>
  /// <exception cref="T:System.Net.Sockets.SocketException">An error occurred when attempting to access the socket.</exception>
  /// <exception cref="T:System.ObjectDisposedException">The `System.Net.Sockets.Socket` has been closed.</exception>
  public void SetSocketOption(SocketOptionLevel optionLevel, SocketOptionName optionName, object optionValue);

  /// <summary>Disables sends and receives on a `System.Net.Sockets.Socket`.</summary>
  /// <param name="how">One of the `System.Net.Sockets.SocketShutdown` values that specifies the operation that will no longer be allowed.</param>
  /// <exception cref="T:System.Net.Sockets.SocketException">An error occurred when attempting to access the socket.</exception>
  /// <exception cref="T:System.ObjectDisposedException">The `System.Net.Sockets.Socket` has been closed.</exception>
  public void Shutdown(SocketShutdown how);
}

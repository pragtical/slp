using System.Net.Sockets;

/// <summary>Provides User Datagram Protocol (UDP) network services.</summary>
public class UdpClient {

  /// <summary>Gets the amount of data received from the network that is available to read.</summary>
  /// <exception cref="T:System.Net.Sockets.SocketException">An error occurred while attempting to access the socket.</exception>
  /// <exception cref="T:System.ObjectDisposedException">The `System.Net.Sockets.Socket` has been closed.</exception>
  /// <returns>The number of bytes of data received from the network.</returns>
  public int Available { get; }

  /// <summary>Gets or sets the underlying network `System.Net.Sockets.Socket`.</summary>
  /// <returns>The underlying Network `System.Net.Sockets.Socket`.</returns>
  public Socket Client { get; set; }

  /// <summary>Gets or sets a `System.Boolean` value that specifies whether the `System.Net.Sockets.UdpClient` allows Internet Protocol (IP) datagrams to be fragmented.</summary>
  /// <exception cref="T:System.NotSupportedException">This property can be set only for sockets that use the `System.Net.Sockets.AddressFamily.InterNetwork` flag or the `System.Net.Sockets.AddressFamily.InterNetworkV6` flag.</exception>
  /// <returns>`true` if the `System.Net.Sockets.UdpClient` doesn't allow datagram fragmentation; otherwise, `false`. The default is `true`.</returns>
  public bool DontFragment { get; set; }

  /// <summary>Gets or sets a `System.Boolean` value that specifies whether the `System.Net.Sockets.UdpClient` may send broadcast packets.</summary>
  /// <returns>`true` if the `System.Net.Sockets.UdpClient` allows sending broadcast packets; otherwise, `false`. The default is `false`.</returns>
  public bool EnableBroadcast { get; set; }

  /// <summary>Gets or sets a `System.Boolean` value that specifies whether the `System.Net.Sockets.UdpClient` allows only one client to use a port.</summary>
  /// <exception cref="T:System.Net.Sockets.SocketException">An error occurred when attempting to access the underlying socket.</exception>
  /// <exception cref="T:System.ObjectDisposedException">The underlying `System.Net.Sockets.Socket` has been closed.</exception>
  /// <returns>`true` if the `System.Net.Sockets.UdpClient` allows only one client to use a specific port; otherwise, `false`. The default is `true` for Windows Server 2003 and Windows XP Service Pack 2 and later, and `false` for all other versions.</returns>
  public bool ExclusiveAddressUse { get; set; }

  /// <summary>Gets or sets a `System.Boolean` value that specifies whether outgoing multicast packets are delivered to the sending application.</summary>
  /// <returns>`true` if the `System.Net.Sockets.UdpClient` receives outgoing multicast packets; otherwise, `false`.</returns>
  public bool MulticastLoopback { get; set; }

  /// <summary>Gets or sets a value that specifies the Time to Live (TTL) value of Internet Protocol (IP) packets sent by the `System.Net.Sockets.UdpClient`.</summary>
  /// <returns>The TTL value.</returns>
  public short Ttl { get; set; }

  /// <summary>Initializes a new instance of the `System.Net.Sockets.UdpClient` class.</summary>
  /// <exception cref="T:System.Net.Sockets.SocketException">An error occurred when accessing the socket.</exception>
  public UdpClient();

  /// <summary>Initializes a new instance of the `System.Net.Sockets.UdpClient` class and binds it to the local port number provided.</summary>
  /// <param name="port">The local port number from which you intend to communicate.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">The `port` parameter is greater than `System.Net.IPEndPoint.MaxPort` or less than `System.Net.IPEndPoint.MinPort`.</exception>
  /// <exception cref="T:System.Net.Sockets.SocketException">An error occurred when accessing the socket.</exception>
  public UdpClient(int port);

  /// <summary>Initializes a new instance of the `System.Net.Sockets.UdpClient` class and binds it to the local port number provided.</summary>
  /// <param name="port">The port on which to listen for incoming connection attempts.</param>
  /// <param name="family">One of the `System.Net.Sockets.AddressFamily` values that specifies the addressing scheme of the socket.</param>
  /// <exception cref="T:System.ArgumentException">`family` is not `System.Net.Sockets.AddressFamily.InterNetwork` or `System.Net.Sockets.AddressFamily.InterNetworkV6`.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`port` is greater than `System.Net.IPEndPoint.MaxPort` or less than `System.Net.IPEndPoint.MinPort`.</exception>
  /// <exception cref="T:System.Net.Sockets.SocketException">An error occurred when accessing the socket.</exception>
  public UdpClient(int port, AddressFamily family);

  /// <summary>Initializes a new instance of the `System.Net.Sockets.UdpClient` class and binds it to the specified local endpoint.</summary>
  /// <param name="localEP">An `System.Net.IPEndPoint` that represents the local endpoint to which you bind the UDP connection.</param>
  /// <exception cref="T:System.ArgumentNullException">`localEP` is `null`.</exception>
  /// <exception cref="T:System.Net.Sockets.SocketException">An error occurred when accessing the socket.</exception>
  public UdpClient(IPEndPoint localEP);

  /// <summary>Initializes a new instance of the `System.Net.Sockets.UdpClient` class.</summary>
  /// <param name="family">One of the `System.Net.Sockets.AddressFamily` values that specifies the addressing scheme of the socket.</param>
  /// <exception cref="T:System.ArgumentException">`family` is not `System.Net.Sockets.AddressFamily.InterNetwork` or `System.Net.Sockets.AddressFamily.InterNetworkV6`.</exception>
  /// <exception cref="T:System.Net.Sockets.SocketException">An error occurred when accessing the socket.</exception>
  public UdpClient(AddressFamily family);

  /// <summary>Initializes a new instance of the `System.Net.Sockets.UdpClient` class and establishes a default remote host.</summary>
  /// <param name="hostname">The name of the remote DNS host to which you intend to connect.</param>
  /// <param name="port">The remote port number to which you intend to connect.</param>
  /// <exception cref="T:System.ArgumentNullException">`hostname` is `null`.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`port` is not between `System.Net.IPEndPoint.MinPort` and `System.Net.IPEndPoint.MaxPort`.</exception>
  /// <exception cref="T:System.Net.Sockets.SocketException">An error occurred when accessing the socket.</exception>
  public UdpClient(string hostname, int port);

  /// <summary>Enables or disables Network Address Translation (NAT) traversal on a `System.Net.Sockets.UdpClient` instance.</summary>
  /// <param name="allowed">A Boolean value that specifies whether to enable or disable NAT traversal.</param>
  public void AllowNatTraversal(bool allowed);

  /// <summary>Receives a datagram from a remote host asynchronously.</summary>
  /// <param name="requestCallback">An `System.AsyncCallback` delegate that references the method to invoke when the operation is complete.</param>
  /// <param name="state">A user-defined object that contains information about the receive operation. This object is passed to the `requestCallback` delegate when the operation is complete.</param>
  /// <returns>An `System.IAsyncResult` object that references the asynchronous receive.</returns>
  public IAsyncResult BeginReceive(AsyncCallback requestCallback, object state);

  /// <summary>Sends a datagram to a remote host asynchronously. The destination was specified previously by a call to `erload:System.Net.Sockets.UdpClient.Connect`.</summary>
  /// <param name="datagram">A `System.Byte` array that contains the data to be sent.</param>
  /// <param name="bytes">The number of bytes to send.</param>
  /// <param name="requestCallback">An `System.AsyncCallback` delegate that references the method to invoke when the operation is complete.</param>
  /// <param name="state">A user-defined object that contains information about the send operation. This object is passed to the `requestCallback` delegate when the operation is complete.</param>
  /// <returns>An `System.IAsyncResult` object that references the asynchronous send.</returns>
  public IAsyncResult BeginSend(byte[] datagram, int bytes, AsyncCallback requestCallback, object state);

  /// <summary>Sends a datagram to a destination asynchronously. The destination is specified by a `System.Net.EndPoint`.</summary>
  /// <param name="datagram">A `System.Byte` array that contains the data to be sent.</param>
  /// <param name="bytes">The number of bytes to send.</param>
  /// <param name="endPoint">The `System.Net.EndPoint` that represents the destination for the data.</param>
  /// <param name="requestCallback">An `System.AsyncCallback` delegate that references the method to invoke when the operation is complete.</param>
  /// <param name="state">A user-defined object that contains information about the send operation. This object is passed to the `requestCallback` delegate when the operation is complete.</param>
  /// <returns>An `System.IAsyncResult` object that references the asynchronous send.</returns>
  public IAsyncResult BeginSend(byte[] datagram, int bytes, IPEndPoint endPoint, AsyncCallback requestCallback, object state);

  /// <summary>Sends a datagram to a destination asynchronously. The destination is specified by the host name and port number.</summary>
  /// <param name="datagram">A `System.Byte` array that contains the data to be sent.</param>
  /// <param name="bytes">The number of bytes to send.</param>
  /// <param name="hostname">The destination host.</param>
  /// <param name="port">The destination port number.</param>
  /// <param name="requestCallback">An `System.AsyncCallback` delegate that references the method to invoke when the operation is complete.</param>
  /// <param name="state">A user-defined object that contains information about the send operation. This object is passed to the `requestCallback` delegate when the operation is complete.</param>
  /// <returns>An `System.IAsyncResult` object that references the asynchronous send.</returns>
  public IAsyncResult BeginSend(byte[] datagram, int bytes, string hostname, int port, AsyncCallback requestCallback, object state);

  /// <summary>Closes the UDP connection.</summary>
  /// <exception cref="T:System.Net.Sockets.SocketException">An error occurred when accessing the socket.</exception>
  public void Close();

  /// <summary>Establishes a default remote host using the specified IP address and port number.</summary>
  /// <param name="addr">The `System.Net.IPAddress` of the remote host to which you intend to send data.</param>
  /// <param name="port">The port number to which you intend send data.</param>
  /// <exception cref="T:System.ObjectDisposedException">`System.Net.Sockets.UdpClient` is closed.</exception>
  /// <exception cref="T:System.ArgumentNullException">`addr` is `null`.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`port` is not between `System.Net.IPEndPoint.MinPort` and `System.Net.IPEndPoint.MaxPort`.</exception>
  /// <exception cref="T:System.Net.Sockets.SocketException">An error occurred when accessing the socket.</exception>
  public void Connect(IPAddress addr, int port);

  /// <summary>Establishes a default remote host using the specified network endpoint.</summary>
  /// <param name="endPoint">An `System.Net.IPEndPoint` that specifies the network endpoint to which you intend to send data.</param>
  /// <exception cref="T:System.Net.Sockets.SocketException">An error occurred when accessing the socket.</exception>
  /// <exception cref="T:System.ArgumentNullException">`endPoint` is `null`.</exception>
  /// <exception cref="T:System.ObjectDisposedException">The `System.Net.Sockets.UdpClient` is closed.</exception>
  public void Connect(IPEndPoint endPoint);

  /// <summary>Establishes a default remote host using the specified host name and port number.</summary>
  /// <param name="hostname">The DNS name of the remote host to which you intend send data.</param>
  /// <param name="port">The port number on the remote host to which you intend to send data.</param>
  /// <exception cref="T:System.ObjectDisposedException">The `System.Net.Sockets.UdpClient` is closed.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`port` is not between `System.Net.IPEndPoint.MinPort` and `System.Net.IPEndPoint.MaxPort`.</exception>
  /// <exception cref="T:System.Net.Sockets.SocketException">An error occurred when accessing the socket.</exception>
  public void Connect(string hostname, int port);

  /// <summary>Releases the managed and unmanaged resources used by the `System.Net.Sockets.UdpClient`.</summary>
  public void Dispose();

  /// <summary>Leaves a multicast group.</summary>
  /// <param name="multicastAddr">The `System.Net.IPAddress` of the multicast group to leave.</param>
  /// <exception cref="T:System.ObjectDisposedException">The underlying `System.Net.Sockets.Socket` has been closed.</exception>
  /// <exception cref="T:System.Net.Sockets.SocketException">An error occurred when accessing the socket.</exception>
  /// <exception cref="T:System.ArgumentException">The IP address is not compatible with the `System.Net.Sockets.AddressFamily` value that defines the addressing scheme of the socket.</exception>
  /// <exception cref="T:System.ArgumentNullException">`multicastAddr` is `null`.</exception>
  public void DropMulticastGroup(IPAddress multicastAddr);

  /// <summary>Leaves a multicast group.</summary>
  /// <param name="multicastAddr">The `System.Net.IPAddress` of the multicast group to leave.</param>
  /// <param name="ifindex">The local address of the multicast group to leave.</param>
  /// <exception cref="T:System.ObjectDisposedException">The underlying `System.Net.Sockets.Socket` has been closed.</exception>
  /// <exception cref="T:System.Net.Sockets.SocketException">An error occurred when accessing the socket.</exception>
  /// <exception cref="T:System.ArgumentException">The IP address is not compatible with the `System.Net.Sockets.AddressFamily` value that defines the addressing scheme of the socket.</exception>
  /// <exception cref="T:System.ArgumentNullException">`multicastAddr` is `null`.</exception>
  public void DropMulticastGroup(IPAddress multicastAddr, int ifindex);

  /// <summary>Ends a pending asynchronous receive.</summary>
  /// <param name="asyncResult">An `System.IAsyncResult` object returned by a call to `System.Net.Sockets.UdpClient.BeginReceive(System.AsyncCallback,System.Object)`.</param>
  /// <param name="remoteEP">The specified remote endpoint.</param>
  /// <exception cref="T:System.ArgumentNullException">`asyncResult` is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">`asyncResult` was not returned by a call to the `System.Net.Sockets.UdpClient.BeginReceive(System.AsyncCallback,System.Object)` method.</exception>
  /// <exception cref="T:System.InvalidOperationException">`System.Net.Sockets.UdpClient.EndReceive(System.IAsyncResult,System.Net.IPEndPoint@)` was previously called for the asynchronous read.</exception>
  /// <exception cref="T:System.Net.Sockets.SocketException">An error occurred when attempting to access the underlying `System.Net.Sockets.Socket`.</exception>
  /// <exception cref="T:System.ObjectDisposedException">The underlying `System.Net.Sockets.Socket` has been closed.</exception>
  /// <returns>If successful, an array of bytes that contains datagram data.</returns>
  public byte[] EndReceive(IAsyncResult asyncResult, ref IPEndPoint remoteEP);

  /// <summary>Ends a pending asynchronous send.</summary>
  /// <param name="asyncResult">An `System.IAsyncResult` object returned by a call to `erload:System.Net.Sockets.UdpClient.BeginSend`.</param>
  /// <exception cref="T:System.ArgumentNullException">`asyncResult` is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">`asyncResult` was not returned by a call to the `System.Net.Sockets.Socket.BeginSend(System.Byte[],System.Int32,System.Int32,System.Net.Sockets.SocketFlags,System.AsyncCallback,System.Object)` method.</exception>
  /// <exception cref="T:System.InvalidOperationException">`System.Net.Sockets.Socket.EndSend(System.IAsyncResult)` was previously called for the asynchronous read.</exception>
  /// <exception cref="T:System.Net.Sockets.SocketException">An error occurred when attempting to access the underlying socket.</exception>
  /// <exception cref="T:System.ObjectDisposedException">The underlying `System.Net.Sockets.Socket` has been closed.</exception>
  /// <returns>If successful, the number of bytes sent to the `System.Net.Sockets.UdpClient`.</returns>
  public int EndSend(IAsyncResult asyncResult);

  /// <summary>Adds a `System.Net.Sockets.UdpClient` to a multicast group.</summary>
  /// <param name="ifindex">The interface index associated with the local IP address on which to join the multicast group.</param>
  /// <param name="multicastAddr">The multicast `System.Net.IPAddress` of the group you want to join.</param>
  /// <exception cref="T:System.ObjectDisposedException">The underlying `System.Net.Sockets.Socket` has been closed.</exception>
  /// <exception cref="T:System.Net.Sockets.SocketException">An error occurred when accessing the socket.</exception>
  public void JoinMulticastGroup(int ifindex, IPAddress multicastAddr);

  /// <summary>Adds a `System.Net.Sockets.UdpClient` to a multicast group.</summary>
  /// <param name="multicastAddr">The multicast `System.Net.IPAddress` of the group you want to join.</param>
  /// <exception cref="T:System.ObjectDisposedException">The underlying `System.Net.Sockets.Socket` has been closed.</exception>
  /// <exception cref="T:System.Net.Sockets.SocketException">An error occurred when accessing the socket.</exception>
  /// <exception cref="T:System.ArgumentException">The IP address is not compatible with the `System.Net.Sockets.AddressFamily` value that defines the addressing scheme of the socket.</exception>
  public void JoinMulticastGroup(IPAddress multicastAddr);

  /// <summary>Adds a `System.Net.Sockets.UdpClient` to a multicast group with the specified Time to Live (TTL).</summary>
  /// <param name="multicastAddr">The `System.Net.IPAddress` of the multicast group to join.</param>
  /// <param name="timeToLive">The Time to Live (TTL), measured in router hops.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">The TTL provided is not between 0 and 255</exception>
  /// <exception cref="T:System.ObjectDisposedException">The underlying `System.Net.Sockets.Socket` has been closed.</exception>
  /// <exception cref="T:System.Net.Sockets.SocketException">An error occurred when accessing the socket.</exception>
  /// <exception cref="T:System.ArgumentNullException">`multicastAddr` is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">The IP address is not compatible with the `System.Net.Sockets.AddressFamily` value that defines the addressing scheme of the socket.</exception>
  public void JoinMulticastGroup(IPAddress multicastAddr, int timeToLive);

  /// <summary>Adds a `System.Net.Sockets.UdpClient` to a multicast group.</summary>
  /// <param name="multicastAddr">The multicast `System.Net.IPAddress` of the group you want to join.</param>
  /// <param name="localAddress">The local `System.Net.IPAddress`.</param>
  /// <exception cref="T:System.ObjectDisposedException">The underlying `System.Net.Sockets.Socket` has been closed.</exception>
  /// <exception cref="T:System.Net.Sockets.SocketException">An error occurred when accessing the socket.</exception>
  public void JoinMulticastGroup(IPAddress multicastAddr, IPAddress localAddress);

  /// <summary>Returns a UDP datagram that was sent by a remote host.</summary>
  /// <param name="remoteEP">An `System.Net.IPEndPoint` that represents the remote host from which the data was sent.</param>
  /// <exception cref="T:System.ObjectDisposedException">The underlying `System.Net.Sockets.Socket` has been closed.</exception>
  /// <exception cref="T:System.Net.Sockets.SocketException">An error occurred when accessing the socket.</exception>
  /// <returns>An array of type `System.Byte` that contains datagram data.</returns>
  public byte[] Receive(ref IPEndPoint remoteEP);

  /// <summary>Returns a UDP datagram asynchronously that was sent by a remote host.</summary>
  /// <exception cref="T:System.ObjectDisposedException">The underlying `System.Net.Sockets.Socket` has been closed.</exception>
  /// <exception cref="T:System.Net.Sockets.SocketException">An error occurred when accessing the socket.</exception>
  /// <returns>The task object representing the asynchronous operation.</returns>
  public Task<UdpReceiveResult> ReceiveAsync();

  /// <summary>Returns a UDP datagram asynchronously that was sent by a remote host.</summary>
  /// <param name="cancellationToken">The token to monitor for cancellation requests.</param>
  /// <exception cref="T:System.ObjectDisposedException">The underlying `System.Net.Sockets.Socket` has been closed.</exception>
  /// <exception cref="T:System.Net.Sockets.SocketException">An error occurred when accessing the socket.</exception>
  /// <exception cref="T:System.OperationCanceledException">The cancellation token was canceled. This exception is stored into the returned task.</exception>
  /// <returns>A `System.Threading.Tasks.ValueTask` representing the asynchronous operation.</returns>
  public ValueTask<UdpReceiveResult> ReceiveAsync(CancellationToken cancellationToken);

  /// <summary>Sends a UDP datagram to a remote host.</summary>
  /// <param name="dgram">An array of type `System.Byte` that specifies the UDP datagram that you intend to send represented as an array of bytes.</param>
  /// <param name="bytes">The number of bytes in the datagram.</param>
  /// <exception cref="T:System.ArgumentNullException">`dgram` is `null`.</exception>
  /// <exception cref="T:System.InvalidOperationException">The `System.Net.Sockets.UdpClient` has already established a default remote host.</exception>
  /// <exception cref="T:System.ObjectDisposedException">The `System.Net.Sockets.UdpClient` is closed.</exception>
  /// <exception cref="T:System.Net.Sockets.SocketException">An error occurred when accessing the socket.</exception>
  /// <returns>The number of bytes sent.</returns>
  public int Send(byte[] dgram, int bytes);

  /// <summary>Sends a UDP datagram to the host at the specified remote endpoint.</summary>
  /// <param name="dgram">An array of type `System.Byte` that specifies the UDP datagram that you intend to send, represented as an array of bytes.</param>
  /// <param name="bytes">The number of bytes in the datagram.</param>
  /// <param name="endPoint">An `System.Net.IPEndPoint` that represents the host and port to which to send the datagram.</param>
  /// <exception cref="T:System.ArgumentNullException">`dgram` is `null`.</exception>
  /// <exception cref="T:System.InvalidOperationException">`System.Net.Sockets.UdpClient` has already established a default remote host.</exception>
  /// <exception cref="T:System.ObjectDisposedException">`System.Net.Sockets.UdpClient` is closed.</exception>
  /// <exception cref="T:System.Net.Sockets.SocketException">An error occurred when accessing the socket.</exception>
  /// <returns>The number of bytes sent.</returns>
  public int Send(byte[] dgram, int bytes, IPEndPoint endPoint);

  /// <summary>Sends a UDP datagram to a specified port on a specified remote host.</summary>
  /// <param name="dgram">An array of type `System.Byte` that specifies the UDP datagram that you intend to send represented as an array of bytes.</param>
  /// <param name="bytes">The number of bytes in the datagram.</param>
  /// <param name="hostname">The name of the remote host to which you intend to send the datagram.</param>
  /// <param name="port">The remote port number with which you intend to communicate.</param>
  /// <exception cref="T:System.ArgumentNullException">`dgram` is `null`.</exception>
  /// <exception cref="T:System.InvalidOperationException">The `System.Net.Sockets.UdpClient` has already established a default remote host.</exception>
  /// <exception cref="T:System.ObjectDisposedException">The `System.Net.Sockets.UdpClient` is closed.</exception>
  /// <exception cref="T:System.Net.Sockets.SocketException">An error occurred when accessing the socket.</exception>
  /// <returns>The number of bytes sent.</returns>
  public int Send(byte[] dgram, int bytes, string hostname, int port);

  /// <summary>Sends a UDP datagram to a remote host.</summary>
  /// <param name="datagram">An `System.ReadOnlySpan` of Type `System.Byte` that specifies the UDP datagram that you intend to send.</param>
  /// <exception cref="T:System.InvalidOperationException">The `System.Net.Sockets.UdpClient` has not established a default remote host.</exception>
  /// <exception cref="T:System.ObjectDisposedException">The `System.Net.Sockets.UdpClient` is closed.</exception>
  /// <exception cref="T:System.Net.Sockets.SocketException">An error occurred when accessing the socket.</exception>
  /// <returns>The number of bytes sent.</returns>
  public int Send(ReadOnlySpan<byte> datagram);

  /// <summary>Sends a UDP datagram to the host at the specified remote endpoint.</summary>
  /// <param name="datagram">An `System.ReadOnlySpan` of Type `System.Byte` that specifies the UDP datagram that you intend to send.</param>
  /// <param name="endPoint">An `System.Net.IPEndPoint` that represents the host and port to which to send the datagram.</param>
  /// <exception cref="T:System.InvalidOperationException">`System.Net.Sockets.UdpClient` has already established a default remote host and `endPoint` is not `null`.</exception>
  /// <exception cref="T:System.ObjectDisposedException">`System.Net.Sockets.UdpClient` is closed.</exception>
  /// <exception cref="T:System.Net.Sockets.SocketException">An error occurred when accessing the socket.</exception>
  /// <returns>The number of bytes sent.</returns>
  public int Send(ReadOnlySpan<byte> datagram, IPEndPoint endPoint);

  /// <summary>Sends a UDP datagram to a specified port on a specified remote host.</summary>
  /// <param name="datagram">An `System.ReadOnlySpan` of Type `System.Byte` that specifies the UDP datagram that you intend to send.</param>
  /// <param name="hostname">The name of the remote host to which you intend to send the datagram.</param>
  /// <param name="port">The remote port number with which you intend to communicate.</param>
  /// <exception cref="T:System.InvalidOperationException">The `System.Net.Sockets.UdpClient` has already established a default remote host.</exception>
  /// <exception cref="T:System.ObjectDisposedException">The `System.Net.Sockets.UdpClient` is closed.</exception>
  /// <exception cref="T:System.Net.Sockets.SocketException">An error occurred when accessing the socket.</exception>
  /// <returns>The number of bytes sent.</returns>
  public int Send(ReadOnlySpan<byte> datagram, string hostname, int port);

  /// <summary>Sends a UDP datagram asynchronously to a remote host.</summary>
  /// <param name="datagram">An array of type `System.Byte` that specifies the UDP datagram that you intend to send represented as an array of bytes.</param>
  /// <param name="bytes">The number of bytes in the datagram.</param>
  /// <exception cref="T:System.ArgumentNullException">`datagram` is `null`.</exception>
  /// <exception cref="T:System.InvalidOperationException">The `System.Net.Sockets.UdpClient` has already established a default remote host.</exception>
  /// <exception cref="T:System.ObjectDisposedException">The `System.Net.Sockets.UdpClient` is closed.</exception>
  /// <exception cref="T:System.Net.Sockets.SocketException">An error occurred when accessing the socket.</exception>
  /// <returns>Returns `System.Threading.Tasks.Task`.</returns>
  public Task<int> SendAsync(byte[] datagram, int bytes);

  /// <summary>Sends a UDP datagram asynchronously to a remote host.</summary>
  /// <param name="datagram">An array of type `System.Byte` that specifies the UDP datagram that you intend to send represented as an array of bytes.</param>
  /// <param name="bytes">The number of bytes in the datagram.</param>
  /// <param name="endPoint">An `System.Net.IPEndPoint` that represents the host and port to which to send the datagram.</param>
  /// <exception cref="T:System.ArgumentNullException">`datagram` is `null`.</exception>
  /// <exception cref="T:System.InvalidOperationException">`System.Net.Sockets.UdpClient` has already established a default remote host.</exception>
  /// <exception cref="T:System.ObjectDisposedException">`System.Net.Sockets.UdpClient` is closed.</exception>
  /// <exception cref="T:System.Net.Sockets.SocketException">An error occurred when accessing the socket.</exception>
  /// <returns>Returns `System.Threading.Tasks.Task`.</returns>
  public Task<int> SendAsync(byte[] datagram, int bytes, IPEndPoint endPoint);

  /// <summary>Sends a UDP datagram asynchronously to a remote host.</summary>
  /// <param name="datagram">An array of type `System.Byte` that specifies the UDP datagram that you intend to send represented as an array of bytes.</param>
  /// <param name="bytes">The number of bytes in the datagram.</param>
  /// <param name="hostname">The name of the remote host to which you intend to send the datagram.</param>
  /// <param name="port">The remote port number with which you intend to communicate.</param>
  /// <exception cref="T:System.ArgumentNullException">`datagram` is `null`.</exception>
  /// <exception cref="T:System.InvalidOperationException">The `System.Net.Sockets.UdpClient` has already established a default remote host.</exception>
  /// <exception cref="T:System.ObjectDisposedException">The `System.Net.Sockets.UdpClient` is closed.</exception>
  /// <exception cref="T:System.Net.Sockets.SocketException">An error occurred when accessing the socket.</exception>
  /// <returns>Returns `System.Threading.Tasks.Task`.</returns>
  public Task<int> SendAsync(byte[] datagram, int bytes, string hostname, int port);

  /// <summary>Sends a UDP datagram asynchronously to a remote host.</summary>
  /// <param name="datagram">An `System.ReadOnlyMemory` of Type `System.Byte` that specifies the UDP datagram that you intend to send.</param>
  /// <param name="endPoint">An `System.Net.IPEndPoint` that represents the host and port to which to send the datagram.</param>
  /// <param name="cancellationToken">The token to monitor for cancellation requests. The default value is None.</param>
  /// <exception cref="T:System.InvalidOperationException">`System.Net.Sockets.UdpClient` has already established a default remote host and `endPoint` is not `null`.</exception>
  /// <exception cref="T:System.ObjectDisposedException">The `System.Net.Sockets.UdpClient` is closed.</exception>
  /// <exception cref="T:System.Net.Sockets.SocketException">An error occurred when accessing the socket.</exception>
  /// <exception cref="T:System.OperationCanceledException">The cancellation token was canceled. This exception is stored into the returned task.</exception>
  /// <returns>A `System.Threading.Tasks.ValueTask` that represents the asynchronous send operation. The value of its Result property contains the number of bytes sent.</returns>
  public ValueTask<int> SendAsync(ReadOnlyMemory<byte> datagram, IPEndPoint endPoint, CancellationToken cancellationToken = default);

  /// <summary>Sends a UDP datagram asynchronously to a remote host.</summary>
  /// <param name="datagram">An `System.ReadOnlyMemory` of Type `System.Byte` that specifies the UDP datagram that you intend to send.</param>
  /// <param name="hostname">The name of the remote host to which you intend to send the datagram.</param>
  /// <param name="port">The remote port number with which you intend to communicate.</param>
  /// <param name="cancellationToken">The token to monitor for cancellation requests. The default value is None.</param>
  /// <exception cref="T:System.InvalidOperationException">The `System.Net.Sockets.UdpClient` has already established a default remote host.</exception>
  /// <exception cref="T:System.ObjectDisposedException">The `System.Net.Sockets.UdpClient` is closed.</exception>
  /// <exception cref="T:System.Net.Sockets.SocketException">An error occurred when accessing the socket.</exception>
  /// <exception cref="T:System.OperationCanceledException">The cancellation token was canceled. This exception is stored into the returned task.</exception>
  /// <returns>A `System.Threading.Tasks.ValueTask` that represents the asynchronous send operation. The value of its Result property contains the number of bytes sent.</returns>
  public ValueTask<int> SendAsync(ReadOnlyMemory<byte> datagram, string hostname, int port, CancellationToken cancellationToken = default);

  /// <summary>Sends a UDP datagram asynchronously to a remote host.</summary>
  /// <param name="datagram">An `System.ReadOnlyMemory` of Type `System.Byte` that specifies the UDP datagram that you intend to send.</param>
  /// <param name="cancellationToken">The token to monitor for cancellation requests. The default value is None.</param>
  /// <exception cref="T:System.ObjectDisposedException">The `System.Net.Sockets.UdpClient` is closed.</exception>
  /// <exception cref="T:System.Net.Sockets.SocketException">An error occurred when accessing the socket.</exception>
  /// <exception cref="T:System.OperationCanceledException">The cancellation token was canceled. This exception is stored into the returned task.</exception>
  /// <returns>A `System.Threading.Tasks.ValueTask` that represents the asynchronous send operation. The value of its Result property contains the number of bytes sent.</returns>
  public ValueTask<int> SendAsync(ReadOnlyMemory<byte> datagram, CancellationToken cancellationToken = default);
}

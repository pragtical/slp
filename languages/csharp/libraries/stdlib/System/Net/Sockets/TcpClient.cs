using System.Net.Sockets;

/// <summary>Provides client connections for TCP network services.</summary>
public class TcpClient {

  /// <summary>Gets the amount of data that has been received from the network and is available to be read.</summary>
  /// <exception cref="T:System.Net.Sockets.SocketException">An error occurred when attempting to access the socket.</exception>
  /// <exception cref="T:System.ObjectDisposedException">The `System.Net.Sockets.Socket` has been closed.</exception>
  /// <returns>The number of bytes of data received from the network and available to be read.</returns>
  public int Available { get; }

  /// <summary>Gets or sets the underlying `System.Net.Sockets.Socket`.</summary>
  /// <returns>The underlying network `System.Net.Sockets.Socket`.</returns>
  public Socket Client { get; set; }

  /// <summary>Gets a value indicating whether the underlying `System.Net.Sockets.Socket` for a `System.Net.Sockets.TcpClient` is connected to a remote host.</summary>
  /// <returns>`true` if the `System.Net.Sockets.TcpClient.Client` socket was connected to a remote resource as of the most recent operation; otherwise, `false`.</returns>
  public bool Connected { get; }

  /// <summary>Gets or sets a `System.Boolean` value that specifies whether the `System.Net.Sockets.TcpClient` allows only one client to use a port.</summary>
  /// <exception cref="T:System.Net.Sockets.SocketException">An error occurred when attempting to access the underlying socket.</exception>
  /// <exception cref="T:System.ObjectDisposedException">The underlying `System.Net.Sockets.Socket` has been closed.</exception>
  /// <returns>`true` if the `System.Net.Sockets.TcpClient` allows only one client to use a specific port; otherwise, `false`. The default is `true` for Windows Server 2003 and Windows XP Service Pack 2 and later, and `false` for all other versions.</returns>
  public bool ExclusiveAddressUse { get; set; }

  /// <summary>Gets or sets information about the linger state of the associated socket.</summary>
  /// <returns>A `System.Net.Sockets.LingerOption`. By default, lingering is disabled.</returns>
  public LingerOption LingerState { get; set; }

  /// <summary>Gets or sets a value that disables a delay when send or receive buffers are not full.</summary>
  /// <returns>`true` if the delay is disabled; otherwise, `false`. The default value is `false`.</returns>
  public bool NoDelay { get; set; }

  /// <summary>Gets or sets the size of the receive buffer.</summary>
  /// <exception cref="T:System.Net.Sockets.SocketException">An error occurred when setting the buffer size. -or- In .NET Compact Framework applications, you cannot set this property. For a workaround, see the Platform Note in Remarks.</exception>
  /// <returns>The size of the receive buffer, in bytes. The default value is 8192 bytes.</returns>
  public int ReceiveBufferSize { get; set; }

  /// <summary>Gets or sets the amount of time a `System.Net.Sockets.TcpClient` will wait to receive data once a read operation is initiated.</summary>
  /// <returns>The time-out value of the connection in milliseconds. The default value is 0.</returns>
  public int ReceiveTimeout { get; set; }

  /// <summary>Gets or sets the size of the send buffer.</summary>
  /// <returns>The size of the send buffer, in bytes. The default value is 8192 bytes.</returns>
  public int SendBufferSize { get; set; }

  /// <summary>Gets or sets the amount of time a `System.Net.Sockets.TcpClient` will wait for a send operation to complete successfully.</summary>
  /// <returns>The send time-out value, in milliseconds. The default is 0.</returns>
  public int SendTimeout { get; set; }

  /// <summary>Initializes a new instance of the `System.Net.Sockets.TcpClient` class.</summary>
  public TcpClient();

  /// <summary>Initializes a new instance of the `System.Net.Sockets.TcpClient` class and binds it to the specified local endpoint.</summary>
  /// <param name="localEP">The `System.Net.IPEndPoint` to which you bind the TCP `System.Net.Sockets.Socket`.</param>
  /// <exception cref="T:System.ArgumentNullException">The `localEP` parameter is `null`.</exception>
  public TcpClient(IPEndPoint localEP);

  /// <summary>Initializes a new instance of the `System.Net.Sockets.TcpClient` class with the specified family.</summary>
  /// <param name="family">The `System.Net.IPAddress.AddressFamily` of the IP protocol.</param>
  /// <exception cref="T:System.ArgumentException">The `family` parameter is not equal to AddressFamily.InterNetwork -or- The `family` parameter is not equal to AddressFamily.InterNetworkV6</exception>
  public TcpClient(AddressFamily family);

  /// <summary>Initializes a new instance of the `System.Net.Sockets.TcpClient` class and connects to the specified port on the specified host.</summary>
  /// <param name="hostname">The DNS name of the remote host to which you intend to connect.</param>
  /// <param name="port">The port number of the remote host to which you intend to connect.</param>
  /// <exception cref="T:System.ArgumentNullException">The `hostname` parameter is `null`.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">The `port` parameter is not between `System.Net.IPEndPoint.MinPort` and `System.Net.IPEndPoint.MaxPort`.</exception>
  /// <exception cref="T:System.Net.Sockets.SocketException">An error occurred when accessing the socket.</exception>
  public TcpClient(string hostname, int port);

  /// <summary>Begins an asynchronous request for a remote host connection. The remote host is specified by an `System.Net.IPAddress` and a port number (`System.Int32`).</summary>
  /// <param name="address">The `System.Net.IPAddress` of the remote host.</param>
  /// <param name="port">The port number of the remote host.</param>
  /// <param name="requestCallback">An `System.AsyncCallback` delegate that references the method to invoke when the operation is complete.</param>
  /// <param name="state">A user-defined object that contains information about the connect operation. This object is passed to the `requestCallback` delegate when the operation is complete.</param>
  /// <exception cref="T:System.ArgumentNullException">The `address` parameter is `null`.</exception>
  /// <exception cref="T:System.Net.Sockets.SocketException">An error occurred when attempting to access the socket.</exception>
  /// <exception cref="T:System.ObjectDisposedException">The `System.Net.Sockets.Socket` has been closed.</exception>
  /// <exception cref="T:System.Security.SecurityException">A caller higher in the call stack does not have permission for the requested operation.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">The port number is not valid.</exception>
  /// <returns>An `System.IAsyncResult` object that references the asynchronous connection.</returns>
  public IAsyncResult BeginConnect(IPAddress address, int port, AsyncCallback requestCallback, object state);

  /// <summary>Begins an asynchronous request for a remote host connection. The remote host is specified by an `System.Net.IPAddress` array and a port number (`System.Int32`).</summary>
  /// <param name="addresses">At least one `System.Net.IPAddress` that designates the remote hosts.</param>
  /// <param name="port">The port number of the remote hosts.</param>
  /// <param name="requestCallback">An `System.AsyncCallback` delegate that references the method to invoke when the operation is complete.</param>
  /// <param name="state">A user-defined object that contains information about the connect operation. This object is passed to the `requestCallback` delegate when the operation is complete.</param>
  /// <exception cref="T:System.ArgumentNullException">The `addresses` parameter is `null`.</exception>
  /// <exception cref="T:System.Net.Sockets.SocketException">An error occurred when attempting to access the socket.</exception>
  /// <exception cref="T:System.ObjectDisposedException">The `System.Net.Sockets.Socket` has been closed.</exception>
  /// <exception cref="T:System.Security.SecurityException">A caller higher in the call stack does not have permission for the requested operation.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">The port number is not valid.</exception>
  /// <returns>An `System.IAsyncResult` object that references the asynchronous connection.</returns>
  public IAsyncResult BeginConnect(IPAddress[] addresses, int port, AsyncCallback requestCallback, object state);

  /// <summary>Begins an asynchronous request for a remote host connection. The remote host is specified by a host name (`System.String`) and a port number (`System.Int32`).</summary>
  /// <param name="host">The name of the remote host.</param>
  /// <param name="port">The port number of the remote host.</param>
  /// <param name="requestCallback">An `System.AsyncCallback` delegate that references the method to invoke when the operation is complete.</param>
  /// <param name="state">A user-defined object that contains information about the connect operation. This object is passed to the `requestCallback` delegate when the operation is complete.</param>
  /// <exception cref="T:System.ArgumentNullException">The `host` parameter is `null`.</exception>
  /// <exception cref="T:System.Net.Sockets.SocketException">An error occurred when attempting to access the socket.</exception>
  /// <exception cref="T:System.ObjectDisposedException">The `System.Net.Sockets.Socket` has been closed.</exception>
  /// <exception cref="T:System.Security.SecurityException">A caller higher in the call stack does not have permission for the requested operation.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">The port number is not valid.</exception>
  /// <returns>An `System.IAsyncResult` object that references the asynchronous connection.</returns>
  public IAsyncResult BeginConnect(string host, int port, AsyncCallback requestCallback, object state);

  /// <summary>Disposes this `System.Net.Sockets.TcpClient` instance and requests that the underlying TCP connection be closed.</summary>
  public void Close();

  /// <summary>Connects the client to a remote TCP host using the specified IP address and port number.</summary>
  /// <param name="address">The `System.Net.IPAddress` of the host to which you intend to connect.</param>
  /// <param name="port">The port number to which you intend to connect.</param>
  /// <exception cref="T:System.ArgumentNullException">The `address` parameter is `null`.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">The `port` is not between `System.Net.IPEndPoint.MinPort` and `System.Net.IPEndPoint.MaxPort`.</exception>
  /// <exception cref="T:System.Net.Sockets.SocketException">An error occurred when accessing the socket.</exception>
  /// <exception cref="T:System.ObjectDisposedException">`System.Net.Sockets.TcpClient` is closed.</exception>
  public void Connect(IPAddress address, int port);

  /// <summary>Connects the client to a remote TCP host using the specified IP addresses and port number.</summary>
  /// <param name="ipAddresses">The `System.Net.IPAddress` array of the host to which you intend to connect.</param>
  /// <param name="port">The port number to which you intend to connect.</param>
  /// <exception cref="T:System.ArgumentNullException">The `ipAddresses` parameter is `null`.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">The port number is not valid.</exception>
  /// <exception cref="T:System.Net.Sockets.SocketException">An error occurred when attempting to access the socket.</exception>
  /// <exception cref="T:System.ObjectDisposedException">The `System.Net.Sockets.Socket` has been closed.</exception>
  /// <exception cref="T:System.Security.SecurityException">A caller higher in the call stack does not have permission for the requested operation.</exception>
  /// <exception cref="T:System.NotSupportedException">This method is valid for sockets that use the `System.Net.Sockets.AddressFamily.InterNetwork` flag or the `System.Net.Sockets.AddressFamily.InterNetworkV6` flag.</exception>
  public void Connect(IPAddress[] ipAddresses, int port);

  /// <summary>Connects the client to a remote TCP host using the specified remote network endpoint.</summary>
  /// <param name="remoteEP">The `System.Net.IPEndPoint` to which you intend to connect.</param>
  /// <exception cref="T:System.ArgumentNullException">The `remoteEP` parameter is `null`.</exception>
  /// <exception cref="T:System.Net.Sockets.SocketException">An error occurred when accessing the socket.</exception>
  /// <exception cref="T:System.ObjectDisposedException">The `System.Net.Sockets.TcpClient` is closed.</exception>
  public void Connect(IPEndPoint remoteEP);

  /// <summary>Connects the client to the specified port on the specified host.</summary>
  /// <param name="hostname">The DNS name of the remote host to which you intend to connect.</param>
  /// <param name="port">The port number of the remote host to which you intend to connect.</param>
  /// <exception cref="T:System.ArgumentNullException">The `hostname` parameter is `null`.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">The `port` parameter is not between `System.Net.IPEndPoint.MinPort` and `System.Net.IPEndPoint.MaxPort`.</exception>
  /// <exception cref="T:System.Net.Sockets.SocketException">An error occurred when accessing the socket.</exception>
  /// <exception cref="T:System.ObjectDisposedException">`System.Net.Sockets.TcpClient` is closed.</exception>
  public void Connect(string hostname, int port);

  /// <summary>Connects the client to a remote TCP host using the specified IP address and port number as an asynchronous operation.</summary>
  /// <param name="address">The `System.Net.IPAddress` of the host to which you intend to connect.</param>
  /// <param name="port">The port number to which you intend to connect.</param>
  /// <exception cref="T:System.ArgumentNullException">The `address` parameter is `null`.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">The `port` is not between `System.Net.IPEndPoint.MinPort` and `System.Net.IPEndPoint.MaxPort`.</exception>
  /// <exception cref="T:System.Net.Sockets.SocketException">An error occurred when accessing the socket.</exception>
  /// <exception cref="T:System.ObjectDisposedException">`System.Net.Sockets.TcpClient` is closed.</exception>
  /// <returns>The task object representing the asynchronous operation.</returns>
  public Task ConnectAsync(IPAddress address, int port);

  /// <summary>Connects the client to a remote TCP host using the specified IP address and port number as an asynchronous operation.</summary>
  /// <param name="address">The IP address of the remote host.</param>
  /// <param name="port">The port number of the remote host.</param>
  /// <param name="cancellationToken">A cancellation token that can be used to signal the asynchronous operation should be canceled.</param>
  /// <exception cref="T:System.ArgumentNullException">The `address` parameter is `null`.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">The `port` is not between `System.Net.IPEndPoint.MinPort` and `System.Net.IPEndPoint.MaxPort`.</exception>
  /// <exception cref="T:System.Net.Sockets.SocketException">An error occurred when accessing the socket.</exception>
  /// <exception cref="T:System.ObjectDisposedException">`System.Net.Sockets.TcpClient` is closed.</exception>
  /// <exception cref="T:System.OperationCanceledException">The cancellation token was canceled. This exception is stored into the returned task.</exception>
  /// <returns>A task that represents the asynchronous connection operation.</returns>
  public ValueTask ConnectAsync(IPAddress address, int port, CancellationToken cancellationToken);

  /// <summary>Connects the client to a remote TCP host using the specified IP addresses and port number as an asynchronous operation.</summary>
  /// <param name="addresses">The `System.Net.IPAddress` array of the host to which you intend to connect.</param>
  /// <param name="port">The port number to which you intend to connect.</param>
  /// <exception cref="T:System.ArgumentNullException">The `addresses` parameter is `null`.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">The port number is not valid.</exception>
  /// <exception cref="T:System.Net.Sockets.SocketException">An error occurred when attempting to access the socket.</exception>
  /// <exception cref="T:System.ObjectDisposedException">The `System.Net.Sockets.Socket` has been closed.</exception>
  /// <exception cref="T:System.Security.SecurityException">A caller higher in the call stack does not have permission for the requested operation.</exception>
  /// <exception cref="T:System.NotSupportedException">This method is valid for sockets that use the `System.Net.Sockets.AddressFamily.InterNetwork` flag or the `System.Net.Sockets.AddressFamily.InterNetworkV6` flag.</exception>
  /// <returns>The task object representing the asynchronous operation.</returns>
  public Task ConnectAsync(IPAddress[] addresses, int port);

  /// <summary>Connects the client to a remote TCP host using the specified IP addresses and port number as an asynchronous operation.</summary>
  /// <param name="addresses">The array of IP address of the remote host.</param>
  /// <param name="port">The port number of the remote host.</param>
  /// <param name="cancellationToken">A cancellation token that can be used to signal the asynchronous operation should be canceled.</param>
  /// <exception cref="T:System.ArgumentNullException">The `addresses` parameter is `null`.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">The port number is not valid.</exception>
  /// <exception cref="T:System.Net.Sockets.SocketException">An error occurred when attempting to access the socket.</exception>
  /// <exception cref="T:System.ObjectDisposedException">The `System.Net.Sockets.Socket` has been closed.</exception>
  /// <exception cref="T:System.Security.SecurityException">A caller higher in the call stack does not have permission for the requested operation.</exception>
  /// <exception cref="T:System.NotSupportedException">This method is valid for sockets that use the `System.Net.Sockets.AddressFamily.InterNetwork` flag or the `System.Net.Sockets.AddressFamily.InterNetworkV6` flag.</exception>
  /// <exception cref="T:System.OperationCanceledException">The cancellation token was canceled. This exception is stored into the returned task.</exception>
  /// <returns>A task that represents the asynchronous connection operation.</returns>
  public ValueTask ConnectAsync(IPAddress[] addresses, int port, CancellationToken cancellationToken);

  /// <summary>Connects the client to a remote TCP host using the specified endpoint as an asynchronous operation.</summary>
  /// <param name="remoteEP">The `System.Net.IPEndPoint` to which you intend to connect.</param>
  /// <returns>A task representing the asynchronous operation.</returns>
  public Task ConnectAsync(IPEndPoint remoteEP);

  /// <summary>Connects the client to a remote TCP host using the specified endpoint as an asynchronous operation.</summary>
  /// <param name="remoteEP">The `System.Net.IPEndPoint` to which you intend to connect.</param>
  /// <param name="cancellationToken">A cancellation token used to propagate notification that this operation should be canceled.</param>
  /// <exception cref="T:System.OperationCanceledException">The cancellation token was canceled. This exception is stored into the returned task.</exception>
  /// <returns>A task representing the asynchronous operation.</returns>
  public ValueTask ConnectAsync(IPEndPoint remoteEP, CancellationToken cancellationToken);

  /// <summary>Connects the client to the specified TCP port on the specified host as an asynchronous operation.</summary>
  /// <param name="host">The DNS name of the remote host to which you intend to connect.</param>
  /// <param name="port">The port number of the remote host to which you intend to connect.</param>
  /// <exception cref="T:System.ArgumentNullException">The `host` parameter is `null`.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">The `port` parameter is not between `System.Net.IPEndPoint.MinPort` and `System.Net.IPEndPoint.MaxPort`.</exception>
  /// <exception cref="T:System.Net.Sockets.SocketException">An error occurred when accessing the socket.</exception>
  /// <exception cref="T:System.ObjectDisposedException">`System.Net.Sockets.TcpClient` is closed.</exception>
  /// <returns>The task object representing the asynchronous operation.</returns>
  public Task ConnectAsync(string host, int port);

  /// <summary>Connects the client to the specified TCP port on the specified host as an asynchronous operation.</summary>
  /// <param name="host">The DNS name of the remote host.</param>
  /// <param name="port">The port number of the remote host.</param>
  /// <param name="cancellationToken">A cancellation token that can be used to signal the asynchronous operation should be canceled.</param>
  /// <exception cref="T:System.ArgumentNullException">The `host` parameter is `null`.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">The `port` parameter is not between `System.Net.IPEndPoint.MinPort` and `System.Net.IPEndPoint.MaxPort`.</exception>
  /// <exception cref="T:System.Net.Sockets.SocketException">An error occurred when accessing the socket.</exception>
  /// <exception cref="T:System.ObjectDisposedException">`System.Net.Sockets.TcpClient` is closed.</exception>
  /// <exception cref="T:System.OperationCanceledException">The cancellation token was canceled. This exception is stored into the returned task.</exception>
  /// <returns>A task that represents the asynchronous connection operation.</returns>
  public ValueTask ConnectAsync(string host, int port, CancellationToken cancellationToken);

  /// <summary>Releases the managed and unmanaged resources used by the `System.Net.Sockets.TcpClient`.</summary>
  public void Dispose();

  /// <summary>Ends a pending asynchronous connection attempt.</summary>
  /// <param name="asyncResult">An `System.IAsyncResult` object returned by a call to `erload:System.Net.Sockets.TcpClient.BeginConnect`.</param>
  /// <exception cref="T:System.ArgumentNullException">The `asyncResult` parameter is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">The `asyncResult` parameter was not returned by a call to a `erload:System.Net.Sockets.TcpClient.BeginConnect` method.</exception>
  /// <exception cref="T:System.InvalidOperationException">The `System.Net.Sockets.TcpClient.EndConnect(System.IAsyncResult)` method was previously called for the asynchronous connection.</exception>
  /// <exception cref="T:System.Net.Sockets.SocketException">An error occurred when attempting to access the `System.Net.Sockets.Socket`.</exception>
  /// <exception cref="T:System.ObjectDisposedException">The underlying `System.Net.Sockets.Socket` has been closed.</exception>
  public void EndConnect(IAsyncResult asyncResult);

  /// <summary>Returns the `System.Net.Sockets.NetworkStream` used to send and receive data.</summary>
  /// <exception cref="T:System.InvalidOperationException">The `System.Net.Sockets.TcpClient` is not connected to a remote host.</exception>
  /// <exception cref="T:System.ObjectDisposedException">The `System.Net.Sockets.TcpClient` has been closed.</exception>
  /// <returns>The underlying `System.Net.Sockets.NetworkStream`.</returns>
  public NetworkStream GetStream();
}

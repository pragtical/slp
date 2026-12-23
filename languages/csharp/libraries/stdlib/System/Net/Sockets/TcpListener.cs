using System.Net.Sockets;

/// <summary>Listens for connections from TCP network clients.</summary>
public class TcpListener {

  /// <summary>Gets or sets a `System.Boolean` value that specifies whether the `System.Net.Sockets.TcpListener` allows only one underlying socket to listen to a specific port.</summary>
  /// <exception cref="T:System.InvalidOperationException">The `System.Net.Sockets.TcpListener` has been started. Call the `System.Net.Sockets.TcpListener.Stop` method and then set the `System.Net.Sockets.Socket.ExclusiveAddressUse` property.</exception>
  /// <exception cref="T:System.Net.Sockets.SocketException">An error occurred when attempting to access the underlying socket.</exception>
  /// <exception cref="T:System.ObjectDisposedException">The underlying `System.Net.Sockets.Socket` has been closed.</exception>
  /// <returns>`true` if the `System.Net.Sockets.TcpListener` allows only one `System.Net.Sockets.TcpListener` to listen to a specific port; otherwise, `false`. The default is `true` for Windows Server 2003 and Windows XP Service Pack 2 and later, and `false` for all other versions.</returns>
  public bool ExclusiveAddressUse { get; set; }

  /// <summary>Gets the underlying `System.Net.EndPoint` of the current `System.Net.Sockets.TcpListener`.</summary>
  /// <returns>The `System.Net.EndPoint` to which the `System.Net.Sockets.Socket` is bound.</returns>
  public EndPoint LocalEndpoint { get; }

  /// <summary>Gets the underlying network `System.Net.Sockets.Socket`.</summary>
  /// <returns>The underlying `System.Net.Sockets.Socket`.</returns>
  public Socket Server { get; }

  /// <summary>Initializes a new instance of the `System.Net.Sockets.TcpListener` class that listens on the specified port.</summary>
  /// <param name="port">The port on which to listen for incoming connection attempts.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`port` is not between `System.Net.IPEndPoint.MinPort` and `System.Net.IPEndPoint.MaxPort`.</exception>
  public TcpListener(int port);

  /// <summary>Initializes a new instance of the `System.Net.Sockets.TcpListener` class that listens for incoming connection attempts on the specified local IP address and port number.</summary>
  /// <param name="localaddr">An `System.Net.IPAddress` that represents the local IP address.</param>
  /// <param name="port">The port on which to listen for incoming connection attempts.</param>
  /// <exception cref="T:System.ArgumentNullException">`localaddr` is `null`.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`port` is not between `System.Net.IPEndPoint.MinPort` and `System.Net.IPEndPoint.MaxPort`.</exception>
  public TcpListener(IPAddress localaddr, int port);

  /// <summary>Initializes a new instance of the `System.Net.Sockets.TcpListener` class with the specified local endpoint.</summary>
  /// <param name="localEP">An `System.Net.IPEndPoint` that represents the local endpoint to which to bind the listener `System.Net.Sockets.Socket`.</param>
  /// <exception cref="T:System.ArgumentNullException">`localEP` is `null`.</exception>
  public TcpListener(IPEndPoint localEP);

  /// <summary>Accepts a pending connection request.</summary>
  /// <exception cref="T:System.InvalidOperationException">The listener has not been started with a call to `System.Net.Sockets.TcpListener.Start`.</exception>
  /// <returns>A `System.Net.Sockets.Socket` used to send and receive data.</returns>
  public Socket AcceptSocket();

  /// <summary>Accepts a pending connection request as an asynchronous operation.</summary>
  /// <exception cref="T:System.InvalidOperationException">The listener has not been started with a call to `System.Net.Sockets.TcpListener.Start`.</exception>
  /// <returns>The task object representing the asynchronous operation. The `System.Threading.Tasks.Task.Result` property on the task object returns a `System.Net.Sockets.Socket` used to send and receive data.</returns>
  public Task<Socket> AcceptSocketAsync();

  /// <summary>Accepts a pending connection request as a cancellable asynchronous operation.</summary>
  /// <param name="cancellationToken">A cancellation token that can be used to cancel the asynchronous operation.</param>
  /// <exception cref="T:System.OperationCanceledException">The cancellation token was canceled. This exception is stored into the returned task.</exception>
  /// <returns>The task object representing the asynchronous operation. The `System.Threading.Tasks.Task.Result` property on the task object returns a `System.Net.Sockets.Socket` used to send and receive data.</returns>
  public ValueTask<Socket> AcceptSocketAsync(CancellationToken cancellationToken);

  /// <summary>Accepts a pending connection request.</summary>
  /// <exception cref="T:System.InvalidOperationException">The listener has not been started with a call to `System.Net.Sockets.TcpListener.Start`.</exception>
  /// <exception cref="T:System.Net.Sockets.SocketException">Use the `System.Net.Sockets.SocketException.ErrorCode` property to obtain the specific error code. When you have obtained this code, you can refer to the Windows Sockets version 2 API error code documentation for a detailed description of the error.</exception>
  /// <returns>A `System.Net.Sockets.TcpClient` used to send and receive data.</returns>
  public TcpClient AcceptTcpClient();

  /// <summary>Accepts a pending connection request as an asynchronous operation.</summary>
  /// <exception cref="T:System.InvalidOperationException">The listener has not been started with a call to `System.Net.Sockets.TcpListener.Start`.</exception>
  /// <exception cref="T:System.Net.Sockets.SocketException">Use the `System.Net.Sockets.SocketException.ErrorCode` property to obtain the specific error code. When you have obtained this code, you can refer to the Windows Sockets version 2 API error code documentation for a detailed description of the error.</exception>
  /// <returns>The task object representing the asynchronous operation. The `System.Threading.Tasks.Task.Result` property on the task object returns a `System.Net.Sockets.TcpClient` used to send and receive data.</returns>
  public Task<TcpClient> AcceptTcpClientAsync();

  /// <summary>Accepts a pending connection request as a cancellable asynchronous operation.</summary>
  /// <param name="cancellationToken">A cancellation token that can be used to cancel the asynchronous operation</param>
  /// <exception cref="T:System.OperationCanceledException">The cancellation token was canceled. This exception is stored into the returned task.</exception>
  /// <returns>The task object representing the asynchronous operation. The `System.Threading.Tasks.Task.Result` property on the task object returns a `System.Net.Sockets.TcpClient` used to send and receive data.</returns>
  public ValueTask<TcpClient> AcceptTcpClientAsync(CancellationToken cancellationToken);

  /// <summary>Enables or disables Network Address Translation (NAT) traversal on a `System.Net.Sockets.TcpListener` instance.</summary>
  /// <param name="allowed">A Boolean value that specifies whether to enable or disable NAT traversal.</param>
  /// <exception cref="T:System.InvalidOperationException">The `System.Net.Sockets.TcpListener.AllowNatTraversal(System.Boolean)` method was called after calling the `System.Net.Sockets.TcpListener.Start` method</exception>
  public void AllowNatTraversal(bool allowed);

  /// <summary>Begins an asynchronous operation to accept an incoming connection attempt.</summary>
  /// <param name="callback">An `System.AsyncCallback` delegate that references the method to invoke when the operation is complete.</param>
  /// <param name="state">A user-defined object containing information about the accept operation. This object is passed to the `callback` delegate when the operation is complete.</param>
  /// <exception cref="T:System.Net.Sockets.SocketException">An error occurred while attempting to access the socket.</exception>
  /// <exception cref="T:System.ObjectDisposedException">The `System.Net.Sockets.Socket` has been closed.</exception>
  /// <returns>An `System.IAsyncResult` that references the asynchronous creation of the `System.Net.Sockets.Socket`.</returns>
  public IAsyncResult BeginAcceptSocket(AsyncCallback callback, object state);

  /// <summary>Begins an asynchronous operation to accept an incoming connection attempt.</summary>
  /// <param name="callback">An `System.AsyncCallback` delegate that references the method to invoke when the operation is complete.</param>
  /// <param name="state">A user-defined object containing information about the accept operation. This object is passed to the `callback` delegate when the operation is complete.</param>
  /// <exception cref="T:System.Net.Sockets.SocketException">An error occurred while attempting to access the socket.</exception>
  /// <exception cref="T:System.ObjectDisposedException">The `System.Net.Sockets.Socket` has been closed.</exception>
  /// <returns>An `System.IAsyncResult` that references the asynchronous creation of the `System.Net.Sockets.TcpClient`.</returns>
  public IAsyncResult BeginAcceptTcpClient(AsyncCallback callback, object state);

  /// <summary>Creates a new `System.Net.Sockets.TcpListener` instance to listen on the specified port.</summary>
  /// <param name="port">The port on which to listen for incoming connection attempts.</param>
  /// <returns>A new `System.Net.Sockets.TcpListener` instance to listen on the specified port.</returns>
  public static TcpListener Create(int port);

  /// <summary>Releases all resources used by the current `System.Net.Sockets.TcpListener` instance.</summary>
  public void Dispose();

  /// <summary>Asynchronously accepts an incoming connection attempt and creates a new `System.Net.Sockets.Socket` to handle remote host communication.</summary>
  /// <param name="asyncResult">An `System.IAsyncResult` returned by a call to the `System.Net.Sockets.TcpListener.BeginAcceptSocket(System.AsyncCallback,System.Object)` method.</param>
  /// <exception cref="T:System.ObjectDisposedException">The underlying `System.Net.Sockets.Socket` has been closed.</exception>
  /// <exception cref="T:System.ArgumentNullException">The `asyncResult` parameter is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">The `asyncResult` parameter was not created by a call to the `System.Net.Sockets.TcpListener.BeginAcceptSocket(System.AsyncCallback,System.Object)` method.</exception>
  /// <exception cref="T:System.InvalidOperationException">The `System.Net.Sockets.TcpListener.EndAcceptSocket(System.IAsyncResult)` method was previously called.</exception>
  /// <exception cref="T:System.Net.Sockets.SocketException">An error occurred while attempting to access the `System.Net.Sockets.Socket`.</exception>
  /// <returns>A `System.Net.Sockets.Socket`. The `System.Net.Sockets.Socket` used to send and receive data.</returns>
  public Socket EndAcceptSocket(IAsyncResult asyncResult);

  /// <summary>Asynchronously accepts an incoming connection attempt and creates a new `System.Net.Sockets.TcpClient` to handle remote host communication.</summary>
  /// <param name="asyncResult">An `System.IAsyncResult` returned by a call to the `System.Net.Sockets.TcpListener.BeginAcceptTcpClient(System.AsyncCallback,System.Object)` method.</param>
  /// <returns>A `System.Net.Sockets.TcpClient`. The `System.Net.Sockets.TcpClient` used to send and receive data.</returns>
  public TcpClient EndAcceptTcpClient(IAsyncResult asyncResult);

  /// <summary>Determines if there are pending connection requests.</summary>
  /// <exception cref="T:System.InvalidOperationException">The listener has not been started with a call to `System.Net.Sockets.TcpListener.Start`.</exception>
  /// <returns>`true` if connections are pending; otherwise, `false`.</returns>
  public bool Pending();

  /// <summary>Starts listening for incoming connection requests.</summary>
  /// <exception cref="T:System.Net.Sockets.SocketException">Use the `System.Net.Sockets.SocketException.ErrorCode` property to obtain the specific error code. When you have obtained this code, you can refer to the Windows Sockets version 2 API error code documentation for a detailed description of the error.</exception>
  public void Start();

  /// <summary>Starts listening for incoming connection requests with a maximum number of pending connection.</summary>
  /// <param name="backlog">The maximum length of the pending connections queue.</param>
  /// <exception cref="T:System.Net.Sockets.SocketException">An error occurred while accessing the socket.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">The `backlog` parameter is less than zero or exceeds the maximum number of permitted connections.</exception>
  /// <exception cref="T:System.InvalidOperationException">The underlying `System.Net.Sockets.Socket` is null.</exception>
  public void Start(int backlog);

  /// <summary>Closes the listener.</summary>
  /// <exception cref="T:System.Net.Sockets.SocketException">Use the `System.Net.Sockets.SocketException.ErrorCode` property to obtain the specific error code. When you have obtained this code, you can refer to the Windows Sockets version 2 API error code documentation for a detailed description of the error.</exception>
  public void Stop();
}

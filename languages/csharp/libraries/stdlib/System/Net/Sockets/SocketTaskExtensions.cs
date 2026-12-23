using System.Net.Sockets;

/// <summary>This class contains extension methods to the `System.Net.Sockets.Socket` class.</summary>
public class SocketTaskExtensions {

  /// <summary>Performs an asynchronous operation on to accept an incoming connection attempt on the socket.</summary>
  /// <param name="socket">The socket that is listening for connections.</param>
  /// <exception cref="T:System.InvalidOperationException">An invalid operation was requested. This exception occurs if the accepting `System.Net.Sockets.Socket` is not listening for connections or the accepted socket is bound. You must call the `System.Net.Sockets.Socket.Bind(System.Net.EndPoint)` and `System.Net.Sockets.Socket.Listen(System.Int32)` method before calling the `System.Net.Sockets.SocketTaskExtensions.AcceptAsync(System.Net.Sockets.Socket)` method.</exception>
  /// <exception cref="T:System.Net.Sockets.SocketException">An error occurred when attempting to access the socket.</exception>
  /// <exception cref="T:System.ObjectDisposedException">The `System.Net.Sockets.Socket` has been closed.</exception>
  /// <returns>An asynchronous task that completes with a `System.Net.Sockets.Socket` to handle communication with the remote host.</returns>
  public static Task<Socket> AcceptAsync(Socket socket);

  /// <summary>Performs an asynchronous operation on to accept an incoming connection attempt on the socket.</summary>
  /// <param name="socket">The socket that is listening for incoming connections.</param>
  /// <param name="acceptSocket">The accepted `System.Net.Sockets.Socket` object. This value may be `null`.</param>
  /// <exception cref="T:System.InvalidOperationException">An invalid operation was requested. This exception occurs if the accepting `System.Net.Sockets.Socket` is not listening for connections or the accepted socket is bound. You must call the `System.Net.Sockets.Socket.Bind(System.Net.EndPoint)` and `System.Net.Sockets.Socket.Listen(System.Int32)` method before calling the `System.Net.Sockets.SocketTaskExtensions.AcceptAsync(System.Net.Sockets.Socket,System.Net.Sockets.Socket)` method.</exception>
  /// <exception cref="T:System.Net.Sockets.SocketException">An error occurred when attempting to access the socket.</exception>
  /// <exception cref="T:System.ObjectDisposedException">The `System.Net.Sockets.Socket` has been closed.</exception>
  /// <returns>An asynchronous task that completes with a `System.Net.Sockets.Socket` to handle communication with the remote host.</returns>
  public static Task<Socket> AcceptAsync(Socket socket, Socket acceptSocket);

  /// <summary>Establishes a connection to a remote host.</summary>
  /// <param name="socket">The socket that is used for establishing a connection.</param>
  /// <param name="remoteEP">An EndPoint that represents the remote device.</param>
  /// <exception cref="T:System.ArgumentNullException">The `remoteEP` parameter cannot be null.</exception>
  /// <exception cref="T:System.InvalidOperationException">The `System.Net.Sockets.Socket` is listening.</exception>
  /// <exception cref="T:System.Net.Sockets.SocketException">An error occurred when attempting to access the socket.</exception>
  /// <exception cref="T:System.NotSupportedException">The local endpoint and the `remoteEP` parameter are not the same address family.</exception>
  /// <exception cref="T:System.ObjectDisposedException">The `System.Net.Sockets.Socket` has been closed.</exception>
  /// <exception cref="T:System.Security.SecurityException">A caller higher in the call stack does not have permission for the requested operation.</exception>
  /// <returns>An asynchronous Task.</returns>
  public static Task ConnectAsync(Socket socket, EndPoint remoteEP);

  /// <summary>Establishes a connection to a remote host.</summary>
  /// <param name="socket">The socket that is used for establishing a connection.</param>
  /// <param name="remoteEP">An EndPoint that represents the remote device.</param>
  /// <param name="cancellationToken">A cancellation token that can be used to signal the asynchronous operation should be canceled.</param>
  /// <exception cref="T:System.ArgumentNullException">The `remoteEP` parameter cannot be null.</exception>
  /// <exception cref="T:System.InvalidOperationException">The `System.Net.Sockets.Socket` is listening.</exception>
  /// <exception cref="T:System.Net.Sockets.SocketException">An error occurred when attempting to access the socket.</exception>
  /// <exception cref="T:System.NotSupportedException">The local endpoint and the `remoteEP` parameter are not the same address family.</exception>
  /// <exception cref="T:System.ObjectDisposedException">The `System.Net.Sockets.Socket` has been closed.</exception>
  /// <exception cref="T:System.Security.SecurityException">A caller higher in the call stack does not have permission for the requested operation.</exception>
  /// <exception cref="T:System.OperationCanceledException">The cancellation token was canceled. This exception is stored into the returned task.</exception>
  /// <returns>A task that represents the asynchronous connection operation.</returns>
  public static ValueTask ConnectAsync(Socket socket, EndPoint remoteEP, CancellationToken cancellationToken);

  /// <summary>Establishes a connection to a remote host. The host is specified by an IP address and a port number.</summary>
  /// <param name="socket">The socket to perform the connect operation on.</param>
  /// <param name="address">The IP address of the remote host.</param>
  /// <param name="port">The port number of the remote host.</param>
  /// <exception cref="T:System.ArgumentNullException">The `address` parameter cannot be null.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`port` is less than `System.Net.IPEndPoint.MinPort`. -or- `port` is greater than `System.Net.IPEndPoint.MaxPort`.</exception>
  /// <exception cref="T:System.InvalidOperationException">The `System.Net.Sockets.Socket` is listening.</exception>
  /// <exception cref="T:System.Net.Sockets.SocketException">An error occurred when attempting to access the socket.</exception>
  /// <exception cref="T:System.ObjectDisposedException">The `System.Net.Sockets.Socket` has been closed.</exception>
  /// <exception cref="T:System.Security.SecurityException">A caller higher in the call stack does not have permission for the requested operation.</exception>
  /// <returns>A task that represents an asynchronous connection operation.</returns>
  public static Task ConnectAsync(Socket socket, IPAddress address, int port);

  /// <summary>Establishes a connection to a remote host, which is specified by an IP address and a port number.</summary>
  /// <param name="socket">The socket to perform the connect operation on.</param>
  /// <param name="address">The IP address of the remote host.</param>
  /// <param name="port">The port number of the remote host.</param>
  /// <param name="cancellationToken">A cancellation token that can be used to signal the asynchronous operation should be canceled.</param>
  /// <exception cref="T:System.ArgumentNullException">The `address` parameter cannot be null.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`port` is less than `System.Net.IPEndPoint.MinPort`. -or- `port` is greater than `System.Net.IPEndPoint.MaxPort`.</exception>
  /// <exception cref="T:System.InvalidOperationException">The `System.Net.Sockets.Socket` is listening.</exception>
  /// <exception cref="T:System.Net.Sockets.SocketException">An error occurred when attempting to access the socket.</exception>
  /// <exception cref="T:System.ObjectDisposedException">The `System.Net.Sockets.Socket` has been closed.</exception>
  /// <exception cref="T:System.Security.SecurityException">A caller higher in the call stack does not have permission for the requested operation.</exception>
  /// <exception cref="T:System.OperationCanceledException">The cancellation token was canceled. This exception is stored into the returned task.</exception>
  /// <returns>A task that represents the asynchronous connection operation.</returns>
  public static ValueTask ConnectAsync(Socket socket, IPAddress address, int port, CancellationToken cancellationToken);

  /// <summary>Establishes a connection to a remote host. The host is specified by an array of IP addresses and a port number.</summary>
  /// <param name="socket">The socket that the connect operation is performed on.</param>
  /// <param name="addresses">The IP addresses of the remote host.</param>
  /// <param name="port">The port number of the remote host.</param>
  /// <exception cref="T:System.ArgumentNullException">The `addresses` parameter cannot be null.</exception>
  /// <exception cref="T:System.ArgumentException">The `addresses` parameter cannot be empty array.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`port` is less than `System.Net.IPEndPoint.MinPort`. -or- `port` is greater than `System.Net.IPEndPoint.MaxPort`.</exception>
  /// <exception cref="T:System.InvalidOperationException">The `System.Net.Sockets.Socket` is listening.</exception>
  /// <exception cref="T:System.Net.Sockets.SocketException">An error occurred when attempting to access the socket.</exception>
  /// <exception cref="T:System.ObjectDisposedException">The `System.Net.Sockets.Socket` has been closed.</exception>
  /// <exception cref="T:System.Security.SecurityException">A caller higher in the call stack does not have permission for the requested operation.</exception>
  /// <returns>A task that represents the asynchronous connect operation.</returns>
  public static Task ConnectAsync(Socket socket, IPAddress[] addresses, int port);

  /// <summary>Establishes a connection to a remote host, which is specified by an array of IP addresses and a port number.</summary>
  /// <param name="socket">The socket that the connect operation is performed on.</param>
  /// <param name="addresses">The IP addresses of the remote host.</param>
  /// <param name="port">The port number of the remote host.</param>
  /// <param name="cancellationToken">A cancellation token that can be used to signal the asynchronous operation should be canceled.</param>
  /// <exception cref="T:System.ArgumentNullException">The `addresses` parameter cannot be null.</exception>
  /// <exception cref="T:System.ArgumentException">The `addresses` parameter cannot be empty array.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`port` is less than `System.Net.IPEndPoint.MinPort`. -or- `port` is greater than `System.Net.IPEndPoint.MaxPort`.</exception>
  /// <exception cref="T:System.InvalidOperationException">The `System.Net.Sockets.Socket` is listening.</exception>
  /// <exception cref="T:System.Net.Sockets.SocketException">An error occurred when attempting to access the socket.</exception>
  /// <exception cref="T:System.ObjectDisposedException">The `System.Net.Sockets.Socket` has been closed.</exception>
  /// <exception cref="T:System.Security.SecurityException">A caller higher in the call stack does not have permission for the requested operation.</exception>
  /// <exception cref="T:System.OperationCanceledException">The cancellation token was canceled. This exception is stored into the returned task.</exception>
  /// <returns>A task that represents the asynchronous connection operation.</returns>
  public static ValueTask ConnectAsync(Socket socket, IPAddress[] addresses, int port, CancellationToken cancellationToken);

  /// <summary>Establishes a connection to a remote host. The host is specified by a host name and a port number.</summary>
  /// <param name="socket">The socket to perform the connect operation on.</param>
  /// <param name="host">The name of the remote host.</param>
  /// <param name="port">The port number of the remote host.</param>
  /// <exception cref="T:System.ArgumentNullException">The `host` parameter cannot be null.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`port` is less than `System.Net.IPEndPoint.MinPort`. -or- `port` is greater than `System.Net.IPEndPoint.MaxPort`.</exception>
  /// <exception cref="T:System.InvalidOperationException">The `System.Net.Sockets.Socket` is listening.</exception>
  /// <exception cref="T:System.Net.Sockets.SocketException">An error occurred when attempting to access the socket.</exception>
  /// <exception cref="T:System.ObjectDisposedException">The `System.Net.Sockets.Socket` has been closed.</exception>
  /// <exception cref="T:System.Security.SecurityException">A caller higher in the call stack does not have permission for the requested operation.</exception>
  /// <returns>An asynchronous task.</returns>
  public static Task ConnectAsync(Socket socket, string host, int port);

  /// <summary>Establishes a connection to a remote host, which is specified by a host name and a port number.</summary>
  /// <param name="socket">The socket to perform the connect operation on.</param>
  /// <param name="host">The name of the remote host.</param>
  /// <param name="port">The port number of the remote host.</param>
  /// <param name="cancellationToken">A cancellation token that can be used to signal the asynchronous operation should be canceled.</param>
  /// <exception cref="T:System.ArgumentNullException">The `host` parameter cannot be null.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`port` is less than `System.Net.IPEndPoint.MinPort`. -or- `port` is greater than `System.Net.IPEndPoint.MaxPort`.</exception>
  /// <exception cref="T:System.InvalidOperationException">The `System.Net.Sockets.Socket` is listening.</exception>
  /// <exception cref="T:System.Net.Sockets.SocketException">An error occurred when attempting to access the socket.</exception>
  /// <exception cref="T:System.ObjectDisposedException">The `System.Net.Sockets.Socket` has been closed.</exception>
  /// <exception cref="T:System.Security.SecurityException">A caller higher in the call stack does not have permission for the requested operation.</exception>
  /// <exception cref="T:System.OperationCanceledException">The cancellation token was canceled. This exception is stored into the returned task.</exception>
  /// <returns>A task that represents an asynchronous connection operation.</returns>
  public static ValueTask ConnectAsync(Socket socket, string host, int port, CancellationToken cancellationToken);

  /// <summary>Receives data from a connected socket.</summary>
  /// <param name="socket">The socket to perform the receive operation on.</param>
  /// <param name="buffer">An array that is the storage location for the received data.</param>
  /// <param name="socketFlags">A bitwise combination of the `System.Net.Sockets.SocketFlags` values.</param>
  /// <exception cref="T:System.ObjectDisposedException">The `System.Net.Sockets.Socket` has been closed.</exception>
  /// <exception cref="T:System.Net.Sockets.SocketException">An error occurred when attempting to access the socket.</exception>
  /// <returns>A task that represents the asynchronous receive operation. The value of the `TResult` parameter contains the number of bytes received.</returns>
  public static Task<int> ReceiveAsync(Socket socket, ArraySegment<byte> buffer, SocketFlags socketFlags);

  /// <summary>Receives data from a connected socket.</summary>
  /// <param name="socket">The socket to perform the receive operation on.</param>
  /// <param name="buffers">An array that is the storage location for the received data.</param>
  /// <param name="socketFlags">A bitwise combination of the `System.Net.Sockets.SocketFlags` values.</param>
  /// <exception cref="T:System.ArgumentNullException">The `buffers` parameter was null.</exception>
  /// <exception cref="T:System.ObjectDisposedException">The `System.Net.Sockets.Socket` has been closed.</exception>
  /// <exception cref="T:System.Net.Sockets.SocketException">An error occurred when attempting to access the socket.</exception>
  /// <returns>A task that represents the asynchronous receive operation. The value of the `TResult` parameter contains the number of bytes received.</returns>
  public static Task<int> ReceiveAsync(Socket socket, IList<ArraySegment<byte>> buffers, SocketFlags socketFlags);

  /// <summary>Receives data from a connected socket.</summary>
  /// <param name="socket">The socket to perform the receive operation on.</param>
  /// <param name="buffer">A region of memory that is the storage location for the received data.</param>
  /// <param name="socketFlags">A bitwise combination of the `System.Net.Sockets.SocketFlags` values.</param>
  /// <param name="cancellationToken">A cancellation token that can be used to signal the asynchronous operation should be canceled.</param>
  /// <exception cref="T:System.ObjectDisposedException">The `System.Net.Sockets.Socket` has been closed.</exception>
  /// <exception cref="T:System.Net.Sockets.SocketException">An error occurred when attempting to access the socket.</exception>
  /// <exception cref="T:System.OperationCanceledException">The cancellation token was canceled. This exception is stored into the returned task.</exception>
  /// <returns>A task that completes with the number of bytes received, or 0 if the end of the stream has been reached.</returns>
  public static ValueTask<int> ReceiveAsync(Socket socket, Memory<byte> buffer, SocketFlags socketFlags, CancellationToken cancellationToken = default);

  /// <summary>Receives data from a specified network device.</summary>
  /// <param name="socket">The socket to perform the ReceiveFrom operation on.</param>
  /// <param name="buffer">An array of type Byte that is the storage location for the received data.</param>
  /// <param name="socketFlags">A bitwise combination of the `System.Net.Sockets.SocketFlags` values.</param>
  /// <param name="remoteEndPoint">An EndPoint that represents the source of the data.</param>
  /// <exception cref="T:System.ArgumentNullException">`buffer` is `null`. -or- `remoteEndPoint` is `null`.</exception>
  /// <exception cref="T:System.Net.Sockets.SocketException">An error occurred when attempting to access the socket.</exception>
  /// <exception cref="T:System.ObjectDisposedException">The `System.Net.Sockets.Socket` has been closed.</exception>
  /// <exception cref="T:System.Security.SecurityException">A caller in the call stack does not have the required permissions.</exception>
  /// <returns>An asynchronous Task that completes with a SocketReceiveFromResult struct.</returns>
  public static Task<SocketReceiveFromResult> ReceiveFromAsync(Socket socket, ArraySegment<byte> buffer, SocketFlags socketFlags, EndPoint remoteEndPoint);

  /// <summary>Receives the specified number of bytes of data into the specified location of the data buffer, using the specified `System.Net.Sockets.SocketFlags`, and stores the endpoint and packet information.</summary>
  /// <param name="socket">The socket to perform the operation on.</param>
  /// <param name="buffer">An array that is the storage location for received data.</param>
  /// <param name="socketFlags">A bitwise combination of the `System.Net.Sockets.SocketFlags` values.</param>
  /// <param name="remoteEndPoint">An `System.Net.EndPoint`, that represents the remote server.</param>
  /// <exception cref="T:System.ObjectDisposedException">The `System.Net.Sockets.Socket` object has been closed.</exception>
  /// <exception cref="T:System.ArgumentNullException">The `remoteEndPoint` is `null`.</exception>
  /// <exception cref="T:System.InvalidOperationException">You must call the Bind method before performing this operation.</exception>
  /// <returns>An asynchronous Task that completes with a `System.Net.Sockets.SocketReceiveMessageFromResult` struct.</returns>
  public static Task<SocketReceiveMessageFromResult> ReceiveMessageFromAsync(Socket socket, ArraySegment<byte> buffer, SocketFlags socketFlags, EndPoint remoteEndPoint);

  /// <summary>Sends data to a connected socket.</summary>
  /// <param name="socket">The socket to perform the operation on.</param>
  /// <param name="buffer">An array of type Byte that contains the data to send.</param>
  /// <param name="socketFlags">A bitwise combination of the `System.Net.Sockets.SocketFlags` values.</param>
  /// <exception cref="T:System.Net.Sockets.SocketException">An error occurred when attempting to access the socket.</exception>
  /// <exception cref="T:System.ObjectDisposedException">The `System.Net.Sockets.Socket` has been closed.</exception>
  /// <returns>An asynchronous task that completes with number of bytes sent to the socket if the operation was successful. Otherwise, the task will complete with an invalid socket error.</returns>
  public static Task<int> SendAsync(Socket socket, ArraySegment<byte> buffer, SocketFlags socketFlags);

  /// <summary>Sends data to a connected socket.</summary>
  /// <param name="socket">The socket to perform the operation on.</param>
  /// <param name="buffers">An array that contains the data to send.</param>
  /// <param name="socketFlags">A bitwise combination of the `System.Net.Sockets.SocketFlags` values.</param>
  /// <exception cref="T:System.ArgumentNullException">`buffers` is `null`.</exception>
  /// <exception cref="T:System.Net.Sockets.SocketException">An error occurred when attempting to access the socket.</exception>
  /// <exception cref="T:System.ObjectDisposedException">The `System.Net.Sockets.Socket` has been closed.</exception>
  /// <returns>An asynchronous task that completes with number of bytes sent to the socket if the operation was successful. Otherwise, the task will complete with an invalid socket error.</returns>
  public static Task<int> SendAsync(Socket socket, IList<ArraySegment<byte>> buffers, SocketFlags socketFlags);

  /// <summary>Sends data to a connected socket.</summary>
  /// <param name="socket">The socket to perform the operation on.</param>
  /// <param name="buffer">A region of memory that contains the data to send.</param>
  /// <param name="socketFlags">A bitwise combination of the `System.Net.Sockets.SocketFlags` values.</param>
  /// <param name="cancellationToken">A cancellation token that can be used to signal the asynchronous operation should be canceled.</param>
  /// <exception cref="T:System.Net.Sockets.SocketException">An error occurred when attempting to access the socket.</exception>
  /// <exception cref="T:System.ObjectDisposedException">The `System.Net.Sockets.Socket` has been closed.</exception>
  /// <exception cref="T:System.OperationCanceledException">The cancellation token was canceled. This exception is stored into the returned task.</exception>
  /// <returns>A task that completes with number of bytes sent to the socket if the operation was successful. Otherwise, the task will complete with an invalid socket error.</returns>
  public static ValueTask<int> SendAsync(Socket socket, ReadOnlyMemory<byte> buffer, SocketFlags socketFlags, CancellationToken cancellationToken = default);

  /// <summary>Sends data asynchronously to a specific remote host.</summary>
  /// <param name="socket">The socket to perform the operation on.</param>
  /// <param name="buffer">An array that contains the data to send.</param>
  /// <param name="socketFlags">A bitwise combination of the `System.Net.Sockets.SocketFlags` values.</param>
  /// <param name="remoteEP">An `System.Net.EndPoint` that represents the remote device.</param>
  /// <exception cref="T:System.ArgumentNullException">`remoteEP` is `null`.</exception>
  /// <exception cref="T:System.Net.Sockets.SocketException">An error occurred when attempting to access the socket.</exception>
  /// <exception cref="T:System.ObjectDisposedException">The `System.Net.Sockets.Socket` has been closed.</exception>
  /// <returns>An asynchronous task that completes with number of bytes sent if the operation was successful. Otherwise, the task will complete with an invalid socket error.</returns>
  public static Task<int> SendToAsync(Socket socket, ArraySegment<byte> buffer, SocketFlags socketFlags, EndPoint remoteEP);
}

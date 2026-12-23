using System.Net.Security;

/// <summary>Provides methods for passing credentials across a stream and requesting or performing authentication for client-server applications.</summary>
public class AuthenticatedStream : Stream {

  /// <summary>Gets a `System.Boolean` value that indicates whether authentication was successful.</summary>
  /// <returns>`true` if successful authentication occurred; otherwise, `false`.</returns>
  public bool IsAuthenticated { get; }

  /// <summary>Gets a `System.Boolean` value that indicates whether data sent using this `System.Net.Security.AuthenticatedStream` is encrypted.</summary>
  /// <returns>`true` if data is encrypted before being transmitted over the network and decrypted when it reaches the remote endpoint; otherwise, `false`.</returns>
  public bool IsEncrypted { get; }

  /// <summary>Gets a `System.Boolean` value that indicates whether both server and client have been authenticated.</summary>
  /// <returns>`true` if the client and server have been authenticated; otherwise, `false`.</returns>
  public bool IsMutuallyAuthenticated { get; }

  /// <summary>Gets a `System.Boolean` value that indicates whether the local side of the connection was authenticated as the server.</summary>
  /// <returns>`true` if the local endpoint was authenticated as the server side of a client-server authenticated connection; `false` if the local endpoint was authenticated as the client.</returns>
  public bool IsServer { get; }

  /// <summary>Gets a `System.Boolean` value that indicates whether the data sent using this stream is signed.</summary>
  /// <returns>`true` if the data is signed before being transmitted; otherwise, `false`.</returns>
  public bool IsSigned { get; }

  /// <summary>Gets whether the stream used by this `System.Net.Security.AuthenticatedStream` for sending and receiving data has been left open.</summary>
  /// <returns>`true` if the inner stream has been left open; otherwise, `false`.</returns>
  public bool LeaveInnerStreamOpen { get; }

  /// <summary>Asynchronously releases the unmanaged and managed resources used by the `System.Net.Security.AuthenticatedStream`.</summary>
  /// <returns>A task that represents the asynchronous dispose operation.</returns>
  public ValueTask DisposeAsync();
}

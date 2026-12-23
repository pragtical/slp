using System.Net.Sockets;

/// <summary>Represents a Unix Domain Socket endpoint as a path.</summary>
public class UnixDomainSocketEndPoint : EndPoint {

  /// <summary>Gets the address family to which the endpoint belongs.</summary>
  /// <returns>One of the `System.Net.Sockets.UnixDomainSocketEndPoint.AddressFamily` values.</returns>
  public AddressFamily AddressFamily { get; }

  /// <summary>Initializes a new instance of the `System.Net.Sockets.UnixDomainSocketEndPoint` with the file path to connect a unix domain socket over.</summary>
  /// <param name="path">The path to connect a unix domain socket over.</param>
  /// <exception cref="T:System.ArgumentNullException">`path` is `null`.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`path` is of an invalid length for use with domain sockets on this platform. The length must be between 1 and the allowed native path length.</exception>
  /// <exception cref="T:System.PlatformNotSupportedException">The current OS does not support Unix Domain Sockets.</exception>
  public UnixDomainSocketEndPoint(string path);

  /// <summary>Creates an `System.Net.EndPoint` instance from a `System.Net.SocketAddress` instance.</summary>
  /// <param name="socketAddress">The socket address that serves as the endpoint for a connection.</param>
  /// <returns>A new `System.Net.EndPoint` instance that is initialized from the specified `System.Net.SocketAddress` instance.</returns>
  public EndPoint Create(SocketAddress socketAddress);

  /// <summary>Determines whether the specified object is equal to the current `System.Net.Sockets.UnixDomainSocketEndPoint`.</summary>
  /// <param name="obj">The object to compare with the current `System.Net.Sockets.UnixDomainSocketEndPoint`.</param>
  /// <returns>`true` if the specified object is equal to the current `System.Net.Sockets.UnixDomainSocketEndPoint`; otherwise, `false`.</returns>
  public bool Equals(object obj);

  /// <summary>Returns a hash value for a `System.Net.Sockets.UnixDomainSocketEndPoint` instance.</summary>
  /// <returns>An integer hash value.</returns>
  public int GetHashCode();

  /// <summary>Serializes endpoint information into a `System.Net.SocketAddress` instance.</summary>
  /// <returns>A `System.Net.SocketAddress` instance that contains the endpoint information.</returns>
  public SocketAddress Serialize();

  /// <summary>Gets the path represented by this `System.Net.Sockets.UnixDomainSocketEndPoint` instance.</summary>
  /// <returns>The path represented by this `System.Net.Sockets.UnixDomainSocketEndPoint` instance.</returns>
  public string ToString();
}

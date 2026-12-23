using System.Net;

/// <summary>Identifies a network address. This is an `abstract` class.</summary>
public class EndPoint {

  /// <summary>Gets the address family to which the endpoint belongs.</summary>
  /// <exception cref="T:System.NotImplementedException">Any attempt is made to get or set the property when the property is not overridden in a descendant class.</exception>
  /// <returns>One of the `System.Net.Sockets.AddressFamily` values.</returns>
  public AddressFamily AddressFamily { get; }

  /// <summary>Creates an `System.Net.EndPoint` instance from a `System.Net.SocketAddress` instance.</summary>
  /// <param name="socketAddress">The socket address that serves as the endpoint for a connection.</param>
  /// <exception cref="T:System.NotImplementedException">Any attempt is made to access the method when the method is not overridden in a descendant class.</exception>
  /// <returns>A new `System.Net.EndPoint` instance that is initialized from the specified `System.Net.SocketAddress` instance.</returns>
  public EndPoint Create(SocketAddress socketAddress);

  /// <summary>Serializes endpoint information into a `System.Net.SocketAddress` instance.</summary>
  /// <exception cref="T:System.NotImplementedException">Any attempt is made to access the method when the method is not overridden in a descendant class.</exception>
  /// <returns>A `System.Net.SocketAddress` instance that contains the endpoint information.</returns>
  public SocketAddress Serialize();
}

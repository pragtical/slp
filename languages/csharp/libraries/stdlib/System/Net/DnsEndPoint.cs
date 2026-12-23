using System.Net;

/// <summary>Represents a network endpoint as a host name or a string representation of an IP address and a port number.</summary>
public class DnsEndPoint : EndPoint {

  /// <summary>Gets the Internet Protocol (IP) address family.</summary>
  /// <returns>One of the `System.Net.Sockets.AddressFamily` values.</returns>
  public AddressFamily AddressFamily { get; }

  /// <summary>Gets the host name or string representation of the Internet Protocol (IP) address of the host.</summary>
  /// <returns>A host name or string representation of an IP address.</returns>
  public string Host { get; }

  /// <summary>Gets the port number of the `System.Net.DnsEndPoint`.</summary>
  /// <returns>An integer value in the range 0 to 0xffff indicating the port number of the `System.Net.DnsEndPoint`.</returns>
  public int Port { get; }

  /// <summary>Initializes a new instance of the `System.Net.DnsEndPoint` class with the host name or string representation of an IP address and a port number.</summary>
  /// <param name="host">The host name or a string representation of the IP address.</param>
  /// <param name="port">The port number associated with the address, or 0 to specify any available port. `port` is in host order.</param>
  /// <exception cref="T:System.ArgumentException">The `host` parameter contains an empty string.</exception>
  /// <exception cref="T:System.ArgumentNullException">The `host` parameter is a `null`.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`port` is less than `System.Net.IPEndPoint.MinPort`. -or- `port` is greater than `System.Net.IPEndPoint.MaxPort`.</exception>
  public DnsEndPoint(string host, int port);

  /// <summary>Initializes a new instance of the `System.Net.DnsEndPoint` class with the host name or string representation of an IP address, a port number, and an address family.</summary>
  /// <param name="host">The host name or a string representation of the IP address.</param>
  /// <param name="port">The port number associated with the address, or 0 to specify any available port. `port` is in host order.</param>
  /// <param name="addressFamily">One of the `System.Net.Sockets.AddressFamily` values.</param>
  /// <exception cref="T:System.ArgumentException">The `host` parameter contains an empty string. -or- `addressFamily` is `System.Net.Sockets.AddressFamily.Unknown`.</exception>
  /// <exception cref="T:System.ArgumentNullException">The `host` parameter is a `null`.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`port` is less than `System.Net.IPEndPoint.MinPort`. -or- `port` is greater than `System.Net.IPEndPoint.MaxPort`.</exception>
  public DnsEndPoint(string host, int port, AddressFamily addressFamily);

  /// <summary>Compares two `System.Net.DnsEndPoint` objects.</summary>
  /// <param name="comparand">A `System.Net.DnsEndPoint` instance to compare to the current instance.</param>
  /// <returns>`true` if the two `System.Net.DnsEndPoint` instances are equal; otherwise, `false`.</returns>
  public bool Equals(object comparand);

  /// <summary>Returns a hash value for a `System.Net.DnsEndPoint`.</summary>
  /// <returns>An integer hash value for the `System.Net.DnsEndPoint`.</returns>
  public int GetHashCode();

  /// <summary>Returns the host name or string representation of the IP address and port number of the `System.Net.DnsEndPoint`.</summary>
  /// <returns>A string containing the address family, host name or IP address string, and the port number of the specified `System.Net.DnsEndPoint`.</returns>
  public string ToString();
}

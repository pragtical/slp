using System.Net;

/// <summary>Represents a network endpoint as an IP address and a port number.</summary>
public class IPEndPoint : EndPoint {

  /// <summary>Specifies the maximum value that can be assigned to the `System.Net.IPEndPoint.Port` property. The MaxPort value is set to 0x0000FFFF. This field is read-only.</summary>
  public const int MaxPort;

  /// <summary>Specifies the minimum value that can be assigned to the `System.Net.IPEndPoint.Port` property. This field is read-only.</summary>
  public const int MinPort;

  /// <summary>Gets or sets the IP address of the endpoint.</summary>
  /// <returns>An `System.Net.IPAddress` instance containing the IP address of the endpoint.</returns>
  public IPAddress Address { get; set; }

  /// <summary>Gets the Internet Protocol (IP) address family.</summary>
  /// <returns>Returns `System.Net.Sockets.AddressFamily.InterNetwork`.</returns>
  public AddressFamily AddressFamily { get; }

  /// <summary>Gets or sets the port number of the endpoint.</summary>
  /// <exception cref="T:System.ArgumentOutOfRangeException">The value that was specified for a set operation is less than `System.Net.IPEndPoint.MinPort` or greater than `System.Net.IPEndPoint.MaxPort`.</exception>
  /// <returns>An integer value in the range `System.Net.IPEndPoint.MinPort` to `System.Net.IPEndPoint.MaxPort` indicating the port number of the endpoint.</returns>
  public int Port { get; set; }

  /// <summary>Initializes a new instance of the `System.Net.IPEndPoint` class with the specified address and port number.</summary>
  /// <param name="address">The IP address of the Internet host. For example, the value 0x2414188f in big-endian format would be the IP address "143.24.20.36".</param>
  /// <param name="port">The port number associated with the `address`, or 0 to specify any available port. `port` is in host order.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`port` is less than `System.Net.IPEndPoint.MinPort`. -or- `port` is greater than `System.Net.IPEndPoint.MaxPort`. -or- `address` is less than 0 or greater than 0x00000000FFFFFFFF.</exception>
  public IPEndPoint(long address, int port);

  /// <summary>Initializes a new instance of the `System.Net.IPEndPoint` class with the specified address and port number.</summary>
  /// <param name="address">An `System.Net.IPAddress`.</param>
  /// <param name="port">The port number associated with the `address`, or 0 to specify any available port. `port` is in host order.</param>
  /// <exception cref="T:System.ArgumentNullException">`address` is `null`.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`port` is less than `System.Net.IPEndPoint.MinPort`. -or- `port` is greater than `System.Net.IPEndPoint.MaxPort`.</exception>
  public IPEndPoint(IPAddress address, int port);

  /// <summary>Creates an endpoint from a socket address.</summary>
  /// <param name="socketAddress">The `System.Net.SocketAddress` to use for the endpoint.</param>
  /// <exception cref="T:System.ArgumentException">The AddressFamily of `socketAddress` is not equal to the AddressFamily of the current instance. -or- `socketAddress`.Size &lt; 8.</exception>
  /// <returns>An `System.Net.EndPoint` instance using the specified socket address.</returns>
  public EndPoint Create(SocketAddress socketAddress);

  /// <summary>Determines whether the specified `System.Object` is equal to the current `System.Object`.</summary>
  /// <param name="comparand">The `System.Object` to compare with the current `System.Object`.</param>
  /// <returns>`true` if the specified `System.Object` is equal to the current `System.Object`; otherwise, `false`.</returns>
  public bool Equals(object comparand);

  /// <summary>Returns a hash value for a `System.Net.IPEndPoint` instance.</summary>
  /// <returns>An integer hash value.</returns>
  public int GetHashCode();

  /// <summary>Converts an IP network endpoint (address and port) represented as a read-only span to an `System.Net.IPEndPoint` instance.</summary>
  /// <param name="s">A read-only span that contains an IP endpoint in dotted-quad notation or network byte order for IPv4 and in colon-hexadecimal notation for IPv6.</param>
  /// <exception cref="T:System.ArgumentNullException">`s` is `null`.</exception>
  /// <exception cref="T:System.FormatException">`s` is not a valid IP endpoint.</exception>
  /// <returns>The object representation of an IP network endpoint.</returns>
  public static IPEndPoint Parse(ReadOnlySpan<char> s);

  /// <summary>Converts an IP network endpoint (address and port) represented as a string to an `System.Net.IPEndPoint` instance.</summary>
  /// <param name="s">A string that contains an IP endpoint in dotted-quad notation or network byte order for IPv4 and in colon-hexadecimal notation for IPv6.</param>
  /// <exception cref="T:System.ArgumentNullException">`s` is `null`.</exception>
  /// <exception cref="T:System.FormatException">`s` is not a valid IP endpoint.</exception>
  /// <returns>The object representation of an IP network endpoint.</returns>
  public static IPEndPoint Parse(string s);

  /// <summary>Serializes endpoint information into a `System.Net.SocketAddress` instance.</summary>
  /// <returns>A `System.Net.SocketAddress` instance containing the socket address for the endpoint.</returns>
  public SocketAddress Serialize();

  /// <summary>Returns the IP address and port number of the specified endpoint.</summary>
  /// <returns>A string containing the IP address and the port number of the specified endpoint (for example, 192.168.1.2:80).</returns>
  public string ToString();

  /// <summary>Tries to convert an IP network endpoint (address and port) represented as a read-only span to its `System.Net.IPEndPoint` equivalent, and returns a value that indicates whether the conversion succeeded.</summary>
  /// <param name="s">The IP endpoint to validate.</param>
  /// <param name="result">When this method returns, the `System.Net.IPEndPoint` version of `s`.</param>
  /// <returns>`true` if `s` can be parsed as an IP endpoint; otherwise, `false`.</returns>
  public static bool TryParse(ReadOnlySpan<char> s, out IPEndPoint result);

  /// <summary>Tries to convert an IP network endpoint (address and port) represented as a string to its `System.Net.IPEndPoint` equivalent, and returns a value that indicates whether the conversion succeeded.</summary>
  /// <param name="s">The IP endpoint to validate.</param>
  /// <param name="result">When this method returns, the `System.Net.IPEndPoint` version of `s`.</param>
  /// <returns>`true` if `s` can be parsed as an IP endpoint; otherwise, `false`.</returns>
  public static bool TryParse(string s, out IPEndPoint result);

  /// <summary>Call `IPEndPoint.Parse(utf8Text)` to obtain a `IPEndPoint` value.</summary>
  public static IPEndPoint Parse(ReadOnlySpan<byte> utf8Text);

  /// <summary>Call `IPEndPoint.TryParse(utf8Text, result)` to obtain a `bool` value.</summary>
  public static bool TryParse(ReadOnlySpan<byte> utf8Text, out IPEndPoint result);

  /// <summary>Call `TryFormat(destination, charsWritten)` to obtain a `bool` value.</summary>
  public bool TryFormat(Span<char> destination, out int charsWritten);

  /// <summary>Call `TryFormat(utf8Destination, bytesWritten)` to obtain a `bool` value.</summary>
  public bool TryFormat(Span<byte> utf8Destination, out int bytesWritten);
}

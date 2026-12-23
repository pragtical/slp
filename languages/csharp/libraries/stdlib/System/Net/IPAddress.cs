using System.Net;

/// <summary>Provides an Internet Protocol (IP) address.</summary>
public class IPAddress {

  /// <summary>Provides an IP address that indicates that the server must listen for client activity on all network interfaces. This field is read-only.</summary>
  public static IPAddress Any;

  /// <summary>Provides the IP broadcast address. This field is read-only.</summary>
  public static IPAddress Broadcast;

  /// <summary>The `System.Net.Sockets.Socket.Bind(System.Net.EndPoint)` method uses the `System.Net.IPAddress.IPv6Any` field to indicate that a `System.Net.Sockets.Socket` must listen for client activity on all network interfaces.</summary>
  public static IPAddress IPv6Any;

  /// <summary>Provides the IP loopback address. This property is read-only.</summary>
  public static IPAddress IPv6Loopback;

  /// <summary>Provides an IP address that indicates that no network interface should be used. This property is read-only.</summary>
  public static IPAddress IPv6None;

  /// <summary>Provides the IP loopback address. This field is read-only.</summary>
  public static IPAddress Loopback;

  /// <summary>Provides an IP address that indicates that no network interface should be used. This field is read-only.</summary>
  public static IPAddress None;

  /// <summary>An Internet Protocol (IP) address.</summary>
  /// <exception cref="T:System.Net.Sockets.SocketException">The address family is `System.Net.Sockets.AddressFamily.InterNetworkV6`.</exception>
  /// <returns>The long value of the IP address.</returns>
  public long Address { get; set; }

  /// <summary>Gets the address family of the IP address.</summary>
  /// <returns>Returns `System.Net.Sockets.AddressFamily.InterNetwork` for IPv4 or `System.Net.Sockets.AddressFamily.InterNetworkV6` for IPv6.</returns>
  public AddressFamily AddressFamily { get; }

  /// <summary>Gets whether the IP address is an IPv4-mapped IPv6 address.</summary>
  /// <returns>Returns `System.Boolean`. `true` if the IP address is an IPv4-mapped IPv6 address; otherwise, `false`.</returns>
  public bool IsIPv4MappedToIPv6 { get; }

  /// <summary>Gets whether the address is an IPv6 link local address.</summary>
  /// <returns>`true` if the IP address is an IPv6 link local address; otherwise, `false`.</returns>
  public bool IsIPv6LinkLocal { get; }

  /// <summary>Gets whether the address is an IPv6 multicast global address.</summary>
  /// <returns>`true` if the IP address is an IPv6 multicast global address; otherwise, `false`.</returns>
  public bool IsIPv6Multicast { get; }

  /// <summary>Gets whether the address is an IPv6 site local address.</summary>
  /// <returns>`true` if the IP address is an IPv6 site local address; otherwise, `false`.</returns>
  public bool IsIPv6SiteLocal { get; }

  /// <summary>Gets whether the address is an IPv6 Teredo address.</summary>
  /// <returns>`true` if the IP address is an IPv6 Teredo address; otherwise, `false`.</returns>
  public bool IsIPv6Teredo { get; }

  /// <summary>Gets whether the address is an IPv6 Unique Local address.</summary>
  public bool IsIPv6UniqueLocal { get; }

  /// <summary>Gets or sets the IPv6 address scope identifier.</summary>
  /// <exception cref="T:System.Net.Sockets.SocketException">`AddressFamily` = `InterNetwork`.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">The scope identifier is &lt; 0 -or- The scope identifier is &gt; 0x00000000FFFFFFFF</exception>
  /// <returns>A long integer that specifies the scope of the address.</returns>
  public long ScopeId { get; set; }

  /// <summary>Initializes a new instance of the `System.Net.IPAddress` class with the address specified as a `System.Byte` array.</summary>
  /// <param name="address">The byte array value of the IP address.</param>
  /// <exception cref="T:System.ArgumentNullException">`address` is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">`address` contains a bad IP address.</exception>
  public IPAddress(byte[] address);

  /// <summary>Initializes a new instance of the `System.Net.IPAddress` class with the address specified as a `System.Byte` array and the specified scope identifier.</summary>
  /// <param name="address">The byte array value of the IP address.</param>
  /// <param name="scopeid">The long value of the scope identifier.</param>
  /// <exception cref="T:System.ArgumentNullException">`address` is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">`address` contains a bad IP address.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`scopeid` &lt; 0 or `scopeid` &gt; 0x00000000FFFFFFFF</exception>
  public IPAddress(byte[] address, long scopeid);

  /// <summary>Initializes a new instance of the `System.Net.IPAddress` class with the address specified as an `System.Int64`.</summary>
  /// <param name="newAddress">The long value of the IP address. For example, the value 0x2414188f in big-endian format would be the IP address "143.24.20.36".</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`newAddress` &lt; 0 or `newAddress` &gt; 0x00000000FFFFFFFF</exception>
  public IPAddress(long newAddress);

  /// <summary>Initializes a new instance of the `System.Net.IPAddress` class with the address specified as a byte span.</summary>
  /// <param name="address">The byte representation of the IP address, in network byte order, with the most significant byte first in index position 0.</param>
  /// <exception cref="T:System.ArgumentException">`address` contains a bad IP address.</exception>
  public IPAddress(ReadOnlySpan<byte> address);

  /// <summary>Initializes a new instance of the `System.Net.IPAddress` class with the address specified as a byte span and the specified scope identifier.</summary>
  /// <param name="address">The byte span value of the IP address.</param>
  /// <param name="scopeid">The long value of the scope identifier.</param>
  /// <exception cref="T:System.ArgumentException">`address` contains a bad IP address.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`scopeid` &lt; 0 -or- `scopeid` &gt; 0x00000000FFFFFFFF</exception>
  public IPAddress(ReadOnlySpan<byte> address, long scopeid);

  /// <summary>Compares two IP addresses.</summary>
  /// <param name="comparand">An `System.Net.IPAddress` instance to compare to the current instance.</param>
  /// <returns>`true` if the two addresses are equal; otherwise, `false`.</returns>
  public bool Equals(object comparand);

  /// <summary>Provides a copy of the `System.Net.IPAddress` as an array of bytes in network order.</summary>
  /// <returns>A `System.Byte` array.</returns>
  public byte[] GetAddressBytes();

  /// <summary>Returns a hash value for an IP address.</summary>
  /// <returns>An integer hash value.</returns>
  public int GetHashCode();

  /// <summary>Converts a short value from host byte order to network byte order.</summary>
  /// <param name="host">The number to convert, expressed in host byte order.</param>
  /// <returns>A short value, expressed in network byte order.</returns>
  public static short HostToNetworkOrder(short host);

  /// <summary>Converts an integer value from host byte order to network byte order.</summary>
  /// <param name="host">The number to convert, expressed in host byte order.</param>
  /// <returns>An integer value, expressed in network byte order.</returns>
  public static int HostToNetworkOrder(int host);

  /// <summary>Converts a long value from host byte order to network byte order.</summary>
  /// <param name="host">The number to convert, expressed in host byte order.</param>
  /// <returns>A long value, expressed in network byte order.</returns>
  public static long HostToNetworkOrder(long host);

  /// <summary>Indicates whether the specified IP address is the loopback address.</summary>
  /// <param name="address">An IP address.</param>
  /// <returns>`true` if `address` is the loopback address; otherwise, `false`.</returns>
  public static bool IsLoopback(IPAddress address);

  /// <summary>Determines whether the provided span contains a valid `System.Net.IPAddress`.</summary>
  /// <param name="utf8Text">The text to parse.</param>
  public static bool IsValidUtf8(ReadOnlySpan<byte> utf8Text);

  /// <summary>Determines whether the provided span contains a valid `System.Net.IPAddress`.</summary>
  /// <param name="ipSpan">The text to parse.</param>
  public static bool IsValid(ReadOnlySpan<char> ipSpan);

  /// <summary>Maps the `System.Net.IPAddress` object to an IPv4 address.</summary>
  /// <returns>Returns `System.Net.IPAddress`. An IPv4 address.</returns>
  public IPAddress MapToIPv4();

  /// <summary>Maps the `System.Net.IPAddress` object to an IPv6 address.</summary>
  /// <returns>Returns `System.Net.IPAddress`. An IPv6 address.</returns>
  public IPAddress MapToIPv6();

  /// <summary>Converts a short value from network byte order to host byte order.</summary>
  /// <param name="network">The number to convert, expressed in network byte order.</param>
  /// <returns>A short value, expressed in host byte order.</returns>
  public static short NetworkToHostOrder(short network);

  /// <summary>Converts an integer value from network byte order to host byte order.</summary>
  /// <param name="network">The number to convert, expressed in network byte order.</param>
  /// <returns>An integer value, expressed in host byte order.</returns>
  public static int NetworkToHostOrder(int network);

  /// <summary>Converts a long value from network byte order to host byte order.</summary>
  /// <param name="network">The number to convert, expressed in network byte order.</param>
  /// <returns>A long value, expressed in host byte order.</returns>
  public static long NetworkToHostOrder(long network);

  /// <summary>Converts an IP address represented as a character span to an `System.Net.IPAddress` instance.</summary>
  /// <param name="ipSpan">A character span that contains an IP address in dotted-quad notation for IPv4 and in colon-hexadecimal notation for IPv6.</param>
  /// <exception cref="T:System.FormatException">`ipString` is not a valid IP address.</exception>
  /// <returns>The converted IP address.</returns>
  public static IPAddress Parse(ReadOnlySpan<char> ipSpan);

  /// <summary>Converts an IP address string to an `System.Net.IPAddress` instance.</summary>
  /// <param name="ipString">A string that contains an IP address in dotted-quad notation for IPv4 and in colon-hexadecimal notation for IPv6.</param>
  /// <exception cref="T:System.ArgumentNullException">`ipString` is `null`.</exception>
  /// <exception cref="T:System.FormatException">`ipString` is not a valid IP address.</exception>
  /// <returns>An `System.Net.IPAddress` instance.</returns>
  public static IPAddress Parse(string ipString);

  /// <summary>Parses a span of UTF-8 characters into a value.</summary>
  /// <param name="utf8Text">The span of UTF-8 characters to parse.</param>
  /// <returns>The result of parsing `utf8Text`.</returns>
  public static IPAddress Parse(ReadOnlySpan<byte> utf8Text);

  /// <summary>Converts an Internet address to its standard notation.</summary>
  /// <exception cref="T:System.Net.Sockets.SocketException">The address family is `System.Net.Sockets.AddressFamily.InterNetworkV6` and the address is bad.</exception>
  /// <returns>A string that contains the IP address in either IPv4 dotted-quad or in IPv6 colon-hexadecimal notation.</returns>
  public string ToString();

  /// <summary>Tries to format the current IP address into the provided span.</summary>
  /// <param name="destination">When this method returns, the IP address as a span of characters.</param>
  /// <param name="charsWritten">When this method returns, the number of characters written into the span.</param>
  /// <returns>`true` if the formatting was successful; otherwise, `false`.</returns>
  public bool TryFormat(Span<char> destination, out int charsWritten);

  /// <summary>Tries to format the current IP address into the provided span.</summary>
  /// <param name="utf8Destination">The span into which to write the IP address as a span of UTF-8 bytes.</param>
  /// <param name="bytesWritten">When this method returns, contains the number of bytes written into the `utf8Destination`.</param>
  /// <returns>`true` if the formatting was successful; otherwise, `false`.</returns>
  public bool TryFormat(Span<byte> utf8Destination, out int bytesWritten);

  /// <summary>Tries to parse a span of characters into a value.</summary>
  /// <param name="ipSpan">The byte span to parse.</param>
  /// <param name="address">When this method returns, the `System.Net.IPAddress` version of the byte span.</param>
  /// <returns>`true` if `ipSpan` was able to be parsed as an IP address; otherwise, `false`.</returns>
  public static bool TryParse(ReadOnlySpan<char> ipSpan, out IPAddress address);

  /// <summary>Determines whether a string is a valid IP address.</summary>
  /// <param name="ipString">The string to parse.</param>
  /// <param name="address">The `System.Net.IPAddress` version of the string.</param>
  /// <returns>`true` if `ipString` was able to be parsed as an IP address; otherwise, `false`.</returns>
  public static bool TryParse(string ipString, out IPAddress address);

  /// <summary>Tries to parse a span of UTF-8 characters into a value.</summary>
  /// <param name="utf8Text">The span of UTF-8 characters to parse.</param>
  /// <param name="result">When this method returns, contains the result of successfully parsing `utf8Text` or an undefined value on failure.</param>
  /// <returns>`true` if `utf8Text` was successfully parsed; otherwise, `false`.</returns>
  public static bool TryParse(ReadOnlySpan<byte> utf8Text, out IPAddress result);

  /// <summary>Tries to write the current IP address into a span of bytes in network order.</summary>
  /// <param name="destination">When this method returns, the IP address as a span of bytes.</param>
  /// <param name="bytesWritten">When this method returns, the number of bytes written into the span.</param>
  /// <returns>`true` if the IP address is successfully written to the given span; otherwise, `false`.</returns>
  public bool TryWriteBytes(Span<byte> destination, out int bytesWritten);
}

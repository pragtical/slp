using System.Net;

/// <summary>Represents an IP network with an `System.Net.IPAddress` containing the network prefix and an `System.Int32` defining the prefix length.</summary>
public struct IPNetwork {

  /// <summary>Gets the `System.Net.IPAddress` that represents the prefix of the network.</summary>
  /// <returns>The `System.Net.IPAddress` that represents the prefix of the network.</returns>
  public IPAddress BaseAddress { get; }

  /// <summary>Gets the length of the network prefix in bits.</summary>
  /// <returns>The length of the network prefix in bits.</returns>
  public int PrefixLength { get; }

  /// <summary>Initializes a new instance of the `System.Net.IPNetwork` class with the specified `System.Net.IPAddress` and prefix length.</summary>
  /// <param name="baseAddress">The `System.Net.IPAddress` that represents the prefix of the network.</param>
  /// <param name="prefixLength">The length of the prefix in bits.</param>
  /// <exception cref="T:System.ArgumentNullException">The specified `baseAddress` is `null`.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">The specified `prefixLength` is smaller than 0 or longer than maximum length of `prefixLength`'s `System.Net.Sockets.AddressFamily`.</exception>
  /// <exception cref="T:System.ArgumentException">The specified `baseAddress` has non-zero bits after the network prefix.</exception>
  public IPNetwork(IPAddress baseAddress, int prefixLength);

  /// <summary>Determines whether a given `System.Net.IPAddress` is part of the network.</summary>
  /// <param name="address">The `System.Net.IPAddress` to check.</param>
  /// <exception cref="T:System.ArgumentNullException">The specified `address` is `null`.</exception>
  /// <returns>`true` if the `System.Net.IPAddress` is part of the network; otherwise, `false`.</returns>
  public bool Contains(IPAddress address);

  /// <summary>Indicates whether the current object is equal to another object of the same type.</summary>
  /// <param name="other">An object to compare with this object.</param>
  /// <exception cref="T:System.InvalidOperationException">The `System.Net.IPNetwork` instance is uninitialized.</exception>
  /// <returns>`true` if the current object is equal to the `other` parameter; otherwise, `false`.</returns>
  public bool Equals(IPNetwork other);

  /// <summary>Determines whether two `System.Net.IPNetwork` instances are equal.</summary>
  /// <param name="obj">The `System.Net.IPNetwork` instance to compare to this instance.</param>
  /// <exception cref="T:System.InvalidOperationException">The `System.Net.IPNetwork` instance is uninitialized.</exception>
  /// <returns>`true` if `obj` is an `System.Net.IPNetwork` instance and the networks are equal; otherwise `false`.</returns>
  public bool Equals(object obj);

  /// <summary>Returns the hash code for this instance.</summary>
  /// <returns>An integer hash value.</returns>
  public int GetHashCode();

  /// <summary>Converts a CIDR character span to an `System.Net.IPNetwork` instance.</summary>
  /// <param name="s">A character span that defines an IP network in CIDR notation.</param>
  /// <exception cref="T:System.FormatException">`s` is not a valid CIDR network string, or the address contains non-zero bits after the network prefix.</exception>
  /// <returns>An `System.Net.IPNetwork` instance.</returns>
  public static IPNetwork Parse(ReadOnlySpan<char> s);

  /// <summary>Converts a CIDR `System.String` to an `System.Net.IPNetwork` instance.</summary>
  /// <param name="s">A `System.String` that defines an IP network in CIDR notation.</param>
  /// <exception cref="T:System.ArgumentNullException">The specified string is `null`.</exception>
  /// <exception cref="T:System.FormatException">`s` is not a valid CIDR network string, or the address contains non-zero bits after the network prefix.</exception>
  /// <returns>An `System.Net.IPNetwork` instance.</returns>
  public static IPNetwork Parse(string s);

  /// <summary>Converts a UTF-8 CIDR character span to an `System.Net.IPNetwork` instance.</summary>
  /// <param name="utf8Text">A UTF-8 character span that defines an IP network in CIDR notation.</param>
  /// <exception cref="T:System.FormatException">`utf8Text` is not a valid UTF-8 CIDR network string, or the address contains non-zero bits after the network prefix.</exception>
  /// <returns>An `System.Net.IPNetwork` instance.</returns>
  public static IPNetwork Parse(ReadOnlySpan<byte> utf8Text);

  /// <summary>Converts the instance to a string containing the `System.Net.IPNetwork`'s CIDR notation.</summary>
  /// <returns>The `System.String` containing the `System.Net.IPNetwork`'s CIDR notation.</returns>
  public string ToString();

  /// <summary>Attempts to write the `System.Net.IPNetwork`'s CIDR notation to the given `destination` span and returns a value indicating whether the operation succeeded.</summary>
  /// <param name="destination">The destination span of characters.</param>
  /// <param name="charsWritten">When this method returns, contains the number of characters that were written to `destination`.</param>
  /// <returns>`true` if the formatting was successful; otherwise `false`.</returns>
  public bool TryFormat(Span<char> destination, out int charsWritten);

  /// <summary>Attempts to write the `System.Net.IPNetwork`'s CIDR notation to the given `utf8Destination` UTF-8 span and returns a value indicating whether the operation succeeded.</summary>
  /// <param name="utf8Destination">The destination span of UTF-8 bytes.</param>
  /// <param name="bytesWritten">When this method returns, contains the number of bytes that were written to `utf8Destination`.</param>
  /// <returns>`true` if the formatting was successful; otherwise `false`.</returns>
  public bool TryFormat(Span<byte> utf8Destination, out int bytesWritten);

  /// <summary>Converts the specified CIDR character span to an `System.Net.IPNetwork` instance and returns a value indicating whether the conversion succeeded.</summary>
  /// <param name="s">A `System.String` that defines an IP network in CIDR notation.</param>
  /// <param name="result">When the method returns, contains an `System.Net.IPNetwork` instance if the conversion succeeds.</param>
  /// <returns>`true` if the conversion was successful; otherwise, `false`.</returns>
  public static bool TryParse(ReadOnlySpan<char> s, out IPNetwork result);

  /// <summary>Converts the specified CIDR string to an `System.Net.IPNetwork` instance and returns a value indicating whether the conversion succeeded.</summary>
  /// <param name="s">A `System.String` that defines an IP network in CIDR notation.</param>
  /// <param name="result">When the method returns, contains an `System.Net.IPNetwork` instance if the conversion succeeds.</param>
  /// <returns>`true` if the conversion was successful; otherwise, `false`.</returns>
  public static bool TryParse(string s, out IPNetwork result);

  /// <summary>Converts the specified UTF-8 CIDR character span to an `System.Net.IPNetwork` instance and returns a value indicating whether the conversion succeeded.</summary>
  /// <param name="utf8Text">A UTF-8 character span that defines an IP network in CIDR notation.</param>
  /// <param name="result">When the method returns, contains an `System.Net.IPNetwork` instance if the conversion succeeds.</param>
  /// <returns>`true` if the conversion was successful; otherwise, `false`.</returns>
  public static bool TryParse(ReadOnlySpan<byte> utf8Text, out IPNetwork result);
}

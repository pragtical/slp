using System.Net.Security;

/// <summary>Represents a value of TLS Application protocol.</summary>
public struct SslApplicationProtocol {

  /// <summary>Gets a `System.Net.Security.SslApplicationProtocol` representing HTTP/1.1 TLS application protocol.</summary>
  public static SslApplicationProtocol Http11;

  /// <summary>Gets a `System.Net.Security.SslApplicationProtocol` representing HTTP/2 TLS application protocol.</summary>
  public static SslApplicationProtocol Http2;

  /// <summary>Defines a `System.Net.Security.SslApplicationProtocol` instance for HTTP 3.0.</summary>
  public static SslApplicationProtocol Http3;

  /// <summary>Gets a current TLS application protocol represented by this `System.Net.Security.SslApplicationProtocol`.</summary>
  /// <returns>The read-only byte memory representing a TLS application protocol.</returns>
  public ReadOnlyMemory<byte> Protocol { get; }

  /// <summary>Initializes a new instance of the `System.Net.Security.SslApplicationProtocol`.</summary>
  /// <param name="protocol">TLS Application protocol.</param>
  public SslApplicationProtocol(byte[] protocol);

  /// <summary>Initializes a new instance of the `System.Net.Security.SslApplicationProtocol`.</summary>
  /// <param name="protocol">TLS Application protocol.</param>
  public SslApplicationProtocol(string protocol);

  /// <summary>Compares a `System.Net.Security.SslApplicationProtocol` to the specified `System.Net.Security.SslApplicationProtocol` instance.</summary>
  /// <param name="other">The `System.Net.Security.SslApplicationProtocol` instance to test for equality.</param>
  /// <returns>`true` if the `System.Net.Security.SslApplicationProtocol` instance provided has matching data; otherwise, `false`.</returns>
  public bool Equals(SslApplicationProtocol other);

  /// <summary>Compares the `System.Net.Security.SslApplicationProtocol` to the specified object.</summary>
  /// <param name="obj">The object to test for equality.</param>
  /// <returns>`true` if `obj` is a `System.Net.Security.SslApplicationProtocol` instance, and the `System.Net.Security.SslApplicationProtocol` instances have matching data; otherwise, `false`.</returns>
  public bool Equals(object obj);

  /// <summary>Returns the hash code for the `System.Net.Security.SslApplicationProtocol` instance.</summary>
  /// <returns>A 32-bit signed integer hash code used to compare instances of this type.</returns>
  public int GetHashCode();

  /// <summary>Overrides the `System.Object.ToString` method.</summary>
  /// <returns>Returns a string representation of this `System.Net.Security.SslApplicationProtocol` object.</returns>
  public string ToString();
}

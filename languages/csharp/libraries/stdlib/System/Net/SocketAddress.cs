using System.Net;

/// <summary>Stores serialized information from `System.Net.EndPoint` derived classes.</summary>
public class SocketAddress {

  /// <summary>Gets the `System.Net.Sockets.AddressFamily` enumerated value of the current `System.Net.SocketAddress`.</summary>
  /// <returns>One of the `System.Net.Sockets.AddressFamily` enumerated values.</returns>
  public AddressFamily Family { get; }

  /// <summary>Gets or sets the specified index element in the underlying buffer.</summary>
  /// <param name="offset">The array index element of the desired information.</param>
  /// <exception cref="T:System.IndexOutOfRangeException">The specified index does not exist in the buffer.</exception>
  /// <returns>The value of the specified index element in the underlying buffer.</returns>
  public byte Item { get; set; }

  /// <summary>Gets the underlying buffer size of the `System.Net.SocketAddress`.</summary>
  /// <returns>The underlying buffer size of the `System.Net.SocketAddress`.</returns>
  public int Size { get; set; }

  /// <summary>Gets the underlying memory that can be passed to native OS calls.</summary>
  public Memory<byte> Buffer { get; }

  /// <summary>Creates a new instance of the `System.Net.SocketAddress` class for the given address family.</summary>
  /// <param name="family">An `System.Net.Sockets.AddressFamily` enumerated value.</param>
  public SocketAddress(AddressFamily family);

  /// <summary>Creates a new instance of the `System.Net.SocketAddress` class using the specified address family and buffer size.</summary>
  /// <param name="family">An `System.Net.Sockets.AddressFamily` enumerated value.</param>
  /// <param name="size">The number of bytes to allocate for the underlying buffer.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`size` is less than 2. These 2 bytes are needed to store `family`.</exception>
  public SocketAddress(AddressFamily family, int size);

  /// <summary>Gets the maximum required buffer size for the given `System.Net.Sockets.AddressFamily`.</summary>
  /// <param name="addressFamily">The addressing scheme to use.</param>
  /// <returns>The maximum buffer size.</returns>
  public static int GetMaximumAddressSize(AddressFamily addressFamily);

  /// <summary>Determines whether the specified `Object` is equal to the current `Object`.</summary>
  /// <param name="comparand">The `System.Object` to compare with the current `Object`.</param>
  /// <returns>`true` if the specified `Object` is equal to the current `Object`; otherwise, `false`.</returns>
  public bool Equals(object comparand);

  /// <summary>Indicates whether the current object is equal to another object of the same type.</summary>
  /// <param name="comparand">The object to compare.</param>
  /// <returns>`true` if the current object is equal to the `comparand` parameter; otherwise, `false`.</returns>
  public bool Equals(SocketAddress comparand);

  /// <summary>Serves as a hash function for a particular type, suitable for use in hashing algorithms and data structures like a hash table.</summary>
  /// <returns>A hash code for the current `System.Object`.</returns>
  public int GetHashCode();

  /// <summary>Returns information about the socket address.</summary>
  /// <returns>A string that contains information about the `System.Net.SocketAddress`.</returns>
  public string ToString();
}

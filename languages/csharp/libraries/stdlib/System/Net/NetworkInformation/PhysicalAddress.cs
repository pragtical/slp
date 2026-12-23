using System.Net.NetworkInformation;

/// <summary>Provides the Media Access Control (MAC) address for a network interface (adapter).</summary>
public class PhysicalAddress {

  /// <summary>Returns a new `System.Net.NetworkInformation.PhysicalAddress` instance with a zero length address. This field is read-only.</summary>
  public static PhysicalAddress None;

  /// <summary>Initializes a new instance of the `System.Net.NetworkInformation.PhysicalAddress` class.</summary>
  /// <param name="address">A `System.Byte` array containing the address.</param>
  public PhysicalAddress(byte[] address);

  /// <summary>Compares two `System.Net.NetworkInformation.PhysicalAddress` instances.</summary>
  /// <param name="comparand">The `System.Net.NetworkInformation.PhysicalAddress` to compare to the current instance.</param>
  /// <returns>`true` if this instance and the specified instance contain the same address; otherwise `false`.</returns>
  public bool Equals(object comparand);

  /// <summary>Returns the address of the current instance.</summary>
  /// <returns>A `System.Byte` array containing the address.</returns>
  public byte[] GetAddressBytes();

  /// <summary>Returns the hash value of a physical address.</summary>
  /// <returns>An integer hash value.</returns>
  public int GetHashCode();

  /// <summary>Parses the specified span and stores its contents as the address bytes of the `System.Net.NetworkInformation.PhysicalAddress` returned by this method.</summary>
  /// <param name="address">A span containing the address that will be used to initialize the `System.Net.NetworkInformation.PhysicalAddress` instance returned by this method.</param>
  /// <exception cref="T:System.FormatException">`address` contains an illegal hardware address or contains a string in the incorrect format.</exception>
  /// <returns>A `System.Net.NetworkInformation.PhysicalAddress` instance with the specified address.</returns>
  public static PhysicalAddress Parse(ReadOnlySpan<char> address);

  /// <summary>Parses the specified `System.String` and stores its contents as the address bytes of the `System.Net.NetworkInformation.PhysicalAddress` returned by this method.</summary>
  /// <param name="address">A `System.String` containing the address that will be used to initialize the `System.Net.NetworkInformation.PhysicalAddress` instance returned by this method.</param>
  /// <exception cref="T:System.FormatException">`address` contains an illegal hardware address or contains a string in the incorrect format.</exception>
  /// <returns>A `System.Net.NetworkInformation.PhysicalAddress` instance with the specified address.</returns>
  public static PhysicalAddress Parse(string address);

  /// <summary>Returns the `System.String` representation of the address of this instance.</summary>
  /// <returns>A `System.String` containing the address contained in this instance.</returns>
  public string ToString();

  /// <summary>Tries to convert the span representation of a hardware address to a `System.Net.NetworkInformation.PhysicalAddress` instance. A return value indicates whether the conversion succeeded.</summary>
  /// <param name="address">A span containing the address that will be used to initialize the `System.Net.NetworkInformation.PhysicalAddress` instance returned by this method.</param>
  /// <param name="value">When this method returns, contains the `System.Net.NetworkInformation.PhysicalAddress` instance equivalent of the address contained in `address`, if the conversion succeeded, or `null` if the conversion failed. This parameter is passed uninitialized; any value originally supplied in `value` will be overwritten.</param>
  /// <returns>`true` if `address` was converted successfully; otherwise, `false`.</returns>
  public static bool TryParse(ReadOnlySpan<char> address, out PhysicalAddress value);

  /// <summary>Tries to convert the string representation of a hardware address to a `System.Net.NetworkInformation.PhysicalAddress` instance. A return value indicates whether the conversion succeeded.</summary>
  /// <param name="address">A string containing the address that will be used to initialize the `System.Net.NetworkInformation.PhysicalAddress` instance returned by this method.</param>
  /// <param name="value">When this method returns, contains the `System.Net.NetworkInformation.PhysicalAddress` instance equivalent of the address contained in `address`, if the conversion succeeded, or `null` if the conversion failed. If the `address` is `null` it contains `System.Net.NetworkInformation.PhysicalAddress.None`. This parameter is passed uninitialized; any value originally supplied in `value` will be overwritten.</param>
  /// <returns>`true` if `address` was converted successfully; otherwise, `false`.</returns>
  public static bool TryParse(string address, out PhysicalAddress value);
}

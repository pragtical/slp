using System.Security.Cryptography.X509Certificates;

/// <summary>Represents the distinguished name of an X509 certificate. This class cannot be inherited.</summary>
public class X500DistinguishedName : AsnEncodedData {

  /// <summary>Gets the comma-delimited distinguished name from an X500 certificate.</summary>
  /// <returns>The comma-delimited distinguished name of the X509 certificate.</returns>
  public string Name { get; }

  /// <summary>Initializes a new instance of the `System.Security.Cryptography.X509Certificates.X500DistinguishedName` class using information from the specified byte array.</summary>
  /// <param name="encodedDistinguishedName">A byte array that contains distinguished name information.</param>
  public X500DistinguishedName(byte[] encodedDistinguishedName);

  /// <summary>Initializes a new instance of the `System.Security.Cryptography.X509Certificates.X500DistinguishedName` class using information from the provided data.</summary>
  /// <param name="encodedDistinguishedName">The encoded distinguished name.</param>
  public X500DistinguishedName(ReadOnlySpan<byte> encodedDistinguishedName);

  /// <summary>Initializes a new instance of the `System.Security.Cryptography.X509Certificates.X500DistinguishedName` class using the specified `System.Security.Cryptography.AsnEncodedData` object.</summary>
  /// <param name="encodedDistinguishedName">An `System.Security.Cryptography.AsnEncodedData` object that represents the distinguished name.</param>
  public X500DistinguishedName(AsnEncodedData encodedDistinguishedName);

  /// <summary>Initializes a new instance of the `System.Security.Cryptography.X509Certificates.X500DistinguishedName` class using the specified `System.Security.Cryptography.X509Certificates.X500DistinguishedName` object.</summary>
  /// <param name="distinguishedName">An `System.Security.Cryptography.X509Certificates.X500DistinguishedName` object.</param>
  public X500DistinguishedName(X500DistinguishedName distinguishedName);

  /// <summary>Initializes a new instance of the `System.Security.Cryptography.X509Certificates.X500DistinguishedName` class using information from the specified string.</summary>
  /// <param name="distinguishedName">A string that represents the distinguished name.</param>
  public X500DistinguishedName(string distinguishedName);

  /// <summary>Initializes a new instance of the `System.Security.Cryptography.X509Certificates.X500DistinguishedName` class using the specified string and `System.Security.Cryptography.X509Certificates.X500DistinguishedNameFlags` flag.</summary>
  /// <param name="distinguishedName">A string that represents the distinguished name.</param>
  /// <param name="flag">A bitwise combination of the enumeration values that specify the characteristics of the distinguished name.</param>
  public X500DistinguishedName(string distinguishedName, X500DistinguishedNameFlags flag);

  /// <summary>Decodes a distinguished name using the characteristics specified by the `flag` parameter.</summary>
  /// <param name="flag">A bitwise combination of the enumeration values that specify the characteristics of the distinguished name.</param>
  /// <exception cref="T:System.Security.Cryptography.CryptographicException">The certificate has an invalid name.</exception>
  /// <returns>The decoded distinguished name.</returns>
  public string Decode(X500DistinguishedNameFlags flag);

  /// <summary>Iterates over the RelativeDistinguishedName values within this distinguished name value.</summary>
  /// <param name="reversed">`true` to enumerate in the order used by `System.Security.Cryptography.X509Certificates.X500DistinguishedName.Name`; `false` to enumerate in the declared order.</param>
  /// <exception cref="T:System.Security.Cryptography.CryptographicException">The X.500 Name is not a proper DER-encoded X.500 Name value.</exception>
  /// <returns>An enumerator that iterates over the relative distinguished names in the X.500 Distinguished Name.</returns>
  public IEnumerable<X500RelativeDistinguishedName> EnumerateRelativeDistinguishedNames(bool reversed = true);

  /// <summary>Returns a formatted version of an X500 distinguished name for printing or for output to a text window or to a console.</summary>
  /// <param name="multiLine">`true` if the return string should contain carriage returns; otherwise, `false`.</param>
  /// <returns>A formatted string that represents the X500 distinguished name.</returns>
  public string Format(bool multiLine);
}

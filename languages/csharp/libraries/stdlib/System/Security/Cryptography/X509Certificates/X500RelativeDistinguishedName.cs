using System.Security.Cryptography.X509Certificates;

/// <summary>Represents a Relative Distinguished Name component of an X.500 Distinguished Name.</summary>
public class X500RelativeDistinguishedName {

  /// <summary>Gets a value that indicates whether this Relative Distinguished Name is composed of multiple attributes or only a single attribute.</summary>
  /// <returns>`true` if the Relative Distinguished Name is composed of multiple attributes; `false` if it is composed of only a single attribute.</returns>
  public bool HasMultipleElements { get; }

  /// <summary>Gets the encoded representation of this Relative Distinguished Name.</summary>
  /// <returns>The encoded representation of this Relative Distinguished Name.</returns>
  public ReadOnlyMemory<byte> RawData { get; }

  /// <summary>Gets the object identifier (OID) identifying the single attribute value for this Relative Distinguished Name (RDN), when the RDN only contains one attribute.</summary>
  /// <exception cref="T:System.InvalidOperationException">The Relative Distinguished Name has multiple attributes (`System.Security.Cryptography.X509Certificates.X500RelativeDistinguishedName.HasMultipleElements` is `true`).</exception>
  /// <returns>The object identifier (OID) identifying the single attribute value for this Relative Distinguished Name (RDN).</returns>
  public Oid GetSingleElementType();

  /// <summary>Gets the textual representation of the value for the Relative Distinguished Name (RDN), when the RDN only contains one attribute.</summary>
  /// <exception cref="T:System.Security.Cryptography.CryptographicException">The attribute is identified as a textual value, but the value did not successfully decode.</exception>
  /// <exception cref="T:System.InvalidOperationException">The Relative Distinguished Name has multiple attributes (`System.Security.Cryptography.X509Certificates.X500RelativeDistinguishedName.HasMultipleElements` is `true`).</exception>
  /// <returns>The decoded text representing the attribute value. If the attribute value is an `OCTET STRING`, or other non-text data type, this method returns `null`.</returns>
  public string GetSingleElementValue();
}

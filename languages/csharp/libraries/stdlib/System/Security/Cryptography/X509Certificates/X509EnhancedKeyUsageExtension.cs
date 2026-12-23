using System.Security.Cryptography.X509Certificates;

/// <summary>Defines the collection of object identifiers (OIDs) that indicates the applications that use the key. This class cannot be inherited.</summary>
public class X509EnhancedKeyUsageExtension : X509Extension {

  /// <summary>Gets the collection of object identifiers (OIDs) that indicate the applications that use the key.</summary>
  /// <returns>An `System.Security.Cryptography.OidCollection` object indicating the applications that use the key.</returns>
  public OidCollection EnhancedKeyUsages { get; }

  /// <summary>Initializes a new instance of the `System.Security.Cryptography.X509Certificates.X509EnhancedKeyUsageExtension` class.</summary>
  public X509EnhancedKeyUsageExtension();

  /// <summary>Initializes a new instance of the `System.Security.Cryptography.X509Certificates.X509EnhancedKeyUsageExtension` class using an `System.Security.Cryptography.AsnEncodedData` object and a value that identifies whether the extension is critical.</summary>
  /// <param name="encodedEnhancedKeyUsages">The encoded data to use to create the extension.</param>
  /// <param name="critical">`true` if the extension is critical; otherwise, `false`.</param>
  public X509EnhancedKeyUsageExtension(AsnEncodedData encodedEnhancedKeyUsages, bool critical);

  /// <summary>Initializes a new instance of the `System.Security.Cryptography.X509Certificates.X509EnhancedKeyUsageExtension` class using an `System.Security.Cryptography.OidCollection` and a value that identifies whether the extension is critical.</summary>
  /// <param name="enhancedKeyUsages">An `System.Security.Cryptography.OidCollection` collection.</param>
  /// <param name="critical">`true` if the extension is critical; otherwise, `false`.</param>
  /// <exception cref="T:System.Security.Cryptography.CryptographicException">The specified `System.Security.Cryptography.OidCollection` contains one or more corrupt values.</exception>
  public X509EnhancedKeyUsageExtension(OidCollection enhancedKeyUsages, bool critical);

  /// <summary>Initializes a new instance of the `System.Security.Cryptography.X509Certificates.X509EnhancedKeyUsageExtension` class using an `System.Security.Cryptography.AsnEncodedData` object.</summary>
  /// <param name="asnEncodedData">The encoded data to use to create the extension.</param>
  public void CopyFrom(AsnEncodedData asnEncodedData);
}

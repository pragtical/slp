using System.Security.Cryptography.X509Certificates;

/// <summary>Defines the usage of a key contained within an X.509 certificate. This class cannot be inherited.</summary>
public class X509KeyUsageExtension : X509Extension {

  /// <summary>Gets the key usage flag associated with the certificate.</summary>
  /// <exception cref="T:System.Security.Cryptography.CryptographicException">The extension cannot be decoded.</exception>
  /// <returns>One of the `System.Security.Cryptography.X509Certificates.X509KeyUsageExtension.KeyUsages` values.</returns>
  public X509KeyUsageFlags KeyUsages { get; }

  /// <summary>Initializes a new instance of the `System.Security.Cryptography.X509Certificates.X509KeyUsageExtension` class.</summary>
  public X509KeyUsageExtension();

  /// <summary>Initializes a new instance of the `System.Security.Cryptography.X509Certificates.X509KeyUsageExtension` class using an `System.Security.Cryptography.AsnEncodedData` object and a value that identifies whether the extension is critical.</summary>
  /// <param name="encodedKeyUsage">The encoded data to use to create the extension.</param>
  /// <param name="critical">`true` if the extension is critical; otherwise, `false`.</param>
  public X509KeyUsageExtension(AsnEncodedData encodedKeyUsage, bool critical);

  /// <summary>Initializes a new instance of the `System.Security.Cryptography.X509Certificates.X509KeyUsageExtension` class using the specified `System.Security.Cryptography.X509Certificates.X509KeyUsageFlags` value and a value that identifies whether the extension is critical.</summary>
  /// <param name="keyUsages">One of the `System.Security.Cryptography.X509Certificates.X509KeyUsageFlags` values that describes how to use the key.</param>
  /// <param name="critical">`true` if the extension is critical; otherwise, `false`.</param>
  public X509KeyUsageExtension(X509KeyUsageFlags keyUsages, bool critical);

  /// <summary>Initializes a new instance of the `System.Security.Cryptography.X509Certificates.X509KeyUsageExtension` class using an `System.Security.Cryptography.AsnEncodedData` object.</summary>
  /// <param name="asnEncodedData">The encoded data to use to create the extension.</param>
  public void CopyFrom(AsnEncodedData asnEncodedData);
}

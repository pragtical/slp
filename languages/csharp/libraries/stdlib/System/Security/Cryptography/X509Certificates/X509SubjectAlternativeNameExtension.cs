using System.Security.Cryptography.X509Certificates;

/// <summary>Represents the Subject Alternative Name X.509 Extension (2.5.29.17).</summary>
public class X509SubjectAlternativeNameExtension : X509Extension {

  /// <summary>Initializes a new instance of the `System.Security.Cryptography.X509Certificates.X509SubjectAlternativeNameExtension` class.</summary>
  public X509SubjectAlternativeNameExtension();

  /// <summary>Initializes a new instance of the `System.Security.Cryptography.X509Certificates.X509SubjectAlternativeNameExtension` class from an encoded representation of the extension and an optional critical marker.</summary>
  /// <param name="rawData">The encoded data used to create the extension.</param>
  /// <param name="critical">`true` if the extension is critical; otherwise, `false`. The default is `false`.</param>
  /// <exception cref="T:System.ArgumentNullException">`rawData` is `null`.</exception>
  /// <exception cref="T:System.Security.Cryptography.CryptographicException">`rawData` did not decode as a Subject Alternative Name extension.</exception>
  public X509SubjectAlternativeNameExtension(byte[] rawData, bool critical = false);

  /// <summary>Initializes a new instance of the `System.Security.Cryptography.X509Certificates.X509SubjectAlternativeNameExtension` class from an encoded representation of the extension and an optional critical marker.</summary>
  /// <param name="rawData">The encoded data used to create the extension.</param>
  /// <param name="critical">`true` if the extension is critical; otherwise, `false`. The default is `false`.</param>
  /// <exception cref="T:System.Security.Cryptography.CryptographicException">`rawData` did not decode as a Subject Alternative Name extension.</exception>
  public X509SubjectAlternativeNameExtension(ReadOnlySpan<byte> rawData, bool critical = false);

  /// <summary>Copies the extension properties of the specified `System.Security.Cryptography.AsnEncodedData` object.</summary>
  /// <param name="asnEncodedData">The `System.Security.Cryptography.AsnEncodedData` to be copied.</param>
  public void CopyFrom(AsnEncodedData asnEncodedData);

  /// <summary>Enumerates the alternative name entries with a DNS Name type identifier.</summary>
  /// <exception cref="T:System.Security.Cryptography.CryptographicException">The contents of the extension could not be decoded successfully.</exception>
  /// <returns>The name entries with a DNS Name type identifier.</returns>
  public IEnumerable<string> EnumerateDnsNames();

  /// <summary>Enumerates the alternative name entries with an IP Address type identifier.</summary>
  /// <returns>The name entries with an IP Address type identifier.</returns>
  public IEnumerable<IPAddress> EnumerateIPAddresses();
}

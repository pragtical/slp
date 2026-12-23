using System.Security.Cryptography.X509Certificates;

/// <summary>Represents an X509 extension.</summary>
public class X509Extension : AsnEncodedData {

  /// <summary>Gets a Boolean value indicating whether the extension is critical.</summary>
  /// <returns>`true` if the extension is critical; otherwise, `false`.</returns>
  public bool Critical { get; set; }

  /// <summary>Initializes a new instance of the `System.Security.Cryptography.X509Certificates.X509Extension` class.</summary>
  /// <param name="encodedExtension">The encoded data to be used to create the extension.</param>
  /// <param name="critical">`true` if the extension is critical; otherwise `false`.</param>
  public X509Extension(AsnEncodedData encodedExtension, bool critical);

  /// <summary>Initializes a new instance of the `System.Security.Cryptography.X509Certificates.X509Extension` class.</summary>
  /// <param name="oid">The object identifier used to identify the extension.</param>
  /// <param name="rawData">The encoded data used to create the extension.</param>
  /// <param name="critical">`true` if the extension is critical; otherwise `false`.</param>
  /// <exception cref="T:System.ArgumentNullException">`oid` is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">`oid` is an empty string ("").</exception>
  public X509Extension(Oid oid, byte[] rawData, bool critical);

  /// <summary>Initializes a new instance of the `System.Security.Cryptography.X509Certificates.X509Extension` class.</summary>
  /// <param name="oid">The object identifier used to identify the extension.</param>
  /// <param name="rawData">The encoded data used to create the extension.</param>
  /// <param name="critical">`true` if the extension is critical; otherwise, `false`.</param>
  public X509Extension(Oid oid, ReadOnlySpan<byte> rawData, bool critical);

  /// <summary>Initializes a new instance of the `System.Security.Cryptography.X509Certificates.X509Extension` class.</summary>
  /// <param name="oid">A string representing the object identifier.</param>
  /// <param name="rawData">The encoded data used to create the extension.</param>
  /// <param name="critical">`true` if the extension is critical; otherwise `false`.</param>
  public X509Extension(string oid, byte[] rawData, bool critical);

  /// <summary>Initializes a new instance of the `System.Security.Cryptography.X509Certificates.X509Extension` class.</summary>
  /// <param name="oid">The object identifier used to identify the extension.</param>
  /// <param name="rawData">The encoded data used to create the extension.</param>
  /// <param name="critical">`true` if the extension is critical; otherwise, `false`.</param>
  public X509Extension(string oid, ReadOnlySpan<byte> rawData, bool critical);

  /// <summary>Copies the extension properties of the specified `System.Security.Cryptography.AsnEncodedData` object.</summary>
  /// <param name="asnEncodedData">The `System.Security.Cryptography.AsnEncodedData` to be copied.</param>
  /// <exception cref="T:System.ArgumentNullException">`asnEncodedData` is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">`asnEncodedData` does not have a valid X.509 extension.</exception>
  public void CopyFrom(AsnEncodedData asnEncodedData);
}

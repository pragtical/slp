using System.Security.Cryptography.X509Certificates;

/// <summary>Defines a string that identifies a certificate's subject key identifier (SKI). This class cannot be inherited.</summary>
public class X509SubjectKeyIdentifierExtension : X509Extension {

  /// <summary>Gets a string that represents the subject key identifier (SKI) for a certificate.</summary>
  /// <exception cref="T:System.Security.Cryptography.CryptographicException">The extension cannot be decoded.</exception>
  /// <returns>A string, encoded in hexadecimal format, that represents the subject key identifier (SKI).</returns>
  public string SubjectKeyIdentifier { get; }

  /// <summary>Gets a value whose contents represent the subject key identifier (SKI) for a certificate.</summary>
  /// <returns>The subject key identifier (SKI) for a certificate.</returns>
  public ReadOnlyMemory<byte> SubjectKeyIdentifierBytes { get; }

  /// <summary>Initializes a new instance of the `System.Security.Cryptography.X509Certificates.X509SubjectKeyIdentifierExtension` class.</summary>
  public X509SubjectKeyIdentifierExtension();

  /// <summary>Initializes a new instance of the `System.Security.Cryptography.X509Certificates.X509SubjectKeyIdentifierExtension` class using a byte array and a value that identifies whether the extension is critical.</summary>
  /// <param name="subjectKeyIdentifier">A byte array that represents data to use to create the extension.</param>
  /// <param name="critical">`true` if the extension is critical; otherwise, `false`.</param>
  public X509SubjectKeyIdentifierExtension(byte[] subjectKeyIdentifier, bool critical);

  /// <summary>Initializes a new instance of the `System.Security.Cryptography.X509Certificates.X509SubjectKeyIdentifierExtension` class using a read-only span of bytes and a value that identifies whether the extension is critical.</summary>
  /// <param name="subjectKeyIdentifier">A read-only span of bytes that represents data to use to create the extension.</param>
  /// <param name="critical">`true` if the extension is critical; otherwise, `false`.</param>
  public X509SubjectKeyIdentifierExtension(ReadOnlySpan<byte> subjectKeyIdentifier, bool critical);

  /// <summary>Initializes a new instance of the `System.Security.Cryptography.X509Certificates.X509SubjectKeyIdentifierExtension` class using encoded data and a value that identifies whether the extension is critical.</summary>
  /// <param name="encodedSubjectKeyIdentifier">The `System.Security.Cryptography.AsnEncodedData` object to use to create the extension.</param>
  /// <param name="critical">`true` if the extension is critical; otherwise, `false`.</param>
  public X509SubjectKeyIdentifierExtension(AsnEncodedData encodedSubjectKeyIdentifier, bool critical);

  /// <summary>Initializes a new instance of the `System.Security.Cryptography.X509Certificates.X509SubjectKeyIdentifierExtension` class using a public key and a value indicating whether the extension is critical.</summary>
  /// <param name="key">A `System.Security.Cryptography.X509Certificates.PublicKey` object to create a subject key identifier (SKI) from.</param>
  /// <param name="critical">`true` if the extension is critical; otherwise, `false`.</param>
  public X509SubjectKeyIdentifierExtension(PublicKey key, bool critical);

  /// <summary>Initializes a new instance of the `System.Security.Cryptography.X509Certificates.X509SubjectKeyIdentifierExtension` class using a public key, a hash algorithm identifier, and a value indicating whether the extension is critical.</summary>
  /// <param name="key">A `System.Security.Cryptography.X509Certificates.PublicKey` object to create a subject key identifier (SKI) from.</param>
  /// <param name="algorithm">One of the `System.Security.Cryptography.X509Certificates.X509SubjectKeyIdentifierHashAlgorithm` values that identifies which hash algorithm to use.</param>
  /// <param name="critical">`true` if the extension is critical; otherwise, `false`.</param>
  public X509SubjectKeyIdentifierExtension(PublicKey key, X509SubjectKeyIdentifierHashAlgorithm algorithm, bool critical);

  /// <summary>Initializes a new instance of the `System.Security.Cryptography.X509Certificates.X509SubjectKeyIdentifierExtension` class using a string and a value that identifies whether the extension is critical.</summary>
  /// <param name="subjectKeyIdentifier">A string, encoded in hexadecimal format, that represents the subject key identifier (SKI) for a certificate.</param>
  /// <param name="critical">`true` if the extension is critical; otherwise, `false`.</param>
  public X509SubjectKeyIdentifierExtension(string subjectKeyIdentifier, bool critical);

  /// <summary>Creates a new instance of the `System.Security.Cryptography.X509Certificates.X509SubjectKeyIdentifierExtension` class by copying information from encoded data.</summary>
  /// <param name="asnEncodedData">The `System.Security.Cryptography.AsnEncodedData` object to use to create the extension.</param>
  public void CopyFrom(AsnEncodedData asnEncodedData);
}

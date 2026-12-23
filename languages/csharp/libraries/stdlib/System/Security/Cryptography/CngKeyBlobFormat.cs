using System.Security.Cryptography;

/// <summary>Specifies a key BLOB format for use with Microsoft Cryptography Next Generation (CNG) objects.</summary>
public class CngKeyBlobFormat {

  /// <summary>Gets a `System.Security.Cryptography.CngKeyBlobFormat` object that specifies a private key BLOB for an elliptic curve cryptography (ECC) key which contains explicit curve parameters.</summary>
  /// <returns>An object describing a private key BLOB.</returns>
  public static CngKeyBlobFormat EccFullPrivateBlob { get; }

  /// <summary>Gets a `System.Security.Cryptography.CngKeyBlobFormat` object that specifies a public key BLOB for an elliptic curve cryptography (ECC) key which contains explicit curve parameters.</summary>
  /// <returns>An object describing a public key BLOB.</returns>
  public static CngKeyBlobFormat EccFullPublicBlob { get; }

  /// <summary>Gets a `System.Security.Cryptography.CngKeyBlobFormat` object that specifies a private key BLOB for an elliptic curve cryptography (ECC) key.</summary>
  /// <returns>An object that specifies an ECC private key BLOB.</returns>
  public static CngKeyBlobFormat EccPrivateBlob { get; }

  /// <summary>Gets a `System.Security.Cryptography.CngKeyBlobFormat` object that specifies a public key BLOB for an elliptic curve cryptography (ECC) key.</summary>
  /// <returns>An object that specifies an ECC public key BLOB.</returns>
  public static CngKeyBlobFormat EccPublicBlob { get; }

  /// <summary>Gets the name of the key BLOB format that the current `System.Security.Cryptography.CngKeyBlobFormat` object specifies.</summary>
  /// <returns>The embedded key BLOB format name.</returns>
  public string Format { get; }

  /// <summary>Gets a `System.Security.Cryptography.CngKeyBlobFormat` object that specifies a generic private key BLOB.</summary>
  /// <returns>An object that specifies a generic private key BLOB.</returns>
  public static CngKeyBlobFormat GenericPrivateBlob { get; }

  /// <summary>Gets a `System.Security.Cryptography.CngKeyBlobFormat` object that specifies a generic public key BLOB.</summary>
  /// <returns>An object that specifies a generic public key BLOB.</returns>
  public static CngKeyBlobFormat GenericPublicBlob { get; }

  /// <summary>Gets a `System.Security.Cryptography.CngKeyBlobFormat` object that specifies a Module-Lattice-Based Key-Encapsulation Mechanism (ML-KEM) private key BLOB.</summary>
  /// <returns>A `System.Security.Cryptography.CngKeyBlobFormat` object that specifies a Module-Lattice-Based Key-Encapsulation Mechanism (ML-KEM) private key BLOB.</returns>
  public static CngKeyBlobFormat MLKemPrivateBlob { get; }

  /// <summary>Gets a `System.Security.Cryptography.CngKeyBlobFormat` object that specifies a Module-Lattice-Based Key-Encapsulation Mechanism (ML-KEM) private seed BLOB.</summary>
  /// <returns>A `System.Security.Cryptography.CngKeyBlobFormat` object that specifies a Module-Lattice-Based Key-Encapsulation Mechanism (ML-KEM) private seed BLOB.</returns>
  public static CngKeyBlobFormat MLKemPrivateSeedBlob { get; }

  /// <summary>Gets a `System.Security.Cryptography.CngKeyBlobFormat` object that specifies a Module-Lattice-Based Key-Encapsulation Mechanism (ML-KEM) public key BLOB.</summary>
  /// <returns>A `System.Security.Cryptography.CngKeyBlobFormat` object that specifies a Module-Lattice-Based Key-Encapsulation Mechanism (ML-KEM) public key BLOB.</returns>
  public static CngKeyBlobFormat MLKemPublicBlob { get; }

  /// <summary>Gets a `System.Security.Cryptography.CngKeyBlobFormat` object that specifies an opaque transport key BLOB.</summary>
  /// <returns>An object that specifies an opaque transport key BLOB.</returns>
  public static CngKeyBlobFormat OpaqueTransportBlob { get; }

  /// <summary>Gets a `System.Security.Cryptography.CngKeyBlobFormat` object that specifies a Private Key Information Syntax Standard (PKCS #8) key BLOB.</summary>
  /// <returns>An object that specifies a PKCS #8 private key BLOB.</returns>
  public static CngKeyBlobFormat Pkcs8PrivateBlob { get; }

  /// <summary>Gets a `System.Security.Cryptography.CngKeyBlobFormat` object that specifies a Post-Quantum Digital Signature Algorithm private key BLOB.</summary>
  /// <returns>A `System.Security.Cryptography.CngKeyBlobFormat` object that specifies a Post-Quantum Digital Signature Algorithm private key BLOB.</returns>
  public static CngKeyBlobFormat PQDsaPrivateBlob { get; }

  /// <summary>Gets a `System.Security.Cryptography.CngKeyBlobFormat` object that specifies a Post-Quantum Digital Signature Algorithm private seed BLOB.</summary>
  /// <returns>A `System.Security.Cryptography.CngKeyBlobFormat` object that specifies a Post-Quantum Digital Signature Algorithm private seed BLOB.</returns>
  public static CngKeyBlobFormat PQDsaPrivateSeedBlob { get; }

  /// <summary>Gets a `System.Security.Cryptography.CngKeyBlobFormat` object that specifies a Post-Quantum Digital Signature Algorithm public key BLOB.</summary>
  /// <returns>A `System.Security.Cryptography.CngKeyBlobFormat` object that specifies a Post-Quantum Digital Signature Algorithm public key BLOB.</returns>
  public static CngKeyBlobFormat PQDsaPublicBlob { get; }

  /// <summary>Initializes a new instance of the `System.Security.Cryptography.CngKeyBlobFormat` class by using the specified format.</summary>
  /// <param name="format">The key BLOB format to initialize.</param>
  /// <exception cref="T:System.ArgumentNullException">The `format` parameter is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">The `format` parameter length is 0 (zero).</exception>
  public CngKeyBlobFormat(string format);

  /// <summary>Compares the specified object to the current `System.Security.Cryptography.CngKeyBlobFormat` object.</summary>
  /// <param name="obj">An object to be compared to the current `System.Security.Cryptography.CngKeyBlobFormat` object.</param>
  /// <returns>`true` if the `obj` parameter is a `System.Security.Cryptography.CngKeyBlobFormat` object that specifies the same key BLOB format as the current object; otherwise, `false`.</returns>
  public bool Equals(object obj);

  /// <summary>Compares the specified `System.Security.Cryptography.CngKeyBlobFormat` object to the current `System.Security.Cryptography.CngKeyBlobFormat` object.</summary>
  /// <param name="other">An object to be compared to the current `System.Security.Cryptography.CngKeyBlobFormat` object.</param>
  /// <returns>`true` if the `other` parameter specifies the same key BLOB format as the current object; otherwise, `false`.</returns>
  public bool Equals(CngKeyBlobFormat other);

  /// <summary>Generates a hash value for the embedded key BLOB format in the current `System.Security.Cryptography.CngKeyBlobFormat` object.</summary>
  /// <returns>The hash value of the embedded key BLOB format.</returns>
  public int GetHashCode();

  /// <summary>Gets the name of the key BLOB format that the current `System.Security.Cryptography.CngKeyBlobFormat` object specifies.</summary>
  /// <returns>The embedded key BLOB format name.</returns>
  public string ToString();
}

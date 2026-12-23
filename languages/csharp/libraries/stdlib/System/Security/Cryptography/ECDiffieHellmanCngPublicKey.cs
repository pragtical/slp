using System.Security.Cryptography;

/// <summary>Specifies an Elliptic Curve Diffie-Hellman (ECDH) public key for use with the `System.Security.Cryptography.ECDiffieHellmanCng` class.</summary>
public class ECDiffieHellmanCngPublicKey : ECDiffieHellmanPublicKey {

  /// <summary>Gets the key BLOB format for a `System.Security.Cryptography.ECDiffieHellmanCngPublicKey` object.</summary>
  /// <returns>The format that the key BLOB is expressed in.</returns>
  public CngKeyBlobFormat BlobFormat { get; }

  /// <summary>Exports the key and explicit curve parameters used by the `System.Security.Cryptography.ECCurve` object into an `System.Security.Cryptography.ECParameters` object.</summary>
  /// <exception cref="T:System.Security.Cryptography.CryptographicException">The method cannot obtain curve values.</exception>
  /// <exception cref="T:System.PlatformNotSupportedException">Explicit export is not supported by this platform. Windows 10 or higher is required.</exception>
  /// <returns>The key and explicit curve parameters used by the `System.Security.Cryptography.ECCurve` object.</returns>
  public ECParameters ExportExplicitParameters();

  /// <summary>Exports the key used by the `System.Security.Cryptography.ECCurve` object into an `System.Security.Cryptography.ECParameters` object.</summary>
  /// <exception cref="T:System.Security.Cryptography.CryptographicException">The method cannot obtain curve values.</exception>
  /// <returns>The key and named curve parameters used by the `System.Security.Cryptography.ECCurve` object.</returns>
  public ECParameters ExportParameters();

  /// <summary>Converts a byte array that contains a public key to a `System.Security.Cryptography.ECDiffieHellmanCngPublicKey` object according to the specified format.</summary>
  /// <param name="publicKeyBlob">A byte array that contains an Elliptic Curve Diffie-Hellman (ECDH) public key.</param>
  /// <param name="format">An object that specifies the format of the key BLOB.</param>
  /// <exception cref="T:System.ArgumentNullException">The `publicKeyBlob` or `format` parameter is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">The `publicKeyBlob` parameter does not contain an `System.Security.Cryptography.ECDiffieHellman` key.</exception>
  /// <returns>An object that contains the ECDH public key that is serialized in the byte array.</returns>
  public static ECDiffieHellmanPublicKey FromByteArray(byte[] publicKeyBlob, CngKeyBlobFormat format);

  /// <summary>Converts an XML string to an `System.Security.Cryptography.ECDiffieHellmanCngPublicKey` object.</summary>
  /// <param name="xml">An XML string that contains an Elliptic Curve Diffie-Hellman (ECDH) key.</param>
  /// <exception cref="T:System.ArgumentNullException">The `xml` parameter is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">The `xml` parameter does not specify an `System.Security.Cryptography.ECDiffieHellman` key.</exception>
  /// <exception cref="T:System.PlatformNotSupportedException">.NET Core and .NET 5+: In all cases.</exception>
  /// <returns>An object that contains the ECDH public key that is specified by the given XML.</returns>
  public static ECDiffieHellmanCngPublicKey FromXmlString(string xml);

  /// <summary>Converts the `System.Security.Cryptography.ECDiffieHellmanCngPublicKey` object to a `System.Security.Cryptography.CngKey` object.</summary>
  /// <returns>An object that contains the key represented by the `System.Security.Cryptography.ECDiffieHellmanCngPublicKey` object.</returns>
  public CngKey Import();

  /// <summary>Serializes the `System.Security.Cryptography.ECDiffieHellmanCngPublicKey` public key to an XML string in RFC 4050 format.</summary>
  /// <exception cref="T:System.PlatformNotSupportedException">.NET Core and .NET 5+: In all cases.</exception>
  /// <returns>An XML string that contains the serialized `System.Security.Cryptography.ECDiffieHellmanCngPublicKey` public key.</returns>
  public string ToXmlString();
}

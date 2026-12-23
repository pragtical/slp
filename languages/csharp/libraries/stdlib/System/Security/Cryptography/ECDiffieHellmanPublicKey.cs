using System.Security.Cryptography;

/// <summary>Provides an abstract base class from which all `System.Security.Cryptography.ECDiffieHellmanCngPublicKey` implementations must inherit.</summary>
public class ECDiffieHellmanPublicKey {

  /// <summary>Releases all resources used by the current instance of the `System.Security.Cryptography.ECDiffieHellman` class.</summary>
  public void Dispose();

  /// <summary>When overridden in a derived class, exports the explicit `System.Security.Cryptography.ECParameters` for an `System.Security.Cryptography.ECCurve` object.</summary>
  /// <exception cref="T:System.NotSupportedException">A derived class must override this method.</exception>
  /// <returns>An object that represents the point on the curve for this key, using the explicit curve format.</returns>
  public ECParameters ExportExplicitParameters();

  /// <summary>When overridden in a derived class, exports the named or explicit `System.Security.Cryptography.ECParameters` for an `System.Security.Cryptography.ECCurve` object.</summary>
  /// <exception cref="T:System.NotSupportedException">A derived class must override this method.</exception>
  /// <returns>An object that represents the point on the curve for this key.</returns>
  public ECParameters ExportParameters();

  /// <summary>Exports the current key in the X.509 SubjectPublicKeyInfo format.</summary>
  /// <exception cref="T:System.NotSupportedException">The member `System.Security.Cryptography.ECDiffieHellmanPublicKey.ExportParameters` has not been overridden in a derived class.</exception>
  /// <exception cref="T:System.ObjectDisposedException">The object has already been disposed.</exception>
  /// <exception cref="T:System.Security.Cryptography.CryptographicException">The key is invalid and could not be exported.</exception>
  /// <returns>A byte array containing the X.509 SubjectPublicKeyInfo representation of this key.</returns>
  public byte[] ExportSubjectPublicKeyInfo();

  /// <summary>Serializes the `System.Security.Cryptography.ECDiffieHellmanPublicKey` key BLOB to a byte array.</summary>
  /// <exception cref="T:System.PlatformNotSupportedException">Linux and macOS: In all cases.</exception>
  /// <returns>A byte array that contains the serialized Elliptic Curve Diffie-Hellman (ECDH) public key.</returns>
  public byte[] ToByteArray();

  /// <summary>Serializes the `System.Security.Cryptography.ECDiffieHellmanPublicKey` public key to an XML string.</summary>
  /// <exception cref="T:System.PlatformNotSupportedException">.NET Core and .NET 5+: In all cases.</exception>
  /// <returns>An XML string that contains the serialized Elliptic Curve Diffie-Hellman (ECDH) public key.</returns>
  public string ToXmlString();

  /// <summary>Attempts to export the current key in the X.509 SubjectPublicKeyInfo format.</summary>
  /// <param name="destination">The byte span to receive the X.509 SubjectPublicKeyInfo data.</param>
  /// <param name="bytesWritten">When this method returns, contains a value that indicates the number of bytes written to `destination`. This parameter is treated as uninitialized.</param>
  /// <exception cref="T:System.NotSupportedException">The member `System.Security.Cryptography.ECDiffieHellmanPublicKey.ExportParameters` has not been overridden in a derived class.</exception>
  /// <exception cref="T:System.ObjectDisposedException">The object has already been disposed.</exception>
  /// <exception cref="T:System.Security.Cryptography.CryptographicException">The key is invalid and could not be exported.</exception>
  /// <returns>`true` if `destination` is big enough to receive the output; otherwise, `false`.</returns>
  public bool TryExportSubjectPublicKeyInfo(Span<byte> destination, out int bytesWritten);
}

using System.Security.Cryptography;

/// <summary>Specifies the padding mode and parameters to use with RSA encryption or decryption operations.</summary>
public class RSAEncryptionPadding {

  /// <summary>Gets the padding mode represented by this `System.Security.Cryptography.RSAEncryptionPadding` instance.</summary>
  /// <returns>A padding mode.</returns>
  public RSAEncryptionPaddingMode Mode { get; }

  /// <summary>Gets the hash algorithm used in conjunction with the `System.Security.Cryptography.RSAEncryptionPaddingMode.Oaep` padding mode.</summary>
  /// <returns>The hash algorithm.</returns>
  public HashAlgorithmName OaepHashAlgorithm { get; }

  /// <summary>Gets an object that represents the Optimal Asymmetric Encryption Padding (OAEP) encryption standard with a SHA-1 hash algorithm.</summary>
  /// <returns>An object that represents the OAEP encryption standard with a SHA-1 hash algorithm.</returns>
  public static RSAEncryptionPadding OaepSHA1 { get; }

  /// <summary>Gets an object that represents the Optimal Asymmetric Encryption Padding (OAEP) encryption standard with a SHA-256 hash algorithm.</summary>
  /// <returns>An object that represents the OAEP encryption standard with a SHA-256 hash algorithm.</returns>
  public static RSAEncryptionPadding OaepSHA256 { get; }

  /// <summary>Gets an object that represents the Optimal Asymmetric Encryption Padding (OAEP) encryption standard with a SHA-384 hash algorithm.</summary>
  /// <returns>An object that represents the OAEP encryption standard with a SHA-384 hash algorithm.</returns>
  public static RSAEncryptionPadding OaepSHA384 { get; }

  /// <summary>`System.Security.Cryptography.RSAEncryptionPaddingMode.Oaep` mode with SHA-3-256 hash algorithm.</summary>
  public static RSAEncryptionPadding OaepSHA3_256 { get; }

  /// <summary>`System.Security.Cryptography.RSAEncryptionPaddingMode.Oaep` mode with SHA-3-384 hash algorithm.</summary>
  public static RSAEncryptionPadding OaepSHA3_384 { get; }

  /// <summary>`System.Security.Cryptography.RSAEncryptionPaddingMode.Oaep` mode with SHA-3-512 hash algorithm.</summary>
  public static RSAEncryptionPadding OaepSHA3_512 { get; }

  /// <summary>Gets an object that represents the Optimal Asymmetric Encryption Padding (OAEP) encryption standard with a SHA-512 hash algorithm.</summary>
  /// <returns>An object that represents the OAEP encryption standard with a SHA-512 hash algorithm.</returns>
  public static RSAEncryptionPadding OaepSHA512 { get; }

  /// <summary>Gets an object that represents the PKCS #1 encryption standard.</summary>
  /// <returns>An object that represents the PKCS #1 encryption standard.</returns>
  public static RSAEncryptionPadding Pkcs1 { get; }

  /// <summary>Creates a new `System.Security.Cryptography.RSAEncryptionPadding` instance whose `System.Security.Cryptography.RSAEncryptionPadding.Mode` is `System.Security.Cryptography.RSAEncryptionPaddingMode.Oaep` with the given hash algorithm.</summary>
  /// <param name="hashAlgorithm">The hash algorithm.</param>
  /// <exception cref="T:System.ArgumentException">The `System.Security.Cryptography.HashAlgorithmName.Name` property of `hashAlgorithm` is either `null` or `System.String.Empty`.</exception>
  /// <returns>An object whose mode is `System.Security.Cryptography.RSAEncryptionPadding.Mode` is `System.Security.Cryptography.RSAEncryptionPaddingMode.Oaep` with the hash algorithm specified by `hashAlgorithm`.</returns>
  public static RSAEncryptionPadding CreateOaep(HashAlgorithmName hashAlgorithm);

  /// <summary>Determines whether the current instance is equal to the specified object.</summary>
  /// <param name="obj">The object to compare.</param>
  /// <returns>`true` if `obj` is equal to the current instance; otherwise, `false`.</returns>
  public bool Equals(object obj);

  /// <summary>Determines whether the current instance is equal to the specified `System.Security.Cryptography.RSAEncryptionPadding` object.</summary>
  /// <param name="other">The object to compare.</param>
  /// <returns>`true` if `other` is equal to the current instance; otherwise, `false`.</returns>
  public bool Equals(RSAEncryptionPadding other);

  /// <summary>Returns the hash code of this `System.Security.Cryptography.RSAEncryptionPadding` object.</summary>
  /// <returns>The hash code of this instance.</returns>
  public int GetHashCode();

  /// <summary>Returns the string representation of the current `System.Security.Cryptography.RSAEncryptionPadding` instance.</summary>
  /// <returns>The string representation of the current object.</returns>
  public string ToString();
}

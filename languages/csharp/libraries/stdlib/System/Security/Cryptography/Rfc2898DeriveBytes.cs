using System.Security.Cryptography;

/// <summary>Implements password-based key derivation functionality, PBKDF2, by using a pseudo-random number generator based on `System.Security.Cryptography.HMACSHA1`.</summary>
public class Rfc2898DeriveBytes : DeriveBytes {

  /// <summary>Gets the hash algorithm used for byte derivation.</summary>
  /// <returns>The hash algorithm used for byte derivation.</returns>
  public HashAlgorithmName HashAlgorithm { get; }

  /// <summary>Gets or sets the number of iterations for the operation.</summary>
  /// <exception cref="T:System.ArgumentOutOfRangeException">The number of iterations is less than 1.</exception>
  /// <returns>The number of iterations for the operation.</returns>
  public int IterationCount { get; set; }

  /// <summary>Gets or sets the key salt value for the operation.</summary>
  /// <exception cref="T:System.ArgumentException">The specified salt size is smaller than 8 bytes.</exception>
  /// <exception cref="T:System.ArgumentNullException">The salt is `null`.</exception>
  /// <returns>The key salt value for the operation.</returns>
  public byte[] Salt { get; set; }

  /// <summary>Initializes a new instance of the `System.Security.Cryptography.Rfc2898DeriveBytes` class using a password, a salt, and number of iterations to derive the key.</summary>
  /// <param name="password">The password used to derive the key.</param>
  /// <param name="salt">The key salt used to derive the key.</param>
  /// <param name="iterations">The number of iterations for the operation.</param>
  /// <exception cref="T:System.ArgumentException">The specified salt size is smaller than 8 bytes or the iteration count is less than 1.</exception>
  /// <exception cref="T:System.ArgumentNullException">The password or salt is `null`.</exception>
  public Rfc2898DeriveBytes(byte[] password, byte[] salt, int iterations);

  /// <summary>Initializes a new instance of the `System.Security.Cryptography.Rfc2898DeriveBytes` class using the specified password, salt, number of iterations and the hash algorithm name to derive the key.</summary>
  /// <param name="password">The password to use to derive the key.</param>
  /// <param name="salt">The key salt to use to derive the key.</param>
  /// <param name="iterations">The number of iterations for the operation.</param>
  /// <param name="hashAlgorithm">The hash algorithm to use to derive the key.</param>
  /// <exception cref="T:System.ArgumentException">The `System.Security.Cryptography.HashAlgorithmName.Name` property of `hashAlgorithm` is either `null` or `System.String.Empty`.</exception>
  /// <exception cref="T:System.Security.Cryptography.CryptographicException">Hash algorithm name is invalid.</exception>
  public Rfc2898DeriveBytes(byte[] password, byte[] salt, int iterations, HashAlgorithmName hashAlgorithm);

  /// <summary>Initializes a new instance of the `System.Security.Cryptography.Rfc2898DeriveBytes` class using a password and salt to derive the key.</summary>
  /// <param name="password">The password used to derive the key.</param>
  /// <param name="salt">The key salt used to derive the key.</param>
  /// <exception cref="T:System.ArgumentException">The specified salt size is smaller than 8 bytes or the iteration count is less than 1.</exception>
  /// <exception cref="T:System.ArgumentNullException">The password or salt is `null`.</exception>
  public Rfc2898DeriveBytes(string password, byte[] salt);

  /// <summary>Initializes a new instance of the `System.Security.Cryptography.Rfc2898DeriveBytes` class using a password, a salt, and number of iterations to derive the key.</summary>
  /// <param name="password">The password used to derive the key.</param>
  /// <param name="salt">The key salt used to derive the key.</param>
  /// <param name="iterations">The number of iterations for the operation.</param>
  /// <exception cref="T:System.ArgumentException">The specified salt size is smaller than 8 bytes or the iteration count is less than 1.</exception>
  /// <exception cref="T:System.ArgumentNullException">The password or salt is `null`.</exception>
  public Rfc2898DeriveBytes(string password, byte[] salt, int iterations);

  /// <summary>Initializes a new instance of the `System.Security.Cryptography.Rfc2898DeriveBytes` class using the specified password, salt, number of iterations and the hash algorithm name to derive the key.</summary>
  /// <param name="password">The password to use to derive the key.</param>
  /// <param name="salt">The key salt to use to derive the key.</param>
  /// <param name="iterations">The number of iterations for the operation.</param>
  /// <param name="hashAlgorithm">The hash algorithm to use to derive the key.</param>
  /// <exception cref="T:System.ArgumentException">The `System.Security.Cryptography.HashAlgorithmName.Name` property of `hashAlgorithm` is either `null` or `System.String.Empty`.</exception>
  /// <exception cref="T:System.Security.Cryptography.CryptographicException">Hash algorithm name is invalid.</exception>
  public Rfc2898DeriveBytes(string password, byte[] salt, int iterations, HashAlgorithmName hashAlgorithm);

  /// <summary>Initializes a new instance of the `System.Security.Cryptography.Rfc2898DeriveBytes` class using the password and salt size to derive the key.</summary>
  /// <param name="password">The password used to derive the key.</param>
  /// <param name="saltSize">The size of the random salt that you want the class to generate.</param>
  /// <exception cref="T:System.ArgumentException">The specified salt size is smaller than 8 bytes.</exception>
  /// <exception cref="T:System.ArgumentNullException">The password or salt is `null`.</exception>
  public Rfc2898DeriveBytes(string password, int saltSize);

  /// <summary>Initializes a new instance of the `System.Security.Cryptography.Rfc2898DeriveBytes` class using a password, a salt size, and number of iterations to derive the key.</summary>
  /// <param name="password">The password used to derive the key.</param>
  /// <param name="saltSize">The size of the random salt that you want the class to generate.</param>
  /// <param name="iterations">The number of iterations for the operation.</param>
  /// <exception cref="T:System.ArgumentException">The specified salt size is smaller than 8 bytes or the iteration count is less than 1.</exception>
  /// <exception cref="T:System.ArgumentNullException">The password or salt is `null`.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`iterations` is out of range. This parameter requires a non-negative number.</exception>
  public Rfc2898DeriveBytes(string password, int saltSize, int iterations);

  /// <summary>Initializes a new instance of the `System.Security.Cryptography.Rfc2898DeriveBytes` class using the specified password, salt size, number of iterations and the hash algorithm name to derive the key.</summary>
  /// <param name="password">The password to use to derive the key.</param>
  /// <param name="saltSize">The size of the random salt that you want the class to generate.</param>
  /// <param name="iterations">The number of iterations for the operation.</param>
  /// <param name="hashAlgorithm">The hash algorithm to use to derive the key.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`saltSize` is less than zero.</exception>
  /// <exception cref="T:System.ArgumentException">The `System.Security.Cryptography.HashAlgorithmName.Name` property of `hashAlgorithm` is either `null` or `System.String.Empty`.</exception>
  /// <exception cref="T:System.Security.Cryptography.CryptographicException">Hash algorithm name is invalid.</exception>
  public Rfc2898DeriveBytes(string password, int saltSize, int iterations, HashAlgorithmName hashAlgorithm);

  /// <summary>Derives a cryptographic key from the `System.Security.Cryptography.Rfc2898DeriveBytes` object.</summary>
  /// <param name="algname">The algorithm name for which to derive the key.</param>
  /// <param name="alghashname">The hash algorithm name to use to derive the key.</param>
  /// <param name="keySize">The size of the key, in bits, to derive.</param>
  /// <param name="rgbIV">The initialization vector (IV) to use to derive the key.</param>
  /// <exception cref="T:System.Security.Cryptography.CryptographicException">The `keySize` parameter is incorrect. -or- The cryptographic service provider (CSP) cannot be acquired. -or- The `algname` parameter is not a valid algorithm name. -or- The `alghashname` parameter is not a valid hash algorithm name.</exception>
  /// <returns>The derived key.</returns>
  public byte[] CryptDeriveKey(string algname, string alghashname, int keySize, byte[] rgbIV);

  /// <summary>Returns the pseudo-random key for this object.</summary>
  /// <param name="cb">The number of pseudo-random key bytes to generate.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`cb` is out of range. This parameter requires a non-negative number.</exception>
  /// <returns>A byte array filled with pseudo-random key bytes.</returns>
  public byte[] GetBytes(int cb);

  /// <summary>Creates a PBKDF2 derived key from password bytes.</summary>
  /// <param name="password">The password used to derive the key.</param>
  /// <param name="salt">The key salt used to derive the key.</param>
  /// <param name="iterations">The number of iterations for the operation.</param>
  /// <param name="hashAlgorithm">The hash algorithm to use to derive the key.</param>
  /// <param name="outputLength">The size of the key to derive, in bytes.</param>
  /// <exception cref="T:System.ArgumentNullException">`password` or `salt` is `null`.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`outputLength` is not zero or a positive value. -or- `iterations` is not a positive value.</exception>
  /// <exception cref="T:System.ArgumentException">`hashAlgorithm` has a `System.Security.Cryptography.HashAlgorithmName.Name` that is empty or `null`.</exception>
  /// <exception cref="T:System.Security.Cryptography.CryptographicException">`hashAlgorithm` is an unsupported hash algorithm. Supported algorithms are `System.Security.Cryptography.HashAlgorithmName.SHA1`, `System.Security.Cryptography.HashAlgorithmName.SHA256`, `System.Security.Cryptography.HashAlgorithmName.SHA384`, and `System.Security.Cryptography.HashAlgorithmName.SHA512`.</exception>
  /// <returns>A byte array containing the created PBKDF2 derived key.</returns>
  public static byte[] Pbkdf2(byte[] password, byte[] salt, int iterations, HashAlgorithmName hashAlgorithm, int outputLength);

  /// <summary>Creates a PBKDF2 derived key from password bytes.</summary>
  /// <param name="password">The password used to derive the key.</param>
  /// <param name="salt">The key salt used to derive the key.</param>
  /// <param name="iterations">The number of iterations for the operation.</param>
  /// <param name="hashAlgorithm">The hash algorithm to use to derive the key.</param>
  /// <param name="outputLength">The size of the key to derive, in bytes.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`outputLength` is not zero or a positive value. -or- `iterations` is not a positive value.</exception>
  /// <exception cref="T:System.ArgumentException">`hashAlgorithm` has a `System.Security.Cryptography.HashAlgorithmName.Name` that is empty or `null`.</exception>
  /// <exception cref="T:System.Security.Cryptography.CryptographicException">`hashAlgorithm` is an unsupported hash algorithm. Supported algorithms are `System.Security.Cryptography.HashAlgorithmName.SHA1`, `System.Security.Cryptography.HashAlgorithmName.SHA256`, `System.Security.Cryptography.HashAlgorithmName.SHA384`, and `System.Security.Cryptography.HashAlgorithmName.SHA512`.</exception>
  /// <returns>A byte array containing the created PBKDF2 derived key.</returns>
  public static byte[] Pbkdf2(ReadOnlySpan<byte> password, ReadOnlySpan<byte> salt, int iterations, HashAlgorithmName hashAlgorithm, int outputLength);

  /// <summary>Fills a buffer with a PBKDF2 derived key.</summary>
  /// <param name="password">The password used to derive the key.</param>
  /// <param name="salt">The key salt used to derive the key.</param>
  /// <param name="destination">The buffer to fill with a derived key.</param>
  /// <param name="iterations">The number of iterations for the operation.</param>
  /// <param name="hashAlgorithm">The hash algorithm to use to derive the key.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`iterations` is not a positive value.</exception>
  /// <exception cref="T:System.ArgumentException">`hashAlgorithm` has a `System.Security.Cryptography.HashAlgorithmName.Name` that is empty or `null`.</exception>
  /// <exception cref="T:System.Security.Cryptography.CryptographicException">`hashAlgorithm` is an unsupported hash algorithm. Supported algorithms are `System.Security.Cryptography.HashAlgorithmName.SHA1`, `System.Security.Cryptography.HashAlgorithmName.SHA256`, `System.Security.Cryptography.HashAlgorithmName.SHA384`, and `System.Security.Cryptography.HashAlgorithmName.SHA512`.</exception>
  public static void Pbkdf2(ReadOnlySpan<byte> password, ReadOnlySpan<byte> salt, Span<byte> destination, int iterations, HashAlgorithmName hashAlgorithm);

  /// <summary>Creates a PBKDF2 derived key from a password.</summary>
  /// <param name="password">The password used to derive the key.</param>
  /// <param name="salt">The key salt used to derive the key.</param>
  /// <param name="iterations">The number of iterations for the operation.</param>
  /// <param name="hashAlgorithm">The hash algorithm to use to derive the key.</param>
  /// <param name="outputLength">The size of the key to derive, in bytes.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`outputLength` is not zero or a positive value. -or- `iterations` is not a positive value.</exception>
  /// <exception cref="T:System.ArgumentException">`hashAlgorithm` has a `System.Security.Cryptography.HashAlgorithmName.Name` that is empty or `null`.</exception>
  /// <exception cref="T:System.Security.Cryptography.CryptographicException">`hashAlgorithm` is an unsupported hash algorithm. Supported algorithms are `System.Security.Cryptography.HashAlgorithmName.SHA1`, `System.Security.Cryptography.HashAlgorithmName.SHA256`, `System.Security.Cryptography.HashAlgorithmName.SHA384`, and `System.Security.Cryptography.HashAlgorithmName.SHA512`.</exception>
  /// <exception cref="T:System.Text.EncoderFallbackException">`password` contains text that cannot be converted to UTF8.</exception>
  /// <returns>A byte array of length `outputLength` that is filled with pseudo-random key bytes.</returns>
  public static byte[] Pbkdf2(ReadOnlySpan<char> password, ReadOnlySpan<byte> salt, int iterations, HashAlgorithmName hashAlgorithm, int outputLength);

  /// <summary>Fills a buffer with a PBKDF2 derived key.</summary>
  /// <param name="password">The password used to derive the key.</param>
  /// <param name="salt">The key salt used to derive the key.</param>
  /// <param name="destination">The buffer to fill with a derived key.</param>
  /// <param name="iterations">The number of iterations for the operation.</param>
  /// <param name="hashAlgorithm">The hash algorithm to use to derive the key.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`iterations` is not a positive value.</exception>
  /// <exception cref="T:System.ArgumentException">`hashAlgorithm` has a `System.Security.Cryptography.HashAlgorithmName.Name` that is empty or `null`.</exception>
  /// <exception cref="T:System.Security.Cryptography.CryptographicException">`hashAlgorithm` is an unsupported hash algorithm. Supported algorithms are `System.Security.Cryptography.HashAlgorithmName.SHA1`, `System.Security.Cryptography.HashAlgorithmName.SHA256`, `System.Security.Cryptography.HashAlgorithmName.SHA384`, and `System.Security.Cryptography.HashAlgorithmName.SHA512`.</exception>
  /// <exception cref="T:System.Text.EncoderFallbackException">`password` contains text that cannot be converted to UTF8.</exception>
  public static void Pbkdf2(ReadOnlySpan<char> password, ReadOnlySpan<byte> salt, Span<byte> destination, int iterations, HashAlgorithmName hashAlgorithm);

  /// <summary>Creates a PBKDF2 derived key from a password.</summary>
  /// <param name="password">The password used to derive the key.</param>
  /// <param name="salt">The key salt used to derive the key.</param>
  /// <param name="iterations">The number of iterations for the operation.</param>
  /// <param name="hashAlgorithm">The hash algorithm to use to derive the key.</param>
  /// <param name="outputLength">The size of the key to derive, in bytes.</param>
  /// <exception cref="T:System.ArgumentNullException">`password` or `salt` is `null`.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`outputLength` is not zero or a positive value. -or- `iterations` is not a positive value.</exception>
  /// <exception cref="T:System.ArgumentException">`hashAlgorithm` has a `System.Security.Cryptography.HashAlgorithmName.Name` that is empty or `null`.</exception>
  /// <exception cref="T:System.Security.Cryptography.CryptographicException">`hashAlgorithm` is an unsupported hash algorithm. Supported algorithms are `System.Security.Cryptography.HashAlgorithmName.SHA1`, `System.Security.Cryptography.HashAlgorithmName.SHA256`, `System.Security.Cryptography.HashAlgorithmName.SHA384`, and `System.Security.Cryptography.HashAlgorithmName.SHA512`.</exception>
  /// <exception cref="T:System.Text.EncoderFallbackException">`password` contains text that cannot be converted to UTF8.</exception>
  /// <returns>A byte array of length `outputLength` that is filled with pseudo-random key bytes.</returns>
  public static byte[] Pbkdf2(string password, byte[] salt, int iterations, HashAlgorithmName hashAlgorithm, int outputLength);

  /// <summary>Resets the state of the operation.</summary>
  public void Reset();
}

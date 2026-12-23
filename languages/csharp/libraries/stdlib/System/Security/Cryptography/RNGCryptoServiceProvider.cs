using System.Security.Cryptography;

/// <summary>Implements a cryptographic Random Number Generator (RNG) using the implementation provided by the cryptographic service provider (CSP). This class cannot be inherited.</summary>
public class RNGCryptoServiceProvider : RandomNumberGenerator {

  /// <summary>Initializes a new instance of the `System.Security.Cryptography.RNGCryptoServiceProvider` class.</summary>
  public RNGCryptoServiceProvider();

  /// <summary>Initializes a new instance of the `System.Security.Cryptography.RNGCryptoServiceProvider` class.</summary>
  /// <param name="rgb">A byte array. This value is ignored.</param>
  public RNGCryptoServiceProvider(byte[] rgb);

  /// <summary>Initializes a new instance of the `System.Security.Cryptography.RNGCryptoServiceProvider` class with the specified parameters.</summary>
  /// <param name="cspParams">The parameters to pass to the cryptographic service provider (CSP).</param>
  public RNGCryptoServiceProvider(CspParameters cspParams);

  /// <summary>Initializes a new instance of the `System.Security.Cryptography.RNGCryptoServiceProvider` class.</summary>
  /// <param name="str">The string input. This parameter is ignored.</param>
  public RNGCryptoServiceProvider(string str);

  /// <summary>Fills an array of bytes with a cryptographically strong sequence of random values.</summary>
  /// <param name="data">The array to fill with a cryptographically strong sequence of random values.</param>
  /// <exception cref="T:System.Security.Cryptography.CryptographicException">The cryptographic service provider (CSP) cannot be acquired.</exception>
  /// <exception cref="T:System.ArgumentNullException">`data` is `null`.</exception>
  public void GetBytes(byte[] data);

  /// <summary>Fills the specified byte array with a cryptographically strong random sequence of values starting at a specified index for a specified number of bytes.</summary>
  /// <param name="data">The array to fill with cryptographically strong random bytes.</param>
  /// <param name="offset">The index of the array to start the fill operation.</param>
  /// <param name="count">The number of bytes to fill.</param>
  /// <exception cref="T:System.ArgumentNullException">`data` is `null`.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`offset` or `count` is less than 0.</exception>
  /// <exception cref="T:System.ArgumentException">`offset` plus `count` exceeds the length of `data`.</exception>
  public void GetBytes(byte[] data, int offset, int count);

  /// <summary>Fills a span with cryptographically strong random bytes.</summary>
  /// <param name="data">The span to fill with cryptographically strong random bytes.</param>
  public void GetBytes(Span<byte> data);

  /// <summary>Fills an array of bytes with a cryptographically strong sequence of random nonzero values.</summary>
  /// <param name="data">The array to fill with a cryptographically strong sequence of random nonzero values.</param>
  /// <exception cref="T:System.Security.Cryptography.CryptographicException">The cryptographic service provider (CSP) cannot be acquired.</exception>
  /// <exception cref="T:System.ArgumentNullException">`data` is `null`.</exception>
  public void GetNonZeroBytes(byte[] data);

  /// <summary>Fills a byte span with a cryptographically strong random sequence of nonzero values.</summary>
  /// <param name="data">The span to fill with cryptographically strong random nonzero bytes.</param>
  public void GetNonZeroBytes(Span<byte> data);
}

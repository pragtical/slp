using System.Security.Cryptography;

/// <summary>Represents the abstract base class from which all implementations of symmetric algorithms must inherit.</summary>
public class SymmetricAlgorithm {

  /// <summary>Gets or sets the block size, in bits, of the cryptographic operation.</summary>
  /// <exception cref="T:System.Security.Cryptography.CryptographicException">The block size is invalid.</exception>
  /// <returns>The block size, in bits.</returns>
  public int BlockSize { get; set; }

  /// <summary>Gets or sets the feedback size, in bits, of the cryptographic operation for the Cipher Feedback (CFB) and Output Feedback (OFB) cipher modes.</summary>
  /// <exception cref="T:System.Security.Cryptography.CryptographicException">The feedback size is larger than the block size.</exception>
  /// <returns>The feedback size in bits.</returns>
  public int FeedbackSize { get; set; }

  /// <summary>Gets or sets the initialization vector (`System.Security.Cryptography.SymmetricAlgorithm.IV`) for the symmetric algorithm.</summary>
  /// <exception cref="T:System.ArgumentNullException">An attempt was made to set the initialization vector to `null`.</exception>
  /// <exception cref="T:System.Security.Cryptography.CryptographicException">An attempt was made to set the initialization vector to an invalid size.</exception>
  /// <returns>The initialization vector.</returns>
  public byte[] IV { get; set; }

  /// <summary>Gets or sets the secret key for the symmetric algorithm.</summary>
  /// <exception cref="T:System.ArgumentNullException">An attempt was made to set the key to `null`.</exception>
  /// <exception cref="T:System.Security.Cryptography.CryptographicException">The key size is invalid.</exception>
  /// <returns>The secret key to use for the symmetric algorithm.</returns>
  public byte[] Key { get; set; }

  /// <summary>Gets or sets the size, in bits, of the secret key used by the symmetric algorithm.</summary>
  /// <exception cref="T:System.Security.Cryptography.CryptographicException">The key size is not valid.</exception>
  /// <returns>The size, in bits, of the secret key used by the symmetric algorithm.</returns>
  public int KeySize { get; set; }

  /// <summary>Gets the block sizes, in bits, that are supported by the symmetric algorithm.</summary>
  /// <returns>An array that contains the block sizes supported by the algorithm.</returns>
  public KeySizes[] LegalBlockSizes { get; }

  /// <summary>Gets the key sizes, in bits, that are supported by the symmetric algorithm.</summary>
  /// <returns>An array that contains the key sizes supported by the algorithm.</returns>
  public KeySizes[] LegalKeySizes { get; }

  /// <summary>Gets or sets the mode for operation of the symmetric algorithm.</summary>
  /// <exception cref="T:System.Security.Cryptography.CryptographicException">The cipher mode is not one of the `System.Security.Cryptography.CipherMode` values.</exception>
  /// <returns>The mode for operation of the symmetric algorithm. The default is `System.Security.Cryptography.CipherMode.CBC`.</returns>
  public CipherMode Mode { get; set; }

  /// <summary>Gets or sets the padding mode used in the symmetric algorithm.</summary>
  /// <exception cref="T:System.Security.Cryptography.CryptographicException">The padding mode is not one of the `System.Security.Cryptography.PaddingMode` values.</exception>
  /// <returns>The padding mode used in the symmetric algorithm. The default is `System.Security.Cryptography.PaddingMode.PKCS7`.</returns>
  public PaddingMode Padding { get; set; }

  /// <summary>Releases all resources used by the `System.Security.Cryptography.SymmetricAlgorithm` class.</summary>
  public void Clear();

  /// <summary>Creates a default cryptographic object used to perform the symmetric algorithm.</summary>
  /// <exception cref="T:System.PlatformNotSupportedException">.NET Core 2.0 - 3.1 and .NET 5 and later: In all cases.</exception>
  /// <returns>A default cryptographic object used to perform the symmetric algorithm.</returns>
  public static SymmetricAlgorithm Create();

  /// <summary>Creates the specified cryptographic object used to perform the symmetric algorithm.</summary>
  /// <param name="algName">The name of the specific implementation of the `System.Security.Cryptography.SymmetricAlgorithm` class to use.</param>
  /// <returns>A cryptographic object used to perform the symmetric algorithm.</returns>
  public static SymmetricAlgorithm Create(string algName);

  /// <summary>Creates a symmetric decryptor object with the current `System.Security.Cryptography.SymmetricAlgorithm.Key` property and initialization vector (`System.Security.Cryptography.SymmetricAlgorithm.IV`).</summary>
  /// <returns>A symmetric decryptor object.</returns>
  public ICryptoTransform CreateDecryptor();

  /// <summary>When overridden in a derived class, creates a symmetric decryptor object with the specified `System.Security.Cryptography.SymmetricAlgorithm.Key` property and initialization vector (`System.Security.Cryptography.SymmetricAlgorithm.IV`).</summary>
  /// <param name="rgbKey">The secret key to use for the symmetric algorithm.</param>
  /// <param name="rgbIV">The initialization vector to use for the symmetric algorithm.</param>
  /// <returns>A symmetric decryptor object.</returns>
  public ICryptoTransform CreateDecryptor(byte[] rgbKey, byte[] rgbIV);

  /// <summary>Creates a symmetric encryptor object with the current `System.Security.Cryptography.SymmetricAlgorithm.Key` property and initialization vector (`System.Security.Cryptography.SymmetricAlgorithm.IV`).</summary>
  /// <returns>A symmetric encryptor object.</returns>
  public ICryptoTransform CreateEncryptor();

  /// <summary>When overridden in a derived class, creates a symmetric encryptor object with the specified `System.Security.Cryptography.SymmetricAlgorithm.Key` property and initialization vector (`System.Security.Cryptography.SymmetricAlgorithm.IV`).</summary>
  /// <param name="rgbKey">The secret key to use for the symmetric algorithm.</param>
  /// <param name="rgbIV">The initialization vector to use for the symmetric algorithm.</param>
  /// <returns>A symmetric encryptor object.</returns>
  public ICryptoTransform CreateEncryptor(byte[] rgbKey, byte[] rgbIV);

  /// <summary>Decrypts data using CBC mode with the specified padding mode.</summary>
  /// <param name="ciphertext">The data to decrypt.</param>
  /// <param name="iv">The initialization vector.</param>
  /// <param name="paddingMode">The padding mode used to produce the ciphertext and remove during decryption.</param>
  /// <exception cref="T:System.ArgumentNullException">`ciphertext` or `iv` is `null`.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`paddingMode` is not a valid padding mode.</exception>
  /// <exception cref="T:System.ArgumentException">`iv` is the incorrect length. Callers are expected to pass an initialization vector that is exactly `System.Security.Cryptography.SymmetricAlgorithm.BlockSize` in length, converted to bytes (`BlockSize / 8`).</exception>
  /// <exception cref="T:System.Security.Cryptography.CryptographicException">The ciphertext could not be decrypted successfully.</exception>
  /// <returns>The decrypted plaintext data.</returns>
  public byte[] DecryptCbc(byte[] ciphertext, byte[] iv, PaddingMode paddingMode = 2);

  /// <summary>Decrypts data using CBC mode with the specified padding mode.</summary>
  /// <param name="ciphertext">The data to decrypt.</param>
  /// <param name="iv">The initialization vector.</param>
  /// <param name="paddingMode">The padding mode used to produce the ciphertext and remove during decryption.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`paddingMode` is not a valid padding mode.</exception>
  /// <exception cref="T:System.ArgumentException">`iv` is the incorrect length. Callers are expected to pass an initialization vector that is exactly `System.Security.Cryptography.SymmetricAlgorithm.BlockSize` in length, converted to bytes (`BlockSize / 8`).</exception>
  /// <exception cref="T:System.Security.Cryptography.CryptographicException">The ciphertext could not be decrypted successfully.</exception>
  /// <returns>The decrypted plaintext data.</returns>
  public byte[] DecryptCbc(ReadOnlySpan<byte> ciphertext, ReadOnlySpan<byte> iv, PaddingMode paddingMode = 2);

  /// <summary>Decrypts data into the specified buffer, using CBC mode with the specified padding mode.</summary>
  /// <param name="ciphertext">The data to decrypt.</param>
  /// <param name="iv">The initialization vector.</param>
  /// <param name="destination">The buffer to receive the plaintext data.</param>
  /// <param name="paddingMode">The padding mode used to produce the ciphertext and remove during decryption.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`paddingMode` is not a valid padding mode.</exception>
  /// <exception cref="T:System.ArgumentException">`iv` is the incorrect length. Callers are expected to pass an initialization vector that is exactly `System.Security.Cryptography.SymmetricAlgorithm.BlockSize` in length, converted to bytes (`BlockSize / 8`).</exception>
  /// <exception cref="T:System.Security.Cryptography.CryptographicException">The ciphertext could not be decrypted successfully.</exception>
  /// <exception cref="T:System.ArgumentException">The buffer in `destination` is too small to hold the plaintext data.</exception>
  /// <returns>The total number of bytes written to `destination`</returns>
  public int DecryptCbc(ReadOnlySpan<byte> ciphertext, ReadOnlySpan<byte> iv, Span<byte> destination, PaddingMode paddingMode = 2);

  /// <summary>Decrypts data using CFB mode with the specified padding mode and feedback size.</summary>
  /// <param name="ciphertext">The data to decrypt.</param>
  /// <param name="iv">The initialization vector.</param>
  /// <param name="paddingMode">The padding mode used to produce the ciphertext and remove during decryption.</param>
  /// <param name="feedbackSizeInBits">The feedback size, specified in bits.</param>
  /// <exception cref="T:System.ArgumentNullException">`ciphertext` or `iv` is `null`.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`paddingMode` is not a valid padding mode. -or- `feedbackSizeInBits` is not positive or represent a whole number of bytes.</exception>
  /// <exception cref="T:System.ArgumentException">`iv` is the incorrect length. Callers are expected to pass an initialization vector that is exactly `System.Security.Cryptography.SymmetricAlgorithm.BlockSize` in length, converted to bytes (`BlockSize / 8`).</exception>
  /// <exception cref="T:System.Security.Cryptography.CryptographicException">The ciphertext could not be decrypted successfully. -or- The feedback size is not valid for the algorithm.</exception>
  /// <returns>The decrypted plaintext data.</returns>
  public byte[] DecryptCfb(byte[] ciphertext, byte[] iv, PaddingMode paddingMode = 1, int feedbackSizeInBits = 8);

  /// <summary>Decrypts data using CFB mode with the specified padding mode and feedback size.</summary>
  /// <param name="ciphertext">The data to decrypt.</param>
  /// <param name="iv">The initialization vector.</param>
  /// <param name="paddingMode">The padding mode used to produce the ciphertext and remove during decryption.</param>
  /// <param name="feedbackSizeInBits">The feedback size, specified in bits.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`paddingMode` is not a valid padding mode. -or- `feedbackSizeInBits` is not positive or represent a whole number of bytes.</exception>
  /// <exception cref="T:System.ArgumentException">`iv` is the incorrect length. Callers are expected to pass an initialization vector that is exactly `System.Security.Cryptography.SymmetricAlgorithm.BlockSize` in length, converted to bytes (`BlockSize / 8`).</exception>
  /// <exception cref="T:System.Security.Cryptography.CryptographicException">The ciphertext could not be decrypted successfully. -or- The feedback size is not valid for the algorithm.</exception>
  /// <returns>The decrypted plaintext data.</returns>
  public byte[] DecryptCfb(ReadOnlySpan<byte> ciphertext, ReadOnlySpan<byte> iv, PaddingMode paddingMode = 1, int feedbackSizeInBits = 8);

  /// <summary>Decrypts data into the specified buffer, using CFB mode with the specified padding mode and feedback size.</summary>
  /// <param name="ciphertext">The data to decrypt.</param>
  /// <param name="iv">The initialization vector.</param>
  /// <param name="destination">The buffer to receive the plaintext data.</param>
  /// <param name="paddingMode">The padding mode used to produce the ciphertext and remove during decryption.</param>
  /// <param name="feedbackSizeInBits">The feedback size, specified in bits.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`paddingMode` is not a valid padding mode. -or- `feedbackSizeInBits` is not positive or represent a whole number of bytes.</exception>
  /// <exception cref="T:System.ArgumentException">`iv` is the incorrect length. Callers are expected to pass an initialization vector that is exactly `System.Security.Cryptography.SymmetricAlgorithm.BlockSize` in length, converted to bytes (`BlockSize / 8`). -or- The buffer in `destination` is too small to hold the plaintext data.</exception>
  /// <exception cref="T:System.Security.Cryptography.CryptographicException">The ciphertext could not be decrypted successfully. -or- `feedbackSizeInBits` is not valid for the algorithm.</exception>
  /// <returns>The total number of bytes written to `destination`.</returns>
  public int DecryptCfb(ReadOnlySpan<byte> ciphertext, ReadOnlySpan<byte> iv, Span<byte> destination, PaddingMode paddingMode = 1, int feedbackSizeInBits = 8);

  /// <summary>Decrypts data using ECB mode with the specified padding mode.</summary>
  /// <param name="ciphertext">The data to decrypt.</param>
  /// <param name="paddingMode">The padding mode used to produce the ciphertext and remove during decryption.</param>
  /// <exception cref="T:System.ArgumentNullException">`ciphertext` is `null`.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`paddingMode` is not a valid padding mode.</exception>
  /// <exception cref="T:System.Security.Cryptography.CryptographicException">The ciphertext could not be decrypted successfully.</exception>
  /// <returns>The decrypted plaintext data.</returns>
  public byte[] DecryptEcb(byte[] ciphertext, PaddingMode paddingMode);

  /// <summary>Decrypts data using ECB mode with the specified padding mode.</summary>
  /// <param name="ciphertext">The data to decrypt.</param>
  /// <param name="paddingMode">The padding mode used to produce the ciphertext and remove during decryption.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`paddingMode` is not a valid padding mode.</exception>
  /// <exception cref="T:System.Security.Cryptography.CryptographicException">The ciphertext could not be decrypted successfully.</exception>
  /// <returns>The decrypted plaintext data.</returns>
  public byte[] DecryptEcb(ReadOnlySpan<byte> ciphertext, PaddingMode paddingMode);

  /// <summary>Decrypts data into the specified buffer, using ECB mode with the specified padding mode.</summary>
  /// <param name="ciphertext">The data to decrypt.</param>
  /// <param name="destination">The buffer to receive the plaintext data.</param>
  /// <param name="paddingMode">The padding mode used to produce the ciphertext and remove during decryption.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`paddingMode` is not a valid padding mode.</exception>
  /// <exception cref="T:System.Security.Cryptography.CryptographicException">The ciphertext could not be decrypted successfully.</exception>
  /// <exception cref="T:System.ArgumentException">The buffer in `destination` is too small to hold the plaintext data.</exception>
  /// <returns>The total number of bytes written to `destination`</returns>
  public int DecryptEcb(ReadOnlySpan<byte> ciphertext, Span<byte> destination, PaddingMode paddingMode);

  /// <summary>Releases all resources used by the current instance of the `System.Security.Cryptography.SymmetricAlgorithm` class.</summary>
  public void Dispose();

  /// <summary>Encrypts data using CBC mode with the specified padding mode.</summary>
  /// <param name="plaintext">The data to encrypt.</param>
  /// <param name="iv">The initialization vector.</param>
  /// <param name="paddingMode">The padding mode used to produce the ciphertext and remove during decryption.</param>
  /// <exception cref="T:System.ArgumentNullException">`plaintext` or `iv` is `null`.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`paddingMode` is not a valid padding mode.</exception>
  /// <exception cref="T:System.ArgumentException">`iv` is the incorrect length. Callers are expected to pass an initialization vector that is exactly `System.Security.Cryptography.SymmetricAlgorithm.BlockSize` in length, converted to bytes (`BlockSize / 8`).</exception>
  /// <exception cref="T:System.Security.Cryptography.CryptographicException">The plaintext could not be encrypted successfully.</exception>
  /// <returns>The encrypted ciphertext data.</returns>
  public byte[] EncryptCbc(byte[] plaintext, byte[] iv, PaddingMode paddingMode = 2);

  /// <summary>Encrypts data using CBC mode with the specified padding mode.</summary>
  /// <param name="plaintext">The data to encrypt.</param>
  /// <param name="iv">The initialization vector.</param>
  /// <param name="paddingMode">The padding mode used to produce the ciphertext and remove during decryption.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`paddingMode` is not a valid padding mode.</exception>
  /// <exception cref="T:System.ArgumentException">`iv` is the incorrect length. Callers are expected to pass an initialization vector that is exactly `System.Security.Cryptography.SymmetricAlgorithm.BlockSize` in length, converted to bytes (`BlockSize / 8`).</exception>
  /// <exception cref="T:System.Security.Cryptography.CryptographicException">The plaintext could not be encrypted successfully.</exception>
  /// <returns>The encrypted ciphertext data.</returns>
  public byte[] EncryptCbc(ReadOnlySpan<byte> plaintext, ReadOnlySpan<byte> iv, PaddingMode paddingMode = 2);

  /// <summary>Encrypts data into the specified buffer, using CBC mode with the specified padding mode.</summary>
  /// <param name="plaintext">The data to encrypt.</param>
  /// <param name="iv">The initialization vector.</param>
  /// <param name="destination">The buffer to receive the ciphertext data.</param>
  /// <param name="paddingMode">The padding mode used to produce the ciphertext and remove during decryption.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`paddingMode` is not a valid padding mode.</exception>
  /// <exception cref="T:System.ArgumentException">`iv` is the incorrect length. Callers are expected to pass an initialization vector that is exactly `System.Security.Cryptography.SymmetricAlgorithm.BlockSize` in length, converted to bytes (`BlockSize / 8`).</exception>
  /// <exception cref="T:System.Security.Cryptography.CryptographicException">The plaintext could not be encrypted successfully.</exception>
  /// <exception cref="T:System.ArgumentException">The buffer in `destination` is too small to hold the ciphertext data.</exception>
  /// <returns>The total number of bytes written to `destination`.</returns>
  public int EncryptCbc(ReadOnlySpan<byte> plaintext, ReadOnlySpan<byte> iv, Span<byte> destination, PaddingMode paddingMode = 2);

  /// <summary>Encrypts data using CFB mode with the specified padding mode and feedback size.</summary>
  /// <param name="plaintext">The data to encrypt.</param>
  /// <param name="iv">The initialization vector.</param>
  /// <param name="paddingMode">The padding mode used to produce the ciphertext and remove during decryption.</param>
  /// <param name="feedbackSizeInBits">The feedback size, specified in bits.</param>
  /// <exception cref="T:System.ArgumentNullException">`plaintext` or `iv` is `null`.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`paddingMode` is not a valid padding mode. -or- `feedbackSizeInBits` is not positive or represent a whole number of bytes.</exception>
  /// <exception cref="T:System.ArgumentException">`iv` is the incorrect length. Callers are expected to pass an initialization vector that is exactly `System.Security.Cryptography.SymmetricAlgorithm.BlockSize` in length, converted to bytes (`BlockSize / 8`).</exception>
  /// <exception cref="T:System.Security.Cryptography.CryptographicException">The plaintext could not be encrypted successfully. -or- The feedback size is not valid for the algorithm.</exception>
  /// <returns>The encrypted ciphertext data.</returns>
  public byte[] EncryptCfb(byte[] plaintext, byte[] iv, PaddingMode paddingMode = 1, int feedbackSizeInBits = 8);

  /// <summary>Encrypts data using CFB mode with the specified padding mode and feedback size.</summary>
  /// <param name="plaintext">The data to encrypt.</param>
  /// <param name="iv">The initialization vector.</param>
  /// <param name="paddingMode">The padding mode used to produce the ciphertext and remove during decryption.</param>
  /// <param name="feedbackSizeInBits">The feedback size, specified in bits.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`paddingMode` is not a valid padding mode. -or- `feedbackSizeInBits` is not positive or represent a whole number of bytes.</exception>
  /// <exception cref="T:System.ArgumentException">`iv` is the incorrect length. Callers are expected to pass an initialization vector that is exactly `System.Security.Cryptography.SymmetricAlgorithm.BlockSize` in length, converted to bytes (`BlockSize / 8`).</exception>
  /// <exception cref="T:System.Security.Cryptography.CryptographicException">The plaintext could not be encrypted successfully. -or- The feedback size is not valid for the algorithm.</exception>
  /// <returns>The encrypted ciphertext data.</returns>
  public byte[] EncryptCfb(ReadOnlySpan<byte> plaintext, ReadOnlySpan<byte> iv, PaddingMode paddingMode = 1, int feedbackSizeInBits = 8);

  /// <summary>Encrypts data into the specified buffer, using CFB mode with the specified padding mode and feedback size.</summary>
  /// <param name="plaintext">The data to encrypt.</param>
  /// <param name="iv">The initialization vector.</param>
  /// <param name="destination">The buffer to receive the ciphertext data.</param>
  /// <param name="paddingMode">The padding mode used to produce the ciphertext and remove during decryption.</param>
  /// <param name="feedbackSizeInBits">The feedback size, specified in bits.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`paddingMode` is not a valid padding mode. -or- `feedbackSizeInBits` is not positive or represent a whole number of bytes.</exception>
  /// <exception cref="T:System.ArgumentException">`iv` is the incorrect length. Callers are expected to pass an initialization vector that is exactly `System.Security.Cryptography.SymmetricAlgorithm.BlockSize` in length, converted to bytes (`BlockSize / 8`).</exception>
  /// <exception cref="T:System.Security.Cryptography.CryptographicException">The plaintext could not be encrypted successfully. -or- The feedback size is not valid for the algorithm.</exception>
  /// <returns>The total number of bytes written to `destination`.</returns>
  public int EncryptCfb(ReadOnlySpan<byte> plaintext, ReadOnlySpan<byte> iv, Span<byte> destination, PaddingMode paddingMode = 1, int feedbackSizeInBits = 8);

  /// <summary>Encrypts data using ECB mode with the specified padding mode.</summary>
  /// <param name="plaintext">The data to encrypt.</param>
  /// <param name="paddingMode">The padding mode used to produce the ciphertext and remove during decryption.</param>
  /// <exception cref="T:System.ArgumentNullException">`plaintext` is `null`.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`paddingMode` is not a valid padding mode.</exception>
  /// <exception cref="T:System.Security.Cryptography.CryptographicException">The plaintext could not be encrypted successfully.</exception>
  /// <returns>The encrypted ciphertext data.</returns>
  public byte[] EncryptEcb(byte[] plaintext, PaddingMode paddingMode);

  /// <summary>Encrypts data using ECB mode with the specified padding mode.</summary>
  /// <param name="plaintext">The data to encrypt.</param>
  /// <param name="paddingMode">The padding mode used to produce the ciphertext and remove during decryption.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`paddingMode` is not a valid padding mode.</exception>
  /// <exception cref="T:System.Security.Cryptography.CryptographicException">The plaintext could not be encrypted successfully.</exception>
  /// <returns>The encrypted ciphertext data.</returns>
  public byte[] EncryptEcb(ReadOnlySpan<byte> plaintext, PaddingMode paddingMode);

  /// <summary>Encrypts data into the specified buffer, using ECB mode with the specified padding mode.</summary>
  /// <param name="plaintext">The data to encrypt.</param>
  /// <param name="destination">The buffer to receive the ciphertext data.</param>
  /// <param name="paddingMode">The padding mode used to produce the ciphertext and remove during decryption.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`paddingMode` is not a valid padding mode.</exception>
  /// <exception cref="T:System.Security.Cryptography.CryptographicException">The plaintext could not be encrypted successfully.</exception>
  /// <exception cref="T:System.ArgumentException">The buffer in `destination` is too small to hold the ciphertext data.</exception>
  /// <returns>The total number of bytes written to `destination`.</returns>
  public int EncryptEcb(ReadOnlySpan<byte> plaintext, Span<byte> destination, PaddingMode paddingMode);

  /// <summary>When overridden in a derived class, generates a random initialization vector (`System.Security.Cryptography.SymmetricAlgorithm.IV`) to use for the algorithm.</summary>
  public void GenerateIV();

  /// <summary>When overridden in a derived class, generates a random key (`System.Security.Cryptography.SymmetricAlgorithm.Key`) to use for the algorithm.</summary>
  public void GenerateKey();

  /// <summary>Gets the length of a ciphertext with a given padding mode and plaintext length in CBC mode.</summary>
  /// <param name="plaintextLength">The plaintext length, in bytes.</param>
  /// <param name="paddingMode">The padding mode used to pad the plaintext to the algorithm's block size.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`plaintextLength` is a negative number. -or- `plaintextLength` when padded is too large to represent as a signed 32-bit integer. -or- `paddingMode` is not a valid padding mode.</exception>
  /// <exception cref="T:System.Security.Cryptography.CryptographicException">`System.Security.Cryptography.SymmetricAlgorithm.BlockSize` is not a positive integer. -or- `System.Security.Cryptography.SymmetricAlgorithm.BlockSize` is not a whole number of bytes. It must be divisible by 8.</exception>
  /// <exception cref="T:System.ArgumentException">The padding mode `System.Security.Cryptography.PaddingMode.None` was used, but `plaintextLength` is not a whole number of blocks.</exception>
  /// <returns>The length, in bytes, of the ciphertext with padding.</returns>
  public int GetCiphertextLengthCbc(int plaintextLength, PaddingMode paddingMode = 2);

  /// <summary>Gets the length of a ciphertext with a given padding mode and plaintext length in CFB mode.</summary>
  /// <param name="plaintextLength">The plaintext length, in bytes.</param>
  /// <param name="paddingMode">The padding mode used to pad the plaintext to the feedback size.</param>
  /// <param name="feedbackSizeInBits">The feedback size, in bits.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`feedbackSizeInBits` is not a positive number. -or- `plaintextLength` is a negative number. -or- `plaintextLength` when padded is too large to represent as a signed 32-bit integer. -or- `paddingMode` is not a valid padding mode.</exception>
  /// <exception cref="T:System.ArgumentException">The padding mode `System.Security.Cryptography.PaddingMode.None` was used, but `plaintextLength` is not a whole number of blocks. -or- `feedbackSizeInBits` is not a whole number of bytes. It must be divisible by 8.</exception>
  /// <returns>The length, in bytes, of the ciphertext with padding.</returns>
  public int GetCiphertextLengthCfb(int plaintextLength, PaddingMode paddingMode = 1, int feedbackSizeInBits = 8);

  /// <summary>Gets the length of a ciphertext with a given padding mode and plaintext length in ECB mode.</summary>
  /// <param name="plaintextLength">The plaintext length, in bytes.</param>
  /// <param name="paddingMode">The padding mode used to pad the plaintext to the algorithm's block size.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`plaintextLength` is a negative number. -or- `plaintextLength` when padded is too large to represent as a signed 32-bit integer. -or- `paddingMode` is not a valid padding mode.</exception>
  /// <exception cref="T:System.Security.Cryptography.CryptographicException">`System.Security.Cryptography.SymmetricAlgorithm.BlockSize` is not a positive integer. -or- `System.Security.Cryptography.SymmetricAlgorithm.BlockSize` is not a whole number of bytes. It must be divisible by 8.</exception>
  /// <exception cref="T:System.ArgumentException">The padding mode `System.Security.Cryptography.PaddingMode.None` was used, but `plaintextLength` is not a whole number of blocks.</exception>
  /// <returns>The length, in bytes, of the ciphertext with padding.</returns>
  public int GetCiphertextLengthEcb(int plaintextLength, PaddingMode paddingMode);

  /// <summary>Sets the key for this instance.</summary>
  /// <param name="key">The new key for this instance.</param>
  /// <exception cref="T:System.Security.Cryptography.CryptographicException">The key size is invalid. -or- An error occurred while setting the key.</exception>
  public void SetKey(ReadOnlySpan<byte> key);

  /// <summary>Attempts to decrypt data into the specified buffer, using CBC mode with the specified padding mode.</summary>
  /// <param name="ciphertext">The data to decrypt.</param>
  /// <param name="iv">The initialization vector.</param>
  /// <param name="destination">The buffer to receive the plaintext data.</param>
  /// <param name="bytesWritten">When this method returns, contains the total number of bytes written to `destination`.</param>
  /// <param name="paddingMode">The padding mode used to produce the ciphertext and remove during decryption.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`paddingMode` is not a valid padding mode.</exception>
  /// <exception cref="T:System.ArgumentException">`iv` is the incorrect length. Callers are expected to pass an initialization vector that is exactly `System.Security.Cryptography.SymmetricAlgorithm.BlockSize` in length, converted to bytes (`BlockSize / 8`).</exception>
  /// <exception cref="T:System.Security.Cryptography.CryptographicException">The ciphertext could not be decrypted successfully.</exception>
  /// <returns>`true` if `destination` was large enough to receive the decrypted data; otherwise, `false`.</returns>
  public bool TryDecryptCbc(ReadOnlySpan<byte> ciphertext, ReadOnlySpan<byte> iv, Span<byte> destination, out int bytesWritten, PaddingMode paddingMode = 2);

  /// <summary>Attempts to decrypt data into the specified buffer, using CFB mode with the specified padding mode and feedback size.</summary>
  /// <param name="ciphertext">The data to decrypt.</param>
  /// <param name="iv">The initialization vector.</param>
  /// <param name="destination">The buffer to receive the plaintext data.</param>
  /// <param name="bytesWritten">When this method returns, contains the total number of bytes written to `destination`.</param>
  /// <param name="paddingMode">The padding mode used to produce the ciphertext and remove during decryption.</param>
  /// <param name="feedbackSizeInBits">The feedback size, specified in bits.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`paddingMode` is not a valid padding mode. -or- `feedbackSizeInBits` is not positive or represent a whole number of bytes.</exception>
  /// <exception cref="T:System.ArgumentException">`iv` is the incorrect length. Callers are expected to pass an initialization vector that is exactly `System.Security.Cryptography.SymmetricAlgorithm.BlockSize` in length, converted to bytes (`BlockSize / 8`).</exception>
  /// <exception cref="T:System.Security.Cryptography.CryptographicException">The ciphertext could not be decrypted successfully. -or- `feedbackSizeInBits` is not valid for the algorithm.</exception>
  /// <returns>`true` if `destination` was large enough to receive the decrypted data; otherwise, `false`.</returns>
  public bool TryDecryptCfb(ReadOnlySpan<byte> ciphertext, ReadOnlySpan<byte> iv, Span<byte> destination, out int bytesWritten, PaddingMode paddingMode = 1, int feedbackSizeInBits = 8);

  /// <summary>Attempts to decrypt data into the specified buffer, using ECB mode with the specified padding mode.</summary>
  /// <param name="ciphertext">The data to decrypt.</param>
  /// <param name="destination">The buffer to receive the plaintext data.</param>
  /// <param name="paddingMode">The padding mode used to produce the ciphertext and remove during decryption.</param>
  /// <param name="bytesWritten">When this method returns, contains the total number of bytes written to `destination`.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`paddingMode` is not a valid padding mode.</exception>
  /// <exception cref="T:System.Security.Cryptography.CryptographicException">The ciphertext could not be decrypted successfully.</exception>
  /// <returns>`true` if `destination` was large enough to receive the decrypted data; otherwise, `false`.</returns>
  public bool TryDecryptEcb(ReadOnlySpan<byte> ciphertext, Span<byte> destination, PaddingMode paddingMode, out int bytesWritten);

  /// <summary>Attempts to encrypt data into the specified buffer, using CBC mode with the specified padding mode.</summary>
  /// <param name="plaintext">The data to encrypt.</param>
  /// <param name="iv">The initialization vector.</param>
  /// <param name="destination">The buffer to receive the ciphertext data.</param>
  /// <param name="bytesWritten">When this method returns, contains the total number of bytes written to `destination`.</param>
  /// <param name="paddingMode">The padding mode used to produce the ciphertext and remove during decryption.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`paddingMode` is not a valid padding mode.</exception>
  /// <exception cref="T:System.ArgumentException">`iv` is the incorrect length. Callers are expected to pass an initialization vector that is exactly `System.Security.Cryptography.SymmetricAlgorithm.BlockSize` in length, converted to bytes (`BlockSize / 8`).</exception>
  /// <exception cref="T:System.Security.Cryptography.CryptographicException">The plaintext could not be encrypted successfully.</exception>
  /// <returns>`true` if `destination` was large enough to receive the encrypted data; otherwise, `false`.</returns>
  public bool TryEncryptCbc(ReadOnlySpan<byte> plaintext, ReadOnlySpan<byte> iv, Span<byte> destination, out int bytesWritten, PaddingMode paddingMode = 2);

  /// <summary>Attempts to encrypt data into the specified buffer, using CFB mode with the specified padding mode and feedback size.</summary>
  /// <param name="plaintext">The data to encrypt.</param>
  /// <param name="iv">The initialization vector.</param>
  /// <param name="destination">The buffer to receive the ciphertext data.</param>
  /// <param name="bytesWritten">When this method returns, contains the total number of bytes written to `destination`.</param>
  /// <param name="paddingMode">The padding mode used to produce the ciphertext and remove during decryption.</param>
  /// <param name="feedbackSizeInBits">The feedback size, specified in bits.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`paddingMode` is not a valid padding mode. -or- `feedbackSizeInBits` is not positive or represent a whole number of bytes.</exception>
  /// <exception cref="T:System.ArgumentException">`iv` is the incorrect length. Callers are expected to pass an initialization vector that is exactly `System.Security.Cryptography.SymmetricAlgorithm.BlockSize` in length, converted to bytes (`BlockSize / 8`).</exception>
  /// <exception cref="T:System.Security.Cryptography.CryptographicException">The plaintext could not be encrypted successfully. -or- The feedback size is not valid for the algorithm.</exception>
  /// <returns>`true` if `destination` was large enough to receive the encrypted data; otherwise, `false`.</returns>
  public bool TryEncryptCfb(ReadOnlySpan<byte> plaintext, ReadOnlySpan<byte> iv, Span<byte> destination, out int bytesWritten, PaddingMode paddingMode = 1, int feedbackSizeInBits = 8);

  /// <summary>Attempts to encrypt data into the specified buffer, using ECB mode with the specified padding mode.</summary>
  /// <param name="plaintext">The data to encrypt.</param>
  /// <param name="destination">The buffer to receive the ciphertext data.</param>
  /// <param name="paddingMode">The padding mode used to produce the ciphertext and remove during decryption.</param>
  /// <param name="bytesWritten">When this method returns, contains the total number of bytes written to `destination`.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`paddingMode` is not a valid padding mode.</exception>
  /// <exception cref="T:System.Security.Cryptography.CryptographicException">The plaintext could not be encrypted successfully.</exception>
  /// <returns>`true` if `destination` was large enough to receive the encrypted data; otherwise, `false`.</returns>
  public bool TryEncryptEcb(ReadOnlySpan<byte> plaintext, Span<byte> destination, PaddingMode paddingMode, out int bytesWritten);

  /// <summary>Determines whether the specified key size is valid for the current algorithm.</summary>
  /// <param name="bitLength">The length, in bits, to check for a valid key size.</param>
  /// <returns>`true` if the specified key size is valid for the current algorithm; otherwise, `false`.</returns>
  public bool ValidKeySize(int bitLength);
}

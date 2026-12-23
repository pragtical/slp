using System.Security.Cryptography;

/// <summary>Represents an ML-KEM key.</summary>
public class MLKem {

  /// <summary>Gets the specific ML-KEM algorithm for this key.</summary>
  /// <returns>The specific ML-KEM algorithm for this key.</returns>
  public MLKemAlgorithm Algorithm { get; }

  /// <summary>Gets a value that indicates whether the algorithm is supported on the current platform.</summary>
  /// <returns>`true` if the algorithm is supported; otherwise, `false`.</returns>
  public static bool IsSupported { get; }

  /// <summary>Decapsulates a shared secret from a provided ciphertext.</summary>
  /// <param name="ciphertext">The ciphertext.</param>
  /// <exception cref="T:System.Security.Cryptography.CryptographicException">An error occurred during decapsulation.</exception>
  /// <exception cref="T:System.ArgumentException">`ciphertext` is not the correct size.</exception>
  /// <exception cref="T:System.ArgumentNullException">`ciphertext` is `null`.</exception>
  /// <exception cref="T:System.ObjectDisposedException">The object has already been disposed.</exception>
  /// <returns>The shared secret.</returns>
  public byte[] Decapsulate(byte[] ciphertext);

  /// <summary>Decapsulates a shared secret from a provided ciphertext.</summary>
  /// <param name="ciphertext">The ciphertext.</param>
  /// <param name="sharedSecret">The buffer to receive the shared secret.</param>
  /// <exception cref="T:System.Security.Cryptography.CryptographicException">An error occurred during decapsulation.</exception>
  /// <exception cref="T:System.ArgumentException">`ciphertext` is not the correct size. -or- `sharedSecret` is not the correct size.</exception>
  /// <exception cref="T:System.ObjectDisposedException">The object has already been disposed.</exception>
  public void Decapsulate(ReadOnlySpan<byte> ciphertext, Span<byte> sharedSecret);

  /// <summary>Releases all resources used by the `System.Security.Cryptography.MLKem` class.</summary>
  public void Dispose();

  /// <summary>Creates an encapsulation ciphertext and shared secret.</summary>
  /// <param name="ciphertext">When this method returns, contains the ciphertext.</param>
  /// <param name="sharedSecret">When this method returns, contains the shared secret.</param>
  /// <exception cref="T:System.Security.Cryptography.CryptographicException">An error occurred during encapsulation.</exception>
  /// <exception cref="T:System.ObjectDisposedException">The object has already been disposed.</exception>
  public void Encapsulate(out byte[] ciphertext, out byte[] sharedSecret);

  /// <summary>Creates an encapsulation ciphertext and shared secret, writing them into the provided buffers.</summary>
  /// <param name="ciphertext">The buffer to receive the ciphertext.</param>
  /// <param name="sharedSecret">The buffer to receive the shared secret.</param>
  /// <exception cref="T:System.Security.Cryptography.CryptographicException">An error occurred during encapsulation. -or - `ciphertext` overlaps with `sharedSecret`.</exception>
  /// <exception cref="T:System.ArgumentException">`ciphertext` is not the correct size. -or- `sharedSecret` is not the correct size.</exception>
  /// <exception cref="T:System.ObjectDisposedException">The object has already been disposed.</exception>
  public void Encapsulate(Span<byte> ciphertext, Span<byte> sharedSecret);

  /// <summary>Exports the decapsulation key.</summary>
  /// <exception cref="T:System.Security.Cryptography.CryptographicException">The current instance cannot export a decapsulation key. -or- An error occurred while importing the key.</exception>
  /// <exception cref="T:System.ObjectDisposedException">The object has already been disposed.</exception>
  /// <returns>The decapsulation key.</returns>
  public byte[] ExportDecapsulationKey();

  /// <summary>Exports the decapsulation key into the provided buffer.</summary>
  /// <param name="destination">The buffer to receive the decapsulation key.</param>
  /// <exception cref="T:System.ArgumentException">`destination` is the incorrect length to receive the decapsulation key.</exception>
  /// <exception cref="T:System.Security.Cryptography.CryptographicException">The current instance cannot export a decapsulation key. -or- An error occurred while importing the key.</exception>
  /// <exception cref="T:System.ObjectDisposedException">The object has already been disposed.</exception>
  public void ExportDecapsulationKey(Span<byte> destination);

  /// <summary>Exports the encapsulation key.</summary>
  /// <exception cref="T:System.Security.Cryptography.CryptographicException">An error occurred exporting the encapsulation key.</exception>
  /// <exception cref="T:System.ObjectDisposedException">The object has already been disposed.</exception>
  /// <returns>The encapsulation key.</returns>
  public byte[] ExportEncapsulationKey();

  /// <summary>Exports the encapsulation key into the provided buffer.</summary>
  /// <param name="destination">The buffer to receive the encapsulation key.</param>
  /// <exception cref="T:System.ArgumentException">`destination` is the incorrect length to receive the encapsulation key.</exception>
  /// <exception cref="T:System.Security.Cryptography.CryptographicException">An error occurred exporting the encapsulation key.</exception>
  /// <exception cref="T:System.ObjectDisposedException">The object has already been disposed.</exception>
  public void ExportEncapsulationKey(Span<byte> destination);

  /// <summary>Exports the current key in the PKCS#8 EncryptedPrivateKeyInfo format with a byte-based password.</summary>
  /// <param name="passwordBytes">The password to use when encrypting the key material.</param>
  /// <param name="pbeParameters">The password-based encryption (PBE) parameters to use when encrypting the key material.</param>
  /// <exception cref="T:System.ArgumentNullException">`pbeParameters` is `null`.</exception>
  /// <exception cref="T:System.ObjectDisposedException">This instance has been disposed.</exception>
  /// <exception cref="T:System.Security.Cryptography.CryptographicException">This instance only represents a public key. -or- The private key is not exportable. -or- An error occurred while exporting the key. -or- `pbeParameters` does not represent a valid password-based encryption algorithm.</exception>
  /// <returns>A byte array containing the PKCS#8 EncryptedPrivateKeyInfo representation of this key.</returns>
  public byte[] ExportEncryptedPkcs8PrivateKey(ReadOnlySpan<byte> passwordBytes, PbeParameters pbeParameters);

  /// <summary>Exports the current key in the PKCS#8 EncryptedPrivateKeyInfo format with a char-based password.</summary>
  /// <param name="password">The password to use when encrypting the key material.</param>
  /// <param name="pbeParameters">The password-based encryption (PBE) parameters to use when encrypting the key material.</param>
  /// <exception cref="T:System.ArgumentNullException">`pbeParameters` is `null`.</exception>
  /// <exception cref="T:System.ObjectDisposedException">This instance has been disposed.</exception>
  /// <exception cref="T:System.Security.Cryptography.CryptographicException">This instance only represents a public key. -or- The private key is not exportable. -or- An error occurred while exporting the key. -or- `pbeParameters` does not represent a valid password-based encryption algorithm.</exception>
  /// <returns>A byte array containing the PKCS#8 EncryptedPrivateKeyInfo representation of this key.</returns>
  public byte[] ExportEncryptedPkcs8PrivateKey(ReadOnlySpan<char> password, PbeParameters pbeParameters);

  /// <summary>Exports the current key in the PKCS#8 EncryptedPrivateKeyInfo format with a char-based password.</summary>
  /// <param name="password">The password to use when encrypting the key material.</param>
  /// <param name="pbeParameters">The password-based encryption (PBE) parameters to use when encrypting the key material.</param>
  /// <exception cref="T:System.ArgumentNullException">`pbeParameters` or `password` is `null`.</exception>
  /// <exception cref="T:System.ObjectDisposedException">This instance has been disposed.</exception>
  /// <exception cref="T:System.Security.Cryptography.CryptographicException">This instance only represents a public key. -or- The private key is not exportable. -or- An error occurred while exporting the key. -or- `pbeParameters` does not represent a valid password-based encryption algorithm.</exception>
  /// <returns>A byte array containing the PKCS#8 EncryptedPrivateKeyInfo representation of this key.</returns>
  public byte[] ExportEncryptedPkcs8PrivateKey(string password, PbeParameters pbeParameters);

  /// <summary>Exports the current key in a PEM-encoded representation of the PKCS#8 EncryptedPrivateKeyInfo representation of this key, using a byte-based password.</summary>
  /// <param name="passwordBytes">The bytes to use as a password when encrypting the key material.</param>
  /// <param name="pbeParameters">The password-based encryption (PBE) parameters to use when encrypting the key material.</param>
  /// <exception cref="T:System.ArgumentNullException">`pbeParameters` is `null`.</exception>
  /// <exception cref="T:System.ObjectDisposedException">This instance has been disposed.</exception>
  /// <exception cref="T:System.Security.Cryptography.CryptographicException">`pbeParameters` specifies a KDF that requires a char-based password. -or- This instance only represents a public key. -or- The private key is not exportable. -or- An error occurred while exporting the key.</exception>
  /// <returns>A string containing the PEM-encoded PKCS#8 EncryptedPrivateKeyInfo.</returns>
  public string ExportEncryptedPkcs8PrivateKeyPem(ReadOnlySpan<byte> passwordBytes, PbeParameters pbeParameters);

  /// <summary>Exports the current key in a PEM-encoded representation of the PKCS#8 EncryptedPrivateKeyInfo representation of this key, using a char-based password.</summary>
  /// <param name="password">The password to use when encrypting the key material.</param>
  /// <param name="pbeParameters">The password-based encryption (PBE) parameters to use when encrypting the key material.</param>
  /// <exception cref="T:System.ArgumentNullException">`pbeParameters` is `null`.</exception>
  /// <exception cref="T:System.ObjectDisposedException">This instance has been disposed.</exception>
  /// <exception cref="T:System.Security.Cryptography.CryptographicException">This instance only represents a public key. -or- The private key is not exportable. -or- An error occurred while exporting the key.</exception>
  /// <returns>A string containing the PEM-encoded PKCS#8 EncryptedPrivateKeyInfo.</returns>
  public string ExportEncryptedPkcs8PrivateKeyPem(ReadOnlySpan<char> password, PbeParameters pbeParameters);

  /// <summary>Exports the current key in a PEM-encoded representation of the PKCS#8 EncryptedPrivateKeyInfo representation of this key, using a string password.</summary>
  /// <param name="password">The password to use when encrypting the key material.</param>
  /// <param name="pbeParameters">The password-based encryption (PBE) parameters to use when encrypting the key material.</param>
  /// <exception cref="T:System.ArgumentNullException">`password` or `pbeParameters` is `null`.</exception>
  /// <exception cref="T:System.ObjectDisposedException">This instance has been disposed.</exception>
  /// <exception cref="T:System.Security.Cryptography.CryptographicException">This instance only represents a public key. -or- The private key is not exportable. -or- An error occurred while exporting the key.</exception>
  /// <returns>A string containing the PEM-encoded PKCS#8 EncryptedPrivateKeyInfo.</returns>
  public string ExportEncryptedPkcs8PrivateKeyPem(string password, PbeParameters pbeParameters);

  /// <summary>Export the current key in the PKCS#8 PrivateKeyInfo format.</summary>
  /// <exception cref="T:System.ObjectDisposedException">This instance has been disposed.</exception>
  /// <exception cref="T:System.Security.Cryptography.CryptographicException">An error occurred while exporting the key.</exception>
  /// <returns>A byte array containing the PKCS#8 PrivateKeyInfo representation of this key.</returns>
  public byte[] ExportPkcs8PrivateKey();

  /// <summary>Exports the current key in a PEM-encoded representation of the PKCS#8 PrivateKeyInfo format.</summary>
  /// <exception cref="T:System.ObjectDisposedException">This instance has been disposed.</exception>
  /// <exception cref="T:System.Security.Cryptography.CryptographicException">An error occurred while exporting the key.</exception>
  /// <returns>A string containing the PEM-encoded representation of the PKCS#8 PrivateKeyInfo.</returns>
  public string ExportPkcs8PrivateKeyPem();

  /// <summary>Exports the private seed.</summary>
  /// <exception cref="T:System.Security.Cryptography.CryptographicException">The current instance cannot export a seed. -or- An error occurred while exporting the key.</exception>
  /// <exception cref="T:System.ObjectDisposedException">The object has already been disposed.</exception>
  /// <returns>The private seed.</returns>
  public byte[] ExportPrivateSeed();

  /// <summary>Exports the private seed into the provided buffer.</summary>
  /// <param name="destination">The buffer to receive the private seed.</param>
  /// <exception cref="T:System.ArgumentException">`destination` is the incorrect length to receive the private seed.</exception>
  /// <exception cref="T:System.Security.Cryptography.CryptographicException">The current instance cannot export a seed. -or- An error occurred while exporting the key.</exception>
  /// <exception cref="T:System.ObjectDisposedException">The object has already been disposed.</exception>
  public void ExportPrivateSeed(Span<byte> destination);

  /// <summary>Exports the public-key portion of the current key in the X.509 SubjectPublicKeyInfo format.</summary>
  /// <exception cref="T:System.ObjectDisposedException">This instance has been disposed.</exception>
  /// <exception cref="T:System.Security.Cryptography.CryptographicException">An error occurred while exporting the key.</exception>
  /// <returns>A byte array containing the X.509 SubjectPublicKeyInfo representation of the public-key portion of this key.</returns>
  public byte[] ExportSubjectPublicKeyInfo();

  /// <summary>Exports the public-key portion of the current key in a PEM-encoded representation of the X.509 SubjectPublicKeyInfo format.</summary>
  /// <exception cref="T:System.ObjectDisposedException">This instance has been disposed.</exception>
  /// <exception cref="T:System.Security.Cryptography.CryptographicException">An error occurred while exporting the key.</exception>
  /// <returns>A string containing the PEM-encoded representation of the X.509 SubjectPublicKeyInfo representation of the public-key portion of this key.</returns>
  public string ExportSubjectPublicKeyInfoPem();

  /// <summary>Generates a new ML-KEM key.</summary>
  /// <param name="algorithm">An algorithm identifying what kind of ML-KEM key to generate.</param>
  /// <exception cref="T:System.ArgumentNullException">`algorithm` is `null`.</exception>
  /// <exception cref="T:System.Security.Cryptography.CryptographicException">An error occurred generating the ML-KEM key.</exception>
  /// <exception cref="T:System.PlatformNotSupportedException">The platform does not support ML-KEM. Callers can use the `System.Security.Cryptography.MLKem.IsSupported` property to determine if the platform supports ML-KEM.</exception>
  /// <returns>The generated key.</returns>
  public static MLKem GenerateKey(MLKemAlgorithm algorithm);

  /// <summary>Imports an ML-KEM key from a decapsulation key.</summary>
  /// <param name="algorithm">The specific ML-KEM algorithm for this key.</param>
  /// <param name="source">The decapsulation key.</param>
  /// <exception cref="T:System.ArgumentException">`source` has a length that is not valid for the ML-KEM algorithm.</exception>
  /// <exception cref="T:System.ArgumentNullException">`algorithm` is `null`. -or- `source` is `null`.</exception>
  /// <exception cref="T:System.Security.Cryptography.CryptographicException">An error occurred while importing the key.</exception>
  /// <exception cref="T:System.PlatformNotSupportedException">The platform does not support ML-KEM. Callers can use the `System.Security.Cryptography.MLKem.IsSupported` property to determine if the platform supports ML-KEM.</exception>
  /// <returns>The imported key.</returns>
  public static MLKem ImportDecapsulationKey(MLKemAlgorithm algorithm, byte[] source);

  /// <summary>Imports an ML-KEM key from a decapsulation key.</summary>
  /// <param name="algorithm">The specific ML-KEM algorithm for this key.</param>
  /// <param name="source">The decapsulation key.</param>
  /// <exception cref="T:System.ArgumentException">`source` has a length that is not valid for the ML-KEM algorithm.</exception>
  /// <exception cref="T:System.ArgumentNullException">`algorithm` is `null`.</exception>
  /// <exception cref="T:System.Security.Cryptography.CryptographicException">An error occurred while importing the key.</exception>
  /// <exception cref="T:System.PlatformNotSupportedException">The platform does not support ML-KEM. Callers can use the `System.Security.Cryptography.MLKem.IsSupported` property to determine if the platform supports ML-KEM.</exception>
  /// <returns>The imported key.</returns>
  public static MLKem ImportDecapsulationKey(MLKemAlgorithm algorithm, ReadOnlySpan<byte> source);

  /// <summary>Imports an ML-KEM key from a encapsulation key.</summary>
  /// <param name="algorithm">The specific ML-KEM algorithm for this key.</param>
  /// <param name="source">The encapsulation key.</param>
  /// <exception cref="T:System.ArgumentException">`source` has a length that is not valid for the ML-KEM algorithm.</exception>
  /// <exception cref="T:System.ArgumentNullException">`algorithm` is `null`. -or- `source` is `null`.</exception>
  /// <exception cref="T:System.Security.Cryptography.CryptographicException">An error occurred while importing the key.</exception>
  /// <exception cref="T:System.PlatformNotSupportedException">The platform does not support ML-KEM. Callers can use the `System.Security.Cryptography.MLKem.IsSupported` property to determine if the platform supports ML-KEM.</exception>
  /// <returns>The imported key.</returns>
  public static MLKem ImportEncapsulationKey(MLKemAlgorithm algorithm, byte[] source);

  /// <summary>Imports an ML-KEM key from a encapsulation key.</summary>
  /// <param name="algorithm">The specific ML-KEM algorithm for this key.</param>
  /// <param name="source">The encapsulation key.</param>
  /// <exception cref="T:System.ArgumentException">`source` has a length that is not valid for the ML-KEM algorithm.</exception>
  /// <exception cref="T:System.ArgumentNullException">`algorithm` is `null`</exception>
  /// <exception cref="T:System.Security.Cryptography.CryptographicException">An error occurred while importing the key.</exception>
  /// <exception cref="T:System.PlatformNotSupportedException">The platform does not support ML-KEM. Callers can use the `System.Security.Cryptography.MLKem.IsSupported` property to determine if the platform supports ML-KEM.</exception>
  /// <returns>The imported key.</returns>
  public static MLKem ImportEncapsulationKey(MLKemAlgorithm algorithm, ReadOnlySpan<byte> source);

  /// <summary>Imports an ML-KEM private key from a PKCS#8 EncryptedPrivateKeyInfo structure.</summary>
  /// <param name="passwordBytes">The bytes to use as a password when decrypting the key material.</param>
  /// <param name="source">The bytes of a PKCS#8 EncryptedPrivateKeyInfo structure in the ASN.1-BER encoding.</param>
  /// <exception cref="T:System.Security.Cryptography.CryptographicException">The contents of `source` do not represent an ASN.1-BER-encoded PKCS#8 EncryptedPrivateKeyInfo structure. -or- The specified password is incorrect. -or- The EncryptedPrivateKeyInfo indicates the Key Derivation Function (KDF) to apply is the legacy PKCS#12 KDF, which requires `System.Char`-based passwords. -or- The value does not represent an ML-KEM key. -or- The algorithm-specific import failed.</exception>
  /// <exception cref="T:System.PlatformNotSupportedException">The platform does not support ML-KEM. Callers can use the `System.Security.Cryptography.MLKem.IsSupported` property to determine if the platform supports ML-KEM.</exception>
  /// <returns>The imported key.</returns>
  public static MLKem ImportEncryptedPkcs8PrivateKey(ReadOnlySpan<byte> passwordBytes, ReadOnlySpan<byte> source);

  /// <summary>Imports an ML-KEM private key from a PKCS#8 EncryptedPrivateKeyInfo structure.</summary>
  /// <param name="password">The password to use when decrypting the key material.</param>
  /// <param name="source">The bytes of a PKCS#8 EncryptedPrivateKeyInfo structure in the ASN.1-BER encoding.</param>
  /// <exception cref="T:System.Security.Cryptography.CryptographicException">The contents of `source` do not represent an ASN.1-BER-encoded PKCS#8 EncryptedPrivateKeyInfo structure. -or- The specified password is incorrect. -or- The value does not represent an ML-KEM key. -or- The algorithm-specific import failed.</exception>
  /// <exception cref="T:System.PlatformNotSupportedException">The platform does not support ML-KEM. Callers can use the `System.Security.Cryptography.MLKem.IsSupported` property to determine if the platform supports ML-KEM.</exception>
  /// <returns>The imported key.</returns>
  public static MLKem ImportEncryptedPkcs8PrivateKey(ReadOnlySpan<char> password, ReadOnlySpan<byte> source);

  /// <summary>Imports an ML-KEM private key from a PKCS#8 EncryptedPrivateKeyInfo structure.</summary>
  /// <param name="password">The password to use when decrypting the key material.</param>
  /// <param name="source">The bytes of a PKCS#8 EncryptedPrivateKeyInfo structure in the ASN.1-BER encoding.</param>
  /// <exception cref="T:System.ArgumentNullException">`password` or `source` is `null`.</exception>
  /// <exception cref="T:System.Security.Cryptography.CryptographicException">The contents of `source` do not represent an ASN.1-BER-encoded PKCS#8 EncryptedPrivateKeyInfo structure. -or- The specified password is incorrect. -or- The value does not represent an ML-KEM key. -or- The algorithm-specific import failed.</exception>
  /// <exception cref="T:System.PlatformNotSupportedException">The platform does not support ML-KEM. Callers can use the `System.Security.Cryptography.MLKem.IsSupported` property to determine if the platform supports ML-KEM.</exception>
  /// <returns>The imported key.</returns>
  public static MLKem ImportEncryptedPkcs8PrivateKey(string password, byte[] source);

  /// <summary>Imports an ML-KEM key from an encrypted RFC 7468 PEM-encoded string.</summary>
  /// <param name="source">The PEM text of the encrypted key to import.</param>
  /// <param name="passwordBytes">The password to use for decrypting the key material.</param>
  /// <exception cref="T:System.ArgumentException">`source` does not contain a PEM-encoded key with a recognized label. -or- `source` contains multiple PEM-encoded keys with a recognized label.</exception>
  /// <exception cref="T:System.Security.Cryptography.CryptographicException">The password is incorrect. -or- The base-64 decoded contents of the PEM text from `source` do not represent an ASN.1-BER-encoded PKCS#8 EncryptedPrivateKeyInfo structure. -or- The base-64 decoded contents of the PEM text from `source` indicate the key is for an algorithm other than the algorithm represented by this instance. -or- The base-64 decoded contents of the PEM text from `source` represent the key in a format that is not supported. -or- An error occurred while importing the key.</exception>
  public static MLKem ImportFromEncryptedPem(ReadOnlySpan<char> source, ReadOnlySpan<byte> passwordBytes);

  /// <summary>Imports an ML-KEM key from an encrypted RFC 7468 PEM-encoded string.</summary>
  /// <param name="source">The PEM text of the encrypted key to import.</param>
  /// <param name="password">The password to use for decrypting the key material.</param>
  /// <exception cref="T:System.ArgumentException">`source` does not contain a PEM-encoded key with a recognized label. -or- `source` contains multiple PEM-encoded keys with a recognized label.</exception>
  /// <exception cref="T:System.Security.Cryptography.CryptographicException">The password is incorrect. -or- The base-64 decoded contents of the PEM text from `source` do not represent an ASN.1-BER-encoded PKCS#8 EncryptedPrivateKeyInfo structure. -or- The base-64 decoded contents of the PEM text from `source` indicate the key is for an algorithm other than the algorithm represented by this instance. -or- The base-64 decoded contents of the PEM text from `source` represent the key in a format that is not supported. -or- An error occurred while importing the key.</exception>
  public static MLKem ImportFromEncryptedPem(ReadOnlySpan<char> source, ReadOnlySpan<char> password);

  /// <summary>Imports an ML-KEM key from an encrypted RFC 7468 PEM-encoded string.</summary>
  /// <param name="source">The PEM text of the encrypted key to import.</param>
  /// <param name="passwordBytes">The password to use for decrypting the key material.</param>
  /// <exception cref="T:System.ArgumentNullException">`source` or `passwordBytes` is `null`</exception>
  public static MLKem ImportFromEncryptedPem(string source, byte[] passwordBytes);

  /// <summary>Imports an ML-KEM key from an encrypted RFC 7468 PEM-encoded string.</summary>
  /// <param name="source">The PEM text of the encrypted key to import.</param>
  /// <param name="password">The password to use for decrypting the key material.</param>
  /// <exception cref="T:System.ArgumentNullException">`source` or `password` is `null`</exception>
  public static MLKem ImportFromEncryptedPem(string source, string password);

  /// <summary>Imports an ML-KEM key from an RFC 7468 PEM-encoded string.</summary>
  /// <param name="source">The text of the PEM key to import.</param>
  /// <exception cref="T:System.ArgumentException">`source` contains an encrypted PEM-encoded key. -or- `source` contains multiple PEM-encoded ML-KEM keys. -or- `source` contains no PEM-encoded ML-KEM keys.</exception>
  /// <exception cref="T:System.Security.Cryptography.CryptographicException">An error occurred while importing the key.</exception>
  /// <returns>The imported ML-KEM key.</returns>
  public static MLKem ImportFromPem(ReadOnlySpan<char> source);

  /// <summary>Imports an ML-KEM key from an RFC 7468 PEM-encoded string.</summary>
  /// <param name="source">The text of the PEM key to import.</param>
  /// <exception cref="T:System.ArgumentNullException">`source` is `null`</exception>
  /// <returns>The imported ML-KEM key.</returns>
  public static MLKem ImportFromPem(string source);

  /// <summary>Imports an ML-KEM private key from a PKCS#8 PrivateKeyInfo structure.</summary>
  /// <param name="source">The bytes of a PKCS#8 PrivateKeyInfo structure in the ASN.1-BER encoding.</param>
  /// <exception cref="T:System.ArgumentNullException">`source` is `null`</exception>
  /// <returns>The imported key.</returns>
  public static MLKem ImportPkcs8PrivateKey(byte[] source);

  /// <summary>Imports an ML-KEM private key from a PKCS#8 PrivateKeyInfo structure.</summary>
  /// <param name="source">The bytes of a PKCS#8 PrivateKeyInfo structure in the ASN.1-BER encoding.</param>
  /// <exception cref="T:System.Security.Cryptography.CryptographicException">The contents of `source` do not represent an ASN.1-BER-encoded PKCS#8 PrivateKeyInfo structure. -or- The PrivateKeyInfo value does not represent an ML-KEM key. -or- `source` contains trailing data after the ASN.1 structure. -or- The algorithm-specific import failed.</exception>
  /// <exception cref="T:System.PlatformNotSupportedException">The platform does not support ML-KEM. Callers can use the `System.Security.Cryptography.MLKem.IsSupported` property to determine if the platform supports ML-KEM.</exception>
  /// <returns>The imported key.</returns>
  public static MLKem ImportPkcs8PrivateKey(ReadOnlySpan<byte> source);

  /// <summary>Imports an ML-KEM key from its private seed value.</summary>
  /// <param name="algorithm">The specific ML-KEM algorithm for this key.</param>
  /// <param name="source">The private seed.</param>
  /// <exception cref="T:System.ArgumentException">`source` has a length that is not the `System.Security.Cryptography.MLKemAlgorithm.PrivateSeedSizeInBytes` from `algorithm`.</exception>
  /// <exception cref="T:System.ArgumentNullException">`algorithm` is `null`. -or- `source` is `null`.</exception>
  /// <exception cref="T:System.Security.Cryptography.CryptographicException">An error occurred while importing the key.</exception>
  /// <exception cref="T:System.PlatformNotSupportedException">The platform does not support ML-KEM. Callers can use the `System.Security.Cryptography.MLKem.IsSupported` property to determine if the platform supports ML-KEM.</exception>
  /// <returns>The imported key.</returns>
  public static MLKem ImportPrivateSeed(MLKemAlgorithm algorithm, byte[] source);

  /// <summary>Imports an ML-KEM key from its private seed value.</summary>
  /// <param name="algorithm">The specific ML-KEM algorithm for this key.</param>
  /// <param name="source">The private seed.</param>
  /// <exception cref="T:System.ArgumentException">`source` has a length that is not the `System.Security.Cryptography.MLKemAlgorithm.PrivateSeedSizeInBytes` from `algorithm`.</exception>
  /// <exception cref="T:System.ArgumentNullException">`algorithm` is `null`.</exception>
  /// <exception cref="T:System.Security.Cryptography.CryptographicException">An error occurred while importing the key.</exception>
  /// <exception cref="T:System.PlatformNotSupportedException">The platform does not support ML-KEM. Callers can use the `System.Security.Cryptography.MLKem.IsSupported` property to determine if the platform supports ML-KEM.</exception>
  /// <returns>The imported key.</returns>
  public static MLKem ImportPrivateSeed(MLKemAlgorithm algorithm, ReadOnlySpan<byte> source);

  /// <summary>Imports an ML-KEM encapsulation key from an X.509 SubjectPublicKeyInfo structure.</summary>
  /// <param name="source">The bytes of an X.509 SubjectPublicKeyInfo structure in the ASN.1-DER encoding.</param>
  /// <exception cref="T:System.ArgumentNullException">`source` is `null`</exception>
  /// <returns>The imported key.</returns>
  public static MLKem ImportSubjectPublicKeyInfo(byte[] source);

  /// <summary>Imports an ML-KEM encapsulation key from an X.509 SubjectPublicKeyInfo structure.</summary>
  /// <param name="source">The bytes of an X.509 SubjectPublicKeyInfo structure in the ASN.1-DER encoding.</param>
  /// <exception cref="T:System.Security.Cryptography.CryptographicException">The contents of `source` do not represent an ASN.1-DER-encoded X.509 SubjectPublicKeyInfo structure. -or- The SubjectPublicKeyInfo value does not represent an ML-KEM key. -or- The algorithm-specific import failed.</exception>
  /// <exception cref="T:System.PlatformNotSupportedException">The platform does not support ML-KEM. Callers can use the `System.Security.Cryptography.MLKem.IsSupported` property to determine if the platform supports ML-KEM.</exception>
  /// <returns>The imported key.</returns>
  public static MLKem ImportSubjectPublicKeyInfo(ReadOnlySpan<byte> source);

  /// <summary>Attempts to export the current key in the PKCS#8 EncryptedPrivateKeyInfo format into a provided buffer, using a byte-based password.</summary>
  /// <param name="passwordBytes">The password to use when encrypting the key material.</param>
  /// <param name="pbeParameters">The password-based encryption (PBE) parameters to use when encrypting the key material.</param>
  /// <param name="destination">The buffer to receive the PKCS#8 EncryptedPrivateKeyInfo value.</param>
  /// <param name="bytesWritten">When this method returns, contains the number of bytes written to the `destination` buffer. This parameter is treated as uninitialized.</param>
  /// <exception cref="T:System.ArgumentNullException">`pbeParameters` is `null`.</exception>
  /// <exception cref="T:System.ObjectDisposedException">This instance has been disposed.</exception>
  /// <exception cref="T:System.Security.Cryptography.CryptographicException">This instance only represents a public key. -or- The private key is not exportable. -or- An error occurred while exporting the key. -or- `pbeParameters` does not represent a valid password-based encryption algorithm.</exception>
  /// <returns>`true` if `destination` was large enough to hold the result; otherwise, `false`.</returns>
  public bool TryExportEncryptedPkcs8PrivateKey(ReadOnlySpan<byte> passwordBytes, PbeParameters pbeParameters, Span<byte> destination, out int bytesWritten);

  /// <summary>Attempts to export the current key in the PKCS#8 EncryptedPrivateKeyInfo format into a provided buffer, using a char-based password.</summary>
  /// <param name="password">The password to use when encrypting the key material.</param>
  /// <param name="pbeParameters">The password-based encryption (PBE) parameters to use when encrypting the key material.</param>
  /// <param name="destination">The buffer to receive the PKCS#8 EncryptedPrivateKeyInfo value.</param>
  /// <param name="bytesWritten">When this method returns, contains the number of bytes written to the `destination` buffer. This parameter is treated as uninitialized.</param>
  /// <exception cref="T:System.ArgumentNullException">`pbeParameters` is `null`.</exception>
  /// <exception cref="T:System.ObjectDisposedException">This instance has been disposed.</exception>
  /// <exception cref="T:System.Security.Cryptography.CryptographicException">This instance only represents a public key. -or- The private key is not exportable. -or- An error occurred while exporting the key. -or- `pbeParameters` does not represent a valid password-based encryption algorithm.</exception>
  /// <returns>`true` if `destination` was large enough to hold the result; otherwise, `false`.</returns>
  public bool TryExportEncryptedPkcs8PrivateKey(ReadOnlySpan<char> password, PbeParameters pbeParameters, Span<byte> destination, out int bytesWritten);

  /// <summary>Attempts to export the current key in the PKCS#8 EncryptedPrivateKeyInfo format into a provided buffer, using a char-based password.</summary>
  /// <param name="password">The password to use when encrypting the key material.</param>
  /// <param name="pbeParameters">The password-based encryption (PBE) parameters to use when encrypting the key material.</param>
  /// <param name="destination">The buffer to receive the PKCS#8 EncryptedPrivateKeyInfo value.</param>
  /// <param name="bytesWritten">When this method returns, contains the number of bytes written to the `destination` buffer. This parameter is treated as uninitialized.</param>
  /// <exception cref="T:System.ArgumentNullException">`password` or `pbeParameters` is `null`.</exception>
  /// <exception cref="T:System.ObjectDisposedException">This instance has been disposed.</exception>
  /// <exception cref="T:System.Security.Cryptography.CryptographicException">This instance only represents a public key. -or- The private key is not exportable. -or- An error occurred while exporting the key. -or- `pbeParameters` does not represent a valid password-based encryption algorithm.</exception>
  /// <returns>`true` if `destination` was large enough to hold the result; otherwise, `false`.</returns>
  public bool TryExportEncryptedPkcs8PrivateKey(string password, PbeParameters pbeParameters, Span<byte> destination, out int bytesWritten);

  /// <summary>Attempts to export the current key in the PKCS#8 PrivateKeyInfo format into the provided buffer.</summary>
  /// <param name="destination">The buffer to receive the PKCS#8 PrivateKeyInfo value.</param>
  /// <param name="bytesWritten">When this method returns, contains the number of bytes written to the `destination` buffer. This parameter is treated as uninitialized.</param>
  /// <exception cref="T:System.ObjectDisposedException">This instance has been disposed.</exception>
  /// <exception cref="T:System.Security.Cryptography.CryptographicException">An error occurred while exporting the key.</exception>
  /// <returns>`true` if `destination` was large enough to hold the result; otherwise, `false`.</returns>
  public bool TryExportPkcs8PrivateKey(Span<byte> destination, out int bytesWritten);

  /// <summary>Attempts to export the public-key portion of the current key in the X.509 SubjectPublicKeyInfo format into the provided buffer.</summary>
  /// <param name="destination">The buffer to receive the X.509 SubjectPublicKeyInfo value.</param>
  /// <param name="bytesWritten">When this method returns, contains the number of bytes written to the `destination` buffer. This parameter is treated as uninitialized.</param>
  /// <exception cref="T:System.ObjectDisposedException">This instance has been disposed.</exception>
  /// <exception cref="T:System.Security.Cryptography.CryptographicException">An error occurred while exporting the key.</exception>
  /// <returns>`true` if `destination` was large enough to hold the result; otherwise, `false`.</returns>
  public bool TryExportSubjectPublicKeyInfo(Span<byte> destination, out int bytesWritten);
}

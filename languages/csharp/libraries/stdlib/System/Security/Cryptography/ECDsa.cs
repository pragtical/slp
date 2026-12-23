using System.Security.Cryptography;

/// <summary>Provides an abstract base class that encapsulates the Elliptic Curve Digital Signature Algorithm (ECDSA).</summary>
public class ECDsa : ECAlgorithm {

  /// <summary>Gets the name of the key exchange algorithm.</summary>
  /// <returns>Always `null`.</returns>
  public string KeyExchangeAlgorithm { get; }

  /// <summary>Gets the name of the signature algorithm.</summary>
  /// <returns>The string "ECDsa".</returns>
  public string SignatureAlgorithm { get; }

  /// <summary>Creates a new instance of the default implementation of the Elliptic Curve Digital Signature Algorithm (ECDSA).</summary>
  /// <returns>A new instance of the default implementation (`System.Security.Cryptography.ECDsaCng`) of this class.</returns>
  public static ECDsa Create();

  /// <summary>Creates a new instance of the default implementation of the Elliptic Curve Digital Signature Algorithm (ECDSA) with a newly generated key over the specified curve.</summary>
  /// <param name="curve">The curve to use for key generation.</param>
  /// <returns>A new instance of the default implementation (`System.Security.Cryptography.ECDsaCng`) of this class.</returns>
  public static ECDsa Create(ECCurve curve);

  /// <summary>Creates a new instance of the default implementation of the Elliptic Curve Digital Signature Algorithm (ECDSA) using the specified parameters as the key.</summary>
  /// <param name="parameters">The parameters representing the key to use.</param>
  /// <returns>A new instance of the default implementation (`System.Security.Cryptography.ECDsaCng`) of this class.</returns>
  public static ECDsa Create(ECParameters parameters);

  /// <summary>Creates a new instance of the specified implementation of the Elliptic Curve Digital Signature Algorithm (ECDSA).</summary>
  /// <param name="algorithm">The name of an ECDSA implementation. The following strings all refer to the same implementation, which is the only implementation currently supported in the .NET Framework: - "ECDsa" - "ECDsaCng" - "System.Security.Cryptography.ECDsaCng" You can also provide the name of a custom ECDSA implementation.</param>
  /// <exception cref="T:System.ArgumentNullException">The `algorithm` parameter is `null`.</exception>
  /// <returns>A new instance of the specified implementation of this class. If the specified algorithm name does not map to an ECDSA implementation, this method returns `null`.</returns>
  public static ECDsa Create(string algorithm);

  /// <summary>This method throws in all cases.</summary>
  /// <param name="xmlString">The XML string to use to reconstruct the `System.Security.Cryptography.AsymmetricAlgorithm` object.</param>
  /// <exception cref="T:System.NotImplementedException">In all cases.</exception>
  public void FromXmlString(string xmlString);

  /// <summary>Gets the largest size, in bytes, for a signature produced by this key in the indicated format.</summary>
  /// <param name="signatureFormat">The encoding format for a signature.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`signatureFormat` is not a known format.</exception>
  /// <returns>The largest size, in bytes, for a signature produced by this key in the indicated format.</returns>
  public int GetMaxSignatureSize(DSASignatureFormat signatureFormat);

  /// <summary>Computes the hash value of a portion of the specified byte array using the specified hash algorithm and signs the resulting hash value.</summary>
  /// <param name="data">The input data for which to compute the hash.</param>
  /// <param name="offset">The offset into the array at which to begin using data.</param>
  /// <param name="count">The number of bytes in the array to use as data.</param>
  /// <param name="hashAlgorithm">The hash algorithm to use to create the hash value.</param>
  /// <exception cref="T:System.ArgumentNullException">`data` is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">`hashAlgorithm`.`System.Security.Cryptography.HashAlgorithmName.Name` is `null` or `System.String.Empty`.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`offset` is less than zero. -or- `count` is less than zero. -or- `offset` + `count` - 1 results in an index that is beyond the upper bound of `data`.</exception>
  /// <returns>The ECDSA signature for the specified data.</returns>
  public byte[] SignData(byte[] data, int offset, int count, HashAlgorithmName hashAlgorithm);

  /// <summary>Computes the hash value of the specified data and signs it using the specified signature format.</summary>
  /// <param name="data">The data to sign.</param>
  /// <param name="offset">The offset into `data` at which to begin hashing.</param>
  /// <param name="count">The number of bytes to read from `data`.</param>
  /// <param name="hashAlgorithm">The hash algorithm to use to create the hash value.</param>
  /// <param name="signatureFormat">The encoding format to use for the signature.</param>
  /// <exception cref="T:System.ArgumentNullException">`data` is `null`.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`signatureFormat` is not a known format. -or- `offset` is less than zero. -or- `count` is less than zero. -or- `offset` + `count` - 1 results in an index that is beyond the upper bound of `data`.</exception>
  /// <exception cref="T:System.ArgumentException">`hashAlgorithm` has a `null` or empty `System.Security.Cryptography.HashAlgorithmName.Name`.</exception>
  /// <exception cref="T:System.Security.Cryptography.CryptographicException">An error occurred in the hashing or signing operation.</exception>
  /// <returns>The ECDSA signature for the specified data.</returns>
  public byte[] SignData(byte[] data, int offset, int count, HashAlgorithmName hashAlgorithm, DSASignatureFormat signatureFormat);

  /// <summary>Computes the hash value of the specified byte array using the specified hash algorithm and signs the resulting hash value.</summary>
  /// <param name="data">The input data for which to compute the hash.</param>
  /// <param name="hashAlgorithm">The hash algorithm to use to create the hash value.</param>
  /// <exception cref="T:System.ArgumentNullException">`data` is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">`hashAlgorithm`.`System.Security.Cryptography.HashAlgorithmName.Name` is `null` or `System.String.Empty`.</exception>
  /// <returns>The ECDSA signature for the specified data.</returns>
  public byte[] SignData(byte[] data, HashAlgorithmName hashAlgorithm);

  /// <summary>Computes the hash value of the specified data and signs it using the specified signature format.</summary>
  /// <param name="data">The data to sign.</param>
  /// <param name="hashAlgorithm">The hash algorithm to use to create the hash value.</param>
  /// <param name="signatureFormat">The encoding format to use for the signature.</param>
  /// <exception cref="T:System.ArgumentNullException">`data` is `null`.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`signatureFormat` is not a known format.</exception>
  /// <exception cref="T:System.ArgumentException">`hashAlgorithm` has a `null` or empty `System.Security.Cryptography.HashAlgorithmName.Name`.</exception>
  /// <exception cref="T:System.Security.Cryptography.CryptographicException">An error occurred in the hashing or signing operation.</exception>
  /// <returns>The ECDSA signature for the specified data.</returns>
  public byte[] SignData(byte[] data, HashAlgorithmName hashAlgorithm, DSASignatureFormat signatureFormat);

  /// <summary>Computes the hash value of the specified stream using the specified hash algorithm and signs the resulting hash value.</summary>
  /// <param name="data">The input stream for which to compute the hash.</param>
  /// <param name="hashAlgorithm">The hash algorithm to use to create the hash value.</param>
  /// <exception cref="T:System.ArgumentNullException">`data` is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">`hashAlgorithm`.`System.Security.Cryptography.HashAlgorithmName.Name` is `null` or `System.String.Empty`.</exception>
  /// <returns>The ECDSA signature for the specified data.</returns>
  public byte[] SignData(Stream data, HashAlgorithmName hashAlgorithm);

  /// <summary>Computes the hash value of the specified data and signs it using the specified signature format.</summary>
  /// <param name="data">The data to sign.</param>
  /// <param name="hashAlgorithm">The hash algorithm to use to create the hash value.</param>
  /// <param name="signatureFormat">The encoding format to use for the signature.</param>
  /// <exception cref="T:System.ArgumentNullException">`data` is `null`.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`signatureFormat` is not a known format.</exception>
  /// <exception cref="T:System.ArgumentException">`hashAlgorithm` has a `null` or empty `System.Security.Cryptography.HashAlgorithmName.Name`.</exception>
  /// <exception cref="T:System.Security.Cryptography.CryptographicException">An error occurred in the hashing or signing operation.</exception>
  /// <returns>The ECDSA signature for the specified data.</returns>
  public byte[] SignData(Stream data, HashAlgorithmName hashAlgorithm, DSASignatureFormat signatureFormat);

  /// <summary>Computes the hash value of the specified data and signs it.</summary>
  /// <param name="data">The data to hash and sign.</param>
  /// <param name="hashAlgorithm">The hash algorithm to use to create the hash value.</param>
  /// <exception cref="T:System.ArgumentException">`hashAlgorithm`'s `System.Security.Cryptography.HashAlgorithmName.Name` is an empty string.</exception>
  /// <exception cref="T:System.ArgumentNullException">`hashAlgorithm`'s `System.Security.Cryptography.HashAlgorithmName.Name` is `null`.</exception>
  /// <returns>The ECDSA signature for the specified data.</returns>
  public byte[] SignData(ReadOnlySpan<byte> data, HashAlgorithmName hashAlgorithm);

  /// <summary>Computes the hash value of the specified data and signs it using the specified signature format.</summary>
  /// <param name="data">The data to hash and sign.</param>
  /// <param name="hashAlgorithm">The hash algorithm to use to create the hash value.</param>
  /// <param name="signatureFormat">The encoding format to use for the signature.</param>
  /// <exception cref="T:System.ArgumentException">`hashAlgorithm`'s `System.Security.Cryptography.HashAlgorithmName.Name` is an empty string.</exception>
  /// <exception cref="T:System.ArgumentNullException">`hashAlgorithm`'s `System.Security.Cryptography.HashAlgorithmName.Name` is `null`.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`signatureFormat` is not a known format.</exception>
  /// <returns>The ECDSA signature for the specified data.</returns>
  public byte[] SignData(ReadOnlySpan<byte> data, HashAlgorithmName hashAlgorithm, DSASignatureFormat signatureFormat);

  /// <summary>Computes the hash value of the specified data and signs it in the indicated format into the provided buffer.</summary>
  /// <param name="data">The data to hash and sign.</param>
  /// <param name="destination">The buffer to receive the signature.</param>
  /// <param name="hashAlgorithm">The hash algorithm to use to create the hash value.</param>
  /// <exception cref="T:System.ArgumentException">`hashAlgorithm`'s `System.Security.Cryptography.HashAlgorithmName.Name` is an empty string. -or- The buffer in `destination` is too small to hold the signature.</exception>
  /// <exception cref="T:System.ArgumentNullException">`hashAlgorithm`'s `System.Security.Cryptography.HashAlgorithmName.Name` is `null`.</exception>
  /// <returns>The total number of bytes written to `destination`.</returns>
  public int SignData(ReadOnlySpan<byte> data, Span<byte> destination, HashAlgorithmName hashAlgorithm);

  /// <summary>Computes the hash value of the specified data and signs it in the indicated format into the provided buffer.</summary>
  /// <param name="data">The data to hash and sign.</param>
  /// <param name="destination">The buffer to receive the signature.</param>
  /// <param name="hashAlgorithm">The hash algorithm to use to create the hash value.</param>
  /// <param name="signatureFormat">The encoding format to use for the signature.</param>
  /// <exception cref="T:System.ArgumentException">`hashAlgorithm`'s `System.Security.Cryptography.HashAlgorithmName.Name` is an empty string. -or- The buffer in `destination` is too small to hold the signature.</exception>
  /// <exception cref="T:System.ArgumentNullException">`hashAlgorithm`'s `System.Security.Cryptography.HashAlgorithmName.Name` is `null`.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`signatureFormat` is not a known format.</exception>
  /// <returns>The total number of bytes written to `destination`.</returns>
  public int SignData(ReadOnlySpan<byte> data, Span<byte> destination, HashAlgorithmName hashAlgorithm, DSASignatureFormat signatureFormat);

  /// <summary>Generates a digital signature for the specified hash value.</summary>
  /// <param name="hash">The hash value of the data that is being signed.</param>
  /// <exception cref="T:System.ArgumentNullException">The `hash` parameter is `null`.</exception>
  /// <returns>A digital signature for the specified hash value.</returns>
  public byte[] SignHash(byte[] hash);

  /// <summary>Computes the ECDSA signature for the specified hash value in the indicated format.</summary>
  /// <param name="hash">The hash value to sign.</param>
  /// <param name="signatureFormat">The encoding format to use for the signature.</param>
  /// <exception cref="T:System.ArgumentNullException">`hash` is `null`.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`signatureFormat` is not a known format.</exception>
  /// <exception cref="T:System.Security.Cryptography.CryptographicException">An error occurred in the signing operation.</exception>
  /// <returns>The ECDSA signature for the specified data.</returns>
  public byte[] SignHash(byte[] hash, DSASignatureFormat signatureFormat);

  /// <summary>Computes the ECDSA signature for the specified hash value.</summary>
  /// <param name="hash">The hash value of the data that is being signed.</param>
  /// <exception cref="T:System.Security.Cryptography.CryptographicException">An error occurred in the signing operation.</exception>
  /// <returns>A digital signature for the specified hash value.</returns>
  public byte[] SignHash(ReadOnlySpan<byte> hash);

  /// <summary>Computes the ECDSA signature for the specified hash value in the indicated format.</summary>
  /// <param name="hash">The hash value of the data that is being signed.</param>
  /// <param name="signatureFormat">The encoding format to use for the signature.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`signatureFormat` is not a known format.</exception>
  /// <exception cref="T:System.Security.Cryptography.CryptographicException">An error occurred in the signing operation.</exception>
  /// <returns>A digital signature for the specified hash value.</returns>
  public byte[] SignHash(ReadOnlySpan<byte> hash, DSASignatureFormat signatureFormat);

  /// <summary>Computes the ECDSA signature for the specified hash value into the provided buffer.</summary>
  /// <param name="hash">The hash value of the data that is being signed.</param>
  /// <param name="destination">The buffer to receive the signature.</param>
  /// <exception cref="T:System.Security.Cryptography.CryptographicException">An error occurred in the signing operation.</exception>
  /// <exception cref="T:System.ArgumentException">The buffer in `destination` is too small to hold the signature.</exception>
  /// <returns>The total number of bytes written to `destination`.</returns>
  public int SignHash(ReadOnlySpan<byte> hash, Span<byte> destination);

  /// <summary>Computes the ECDSA signature for the specified hash value in the indicated format into the provided buffer.</summary>
  /// <param name="hash">The hash value of the data that is being signed.</param>
  /// <param name="destination">The buffer to receive the signature.</param>
  /// <param name="signatureFormat">The encoding format to use for the signature.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`signatureFormat` is not a known format.</exception>
  /// <exception cref="T:System.Security.Cryptography.CryptographicException">An error occurred in the signing operation.</exception>
  /// <exception cref="T:System.ArgumentException">The buffer in `destination` is too small to hold the signature.</exception>
  /// <returns>The total number of bytes written to `destination`.</returns>
  public int SignHash(ReadOnlySpan<byte> hash, Span<byte> destination, DSASignatureFormat signatureFormat);

  /// <summary>This method throws in all cases.</summary>
  /// <param name="includePrivateParameters">`true` to include private parameters; otherwise, `false`.</param>
  /// <exception cref="T:System.NotImplementedException">In all cases.</exception>
  /// <returns>This method does not return a value.</returns>
  public string ToXmlString(bool includePrivateParameters);

  /// <summary>Attempts to compute the ECDSA digital signature for the specified read-only span of bytes into the provided destination by using the specified hashing algorithm and the current key.</summary>
  /// <param name="data">The data to be signed.</param>
  /// <param name="destination">The buffer to receive the signature.</param>
  /// <param name="hashAlgorithm">The algorithm to use to hash the data for signing.</param>
  /// <param name="bytesWritten">When this method returns, contains the total number of bytes written into `destination`. This parameter is treated as uninitialized.</param>
  /// <returns>`false` if `destination` is not long enough to receive the signature.</returns>
  public bool TrySignData(ReadOnlySpan<byte> data, Span<byte> destination, HashAlgorithmName hashAlgorithm, out int bytesWritten);

  /// <summary>Attempts to create the ECDSA signature for the specified data in the indicated format into the provided buffer.</summary>
  /// <param name="data">The data to hash and sign.</param>
  /// <param name="destination">The buffer to receive the signature.</param>
  /// <param name="hashAlgorithm">The hash algorithm to use to create the hash value.</param>
  /// <param name="signatureFormat">The encoding format to use for the signature.</param>
  /// <param name="bytesWritten">When this method returns, contains a value that indicates the number of bytes written to `destination`. This parameter is treated as uninitialized.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`signatureFormat` is not a known format.</exception>
  /// <exception cref="T:System.ArgumentException">`hashAlgorithm` has a `null` or empty `System.Security.Cryptography.HashAlgorithmName.Name`.</exception>
  /// <exception cref="T:System.Security.Cryptography.CryptographicException">An error occurred in the signing operation.</exception>
  /// <returns>`true` if `destination` is big enough to receive the signature; otherwise, `false`.</returns>
  public bool TrySignData(ReadOnlySpan<byte> data, Span<byte> destination, HashAlgorithmName hashAlgorithm, DSASignatureFormat signatureFormat, out int bytesWritten);

  /// <summary>Attempts to compute the ECDSA digital signature for the specified read-only span of bytes representing a data hash into the provided destination by using the current key.</summary>
  /// <param name="hash">The hash value of the data that is being signed.</param>
  /// <param name="destination">The buffer to receive the signature.</param>
  /// <param name="bytesWritten">When this method returns, contains the total number of bytes written into `destination`. This parameter is treated as uninitialized.</param>
  /// <returns>`false` if `destination` is not long enough to receive the signature.</returns>
  public bool TrySignHash(ReadOnlySpan<byte> hash, Span<byte> destination, out int bytesWritten);

  /// <summary>Attempts to create the ECDSA signature for the specified hash value in the indicated format into the provided buffer.</summary>
  /// <param name="hash">The hash value to sign.</param>
  /// <param name="destination">The buffer to receive the signature.</param>
  /// <param name="signatureFormat">The encoding format to use for the signature.</param>
  /// <param name="bytesWritten">When this method returns, contains a value that indicates the number of bytes written to `destination`. This parameter is treated as uninitialized.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`signatureFormat` is not a known format.</exception>
  /// <exception cref="T:System.Security.Cryptography.CryptographicException">An error occurred in the signing operation.</exception>
  /// <returns>`true` if `destination` is big enough to receive the signature; otherwise, `false`.</returns>
  public bool TrySignHash(ReadOnlySpan<byte> hash, Span<byte> destination, DSASignatureFormat signatureFormat, out int bytesWritten);

  /// <summary>Verifies that a digital signature is appropriate for the current key and provided data with a specified hash algorithm.</summary>
  /// <param name="data">The signed data.</param>
  /// <param name="signature">The signature data to be verified.</param>
  /// <param name="hashAlgorithm">The hash algorithm used to create the hash value of the data.</param>
  /// <exception cref="T:System.ArgumentNullException">`data` is `null`. -or- `signature` is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">`hashAlgorithm`.`System.Security.Cryptography.HashAlgorithmName.Name` is `null` or `System.String.Empty`.</exception>
  /// <returns>`true` if the signature is valid; otherwise, `false`.</returns>
  public bool VerifyData(byte[] data, byte[] signature, HashAlgorithmName hashAlgorithm);

  /// <summary>Verifies that a digital signature is valid for the provided data.</summary>
  /// <param name="data">The signed data.</param>
  /// <param name="signature">The signature to verify.</param>
  /// <param name="hashAlgorithm">The hash algorithm used to hash the data for the verification process.</param>
  /// <param name="signatureFormat">The encoding format for `signature`.</param>
  /// <exception cref="T:System.ArgumentNullException">`data` or `signature` is `null`.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`signatureFormat` is not a known format.</exception>
  /// <exception cref="T:System.ArgumentException">`hashAlgorithm` has a `null` or empty `System.Security.Cryptography.HashAlgorithmName.Name`.</exception>
  /// <exception cref="T:System.Security.Cryptography.CryptographicException">An error occurred in the hashing or verification operation.</exception>
  /// <returns>`true` if the digital signature is valid for the provided data; otherwise, `false`.</returns>
  public bool VerifyData(byte[] data, byte[] signature, HashAlgorithmName hashAlgorithm, DSASignatureFormat signatureFormat);

  /// <summary>Verifies that a digital signature is appropriate for the current key and provided portion of data with a specified hash algorithm.</summary>
  /// <param name="data">The signed data.</param>
  /// <param name="offset">The starting index at which to compute the hash.</param>
  /// <param name="count">The number of bytes to hash.</param>
  /// <param name="signature">The signature data to be verified.</param>
  /// <param name="hashAlgorithm">The hash algorithm used to create the hash value of the data.</param>
  /// <exception cref="T:System.ArgumentNullException">`data` is `null`. -or- `signature` is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">`hashAlgorithm`.`System.Security.Cryptography.HashAlgorithmName.Name` is `null` or `System.String.Empty`.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`offset` is less than zero. -or- `count` is less than zero. -or- `offset` + `count` - 1 results in an index that is beyond the upper bound of `data`.</exception>
  /// <returns>`true` if the signature is valid; otherwise, `false`.</returns>
  public bool VerifyData(byte[] data, int offset, int count, byte[] signature, HashAlgorithmName hashAlgorithm);

  /// <summary>Verifies that a digital signature is valid for the provided data.</summary>
  /// <param name="data">An array that contains the signed data.</param>
  /// <param name="offset">The starting index of the signed portion of `data`.</param>
  /// <param name="count">The number of bytes in `data` that were signed.</param>
  /// <param name="signature">The signature to verify.</param>
  /// <param name="hashAlgorithm">The hash algorithm used to hash the data for the verification process.</param>
  /// <param name="signatureFormat">The encoding format for `signature`.</param>
  /// <exception cref="T:System.ArgumentNullException">`data` or `signature` is `null`.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`signatureFormat` is not a known format. -or- `offset` is less than zero. -or- `count` is less than zero. -or- `offset` + `count` - 1 results in an index that is beyond the upper bound of `data`.</exception>
  /// <exception cref="T:System.ArgumentException">`hashAlgorithm` has a `null` or empty `System.Security.Cryptography.HashAlgorithmName.Name`.</exception>
  /// <exception cref="T:System.Security.Cryptography.CryptographicException">An error occurred in the hashing or verification operation.</exception>
  /// <returns>`true` if the digital signature is valid for the provided data; otherwise, `false`.</returns>
  public bool VerifyData(byte[] data, int offset, int count, byte[] signature, HashAlgorithmName hashAlgorithm, DSASignatureFormat signatureFormat);

  /// <summary>Verifies that a digital signature is appropriate for the current key and provided data with a specified hash algorithm.</summary>
  /// <param name="data">The signed data.</param>
  /// <param name="signature">The signature data to be verified.</param>
  /// <param name="hashAlgorithm">The hash algorithm used to create the hash value of the data.</param>
  /// <exception cref="T:System.ArgumentNullException">`data` is `null`. -or- `signature` is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">`hashAlgorithm`.`System.Security.Cryptography.HashAlgorithmName.Name` is `null` or `System.String.Empty`.</exception>
  /// <returns>`true` if the signature is valid; otherwise, `false`.</returns>
  public bool VerifyData(Stream data, byte[] signature, HashAlgorithmName hashAlgorithm);

  /// <summary>Verifies that a digital signature is valid for the provided data.</summary>
  /// <param name="data">The signed data.</param>
  /// <param name="signature">The signature to verify.</param>
  /// <param name="hashAlgorithm">The hash algorithm used to hash the data for the verification process.</param>
  /// <param name="signatureFormat">The encoding format for `signature`.</param>
  /// <exception cref="T:System.ArgumentNullException">`data` or `signature` is `null`.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`signatureFormat` is not a known format.</exception>
  /// <exception cref="T:System.ArgumentException">`hashAlgorithm` has a `null` or empty `System.Security.Cryptography.HashAlgorithmName.Name`.</exception>
  /// <exception cref="T:System.Security.Cryptography.CryptographicException">An error occurred in the hashing or verification operation.</exception>
  /// <returns>`true` if the digital signature is valid for the provided data; otherwise, `false`.</returns>
  public bool VerifyData(Stream data, byte[] signature, HashAlgorithmName hashAlgorithm, DSASignatureFormat signatureFormat);

  /// <summary>Verifies that a digital signature is appropriate for the current key and provided data with a specified hash algorithm.</summary>
  /// <param name="data">The signed data.</param>
  /// <param name="signature">The signature to be verified.</param>
  /// <param name="hashAlgorithm">The hash algorithm used to create the hash value of the data.</param>
  /// <exception cref="T:System.ArgumentException">`hashAlgorithm`.`System.Security.Cryptography.HashAlgorithmName.Name` is `null` or `System.String.Empty`.</exception>
  /// <returns>`true` if the signature is valid; otherwise, `false`.</returns>
  public bool VerifyData(ReadOnlySpan<byte> data, ReadOnlySpan<byte> signature, HashAlgorithmName hashAlgorithm);

  /// <summary>Verifies that a digital signature is valid for the provided data.</summary>
  /// <param name="data">The signed data.</param>
  /// <param name="signature">The signature to verify.</param>
  /// <param name="hashAlgorithm">The hash algorithm used to hash the data for the verification process.</param>
  /// <param name="signatureFormat">The encoding format for `signature`.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`signatureFormat` is not a known format.</exception>
  /// <exception cref="T:System.Security.Cryptography.CryptographicException">An error occurred in the hashing or verification operation.</exception>
  /// <returns>`true` if the digital signature is valid for the provided data; otherwise, `false`.</returns>
  public bool VerifyData(ReadOnlySpan<byte> data, ReadOnlySpan<byte> signature, HashAlgorithmName hashAlgorithm, DSASignatureFormat signatureFormat);

  /// <summary>Verifies that a digital signature is appropriate for the current key and provided data hash.</summary>
  /// <param name="hash">The hash value of the data to be verified.</param>
  /// <param name="signature">The digital signature of the data to be verified against the hash value.</param>
  /// <exception cref="T:System.ArgumentNullException">`hash` or `signature` is `null`.</exception>
  /// <returns>`true` if the signature is valid; otherwise, `false`.</returns>
  public bool VerifyHash(byte[] hash, byte[] signature);

  /// <summary>Verifies that a digital signature is valid for the provided hash.</summary>
  /// <param name="hash">The signed hash.</param>
  /// <param name="signature">The signature to verify.</param>
  /// <param name="signatureFormat">The encoding format for `signature`.</param>
  /// <exception cref="T:System.ArgumentNullException">`hash` or `signature` is `null`.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`signatureFormat` is not a known format.</exception>
  /// <exception cref="T:System.Security.Cryptography.CryptographicException">An error occurred in the verification operation.</exception>
  /// <returns>`true` if the digital signature is valid for the provided data; otherwise, `false`.</returns>
  public bool VerifyHash(byte[] hash, byte[] signature, DSASignatureFormat signatureFormat);

  /// <summary>Verifies that a digital signature is appropriate for the current key and provided data hash.</summary>
  /// <param name="hash">The hash value of the data to be verified.</param>
  /// <param name="signature">The digital signature of the data to be verified against the hash value.</param>
  /// <returns>`true` if the signature is valid; otherwise, `false`.</returns>
  public bool VerifyHash(ReadOnlySpan<byte> hash, ReadOnlySpan<byte> signature);

  /// <summary>Verifies that a digital signature is valid for the provided hash.</summary>
  /// <param name="hash">The signed hash.</param>
  /// <param name="signature">The signature to verify.</param>
  /// <param name="signatureFormat">The encoding format for `signature`.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`signatureFormat` is not a known format.</exception>
  /// <exception cref="T:System.Security.Cryptography.CryptographicException">An error occurred in the verification operation.</exception>
  /// <returns>`true` if the digital signature is valid for the provided data; otherwise, `false`.</returns>
  public bool VerifyHash(ReadOnlySpan<byte> hash, ReadOnlySpan<byte> signature, DSASignatureFormat signatureFormat);
}

import javax.crypto.EncryptedPrivateKeyInfo;

/**
 * This class implements the `EncryptedPrivateKeyInfo` type as defined in PKCS #8.
 */
public class EncryptedPrivateKeyInfo extends BinaryEncodable {

  /**
   * Constructs an `EncryptedPrivateKeyInfo` from a given encrypted PKCS#8 ASN.1 encoding.
   * @param encoded the ASN.1 encoding of this object. The contents of the array are copied to protect against subsequent modification.
   * @throws NullPointerException if `encoded` is `null`.
   * @throws IOException if error occurs when parsing the ASN.1 encoding.
   */
  public EncryptedPrivateKeyInfo(byte[] encoded);

  /**
   * Constructs an `EncryptedPrivateKeyInfo` from the encryption algorithm name and the encrypted data.
   * @param algName encryption algorithm name. See the Java Security Standard Algorithm Names document for information about standard Cipher algorithm names.
   * @param encryptedData encrypted data. The contents of `encryptedData` are copied to protect against subsequent modification when constructing this object.
   * @throws NullPointerException if `algName` or `encryptedData` is `null`.
   * @throws IllegalArgumentException if `encryptedData` is empty, i.e. 0-length.
   * @throws NoSuchAlgorithmException if the specified algName is not supported.
   */
  public EncryptedPrivateKeyInfo(String algName, byte[] encryptedData);

  /**
   * Constructs an `EncryptedPrivateKeyInfo` from the encryption algorithm parameters and the encrypted data.
   * @param algParams the algorithm parameters for the encryption algorithm. `algParams.getEncoded()` should return the ASN.1 encoded bytes of the `parameters` field of the `AlgorithmIdentifier` component of the `EncryptedPrivateKeyInfo` type.
   * @param encryptedData encrypted data. The contents of `encryptedData` are copied to protect against subsequent modification when constructing this object.
   * @throws NullPointerException if `algParams` or `encryptedData` is `null`.
   * @throws IllegalArgumentException if `encryptedData` is empty, i.e. 0-length.
   * @throws NoSuchAlgorithmException if the specified algName of the specified `algParams` parameter is not supported.
   */
  public EncryptedPrivateKeyInfo(AlgorithmParameters algParams, byte[] encryptedData);

  /**
   * Returns the encryption algorithm.
   * @return the encryption algorithm name.
   */
  public String getAlgName();

  /**
   * Returns the algorithm parameters used by the encryption algorithm.
   * @return the algorithm parameters.
   */
  public AlgorithmParameters getAlgParameters();

  /**
   * Returns the encrypted data.
   * @return the encrypted data. Returns a new array each time this method is called.
   */
  public byte[] getEncryptedData();

  /**
   * Extracts the enclosed PKCS8EncodedKeySpec object from the encrypted data and returns it.
   * @param cipher the initialized `Cipher` object which will be used for decrypting the encrypted data.
   * @return the PKCS8EncodedKeySpec object
   * @throws NullPointerException if `cipher` is `null`.
   * @throws InvalidKeySpecException if the given cipher is inappropriate for the encrypted data or the encrypted data is corrupted and cannot be decrypted.
   */
  public PKCS8EncodedKeySpec getKeySpec(Cipher cipher);

  /**
   * Creates an `EncryptedPrivateKeyInfo` by encrypting the specified `BinaryEncodable`.
   * @param be the `BinaryEncodable` to encrypt. Supported types include `PrivateKey`, `KeyPair`, and `PKCS8EncodedKeySpec`.
   * @param password the password used for PBE encryption. This array is cloned before use.
   * @param algorithm the PBE encryption algorithm
   * @param params the `AlgorithmParameterSpec` used for encryption. If `null`, the provider\u2019s default parameters are applied.
   * @param provider the `Provider` for `SecretKeyFactory` and `Cipher` operations. If `null`, the default provider list is used.
   * @return an `EncryptedPrivateKeyInfo`
   * @throws NullPointerException if `be`, `password`, or `algorithm` is `null`
   * @throws IllegalArgumentException if `be` is an unsupported `BinaryEncodable` or has no encoding
   * @throws CryptoException if an error occurs while generating the PBE key, if `algorithm` or `params` are not supported by any provider, or if an error occurs during encryption
   */
  public static EncryptedPrivateKeyInfo encrypt(BinaryEncodable be, char[] password, String algorithm, AlgorithmParameterSpec params, Provider provider);

  /**
   * Creates an `EncryptedPrivateKeyInfo` by encrypting the specified `BinaryEncodable`.
   * @param be the `BinaryEncodable` to encrypt. Supported types include `PrivateKey`, `KeyPair`, and `PKCS8EncodedKeySpec`.
   * @param password the password used for PBE encryption. This array is cloned before use.
   * @return an `EncryptedPrivateKeyInfo`
   * @throws NullPointerException if `be` or `password` is `null`
   * @throws IllegalArgumentException if `be` is an unsupported `BinaryEncodable` or has no encoding
   * @throws CryptoException if an error occurs while generating the PBE key, if the default algorithm is misconfigured, or if an error occurs during encryption
   */
  public static EncryptedPrivateKeyInfo encrypt(BinaryEncodable be, char[] password);

  /**
   * Creates an `EncryptedPrivateKeyInfo` by encrypting the specified `BinaryEncodable`.
   * @param be the `BinaryEncodable` to encrypt. Supported types include `PrivateKey`, `KeyPair`, and `PKCS8EncodedKeySpec`.
   * @param encryptKey the key used to encrypt the encoding
   * @param algorithm the encryption algorithm, such as a password-based encryption (PBE) algorithm
   * @param params the `AlgorithmParameterSpec` used for encryption. If `null`, the provider\u2019s default parameters are applied.
   * @param provider the `Provider` for `Cipher` operations. If `null`, the default provider list is used.
   * @param random the `SecureRandom` instance used during encryption. If `null`, the default is used.
   * @return an `EncryptedPrivateKeyInfo`
   * @throws NullPointerException if `be`, `encryptKey`, or `algorithm` is `null`
   * @throws IllegalArgumentException if `be` is an unsupported `BinaryEncodable` or has no encoding
   * @throws CryptoException if `encryptKey` is invalid, if `algorithm` or `params` are not supported by any provider, or if an error occurs during encryption
   */
  public static EncryptedPrivateKeyInfo encrypt(BinaryEncodable be, Key encryptKey, String algorithm, AlgorithmParameterSpec params, Provider provider, SecureRandom random);

  /**
   * Extracts and returns the enclosed `PrivateKey` using the specified password.
   * @param password the password used for PBE decryption. The array is cloned before use.
   * @return the decrypted `PrivateKey`
   * @throws NullPointerException if `password` is `null`
   * @throws NoSuchAlgorithmException if the decryption algorithm is unsupported
   * @throws InvalidKeyException if an error occurs during parsing, decryption, or key generation
   */
  public PrivateKey getKey(char[] password);

  /**
   * Extracts and returns the enclosed `PrivateKey` using the specified decryption key.
   * @param decryptKey the decryption key; must not be `null`
   * @return the decrypted `PrivateKey`
   * @throws NullPointerException if `decryptKey` is `null`
   * @throws NoSuchAlgorithmException if the decryption algorithm is unsupported
   * @throws InvalidKeyException if an error occurs during parsing, decryption, or key generation
   */
  public PrivateKey getKey(Key decryptKey);

  /**
   * Extracts and returns the enclosed `KeyPair` using the specified password.
   * @param password the password used for PBE decryption. The array is cloned before use.
   * @return a decrypted `KeyPair`
   * @throws NullPointerException if `password` is `null`
   * @throws NoSuchAlgorithmException if the decryption algorithm is unsupported
   * @throws InvalidKeyException if the encoded data lacks a public key, or if an error occurs during parsing, decryption, or key generation
   */
  public KeyPair getKeyPair(char[] password);

  /**
   * Extracts and returns the enclosed `KeyPair` using the specified decryption key.
   * @param decryptKey the decryption key; must not be `null`
   * @return a decrypted `KeyPair`
   * @throws NullPointerException if `decryptKey` is `null`
   * @throws NoSuchAlgorithmException if the decryption algorithm is unsupported
   * @throws InvalidKeyException if the encoded data lacks a public key, or if an error occurs during parsing, decryption, or key generation
   */
  public KeyPair getKeyPair(Key decryptKey);

  /**
   * Extracts the enclosed PKCS8EncodedKeySpec object from the encrypted data and returns it.
   * @param decryptKey key used for decrypting the encrypted data.
   * @return the PKCS8EncodedKeySpec object with a specified algorithm
   * @throws NullPointerException if `decryptKey` is `null`.
   * @throws NoSuchAlgorithmException if cannot find appropriate cipher to decrypt the encrypted data.
   * @throws InvalidKeyException if `decryptKey` cannot be used to decrypt the encrypted data or the decryption result is not a valid PKCS8EncodedKeySpec.
   */
  public PKCS8EncodedKeySpec getKeySpec(Key decryptKey);

  /**
   * Extracts the enclosed PKCS8EncodedKeySpec object from the encrypted data and returns it.
   * @param decryptKey key used for decrypting the encrypted data.
   * @param providerName the name of provider whose cipher implementation will be used.
   * @return the PKCS8EncodedKeySpec object with a specified algorithm
   * @throws NullPointerException if `decryptKey` or `providerName` is `null`.
   * @throws NoSuchProviderException if no provider `providerName` is registered.
   * @throws NoSuchAlgorithmException if cannot find appropriate cipher to decrypt the encrypted data.
   * @throws InvalidKeyException if `decryptKey` cannot be used to decrypt the encrypted data or the decryption result is not a valid PKCS8EncodedKeySpec.
   */
  public PKCS8EncodedKeySpec getKeySpec(Key decryptKey, String providerName);

  /**
   * Extracts the enclosed PKCS8EncodedKeySpec object from the encrypted data and returns it.
   * @param decryptKey key used for decrypting the encrypted data.
   * @param provider the provider whose cipher implementation will be used.
   * @return the PKCS8EncodedKeySpec object with a specified algorithm
   * @throws NullPointerException if `decryptKey` or `provider` is `null`.
   * @throws NoSuchAlgorithmException if cannot find appropriate cipher to decrypt the encrypted data in `provider`.
   * @throws InvalidKeyException if `decryptKey` cannot be used to decrypt the encrypted data or the decryption result is not a valid PKCS8EncodedKeySpec.
   */
  public PKCS8EncodedKeySpec getKeySpec(Key decryptKey, Provider provider);

  /**
   * Returns the ASN.1 encoding of this object.
   * @return the ASN.1 encoding. Returns a new array each time this method is called.
   * @throws IOException if error occurs when constructing its ASN.1 encoding.
   */
  public byte[] getEncoded();
}

import javax.crypto.spec.HPKEParameterSpec;

/**
 * This immutable class specifies the set of parameters used with a `Cipher` for the Hybrid Public Key Encryption (HPKE) algorithm.
 */
public class HPKEParameterSpec extends AlgorithmParameterSpec {

  /**
   * KEM algorithm identifier for DHKEM(P-256, HKDF-SHA256) as defined in RFC 9180.
   */
  public static final int KEM_DHKEM_P_256_HKDF_SHA256;

  /**
   * KEM algorithm identifier for DHKEM(P-384, HKDF-SHA384) as defined in RFC 9180.
   */
  public static final int KEM_DHKEM_P_384_HKDF_SHA384;

  /**
   * KEM algorithm identifier for DHKEM(P-521, HKDF-SHA512) as defined in RFC 9180.
   */
  public static final int KEM_DHKEM_P_521_HKDF_SHA512;

  /**
   * KEM algorithm identifier for DHKEM(X25519, HKDF-SHA256) as defined in RFC 9180.
   */
  public static final int KEM_DHKEM_X25519_HKDF_SHA256;

  /**
   * KEM algorithm identifier for DHKEM(X448, HKDF-SHA512) as defined in RFC 9180.
   */
  public static final int KEM_DHKEM_X448_HKDF_SHA512;

  /**
   * KDF algorithm identifier for HKDF-SHA256 as defined in RFC 9180.
   */
  public static final int KDF_HKDF_SHA256;

  /**
   * KDF algorithm identifier for HKDF-SHA384 as defined in RFC 9180.
   */
  public static final int KDF_HKDF_SHA384;

  /**
   * KDF algorithm identifier for HKDF-SHA512 as defined in RFC 9180.
   */
  public static final int KDF_HKDF_SHA512;

  /**
   * AEAD algorithm identifier for AES-128-GCM as defined in RFC 9180.
   */
  public static final int AEAD_AES_128_GCM;

  /**
   * AEAD algorithm identifier for AES-256-GCM as defined in RFC 9180.
   */
  public static final int AEAD_AES_256_GCM;

  /**
   * AEAD algorithm identifier for ChaCha20Poly1305 as defined in RFC 9180.
   */
  public static final int AEAD_CHACHA20_POLY1305;

  /**
   * AEAD algorithm identifier for Export-only as defined in RFC 9180.
   */
  public static final int EXPORT_ONLY;

  /**
   * A factory method to create a new `HPKEParameterSpec` object with specified KEM, KDF, and AEAD algorithm identifiers in `mode_base` mode with an empty `info`.
   * @param kem_id algorithm identifier for KEM, must be between 0 and 65535 (inclusive)
   * @param kdf_id algorithm identifier for KDF, must be between 0 and 65535 (inclusive)
   * @param aead_id algorithm identifier for AEAD, must be between 0 and 65535 (inclusive)
   * @return a new `HPKEParameterSpec` object
   * @throws IllegalArgumentException if any input value is out of range (must be between 0 and 65535, inclusive).
   */
  public static HPKEParameterSpec of(int kem_id, int kdf_id, int aead_id);

  /**
   * Creates a new `HPKEParameterSpec` object with the specified `info` value.
   * @param info application-supplied information. The contents of the array are copied to protect against subsequent modification.
   * @return a new `HPKEParameterSpec` object
   * @throws NullPointerException if `info` is `null`
   * @throws IllegalArgumentException if `info` is empty.
   */
  public HPKEParameterSpec withInfo(byte[] info);

  /**
   * Creates a new `HPKEParameterSpec` object with the specified `psk` and `psk_id` values.
   * @param psk pre-shared key
   * @param psk_id identifier for PSK. The contents of the array are copied to protect against subsequent modification.
   * @return a new `HPKEParameterSpec` object
   * @throws NullPointerException if `psk` or `psk_id` is `null`
   * @throws IllegalArgumentException if `psk` is shorter than 32 bytes or `psk_id` is empty
   */
  public HPKEParameterSpec withPsk(SecretKey psk, byte[] psk_id);

  /**
   * Creates a new `HPKEParameterSpec` object with the specified key encapsulation message value that will be used by the recipient.
   * @param encapsulation the key encapsulation message. The contents of the array are copied to protect against subsequent modification.
   * @return a new `HPKEParameterSpec` object
   * @throws NullPointerException if `encapsulation` is `null`
   */
  public HPKEParameterSpec withEncapsulation(byte[] encapsulation);

  /**
   * Creates a new `HPKEParameterSpec` object with the specified authentication key value.
   * @param kS the authentication key
   * @return a new `HPKEParameterSpec` object
   * @throws NullPointerException if `kS` is `null`
   */
  public HPKEParameterSpec withAuthKey(AsymmetricKey kS);

  /**
   * Returns the algorithm identifier for KEM .
   */
  public int kem_id();

  /**
   * Returns the algorithm identifier for KDF .
   */
  public int kdf_id();

  /**
   * Returns the algorithm identifier for AEAD .
   */
  public int aead_id();

  /**
   * Returns a copy of the application-supplied information, empty if none.
   */
  public byte[] info();

  /**
   * Returns pre-shared key, `null` if none.
   */
  public SecretKey psk();

  /**
   * Returns a copy of the identifier for PSK, empty if none.
   */
  public byte[] psk_id();

  /**
   * Returns the key for authentication, `null` if none.
   */
  public AsymmetricKey authKey();

  /**
   * Returns a copy of the key encapsulation message, `null` if none.
   */
  public byte[] encapsulation();

  /**
   * Return a textual representation of this `HPKEParameterSpec` for diagnostics. Avoid relying on its exact formatting for persistence.
   */
  public String toString();
}

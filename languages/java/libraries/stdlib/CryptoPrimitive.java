import java.security.CryptoPrimitive;

/**
 * An enumeration of cryptographic primitives.
 */
public class CryptoPrimitive {

  /**
   * Return the CryptoPrimitive constants in declaration order. Iterate over the array with a for-each loop.
   */
  public static CryptoPrimitive[] values();

  /**
   * Look up a CryptoPrimitive constant by its exact, case-sensitive name.
   * @param name The declared name without surrounding whitespace.
   * @throws IllegalArgumentException No constant has that name.
   */
  public static CryptoPrimitive valueOf(String name);

  /**
   * Hash function
   */
  public static final CryptoPrimitive MESSAGE_DIGEST;

  /**
   * Cryptographic random number generator
   */
  public static final CryptoPrimitive SECURE_RANDOM;

  /**
   * Symmetric primitive: block cipher
   */
  public static final CryptoPrimitive BLOCK_CIPHER;

  /**
   * Symmetric primitive: stream cipher
   */
  public static final CryptoPrimitive STREAM_CIPHER;

  /**
   * Symmetric primitive: message authentication code
   */
  public static final CryptoPrimitive MAC;

  /**
   * Symmetric primitive: key wrap
   */
  public static final CryptoPrimitive KEY_WRAP;

  /**
   * Asymmetric primitive: public key encryption
   */
  public static final CryptoPrimitive PUBLIC_KEY_ENCRYPTION;

  /**
   * Asymmetric primitive: signature scheme
   */
  public static final CryptoPrimitive SIGNATURE;

  /**
   * Asymmetric primitive: key encapsulation mechanism
   */
  public static final CryptoPrimitive KEY_ENCAPSULATION;

  /**
   * Asymmetric primitive: key agreement and key distribution
   */
  public static final CryptoPrimitive KEY_AGREEMENT;
}

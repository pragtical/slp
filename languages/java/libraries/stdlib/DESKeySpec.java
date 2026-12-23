import javax.crypto.spec.DESKeySpec;

/**
 * This class specifies a DES key.
 */
public class DESKeySpec extends KeySpec {

  /**
   * The constant which defines the length of a DES key in bytes.
   */
  public static final int DES_KEY_LEN;

  /**
   * Creates a DESKeySpec object using the first 8 bytes in `key` as the key material for the DES key.
   * @param key the buffer with the DES key material. The first 8 bytes of the buffer are copied to protect against subsequent modification.
   * @throws NullPointerException if the given key material is `null`.
   * @throws InvalidKeyException if the given key material is shorter than 8 bytes.
   */
  public DESKeySpec(byte[] key);

  /**
   * Creates a DESKeySpec object using the first 8 bytes in `key`, beginning at `offset` inclusive, as the key material for the DES key.
   * @param key the buffer with the DES key material. The first 8 bytes of the buffer beginning at `offset` inclusive are copied to protect against subsequent modification.
   * @param offset the offset in `key`, where the DES key material starts.
   * @throws NullPointerException if the given key material is `null`.
   * @throws InvalidKeyException if the given key material, starting at `offset` inclusive, is shorter than 8 bytes.
   * @throws ArrayIndexOutOfBoundsException if `offset` is negative.
   */
  public DESKeySpec(byte[] key, int offset);

  /**
   * Returns the DES key material.
   * @return the DES key material. Returns a new array each time this method is called.
   */
  public byte[] getKey();

  /**
   * Checks if the given DES key material, starting at `offset` inclusive, is parity-adjusted.
   * @param key the buffer with the DES key material.
   * @param offset the offset in `key`, where the DES key material starts.
   * @return true if the given DES key material is parity-adjusted, false otherwise.
   * @throws InvalidKeyException if the given key material is `null`, or starting at `offset` inclusive, is shorter than 8 bytes.
   * @throws ArrayIndexOutOfBoundsException if `offset` is negative.
   */
  public static boolean isParityAdjusted(byte[] key, int offset);

  /**
   * Checks if the given DES key material is weak or semi-weak.
   * @param key the buffer with the DES key material.
   * @param offset the offset in `key`, where the DES key material starts.
   * @return true if the given DES key material is weak or semi-weak, false otherwise.
   * @throws InvalidKeyException if the given key material is `null`, or starting at `offset` inclusive, is shorter than 8 bytes.
   * @throws ArrayIndexOutOfBoundsException if `offset` is negative.
   */
  public static boolean isWeak(byte[] key, int offset);
}

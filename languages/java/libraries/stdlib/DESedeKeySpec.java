import javax.crypto.spec.DESedeKeySpec;

/**
 * This class specifies a DES-EDE ("triple-DES") key.
 */
public class DESedeKeySpec extends KeySpec {

  /**
   * The constant which defines the length of a DESede key in bytes.
   */
  public static final int DES_EDE_KEY_LEN;

  /**
   * Creates a DESedeKeySpec object using the first 24 bytes in `key` as the key material for the DES-EDE key.
   * @param key the buffer with the DES-EDE key material. The first 24 bytes of the buffer are copied to protect against subsequent modification.
   * @throws NullPointerException if `key` is null.
   * @throws InvalidKeyException if the given key material is shorter than 24 bytes.
   */
  public DESedeKeySpec(byte[] key);

  /**
   * Creates a DESedeKeySpec object using the first 24 bytes in `key`, beginning at `offset` inclusive, as the key material for the DES-EDE key.
   * @param key the buffer with the DES-EDE key material. The first 24 bytes of the buffer beginning at `offset` inclusive are copied to protect against subsequent modification.
   * @param offset the offset in `key`, where the DES-EDE key material starts.
   * @throws NullPointerException if `key` is null.
   * @throws InvalidKeyException if the given key material, starting at `offset` inclusive, is shorter than 24 bytes.
   * @throws ArrayIndexOutOfBoundsException if `offset` is negative.
   */
  public DESedeKeySpec(byte[] key, int offset);

  /**
   * Returns the DES-EDE key.
   * @return the DES-EDE key. Returns a new array each time this method is called.
   */
  public byte[] getKey();

  /**
   * Checks if the given DES-EDE key, starting at `offset` inclusive, is parity-adjusted.
   * @param key a byte array which holds the key value
   * @param offset the offset into the byte array
   * @return true if the given DES-EDE key is parity-adjusted, false otherwise
   * @throws InvalidKeyException if the given key material is `null`, or starting at `offset` inclusive, is shorter than 24 bytes.
   * @throws ArrayIndexOutOfBoundsException if `offset` is negative.
   */
  public static boolean isParityAdjusted(byte[] key, int offset);
}

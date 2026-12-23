import javax.crypto.spec.IvParameterSpec;

/**
 * This class specifies an initialization vector (IV).
 */
public class IvParameterSpec extends AlgorithmParameterSpec {

  /**
   * Creates an IvParameterSpec object using the bytes in `iv` as the IV.
   * @param iv the buffer with the IV. The contents of the buffer are copied to protect against subsequent modification.
   * @throws NullPointerException if `iv` is `null`
   */
  public IvParameterSpec(byte[] iv);

  /**
   * Creates an IvParameterSpec object using the first `len` bytes in `iv`, beginning at `offset` inclusive, as the IV.
   * @param iv the buffer with the IV. The first `len` bytes of the buffer beginning at `offset` inclusive are copied to protect against subsequent modification.
   * @param offset the offset in `iv` where the IV starts.
   * @param len the number of IV bytes.
   * @throws IllegalArgumentException if `iv` is `null` or `(iv.length - offset < len)`
   * @throws ArrayIndexOutOfBoundsException if `offset` or `len` are negative.
   */
  public IvParameterSpec(byte[] iv, int offset, int len);

  /**
   * Returns the initialization vector (IV).
   * @return the initialization vector (IV). Returns a new array each time this method is called.
   */
  public byte[] getIV();
}

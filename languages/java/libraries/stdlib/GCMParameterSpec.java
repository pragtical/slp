import javax.crypto.spec.GCMParameterSpec;

/**
 * Specifies the set of parameters required by a `javax.crypto.Cipher` using the Galois/Counter Mode (GCM) mode.
 */
public class GCMParameterSpec extends AlgorithmParameterSpec {

  /**
   * Constructs a GCMParameterSpec using the specified authentication tag bit-length and IV buffer.
   * @param tLen the authentication tag length (in bits)
   * @param src the IV source buffer. The contents of the buffer are copied to protect against subsequent modification.
   * @throws IllegalArgumentException if `tLen` is negative, or `src` is null.
   */
  public GCMParameterSpec(int tLen, byte[] src);

  /**
   * Constructs a GCMParameterSpec object using the specified authentication tag bit-length and a subset of the specified buffer as the IV.
   * @param tLen the authentication tag length (in bits)
   * @param src the IV source buffer. The contents of the buffer are copied to protect against subsequent modification.
   * @param offset the offset in `src` where the IV starts
   * @param len the number of IV bytes
   * @throws IllegalArgumentException if `tLen` is negative, `src` is null, `len` or `offset` is negative, or the sum of `offset` and `len` is greater than the length of the `src` byte array.
   */
  public GCMParameterSpec(int tLen, byte[] src, int offset, int len);

  /**
   * Returns the authentication tag length.
   * @return the authentication tag length (in bits)
   */
  public int getTLen();

  /**
   * Returns the Initialization Vector (IV).
   * @return the IV. Creates a new array each time this method is called.
   */
  public byte[] getIV();
}

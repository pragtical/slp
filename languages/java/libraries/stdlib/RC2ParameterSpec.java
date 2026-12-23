import javax.crypto.spec.RC2ParameterSpec;

/**
 * This class specifies the parameters used with the RC2 algorithm.
 */
public class RC2ParameterSpec extends AlgorithmParameterSpec {

  /**
   * Constructs a parameter set for RC2 from the given effective key size (in bits).
   * @param effectiveKeyBits the effective key size in bits.
   */
  public RC2ParameterSpec(int effectiveKeyBits);

  /**
   * Constructs a parameter set for RC2 from the given effective key size (in bits) and an 8-byte IV.
   * @param effectiveKeyBits the effective key size in bits.
   * @param iv the buffer with the 8-byte IV. The first 8 bytes of the buffer are copied to protect against subsequent modification.
   * @throws IllegalArgumentException if `iv` is null.
   */
  public RC2ParameterSpec(int effectiveKeyBits, byte[] iv);

  /**
   * Constructs a parameter set for RC2 from the given effective key size (in bits) and IV.
   * @param effectiveKeyBits the effective key size in bits.
   * @param iv the buffer with the IV. The first 8 bytes of the buffer beginning at `offset` inclusive are copied to protect against subsequent modification.
   * @param offset the offset in `iv` where the 8-byte IV starts.
   * @throws IllegalArgumentException if `iv` is `null` or `iv.length - offset < 8`.
   * @throws ArrayIndexOutOfBoundsException if `offset` is negative.
   */
  public RC2ParameterSpec(int effectiveKeyBits, byte[] iv, int offset);

  /**
   * Returns the effective key size in bits.
   * @return the effective key size in bits.
   */
  public int getEffectiveKeyBits();

  /**
   * Returns the IV or null if this parameter set does not contain an IV.
   * @return the IV or null if this parameter set does not contain an IV. Returns a new array each time this method is called.
   */
  public byte[] getIV();

  /**
   * Tests for equality between the specified object and this object.
   * @param obj the object to test for equality with this object.
   * @return true if the objects are considered equal, false if `obj` is null or otherwise.
   */
  public boolean equals(Object obj);

  /**
   * Calculates a hash code value for the object.
   */
  public int hashCode();
}

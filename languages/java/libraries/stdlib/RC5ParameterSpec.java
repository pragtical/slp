import javax.crypto.spec.RC5ParameterSpec;

/**
 * This class specifies the parameters used with the RC5 algorithm.
 */
public class RC5ParameterSpec extends AlgorithmParameterSpec {

  /**
   * Constructs a parameter set for RC5 from the given version, number of rounds and word size (in bits).
   * @param version the version.
   * @param rounds the number of rounds.
   * @param wordSize the word size in bits.
   */
  public RC5ParameterSpec(int version, int rounds, int wordSize);

  /**
   * Constructs a parameter set for RC5 from the given version, number of rounds, word size (in bits), and IV.
   * @param version the version.
   * @param rounds the number of rounds.
   * @param wordSize the word size in bits.
   * @param iv the buffer with the IV. The first `2*(wordSize/8)` bytes of the buffer are copied to protect against subsequent modification.
   * @throws IllegalArgumentException if `iv` is `null` or `(iv.length < 2 * (wordSize / 8))`
   */
  public RC5ParameterSpec(int version, int rounds, int wordSize, byte[] iv);

  /**
   * Constructs a parameter set for RC5 from the given version, number of rounds, word size (in bits), and IV.
   * @param version the version.
   * @param rounds the number of rounds.
   * @param wordSize the word size in bits.
   * @param iv the buffer with the IV. The first `2*(wordSize/8)` bytes of the buffer beginning at `offset` inclusive are copied to protect against subsequent modification.
   * @param offset the offset in `iv` where the IV starts.
   * @throws ArrayIndexOutOfBoundsException if `offset` is negative.
   * @throws IllegalArgumentException if `iv` is `null` or `(iv.length - offset < 2 * (wordSize / 8))`
   */
  public RC5ParameterSpec(int version, int rounds, int wordSize, byte[] iv, int offset);

  /**
   * Returns the version.
   * @return the version.
   */
  public int getVersion();

  /**
   * Returns the number of rounds.
   * @return the number of rounds.
   */
  public int getRounds();

  /**
   * Returns the word size in bits.
   * @return the word size in bits.
   */
  public int getWordSize();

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

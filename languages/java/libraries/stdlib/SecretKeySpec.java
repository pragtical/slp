import javax.crypto.spec.SecretKeySpec;

/**
 * This class specifies a secret key in a provider-independent fashion.
 */
public class SecretKeySpec extends KeySpec, SecretKey {

  /**
   * Constructs a secret key from the given byte array.
   * @param key the key material of the secret key. The contents of the array are copied to protect against subsequent modification.
   * @param algorithm the name of the secret key algorithm to be associated with the given key material. See the SecretKey Algorithms section in the Java Security Standard Algorithm Names Specification for information about standard secret key algorithm names.
   * @throws IllegalArgumentException if `algorithm` is null or `key` is null or empty.
   */
  public SecretKeySpec(byte[] key, String algorithm);

  /**
   * Constructs a secret key from the given byte array, using the first `len` bytes of `key`, starting at `offset` inclusive.
   * @param key the key material of the secret key. The first `len` bytes of the array beginning at `offset` inclusive are copied to protect against subsequent modification.
   * @param offset the offset in `key` where the key material starts.
   * @param len the length of the key material.
   * @param algorithm the name of the secret key algorithm to be associated with the given key material. See the SecretKey Algorithms section in the Java Security Standard Algorithm Names Specification for information about standard secret key algorithm names.
   * @throws IllegalArgumentException if `algorithm` is `null` or `key` is `null`, empty, or too short, i.e. `key.length-offset<len`.
   * @throws ArrayIndexOutOfBoundsException if `offset` or `len` are negative.
   */
  public SecretKeySpec(byte[] key, int offset, int len, String algorithm);

  /**
   * Returns the name of the algorithm associated with this secret key.
   * @return the secret key algorithm.
   */
  public String getAlgorithm();

  /**
   * Returns the name of the encoding format for this secret key.
   * @return the string "RAW".
   */
  public String getFormat();

  /**
   * Returns the key material of this secret key.
   * @return the key material. Returns a new array each time this method is called.
   */
  public byte[] getEncoded();

  /**
   * Calculates a hash code value for the object.
   */
  public int hashCode();

  /**
   * Tests for equality between the specified object and this object.
   * @param obj the object to test for equality with this object.
   * @return true if the objects are considered equal, false if `obj` is null or otherwise.
   */
  public boolean equals(Object obj);
}

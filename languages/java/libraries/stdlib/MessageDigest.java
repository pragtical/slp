import java.security.MessageDigest;

/**
 * This `MessageDigest` class provides applications the functionality of a message digest algorithm, such as SHA-1 or SHA-256.
 */
public class MessageDigest extends MessageDigestSpi {

  /**
   * Returns a `MessageDigest` object that implements the specified digest algorithm.
   * @param algorithm the name of the algorithm requested. See the MessageDigest section in the Java Security Standard Algorithm Names Specification for information about standard algorithm names.
   * @return a `MessageDigest` object that implements the specified algorithm
   * @throws NoSuchAlgorithmException if no `Provider` supports a `MessageDigestSpi` implementation for the specified algorithm
   * @throws NullPointerException if `algorithm` is `null`
   */
  public static MessageDigest getInstance(String algorithm);

  /**
   * Returns a `MessageDigest` object that implements the specified digest algorithm.
   * @param algorithm the name of the algorithm requested. See the MessageDigest section in the Java Security Standard Algorithm Names Specification for information about standard algorithm names.
   * @param provider the name of the provider.
   * @return a `MessageDigest` object that implements the specified algorithm
   * @throws IllegalArgumentException if the provider name is `null` or empty
   * @throws NoSuchAlgorithmException if a `MessageDigestSpi` implementation for the specified algorithm is not available from the specified provider
   * @throws NoSuchProviderException if the specified provider is not registered in the security provider list
   * @throws NullPointerException if `algorithm` is `null`
   */
  public static MessageDigest getInstance(String algorithm, String provider);

  /**
   * Returns a `MessageDigest` object that implements the specified digest algorithm.
   * @param algorithm the name of the algorithm requested. See the MessageDigest section in the Java Security Standard Algorithm Names Specification for information about standard algorithm names.
   * @param provider the provider.
   * @return a `MessageDigest` object that implements the specified algorithm
   * @throws IllegalArgumentException if the specified provider is `null`
   * @throws NoSuchAlgorithmException if a `MessageDigestSpi` implementation for the specified algorithm is not available from the specified `Provider` object
   * @throws NullPointerException if `algorithm` is `null`
   */
  public static MessageDigest getInstance(String algorithm, Provider provider);

  /**
   * Returns the provider of this message digest object.
   * @return the provider of this message digest object
   */
  public Provider getProvider();

  /**
   * Updates the digest using the specified byte.
   * @param input the byte with which to update the digest.
   */
  public void update(byte input);

  /**
   * Updates the digest using the specified array of bytes, starting at the specified offset.
   * @param input the array of bytes.
   * @param offset the offset to start from in the array of bytes.
   * @param len the number of bytes to use, starting at `offset`.
   */
  public void update(byte[] input, int offset, int len);

  /**
   * Updates the digest using the specified array of bytes.
   * @param input the array of bytes.
   */
  public void update(byte[] input);

  /**
   * Update the digest using the specified ByteBuffer.
   * @param input the ByteBuffer
   */
  public void update(ByteBuffer input);

  /**
   * Completes the hash computation by performing final operations such as padding.
   * @return the array of bytes for the resulting hash value.
   */
  public byte[] digest();

  /**
   * Completes the hash computation by performing final operations such as padding.
   * @param buf output buffer for the computed digest
   * @param offset offset into the output buffer to begin storing the digest
   * @param len number of bytes within buf allotted for the digest
   * @return the number of bytes placed into `buf`
   * @throws DigestException if an error occurs.
   */
  public int digest(byte[] buf, int offset, int len);

  /**
   * Performs a final update on the digest using the specified array of bytes, then completes the digest computation.
   * @param input the input to be updated before the digest is completed.
   * @return the array of bytes for the resulting hash value.
   */
  public byte[] digest(byte[] input);

  /**
   * Returns a string representation of this message digest object.
   */
  public String toString();

  /**
   * Compares two digests for equality.
   * @param digesta one of the digests to compare.
   * @param digestb the other digest to compare.
   * @return `true` if the digests are equal, `false` otherwise.
   */
  public static boolean isEqual(byte[] digesta, byte[] digestb);

  /**
   * Resets the digest for further use.
   */
  public void reset();

  /**
   * Returns a string that identifies the algorithm, independent of implementation details.
   * @return the name of the algorithm
   */
  public String getAlgorithm();

  /**
   * Returns the length of the digest in bytes, or 0 if this operation is not supported by the provider and the implementation is not cloneable.
   * @return the digest length in bytes, or 0 if this operation is not supported by the provider and the implementation is not cloneable.
   */
  public int getDigestLength();

  /**
   * Returns a clone if the implementation is cloneable.
   * @return a clone if the implementation is cloneable.
   * @throws CloneNotSupportedException if this is called on an implementation that does not support `Cloneable`.
   */
  public Object clone();
}

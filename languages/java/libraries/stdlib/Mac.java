import javax.crypto.Mac;

/**
 * This class provides the functionality of a "Message Authentication Code" (MAC) algorithm.
 */
public class Mac extends Cloneable {

  /**
   * Returns the algorithm name of this `Mac` object.
   * @return the algorithm name of this `Mac` object.
   */
  public String getAlgorithm();

  /**
   * Returns a `Mac` object that implements the specified MAC algorithm.
   * @param algorithm the standard name of the requested MAC algorithm. See the Mac section in the Java Security Standard Algorithm Names Specification for information about standard algorithm names.
   * @return the new `Mac` object
   * @throws NoSuchAlgorithmException if no `Provider` supports a `MacSpi` implementation for the specified algorithm
   * @throws NullPointerException if `algorithm` is `null`
   */
  public static Mac getInstance(String algorithm);

  /**
   * Returns a `Mac` object that implements the specified MAC algorithm.
   * @param algorithm the standard name of the requested MAC algorithm. See the Mac section in the Java Security Standard Algorithm Names Specification for information about standard algorithm names.
   * @param provider the name of the provider.
   * @return the new `Mac` object
   * @throws IllegalArgumentException if the `provider` is `null` or empty
   * @throws NoSuchAlgorithmException if a `MacSpi` implementation for the specified algorithm is not available from the specified provider
   * @throws NoSuchProviderException if the specified provider is not registered in the security provider list
   * @throws NullPointerException if `algorithm` is `null`
   */
  public static Mac getInstance(String algorithm, String provider);

  /**
   * Returns a `Mac` object that implements the specified MAC algorithm.
   * @param algorithm the standard name of the requested MAC algorithm. See the Mac section in the Java Security Standard Algorithm Names Specification for information about standard algorithm names.
   * @param provider the provider.
   * @return the new `Mac` object
   * @throws IllegalArgumentException if the `provider` is `null`
   * @throws NoSuchAlgorithmException if a `MacSpi` implementation for the specified algorithm is not available from the specified `Provider` object
   * @throws NullPointerException if `algorithm` is `null`
   */
  public static Mac getInstance(String algorithm, Provider provider);

  /**
   * Returns the provider of this `Mac` object.
   * @return the provider of this `Mac` object.
   */
  public Provider getProvider();

  /**
   * Returns the length of the MAC in bytes.
   * @return the MAC length in bytes.
   */
  public int getMacLength();

  /**
   * Initializes this `Mac` object with the given key.
   * @param key the key.
   * @throws InvalidKeyException if the given key is inappropriate for initializing this MAC.
   */
  public void init(Key key);

  /**
   * Initializes this `Mac` object with the given key and algorithm parameters.
   * @param key the key.
   * @param params the algorithm parameters.
   * @throws InvalidKeyException if the given key is inappropriate for initializing this MAC.
   * @throws InvalidAlgorithmParameterException if the given algorithm parameters are inappropriate for this MAC.
   */
  public void init(Key key, AlgorithmParameterSpec params);

  /**
   * Processes the given byte.
   * @param input the input byte to be processed.
   * @throws IllegalStateException if this `Mac` has not been initialized.
   */
  public void update(byte input);

  /**
   * Processes the given array of bytes.
   * @param input the array of bytes to be processed.
   * @throws IllegalStateException if this `Mac` has not been initialized.
   */
  public void update(byte[] input);

  /**
   * Processes the first `len` bytes in `input`, starting at `offset` inclusive.
   * @param input the input buffer.
   * @param offset the offset in `input` where the input starts.
   * @param len the number of bytes to process.
   * @throws IllegalStateException if this `Mac` has not been initialized.
   */
  public void update(byte[] input, int offset, int len);

  /**
   * Processes `input.remaining()` bytes in the ByteBuffer `input`, starting at `input.position()`.
   * @param input the ByteBuffer
   * @throws IllegalStateException if this `Mac` has not been initialized.
   * @throws IllegalArgumentException if `input` is null
   */
  public void update(ByteBuffer input);

  /**
   * Finishes the MAC operation.
   * @return the MAC result.
   * @throws IllegalStateException if this `Mac` has not been initialized.
   */
  public byte[] doFinal();

  /**
   * Finishes the MAC operation.
   * @param output the buffer where the MAC result is stored
   * @param outOffset the offset in `output` where the MAC is stored
   * @throws ShortBufferException if the given output buffer is too small to hold the result
   * @throws IllegalStateException if this `Mac` has not been initialized.
   */
  public void doFinal(byte[] output, int outOffset);

  /**
   * Processes the given array of bytes and finishes the MAC operation.
   * @param input data in bytes
   * @return the MAC result.
   * @throws IllegalStateException if this `Mac` has not been initialized.
   */
  public byte[] doFinal(byte[] input);

  /**
   * Resets this `Mac` object.
   */
  public void reset();

  /**
   * Returns a clone if the provider implementation is cloneable.
   * @return a clone if the provider implementation is cloneable.
   * @throws CloneNotSupportedException if this is called on a delegate that does not support `Cloneable`.
   */
  public Object clone();
}

import javax.crypto.ExemptionMechanism;

/**
 * This class provides the functionality of an exemption mechanism, examples of which are key recovery, key weakening, and key escrow.
 */
public class ExemptionMechanism {

  /**
   * Returns the exemption mechanism name of this `ExemptionMechanism` object.
   * @return the exemption mechanism name of this `ExemptionMechanism` object.
   */
  public String getName();

  /**
   * Returns an `ExemptionMechanism` object that implements the specified exemption mechanism algorithm.
   * @param algorithm the standard name of the requested exemption mechanism. See the ExemptionMechanism section in the Java Security Standard Algorithm Names Specification for information about standard exemption mechanism names.
   * @return the new `ExemptionMechanism` object
   * @throws NoSuchAlgorithmException if no `Provider` supports an `ExemptionMechanismSpi` implementation for the specified algorithm
   * @throws NullPointerException if `algorithm` is `null`
   */
  public static ExemptionMechanism getInstance(String algorithm);

  /**
   * Returns an `ExemptionMechanism` object that implements the specified exemption mechanism algorithm.
   * @param algorithm the standard name of the requested exemption mechanism. See the ExemptionMechanism section in the Java Security Standard Algorithm Names Specification for information about standard exemption mechanism names.
   * @param provider the name of the provider.
   * @return the new `ExemptionMechanism` object
   * @throws IllegalArgumentException if the `provider` is `null` or empty
   * @throws NoSuchAlgorithmException if an `ExemptionMechanismSpi` implementation for the specified algorithm is not available from the specified provider
   * @throws NoSuchProviderException if the specified provider is not registered in the security provider list
   * @throws NullPointerException if `algorithm` is `null`
   */
  public static ExemptionMechanism getInstance(String algorithm, String provider);

  /**
   * Returns an `ExemptionMechanism` object that implements the specified exemption mechanism algorithm.
   * @param algorithm the standard name of the requested exemption mechanism. See the ExemptionMechanism section in the Java Security Standard Algorithm Names Specification for information about standard exemption mechanism names.
   * @param provider the provider.
   * @return the new `ExemptionMechanism` object
   * @throws IllegalArgumentException if the `provider` is `null`
   * @throws NoSuchAlgorithmException if an `ExemptionMechanismSpi` implementation for the specified algorithm is not available from the specified `Provider` object
   * @throws NullPointerException if `algorithm` is `null`
   */
  public static ExemptionMechanism getInstance(String algorithm, Provider provider);

  /**
   * Returns the provider of this `ExemptionMechanism` object.
   * @return the provider of this `ExemptionMechanism` object.
   */
  public Provider getProvider();

  /**
   * Returns whether the result blob has been generated successfully by this exemption mechanism.
   * @param key the key the crypto is going to use.
   * @return whether the result blob of the same key has been generated successfully by this exemption mechanism; `false` if `key` is `null`.
   * @throws ExemptionMechanismException if problem(s) encountered while determining whether the result blob has been generated successfully by this exemption mechanism object.
   */
  public boolean isCryptoAllowed(Key key);

  /**
   * Returns the length in bytes that an output buffer would need to be in order to hold the result of the next `genExemptionBlob` operation, given the input length `inputLen` (in bytes).
   * @param inputLen the input length (in bytes)
   * @return the required output buffer size (in bytes)
   * @throws IllegalStateException if this exemption mechanism is in a wrong state (e.g., has not yet been initialized)
   */
  public int getOutputSize(int inputLen);

  /**
   * Initializes this exemption mechanism with a key.
   * @param key the key for this exemption mechanism
   * @throws InvalidKeyException if the given key is inappropriate for this exemption mechanism.
   * @throws ExemptionMechanismException if problem(s) encountered in the process of initializing.
   */
  public void init(Key key);

  /**
   * Initializes this exemption mechanism with a key and a set of algorithm parameters.
   * @param key the key for this exemption mechanism
   * @param params the algorithm parameters
   * @throws InvalidKeyException if the given key is inappropriate for this exemption mechanism.
   * @throws InvalidAlgorithmParameterException if the given algorithm parameters are inappropriate for this exemption mechanism.
   * @throws ExemptionMechanismException if problem(s) encountered in the process of initializing.
   */
  public void init(Key key, AlgorithmParameterSpec params);

  /**
   * Initializes this exemption mechanism with a key and a set of algorithm parameters.
   * @param key the key for this exemption mechanism
   * @param params the algorithm parameters
   * @throws InvalidKeyException if the given key is inappropriate for this exemption mechanism.
   * @throws InvalidAlgorithmParameterException if the given algorithm parameters are inappropriate for this exemption mechanism.
   * @throws ExemptionMechanismException if problem(s) encountered in the process of initializing.
   */
  public void init(Key key, AlgorithmParameters params);

  /**
   * Generates the exemption mechanism key blob.
   * @return the new buffer with the result key blob.
   * @throws IllegalStateException if this exemption mechanism is in a wrong state (e.g., has not been initialized).
   * @throws ExemptionMechanismException if problem(s) encountered in the process of generating.
   */
  public byte[] genExemptionBlob();

  /**
   * Generates the exemption mechanism key blob, and stores the result in the `output` buffer.
   * @param output the buffer for the result
   * @return the number of bytes stored in `output`
   * @throws IllegalStateException if this exemption mechanism is in a wrong state (e.g., has not been initialized).
   * @throws ShortBufferException if the given output buffer is too small to hold the result.
   * @throws ExemptionMechanismException if problem(s) encountered in the process of generating.
   */
  public int genExemptionBlob(byte[] output);

  /**
   * Generates the exemption mechanism key blob, and stores the result in the `output` buffer, starting at `outputOffset` inclusive.
   * @param output the buffer for the result
   * @param outputOffset the offset in `output` where the result is stored
   * @return the number of bytes stored in `output`
   * @throws IllegalStateException if this exemption mechanism is in a wrong state (e.g., has not been initialized).
   * @throws ShortBufferException if the given output buffer is too small to hold the result.
   * @throws ExemptionMechanismException if problem(s) encountered in the process of generating.
   */
  public int genExemptionBlob(byte[] output, int outputOffset);
}

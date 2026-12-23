import javax.crypto.KeyAgreement;

/**
 * This class provides the functionality of a key agreement (or key exchange) protocol.
 */
public class KeyAgreement {

  /**
   * Returns the algorithm name of this `KeyAgreement` object.
   * @return the algorithm name of this `KeyAgreement` object.
   */
  public String getAlgorithm();

  /**
   * Returns a `KeyAgreement` object that implements the specified key agreement algorithm.
   * @param algorithm the standard name of the requested key agreement algorithm. See the KeyAgreement section in the Java Security Standard Algorithm Names Specification for information about standard algorithm names.
   * @return the new `KeyAgreement` object
   * @throws NoSuchAlgorithmException if no `Provider` supports a `KeyAgreementSpi` implementation for the specified algorithm
   * @throws NullPointerException if `algorithm` is `null`
   */
  public static KeyAgreement getInstance(String algorithm);

  /**
   * Returns a `KeyAgreement` object that implements the specified key agreement algorithm.
   * @param algorithm the standard name of the requested key agreement algorithm. See the KeyAgreement section in the Java Security Standard Algorithm Names Specification for information about standard algorithm names.
   * @param provider the name of the provider.
   * @return the new `KeyAgreement` object
   * @throws IllegalArgumentException if the `provider` is `null` or empty
   * @throws NoSuchAlgorithmException if a `KeyAgreementSpi` implementation for the specified algorithm is not available from the specified provider
   * @throws NoSuchProviderException if the specified provider is not registered in the security provider list
   * @throws NullPointerException if `algorithm` is `null`
   */
  public static KeyAgreement getInstance(String algorithm, String provider);

  /**
   * Returns a `KeyAgreement` object that implements the specified key agreement algorithm.
   * @param algorithm the standard name of the requested key agreement algorithm. See the KeyAgreement section in the Java Security Standard Algorithm Names Specification for information about standard algorithm names.
   * @param provider the provider.
   * @return the new `KeyAgreement` object
   * @throws IllegalArgumentException if the `provider` is `null`
   * @throws NoSuchAlgorithmException if a `KeyAgreementSpi` implementation for the specified algorithm is not available from the specified `Provider` object
   * @throws NullPointerException if `algorithm` is `null`
   */
  public static KeyAgreement getInstance(String algorithm, Provider provider);

  /**
   * Returns the provider of this `KeyAgreement` object.
   * @return the provider of this `KeyAgreement` object
   */
  public Provider getProvider();

  /**
   * Initializes this key agreement with the given key, which is required to contain all the algorithm parameters required for this key agreement.
   * @param key the party's private information. For example, in the case of the Diffie-Hellman key agreement, this would be the party's own Diffie-Hellman private key.
   * @throws InvalidKeyException if the given key is inappropriate for this key agreement, e.g., is of the wrong type or has an incompatible algorithm type.
   */
  public void init(Key key);

  /**
   * Initializes this key agreement with the given key and source of randomness.
   * @param key the party's private information. For example, in the case of the Diffie-Hellman key agreement, this would be the party's own Diffie-Hellman private key.
   * @param random the source of randomness
   * @throws InvalidKeyException if the given key is inappropriate for this key agreement, e.g., is of the wrong type or has an incompatible algorithm type.
   */
  public void init(Key key, SecureRandom random);

  /**
   * Initializes this key agreement with the given key and set of algorithm parameters.
   * @param key the party's private information. For example, in the case of the Diffie-Hellman key agreement, this would be the party's own Diffie-Hellman private key.
   * @param params the key agreement parameters
   * @throws InvalidKeyException if the given key is inappropriate for this key agreement, e.g., is of the wrong type or has an incompatible algorithm type.
   * @throws InvalidAlgorithmParameterException if the given parameters are inappropriate for this key agreement.
   */
  public void init(Key key, AlgorithmParameterSpec params);

  /**
   * Initializes this key agreement with the given key, set of algorithm parameters, and source of randomness.
   * @param key the party's private information. For example, in the case of the Diffie-Hellman key agreement, this would be the party's own Diffie-Hellman private key.
   * @param params the key agreement parameters
   * @param random the source of randomness
   * @throws InvalidKeyException if the given key is inappropriate for this key agreement, e.g., is of the wrong type or has an incompatible algorithm type.
   * @throws InvalidAlgorithmParameterException if the given parameters are inappropriate for this key agreement.
   */
  public void init(Key key, AlgorithmParameterSpec params, SecureRandom random);

  /**
   * Executes the next phase of this key agreement with the given key that was received from one of the other parties involved in this key agreement.
   * @param key the key for this phase. For example, in the case of Diffie-Hellman between 2 parties, this would be the other party's Diffie-Hellman public key.
   * @param lastPhase flag which indicates whether this is the last phase of this key agreement.
   * @return the (intermediate) key resulting from this phase, or `null` if this phase does not yield a key
   * @throws InvalidKeyException if the given key is inappropriate for this phase.
   * @throws IllegalStateException if this key agreement has not been initialized.
   */
  public Key doPhase(Key key, boolean lastPhase);

  /**
   * Generates the shared secret and returns it in a new buffer.
   * @return the new buffer with the shared secret
   * @throws IllegalStateException if this key agreement has not been initialized or if `doPhase` has not been called to supply the keys for all parties in the agreement
   */
  public byte[] generateSecret();

  /**
   * Generates the shared secret, and places it into the buffer `sharedSecret`, beginning at `offset` inclusive.
   * @param sharedSecret the buffer for the shared secret
   * @param offset the offset in `sharedSecret` where the shared secret will be stored
   * @return the number of bytes placed into `sharedSecret`
   * @throws IllegalStateException if this key agreement has not been initialized or if `doPhase` has not been called to supply the keys for all parties in the agreement
   * @throws ShortBufferException if the given output buffer is too small to hold the secret
   */
  public int generateSecret(byte[] sharedSecret, int offset);

  /**
   * Creates the shared secret and returns it as a `SecretKey` object of the specified algorithm.
   * @throws IllegalStateException if this key agreement has not been initialized or if `doPhase` has not been called to supply the keys for all parties in the agreement
   * @throws NoSuchAlgorithmException if the specified secret key algorithm is not supported
   * @throws InvalidKeyException if the shared secret key material cannot be used to generate a secret key of the specified algorithm (e.g., the key material is too short)
   */
  public SecretKey generateSecret(String algorithm);
}

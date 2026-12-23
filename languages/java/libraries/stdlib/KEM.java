import javax.crypto.KEM;

/**
 * This class provides the functionality of a Key Encapsulation Mechanism (KEM).
 */
public class KEM {

  /**
   * Returns a `KEM` object that implements the specified algorithm.
   * @param algorithm the name of the KEM algorithm. See the `KEM` section in the Java Security Standard Algorithm Names Specification for information about standard KEM algorithm names.
   * @return the new `KEM` object
   * @throws NoSuchAlgorithmException if no `Provider` supports a `KEM` implementation for the specified algorithm
   * @throws NullPointerException if `algorithm` is `null`
   */
  public static KEM getInstance(String algorithm);

  /**
   * Returns a `KEM` object that implements the specified algorithm from the specified security provider.
   * @param algorithm the name of the KEM algorithm. See the `KEM` section in the Java Security Standard Algorithm Names Specification for information about standard KEM algorithm names.
   * @param provider the provider. If `null`, this method is equivalent to `#getInstance(String)`.
   * @return the new `KEM` object
   * @throws NoSuchAlgorithmException if a `provider` is specified and it does not support the specified KEM algorithm, or if `provider` is `null` and there is no provider that supports a KEM implementation of the specified algorithm
   * @throws NullPointerException if `algorithm` is `null`
   */
  public static KEM getInstance(String algorithm, Provider provider);

  /**
   * Returns a `KEM` object that implements the specified algorithm from the specified security provider.
   * @param algorithm the name of the KEM algorithm. See the `KEM` section in the Java Security Standard Algorithm Names Specification for information about standard KEM algorithm names.
   * @param provider the provider. If `null`, this method is equivalent to `#getInstance(String)`.
   * @return the new `KEM` object
   * @throws NoSuchAlgorithmException if a `provider` is specified and it does not support the specified KEM algorithm, or if `provider` is `null` and there is no provider that supports a KEM implementation of the specified algorithm
   * @throws NoSuchProviderException if the specified provider is not registered in the security provider list
   * @throws NullPointerException if `algorithm` is `null`
   */
  public static KEM getInstance(String algorithm, String provider);

  /**
   * Creates a KEM encapsulator on the KEM sender side.
   * @param publicKey the receiver's public key, must not be `null`
   * @return the encapsulator for this key
   * @throws InvalidKeyException if `publicKey` is `null` or invalid
   * @throws UnsupportedOperationException if this method is not supported because an `AlgorithmParameterSpec` must be provided
   */
  public Encapsulator newEncapsulator(PublicKey publicKey);

  /**
   * Creates a KEM encapsulator on the KEM sender side.
   * @param publicKey the receiver's public key, must not be `null`
   * @param secureRandom the source of randomness for encapsulation. If {@code} null, a default one from the implementation will be used.
   * @return the encapsulator for this key
   * @throws InvalidKeyException if `publicKey` is `null` or invalid
   * @throws UnsupportedOperationException if this method is not supported because an `AlgorithmParameterSpec` must be provided
   */
  public Encapsulator newEncapsulator(PublicKey publicKey, SecureRandom secureRandom);

  /**
   * Creates a KEM encapsulator on the KEM sender side.
   * @param publicKey the receiver's public key, must not be `null`
   * @param spec the optional parameter, can be `null`
   * @param secureRandom the source of randomness for encapsulation. If {@code} null, a default one from the implementation will be used.
   * @return the encapsulator for this key
   * @throws InvalidAlgorithmParameterException if `spec` is invalid or one is required but `spec` is `null`
   * @throws InvalidKeyException if `publicKey` is `null` or invalid
   */
  public Encapsulator newEncapsulator(PublicKey publicKey, AlgorithmParameterSpec spec, SecureRandom secureRandom);

  /**
   * Creates a KEM decapsulator on the KEM receiver side.
   * @param privateKey the receiver's private key, must not be `null`
   * @return the decapsulator for this key
   * @throws InvalidKeyException if `privateKey` is `null` or invalid
   * @throws UnsupportedOperationException if this method is not supported because an `AlgorithmParameterSpec` must be provided
   */
  public Decapsulator newDecapsulator(PrivateKey privateKey);

  /**
   * Creates a KEM decapsulator on the KEM receiver side.
   * @param privateKey the receiver's private key, must not be `null`
   * @param spec the parameter, can be `null`
   * @return the decapsulator for this key
   * @throws InvalidAlgorithmParameterException if `spec` is invalid or one is required but `spec` is `null`
   * @throws InvalidKeyException if `privateKey` is `null` or invalid
   */
  public Decapsulator newDecapsulator(PrivateKey privateKey, AlgorithmParameterSpec spec);

  /**
   * Returns the name of the algorithm for this `KEM` object.
   * @return the name of the algorithm for this `KEM` object.
   */
  public String getAlgorithm();
}

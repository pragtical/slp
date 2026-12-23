import javax.crypto.KDF;

/**
 * This class provides the functionality of a Key Derivation Function (KDF), which is a cryptographic algorithm for deriving additional keys from input keying material (IKM) and (optionally) other data.
 */
public class KDF {

  /**
   * Returns the algorithm name of this `KDF` object.
   * @return the algorithm name of this `KDF` object
   */
  public String getAlgorithm();

  /**
   * Returns the name of the provider.
   * @return the name of the provider
   */
  public String getProviderName();

  /**
   * Returns the `KDFParameters` used with this `KDF` object.
   * @return the parameters used with this `KDF` object, or `null`
   */
  public KDFParameters getParameters();

  /**
   * Returns a `KDF` object that implements the specified algorithm.
   * @param algorithm the key derivation algorithm to use. See the `KDF` section in the Java Security Standard Algorithm Names Specification for information about standard KDF algorithm names.
   * @return a `KDF` object
   * @throws NoSuchAlgorithmException if no `Provider` supports a `KDF` implementation for the specified algorithm
   * @throws NullPointerException if `algorithm` is `null`
   */
  public static KDF getInstance(String algorithm);

  /**
   * Returns a `KDF` object that implements the specified algorithm from the specified security provider.
   * @param algorithm the key derivation algorithm to use. See the `KDF` section in the Java Security Standard Algorithm Names Specification for information about standard KDF algorithm names.
   * @param provider the provider to use for this key derivation
   * @return a `KDF` object
   * @throws NoSuchAlgorithmException if the specified provider does not support the specified `KDF` algorithm
   * @throws NoSuchProviderException if the specified provider is not registered in the security provider list
   * @throws NullPointerException if `algorithm` or `provider` is `null`
   */
  public static KDF getInstance(String algorithm, String provider);

  /**
   * Returns a `KDF` object that implements the specified algorithm from the specified security provider.
   * @param algorithm the key derivation algorithm to use. See the `KDF` section in the Java Security Standard Algorithm Names Specification for information about standard KDF algorithm names.
   * @param provider the provider to use for this key derivation
   * @return a `KDF` object
   * @throws NoSuchAlgorithmException if the specified provider does not support the specified `KDF` algorithm
   * @throws NullPointerException if `algorithm` or `provider` is `null`
   */
  public static KDF getInstance(String algorithm, Provider provider);

  /**
   * Returns a `KDF` object that implements the specified algorithm and is initialized with the specified parameters.
   * @param algorithm the key derivation algorithm to use. See the `KDF` section in the Java Security Standard Algorithm Names Specification for information about standard KDF algorithm names.
   * @param kdfParameters the `KDFParameters` used to configure the derivation algorithm or `null` if no parameters are provided
   * @return a `KDF` object
   * @throws NoSuchAlgorithmException if no `Provider` supports a `KDF` implementation for the specified algorithm
   * @throws InvalidAlgorithmParameterException if at least one `Provider` supports a `KDF` implementation for the specified algorithm but none of them support the specified parameters
   * @throws NullPointerException if `algorithm` is `null`
   */
  public static KDF getInstance(String algorithm, KDFParameters kdfParameters);

  /**
   * Returns a `KDF` object that implements the specified algorithm from the specified provider and is initialized with the specified parameters.
   * @param algorithm the key derivation algorithm to use. See the `KDF` section in the Java Security Standard Algorithm Names Specification for information about standard KDF algorithm names.
   * @param kdfParameters the `KDFParameters` used to configure the derivation algorithm or `null` if no parameters are provided
   * @param provider the provider to use for this key derivation
   * @return a `KDF` object
   * @throws NoSuchAlgorithmException if the specified provider does not support the specified `KDF` algorithm
   * @throws NoSuchProviderException if the specified provider is not registered in the security provider list
   * @throws InvalidAlgorithmParameterException if the specified provider supports the specified `KDF` algorithm but does not support the specified parameters
   * @throws NullPointerException if `algorithm` or `provider` is `null`
   */
  public static KDF getInstance(String algorithm, KDFParameters kdfParameters, String provider);

  /**
   * Returns a `KDF` object that implements the specified algorithm from the specified provider and is initialized with the specified parameters.
   * @param algorithm the key derivation algorithm to use. See the `KDF` section in the Java Security Standard Algorithm Names Specification for information about standard KDF algorithm names.
   * @param kdfParameters the `KDFParameters` used to configure the derivation algorithm or `null` if no parameters are provided
   * @param provider the provider to use for this key derivation
   * @return a `KDF` object
   * @throws NoSuchAlgorithmException if the specified provider does not support the specified `KDF` algorithm
   * @throws InvalidAlgorithmParameterException if the specified provider supports the specified `KDF` algorithm but does not support the specified parameters
   * @throws NullPointerException if `algorithm` or `provider` is `null`
   */
  public static KDF getInstance(String algorithm, KDFParameters kdfParameters, Provider provider);

  /**
   * Derives a key, returned as a `SecretKey` object.
   * @param alg the algorithm of the resultant `SecretKey` object. See the SecretKey Algorithms section in the Java Security Standard Algorithm Names Specification for information about standard secret key algorithm names.
   * @param derivationSpec the object describing the inputs to the derivation function
   * @return the derived key
   * @throws InvalidAlgorithmParameterException if the information contained within the `derivationSpec` is invalid or if the combination of `alg` and the `derivationSpec` results in something invalid
   * @throws NoSuchAlgorithmException if `alg` is empty or invalid
   * @throws NullPointerException if `alg` or `derivationSpec` is null
   */
  public SecretKey deriveKey(String alg, AlgorithmParameterSpec derivationSpec);

  /**
   * Derives a key, returns raw data as a byte array.
   * @param derivationSpec the object describing the inputs to the derivation function
   * @return the derived key in its raw bytes
   * @throws InvalidAlgorithmParameterException if the information contained within the `derivationSpec` is invalid
   * @throws UnsupportedOperationException if the derived keying material is not extractable
   * @throws NullPointerException if `derivationSpec` is null
   */
  public byte[] deriveData(AlgorithmParameterSpec derivationSpec);
}

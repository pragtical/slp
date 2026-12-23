import java.security.SecureRandom;

/**
 * This class provides a cryptographically strong random number generator (RNG).
 */
public class SecureRandom extends Random {

  /**
   * Constructs a secure random number generator (RNG) implementing the default random number algorithm.
   */
  public SecureRandom();

  /**
   * Constructs a secure random number generator (RNG) implementing the default random number algorithm.
   * @param seed the seed.
   * @throws NullPointerException if `seed` is `null`
   */
  public SecureRandom(byte[] seed);

  /**
   * Returns a `SecureRandom` object that implements the specified Random Number Generator (RNG) algorithm.
   * @param algorithm the name of the RNG algorithm. See the `SecureRandom` section in the Java Security Standard Algorithm Names Specification for information about standard RNG algorithm names.
   * @return the new `SecureRandom` object
   * @throws NoSuchAlgorithmException if no `Provider` supports a `SecureRandomSpi` implementation for the specified algorithm
   * @throws NullPointerException if `algorithm` is `null`
   */
  public static SecureRandom getInstance(String algorithm);

  /**
   * Returns a `SecureRandom` object that implements the specified Random Number Generator (RNG) algorithm.
   * @param algorithm the name of the RNG algorithm. See the `SecureRandom` section in the Java Security Standard Algorithm Names Specification for information about standard RNG algorithm names.
   * @param provider the name of the provider.
   * @return the new `SecureRandom` object
   * @throws IllegalArgumentException if the provider name is `null` or empty
   * @throws NoSuchAlgorithmException if a `SecureRandomSpi` implementation for the specified algorithm is not available from the specified provider
   * @throws NoSuchProviderException if the specified provider is not registered in the security provider list
   * @throws NullPointerException if `algorithm` is `null`
   */
  public static SecureRandom getInstance(String algorithm, String provider);

  /**
   * Returns a `SecureRandom` object that implements the specified Random Number Generator (RNG) algorithm.
   * @param algorithm the name of the RNG algorithm. See the `SecureRandom` section in the Java Security Standard Algorithm Names Specification for information about standard RNG algorithm names.
   * @param provider the provider.
   * @return the new `SecureRandom` object
   * @throws IllegalArgumentException if the specified provider is `null`
   * @throws NoSuchAlgorithmException if a `SecureRandomSpi` implementation for the specified algorithm is not available from the specified `Provider` object
   * @throws NullPointerException if `algorithm` is `null`
   */
  public static SecureRandom getInstance(String algorithm, Provider provider);

  /**
   * Returns a `SecureRandom` object that implements the specified Random Number Generator (RNG) algorithm and supports the specified `SecureRandomParameters` request.
   * @param algorithm the name of the RNG algorithm. See the `SecureRandom` section in the Java Security Standard Algorithm Names Specification for information about standard RNG algorithm names.
   * @param params the `SecureRandomParameters` the newly created `SecureRandom` object must support.
   * @return the new `SecureRandom` object
   * @throws IllegalArgumentException if the specified params is `null`
   * @throws NoSuchAlgorithmException if no Provider supports a `SecureRandomSpi` implementation for the specified algorithm and parameters
   * @throws NullPointerException if `algorithm` is `null`
   */
  public static SecureRandom getInstance(String algorithm, SecureRandomParameters params);

  /**
   * Returns a `SecureRandom` object that implements the specified Random Number Generator (RNG) algorithm and supports the specified `SecureRandomParameters` request.
   * @param algorithm the name of the RNG algorithm. See the `SecureRandom` section in the Java Security Standard Algorithm Names Specification for information about standard RNG algorithm names.
   * @param params the `SecureRandomParameters` the newly created `SecureRandom` object must support.
   * @param provider the name of the provider.
   * @return the new `SecureRandom` object
   * @throws IllegalArgumentException if the provider name is `null` or empty, or params is `null`
   * @throws NoSuchAlgorithmException if the specified provider does not support a `SecureRandomSpi` implementation for the specified algorithm and parameters
   * @throws NoSuchProviderException if the specified provider is not registered in the security provider list
   * @throws NullPointerException if `algorithm` is `null`
   */
  public static SecureRandom getInstance(String algorithm, SecureRandomParameters params, String provider);

  /**
   * Returns a `SecureRandom` object that implements the specified Random Number Generator (RNG) algorithm and supports the specified `SecureRandomParameters` request.
   * @param algorithm the name of the RNG algorithm. See the `SecureRandom` section in the Java Security Standard Algorithm Names Specification for information about standard RNG algorithm names.
   * @param params the `SecureRandomParameters` the newly created `SecureRandom` object must support.
   * @param provider the provider.
   * @return the new `SecureRandom` object
   * @throws IllegalArgumentException if the specified provider or params is `null`
   * @throws NoSuchAlgorithmException if the specified provider does not support a `SecureRandomSpi` implementation for the specified algorithm and parameters
   * @throws NullPointerException if `algorithm` is `null`
   */
  public static SecureRandom getInstance(String algorithm, SecureRandomParameters params, Provider provider);

  /**
   * Returns the provider of this `SecureRandom` object.
   * @return the provider of this `SecureRandom` object.
   */
  public Provider getProvider();

  /**
   * Returns the name of the algorithm implemented by this `SecureRandom` object.
   * @return the name of the algorithm or `unknown` if the algorithm name cannot be determined.
   */
  public String getAlgorithm();

  /**
   * Returns a Human-readable string representation of this `SecureRandom`.
   * @return the string representation
   */
  public String toString();

  /**
   * Returns the effective `SecureRandomParameters` for this `SecureRandom` instance.
   * @return the effective `SecureRandomParameters` parameters, or `null` if no parameters were used.
   */
  public SecureRandomParameters getParameters();

  /**
   * Reseeds this random object with the given seed.
   * @param seed the seed.
   * @throws NullPointerException if `seed` is `null`
   */
  public void setSeed(byte[] seed);

  /**
   * Reseeds this random object, using the eight bytes contained in the given `long seed`.
   * @param seed the seed.
   */
  public void setSeed(long seed);

  /**
   * Generates a user-specified number of random bytes.
   * @param bytes the array to be filled in with random bytes.
   * @throws NullPointerException if `bytes` is `null`
   */
  public void nextBytes(byte[] bytes);

  /**
   * Generates a user-specified number of random bytes with additional parameters.
   * @param bytes the array to be filled in with random bytes
   * @param params additional parameters
   * @throws NullPointerException if `bytes` is `null`
   * @throws UnsupportedOperationException if the underlying provider implementation has not overridden this method
   * @throws IllegalArgumentException if `params` is `null`, illegal or unsupported by this `SecureRandom`
   */
  public void nextBytes(byte[] bytes, SecureRandomParameters params);

  /**
   * Returns the next pseudorandom, uniformly distributed `long` value from this random number generator's sequence.
   * @return the next pseudorandom, uniformly distributed `long` value from this random number generator's sequence
   */
  public long nextLong();

  /**
   * Returns the given number of seed bytes, computed using the seed generation algorithm that this class uses to seed itself.
   * @param numBytes the number of seed bytes to generate.
   * @throws IllegalArgumentException if `numBytes` is negative
   * @return the seed bytes.
   */
  public static byte[] getSeed(int numBytes);

  /**
   * Returns the given number of seed bytes, computed using the seed generation algorithm that this class uses to seed itself.
   * @param numBytes the number of seed bytes to generate.
   * @throws IllegalArgumentException if `numBytes` is negative
   * @return the seed bytes.
   */
  public byte[] generateSeed(int numBytes);

  /**
   * Returns a `SecureRandom` object that was selected by using the algorithms/providers specified in the `securerandom.strongAlgorithms` `Security` property.
   * @return a strong `SecureRandom` implementation as indicated by the `securerandom.strongAlgorithms` Security property
   * @throws NoSuchAlgorithmException if no algorithm is available
   */
  public static SecureRandom getInstanceStrong();

  /**
   * Reseeds this `SecureRandom` with entropy input read from its entropy source.
   * @throws UnsupportedOperationException if the underlying provider implementation has not overridden this method.
   */
  public void reseed();

  /**
   * Reseeds this `SecureRandom` with entropy input read from its entropy source with additional parameters.
   * @param params extra parameters
   * @throws UnsupportedOperationException if the underlying provider implementation has not overridden this method.
   * @throws IllegalArgumentException if `params` is `null`, illegal or unsupported by this `SecureRandom`
   */
  public void reseed(SecureRandomParameters params);
}

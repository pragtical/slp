import javax.crypto.spec.DHGenParameterSpec;

/**
 * This class specifies the set of parameters used for generating Diffie-Hellman (system) parameters for use in Diffie-Hellman key agreement.
 */
public class DHGenParameterSpec extends AlgorithmParameterSpec {

  /**
   * Constructs a parameter set for the generation of Diffie-Hellman (system) parameters.
   * @param primeSize the size (in bits) of the prime modulus.
   * @param exponentSize the size (in bits) of the random exponent.
   */
  public DHGenParameterSpec(int primeSize, int exponentSize);

  /**
   * Returns the size in bits of the prime modulus.
   * @return the size in bits of the prime modulus
   */
  public int getPrimeSize();

  /**
   * Returns the size in bits of the random exponent (private value).
   * @return the size in bits of the random exponent (private value)
   */
  public int getExponentSize();
}

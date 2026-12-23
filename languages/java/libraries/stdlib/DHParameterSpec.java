import javax.crypto.spec.DHParameterSpec;

/**
 * This class specifies the set of parameters used with the Diffie-Hellman algorithm, as specified in PKCS #3: Diffie-Hellman Key-Agreement Standard.
 */
public class DHParameterSpec extends AlgorithmParameterSpec {

  /**
   * Constructs a parameter set for Diffie-Hellman, using a prime modulus `p` and a base generator `g`.
   * @param p the prime modulus
   * @param g the base generator
   */
  public DHParameterSpec(BigInteger p, BigInteger g);

  /**
   * Constructs a parameter set for Diffie-Hellman, using a prime modulus `p`, a base generator `g`, and the size in bits, `l`, of the random exponent (private value).
   * @param p the prime modulus
   * @param g the base generator
   * @param l the size in bits of the random exponent (private value)
   */
  public DHParameterSpec(BigInteger p, BigInteger g, int l);

  /**
   * Returns the prime modulus `p`.
   * @return the prime modulus `p`
   */
  public BigInteger getP();

  /**
   * Returns the base generator `g`.
   * @return the base generator `g`
   */
  public BigInteger getG();

  /**
   * Returns the size in bits, `l`, of the random exponent (private value).
   * @return the size in bits, `l`, of the random exponent (private value), or 0 if this size has not been set
   */
  public int getL();
}

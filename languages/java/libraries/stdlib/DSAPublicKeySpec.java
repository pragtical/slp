import java.security.spec.DSAPublicKeySpec;

/**
 * This class specifies a DSA public key with its associated parameters.
 */
public class DSAPublicKeySpec extends KeySpec {

  /**
   * Creates a new DSAPublicKeySpec with the specified parameter values.
   * @param y the public key.
   * @param p the prime.
   * @param q the sub-prime.
   * @param g the base.
   */
  public DSAPublicKeySpec(BigInteger y, BigInteger p, BigInteger q, BigInteger g);

  /**
   * Returns the public key `y`.
   * @return the public key `y`.
   */
  public BigInteger getY();

  /**
   * Returns the prime `p`.
   * @return the prime `p`.
   */
  public BigInteger getP();

  /**
   * Returns the sub-prime `q`.
   * @return the sub-prime `q`.
   */
  public BigInteger getQ();

  /**
   * Returns the base `g`.
   * @return the base `g`.
   */
  public BigInteger getG();
}

import java.security.spec.DSAPrivateKeySpec;

/**
 * This class specifies a DSA private key with its associated parameters.
 */
public class DSAPrivateKeySpec extends KeySpec {

  /**
   * Creates a new DSAPrivateKeySpec with the specified parameter values.
   * @param x the private key.
   * @param p the prime.
   * @param q the sub-prime.
   * @param g the base.
   */
  public DSAPrivateKeySpec(BigInteger x, BigInteger p, BigInteger q, BigInteger g);

  /**
   * Returns the private key `x`.
   * @return the private key `x`.
   */
  public BigInteger getX();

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

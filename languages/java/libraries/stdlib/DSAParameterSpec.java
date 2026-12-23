import java.security.spec.DSAParameterSpec;

/**
 * This class specifies the set of parameters used with the DSA algorithm.
 */
public class DSAParameterSpec extends AlgorithmParameterSpec, DSAParams {

  /**
   * Creates a new DSAParameterSpec with the specified parameter values.
   * @param p the prime.
   * @param q the sub-prime.
   * @param g the base.
   */
  public DSAParameterSpec(BigInteger p, BigInteger q, BigInteger g);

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

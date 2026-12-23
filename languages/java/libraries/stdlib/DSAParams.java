import java.security.interfaces.DSAParams;

/**
 * Interface to a DSA-specific set of key parameters, which defines a DSA key family.
 */
public interface DSAParams extends AlgorithmParameterSpec {

  /**
   * Returns the prime, `p`.
   * @return the prime, `p`.
   */
  public BigInteger getP();

  /**
   * Returns the subprime, `q`.
   * @return the subprime, `q`.
   */
  public BigInteger getQ();

  /**
   * Returns the base, `g`.
   * @return the base, `g`.
   */
  public BigInteger getG();
}

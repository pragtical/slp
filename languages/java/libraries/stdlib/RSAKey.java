import java.security.interfaces.RSAKey;

/**
 * The interface to a public or private key in PKCS#1 v2.2 standard, such as those for RSA, or RSASSA-PSS algorithms.
 */
public interface RSAKey {

  /**
   * Returns the modulus.
   * @return the modulus
   */
  public BigInteger getModulus();

  /**
   * Returns the parameters associated with this key.
   * @return the associated parameters, may be null
   */
  public AlgorithmParameterSpec getParams();
}

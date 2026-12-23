import java.security.interfaces.DSAPrivateKey;

/**
 * The standard interface to a DSA private key.
 */
public interface DSAPrivateKey extends DSAKey, PrivateKey {

  /**
   * The class fingerprint that is set to indicate serialization compatibility with a previous version of the class.
   */
  public static final long serialVersionUID;

  /**
   * Returns the value of the private key, `x`.
   * @return the value of the private key, `x`.
   */
  public BigInteger getX();

  /**
   * {@inheritDoc java.security.AsymmetricKey}
   * @return {@inheritDoc java.security.AsymmetricKey}
   */
  public DSAParams getParams();
}

import java.security.interfaces.DSAPublicKey;

/**
 * The interface to a DSA public key.
 */
public interface DSAPublicKey extends DSAKey, PublicKey {

  /**
   * The class fingerprint that is set to indicate serialization compatibility with a previous version of the class.
   */
  public static final long serialVersionUID;

  /**
   * Returns the value of the public key, `y`.
   * @return the value of the public key, `y`.
   */
  public BigInteger getY();

  /**
   * {@inheritDoc java.security.AsymmetricKey}
   * @return {@inheritDoc java.security.AsymmetricKey}
   */
  public DSAParams getParams();
}

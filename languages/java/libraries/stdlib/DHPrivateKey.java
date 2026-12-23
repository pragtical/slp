import javax.crypto.interfaces.DHPrivateKey;

/**
 * The interface to a Diffie-Hellman private key.
 */
public interface DHPrivateKey extends DHKey, PrivateKey {

  /**
   * The class fingerprint that is set to indicate serialization compatibility since J2SE 1.4.
   */
  public static final long serialVersionUID;

  /**
   * Returns the private value, `x`.
   * @return the private value, `x`
   */
  public BigInteger getX();

  /**
   * {@inheritDoc java.security.AsymmetricKey}
   * @return {@inheritDoc java.security.AsymmetricKey}
   */
  public DHParameterSpec getParams();
}

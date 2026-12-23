import javax.crypto.interfaces.DHPublicKey;

/**
 * The interface to a Diffie-Hellman public key.
 */
public interface DHPublicKey extends DHKey, PublicKey {

  /**
   * The class fingerprint that is set to indicate serialization compatibility since J2SE 1.4.
   */
  public static final long serialVersionUID;

  /**
   * Returns the public value, `y`.
   * @return the public value, `y`
   */
  public BigInteger getY();

  /**
   * {@inheritDoc java.security.AsymmetricKey}
   * @return {@inheritDoc java.security.AsymmetricKey}
   */
  public DHParameterSpec getParams();
}

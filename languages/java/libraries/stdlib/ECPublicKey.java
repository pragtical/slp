import java.security.interfaces.ECPublicKey;

/**
 * The interface to an elliptic curve (EC) public key.
 */
public interface ECPublicKey extends PublicKey, ECKey {

  /**
   * The class fingerprint that is set to indicate serialization compatibility.
   */
  public static final long serialVersionUID;

  /**
   * Returns the public point W.
   * @return the public point W.
   */
  public ECPoint getW();

  /**
   * {@inheritDoc java.security.AsymmetricKey}
   * @return {@inheritDoc java.security.AsymmetricKey}
   */
  public ECParameterSpec getParams();
}

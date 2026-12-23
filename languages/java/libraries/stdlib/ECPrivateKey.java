import java.security.interfaces.ECPrivateKey;

/**
 * The interface to an elliptic curve (EC) private key.
 */
public interface ECPrivateKey extends PrivateKey, ECKey {

  /**
   * The class fingerprint that is set to indicate serialization compatibility.
   */
  public static final long serialVersionUID;

  /**
   * Returns the private value S.
   * @return the private value S.
   */
  public BigInteger getS();

  /**
   * {@inheritDoc java.security.AsymmetricKey}
   * @return {@inheritDoc java.security.AsymmetricKey}
   */
  public ECParameterSpec getParams();
}

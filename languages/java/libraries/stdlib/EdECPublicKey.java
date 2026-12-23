import java.security.interfaces.EdECPublicKey;

/**
 * An interface for an elliptic curve public key as defined by RFC 8032: Edwards-Curve Digital Signature Algorithm (EdDSA).
 */
public interface EdECPublicKey extends EdECKey, PublicKey {

  /**
   * Get the point representing the public key.
   * @return the `EdECPoint` representing the public key.
   */
  public EdECPoint getPoint();

  /**
   * {@inheritDoc java.security.AsymmetricKey}
   * @return {@inheritDoc java.security.AsymmetricKey}
   */
  public NamedParameterSpec getParams();
}

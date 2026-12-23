import java.security.interfaces.XECPublicKey;

/**
 * An interface for an elliptic curve public key as defined by RFC 7748.
 */
public interface XECPublicKey extends XECKey, PublicKey {

  /**
   * Get the u coordinate of the point.
   * @return the u-coordinate, represented using a BigInteger which may hold any value
   */
  public BigInteger getU();

  /**
   * {@inheritDoc java.security.AsymmetricKey}
   * @return {@inheritDoc java.security.AsymmetricKey}
   */
  public AlgorithmParameterSpec getParams();
}

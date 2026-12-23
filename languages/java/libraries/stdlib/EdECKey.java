import java.security.interfaces.EdECKey;

/**
 * An interface for an elliptic curve public/private key as defined by RFC 8032: Edwards-Curve Digital Signature Algorithm (EdDSA).
 */
public interface EdECKey {

  /**
   * Returns the algorithm parameters associated with the key.
   * @return the associated algorithm parameters.
   */
  public NamedParameterSpec getParams();
}

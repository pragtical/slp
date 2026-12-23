import java.security.interfaces.XECKey;

/**
 * An interface for an elliptic curve public/private key as defined by RFC 7748.
 */
public interface XECKey {

  /**
   * Returns the algorithm parameters associated with the key.
   * @return the associated algorithm parameters
   */
  public AlgorithmParameterSpec getParams();
}

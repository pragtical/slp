import java.security.AsymmetricKey;

/**
 * An asymmetric key, which can be either a public key or a private key.
 */
public interface AsymmetricKey extends Key, BinaryEncodable {

  /**
   * Returns the parameters associated with this key.
   * @return the associated parameters, may be `null`
   */
  public AlgorithmParameterSpec getParams();
}

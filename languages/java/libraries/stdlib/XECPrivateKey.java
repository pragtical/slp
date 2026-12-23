import java.security.interfaces.XECPrivateKey;

/**
 * An interface for an elliptic curve private key as defined by RFC 7748.
 */
public interface XECPrivateKey extends XECKey, PrivateKey {

  /**
   * Get the scalar value encoded as an unpruned byte array.
   * @return the unpruned encoded scalar value, or an empty Optional if the scalar cannot be extracted (e.g. if the provider is a hardware token and the private key is not allowed to leave the crypto boundary).
   */
  public Optional<byte[]> getScalar();

  /**
   * {@inheritDoc java.security.AsymmetricKey}
   * @return {@inheritDoc java.security.AsymmetricKey}
   */
  public AlgorithmParameterSpec getParams();
}

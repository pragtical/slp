import java.security.interfaces.EdECPrivateKey;

/**
 * An interface for an elliptic curve private key as defined by RFC 8032: Edwards-Curve Digital Signature Algorithm (EdDSA).
 */
public interface EdECPrivateKey extends EdECKey, PrivateKey {

  /**
   * Get a copy of the byte array representing the private key.
   * @return an `Optional` containing the private key byte array. If the key is not available, then an empty `Optional`.
   */
  public Optional<byte[]> getBytes();

  /**
   * {@inheritDoc java.security.AsymmetricKey}
   * @return {@inheritDoc java.security.AsymmetricKey}
   */
  public NamedParameterSpec getParams();
}

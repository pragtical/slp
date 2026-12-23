import java.security.interfaces.RSAPublicKey;

/**
 * The interface to an RSA public key.
 */
public interface RSAPublicKey extends PublicKey, RSAKey {

  /**
   * The type fingerprint that is set to indicate serialization compatibility with a previous version of the type.
   */
  public static final long serialVersionUID;

  /**
   * Returns the public exponent.
   * @return the public exponent
   */
  public BigInteger getPublicExponent();

  /**
   * {@inheritDoc java.security.AsymmetricKey}
   * @return {@inheritDoc java.security.AsymmetricKey}
   */
  public AlgorithmParameterSpec getParams();
}

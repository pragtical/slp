import java.security.interfaces.RSAPrivateKey;

/**
 * The interface to an RSA private key.
 */
public interface RSAPrivateKey extends PrivateKey, RSAKey {

  /**
   * The type fingerprint that is set to indicate serialization compatibility with a previous version of the type.
   */
  public static final long serialVersionUID;

  /**
   * Returns the private exponent.
   * @return the private exponent
   */
  public BigInteger getPrivateExponent();

  /**
   * {@inheritDoc java.security.AsymmetricKey}
   * @return {@inheritDoc java.security.AsymmetricKey}
   */
  public AlgorithmParameterSpec getParams();
}

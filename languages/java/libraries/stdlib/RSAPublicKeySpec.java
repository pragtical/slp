import java.security.spec.RSAPublicKeySpec;

/**
 * This class specifies an RSA public key.
 */
public class RSAPublicKeySpec extends KeySpec {

  /**
   * Creates a new RSAPublicKeySpec.
   * @param modulus the modulus
   * @param publicExponent the public exponent
   */
  public RSAPublicKeySpec(BigInteger modulus, BigInteger publicExponent);

  /**
   * Creates a new RSAPublicKeySpec with additional key parameters.
   * @param modulus the modulus
   * @param publicExponent the public exponent
   * @param params the parameters associated with this key, may be null
   */
  public RSAPublicKeySpec(BigInteger modulus, BigInteger publicExponent, AlgorithmParameterSpec params);

  /**
   * Returns the modulus.
   * @return the modulus
   */
  public BigInteger getModulus();

  /**
   * Returns the public exponent.
   * @return the public exponent
   */
  public BigInteger getPublicExponent();

  /**
   * Returns the parameters associated with this key, may be null if not present.
   * @return the parameters associated with this key
   */
  public AlgorithmParameterSpec getParams();
}

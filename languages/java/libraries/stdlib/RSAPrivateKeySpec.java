import java.security.spec.RSAPrivateKeySpec;

/**
 * This class specifies an RSA private key.
 */
public class RSAPrivateKeySpec extends KeySpec {

  /**
   * Creates a new RSAPrivateKeySpec.
   * @param modulus the modulus
   * @param privateExponent the private exponent
   */
  public RSAPrivateKeySpec(BigInteger modulus, BigInteger privateExponent);

  /**
   * Creates a new RSAPrivateKeySpec with additional key parameters.
   * @param modulus the modulus
   * @param privateExponent the private exponent
   * @param params the parameters associated with this key, may be null
   */
  public RSAPrivateKeySpec(BigInteger modulus, BigInteger privateExponent, AlgorithmParameterSpec params);

  /**
   * Returns the modulus.
   * @return the modulus
   */
  public BigInteger getModulus();

  /**
   * Returns the private exponent.
   * @return the private exponent
   */
  public BigInteger getPrivateExponent();

  /**
   * Returns the parameters associated with this key, may be null if not present.
   * @return the parameters associated with this key
   */
  public AlgorithmParameterSpec getParams();
}

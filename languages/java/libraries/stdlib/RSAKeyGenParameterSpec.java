import java.security.spec.RSAKeyGenParameterSpec;

/**
 * This class specifies the set of parameters used to generate an RSA key pair.
 */
public class RSAKeyGenParameterSpec extends AlgorithmParameterSpec {

  /**
   * The public-exponent value F0 = 3.
   */
  public static final BigInteger F0;

  /**
   * The public exponent-value F4 = 65537.
   */
  public static final BigInteger F4;

  /**
   * Constructs a new `RSAKeyGenParameterSpec` object from the given keysize, public-exponent value, and null key parameters.
   * @param keysize the modulus size (specified in number of bits)
   * @param publicExponent the public exponent
   */
  public RSAKeyGenParameterSpec(int keysize, BigInteger publicExponent);

  /**
   * Constructs a new `RSAKeyGenParameterSpec` object from the given keysize, public-exponent value, and key parameters.
   * @param keysize the modulus size (specified in number of bits)
   * @param publicExponent the public exponent
   * @param keyParams the key parameters, may be null
   */
  public RSAKeyGenParameterSpec(int keysize, BigInteger publicExponent, AlgorithmParameterSpec keyParams);

  /**
   * Returns the keysize.
   * @return the keysize.
   */
  public int getKeysize();

  /**
   * Returns the public-exponent value.
   * @return the public-exponent value.
   */
  public BigInteger getPublicExponent();

  /**
   * Returns the parameters to be associated with key.
   * @return the associated parameters, may be null if not present
   */
  public AlgorithmParameterSpec getKeyParams();
}

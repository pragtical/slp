import java.security.spec.XECPrivateKeySpec;

/**
 * A class representing elliptic curve private keys as defined in RFC 7748, including the curve and other algorithm parameters.
 */
public class XECPrivateKeySpec extends KeySpec {

  /**
   * Construct a private key spec using the supplied parameters and encoded scalar value.
   * @param params the algorithm parameters
   * @param scalar the unpruned encoded scalar value. This array is copied to protect against subsequent modification.
   * @throws NullPointerException if `params` or `scalar` is null.
   */
  public XECPrivateKeySpec(AlgorithmParameterSpec params, byte[] scalar);

  /**
   * Get the algorithm parameters that define the curve and other settings.
   * @return the algorithm parameters
   */
  public AlgorithmParameterSpec getParams();

  /**
   * Get the scalar value encoded as an unpruned byte array.
   * @return the unpruned encoded scalar value
   */
  public byte[] getScalar();
}

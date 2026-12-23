import java.security.spec.XECPublicKeySpec;

/**
 * A class representing elliptic curve public keys as defined in RFC 7748, including the curve and other algorithm parameters.
 */
public class XECPublicKeySpec extends KeySpec {

  /**
   * Construct a public key spec using the supplied parameters and u coordinate.
   * @param params the algorithm parameters
   * @param u the u-coordinate of the point, represented using a BigInteger which may hold any value
   * @throws NullPointerException if `params` or `u` is null.
   */
  public XECPublicKeySpec(AlgorithmParameterSpec params, BigInteger u);

  /**
   * Get the algorithm parameters that define the curve and other settings.
   * @return the parameters
   */
  public AlgorithmParameterSpec getParams();

  /**
   * Get the u coordinate of the point.
   * @return the u-coordinate, represented using a BigInteger which may hold any value
   */
  public BigInteger getU();
}

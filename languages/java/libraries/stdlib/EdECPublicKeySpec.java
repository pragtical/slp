import java.security.spec.EdECPublicKeySpec;

/**
 * A class representing elliptic curve public keys as defined in RFC 8032: Edwards-Curve Digital Signature Algorithm (EdDSA), including the curve and other algorithm parameters.
 */
public class EdECPublicKeySpec extends KeySpec {

  /**
   * Construct a public key spec using the supplied parameters and point.
   * @param params the algorithm parameters.
   * @param point the point representing the public key.
   * @throws NullPointerException if `params` or `point` is null.
   */
  public EdECPublicKeySpec(NamedParameterSpec params, EdECPoint point);

  /**
   * Get the algorithm parameters that define the curve and other settings.
   * @return the parameters.
   */
  public NamedParameterSpec getParams();

  /**
   * Get the point representing the public key.
   * @return the `EdECPoint` representing the public key.
   */
  public EdECPoint getPoint();
}

import java.security.spec.ECPublicKeySpec;

/**
 * This immutable class specifies an elliptic curve public key with its associated parameters.
 */
public class ECPublicKeySpec extends KeySpec {

  /**
   * Creates a new ECPublicKeySpec with the specified parameter values.
   * @param w the public point.
   * @param params the associated elliptic curve domain parameters.
   * @throws NullPointerException if `w` or `params` is null.
   * @throws IllegalArgumentException if `w` is point at infinity, i.e. ECPoint.POINT_INFINITY
   */
  public ECPublicKeySpec(ECPoint w, ECParameterSpec params);

  /**
   * Returns the public point W.
   * @return the public point W.
   */
  public ECPoint getW();

  /**
   * Returns the associated elliptic curve domain parameters.
   * @return the EC domain parameters.
   */
  public ECParameterSpec getParams();
}

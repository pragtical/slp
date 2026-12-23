import java.security.spec.ECPrivateKeySpec;

/**
 * This immutable class specifies an elliptic curve private key with its associated parameters.
 */
public class ECPrivateKeySpec extends KeySpec {

  /**
   * Creates a new ECPrivateKeySpec with the specified parameter values.
   * @param s the private value.
   * @param params the associated elliptic curve domain parameters.
   * @throws NullPointerException if `s` or `params` is null.
   */
  public ECPrivateKeySpec(BigInteger s, ECParameterSpec params);

  /**
   * Returns the private value S.
   * @return the private value S.
   */
  public BigInteger getS();

  /**
   * Returns the associated elliptic curve domain parameters.
   * @return the EC domain parameters.
   */
  public ECParameterSpec getParams();
}

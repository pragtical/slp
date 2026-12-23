import java.security.spec.ECParameterSpec;

/**
 * This immutable class specifies the set of domain parameters used with elliptic curve cryptography (ECC).
 */
public class ECParameterSpec extends AlgorithmParameterSpec {

  /**
   * Creates elliptic curve domain parameters based on the specified values.
   * @param curve the elliptic curve which this parameter defines.
   * @param g the generator which is also known as the base point.
   * @param n the order of the generator `g`.
   * @param h the cofactor.
   * @throws NullPointerException if `curve`, `g`, or `n` is null.
   * @throws IllegalArgumentException if `n` or `h` is not positive.
   */
  public ECParameterSpec(EllipticCurve curve, ECPoint g, BigInteger n, int h);

  /**
   * Returns the elliptic curve that this parameter defines.
   * @return the elliptic curve that this parameter defines.
   */
  public EllipticCurve getCurve();

  /**
   * Returns the generator which is also known as the base point.
   * @return the generator which is also known as the base point.
   */
  public ECPoint getGenerator();

  /**
   * Returns the order of the generator.
   * @return the order of the generator.
   */
  public BigInteger getOrder();

  /**
   * Returns the cofactor.
   * @return the cofactor.
   */
  public int getCofactor();
}

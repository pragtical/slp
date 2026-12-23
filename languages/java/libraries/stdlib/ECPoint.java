import java.security.spec.ECPoint;

/**
 * This immutable class represents a point on an elliptic curve (EC) in affine coordinates.
 */
public class ECPoint {

  /**
   * This defines the point at infinity.
   */
  public static final ECPoint POINT_INFINITY;

  /**
   * Creates an ECPoint from the specified affine x-coordinate `x` and affine y-coordinate `y`.
   * @param x the affine x-coordinate.
   * @param y the affine y-coordinate.
   * @throws NullPointerException if `x` or `y` is null.
   */
  public ECPoint(BigInteger x, BigInteger y);

  /**
   * Returns the affine x-coordinate `x`.
   * @return the affine x-coordinate.
   */
  public BigInteger getAffineX();

  /**
   * Returns the affine y-coordinate `y`.
   * @return the affine y-coordinate.
   */
  public BigInteger getAffineY();

  /**
   * Compares this elliptic curve point for equality with the specified object.
   * @param obj the object to be compared.
   * @return true if `obj` is an instance of ECPoint and the affine coordinates match, false otherwise.
   */
  public boolean equals(Object obj);

  /**
   * Returns the hash code value for this elliptic curve point.
   */
  public int hashCode();
}

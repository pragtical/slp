import java.security.spec.EdECPoint;

/**
 * An elliptic curve point used to specify keys as defined by RFC 8032: Edwards-Curve Digital Signature Algorithm (EdDSA).
 */
public class EdECPoint {

  /**
   * Construct an EdECPoint.
   * @param xOdd whether the x-coordinate is odd.
   * @param y the y-coordinate, represented using a `BigInteger`.
   * @throws NullPointerException if `y` is null.
   */
  public EdECPoint(boolean xOdd, BigInteger y);

  /**
   * Get whether the x-coordinate of the point is odd.
   * @return a boolean indicating whether the x-coordinate is odd.
   */
  public boolean isXOdd();

  /**
   * Get the y-coordinate of the point.
   * @return the y-coordinate, represented using a `BigInteger`.
   */
  public BigInteger getY();
}

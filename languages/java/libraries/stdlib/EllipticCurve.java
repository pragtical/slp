import java.security.spec.EllipticCurve;

/**
 * This immutable class holds the necessary values needed to represent an elliptic curve.
 */
public class EllipticCurve {

  /**
   * Creates an elliptic curve with the specified elliptic field `field` and the coefficients `a` and `b`.
   * @param field the finite field that this elliptic curve is over.
   * @param a the first coefficient of this elliptic curve.
   * @param b the second coefficient of this elliptic curve.
   * @throws NullPointerException if `field`, `a`, or `b` is null.
   * @throws IllegalArgumentException if `a` or `b` is not null and not in `field`.
   */
  public EllipticCurve(ECField field, BigInteger a, BigInteger b);

  /**
   * Creates an elliptic curve with the specified elliptic field `field`, the coefficients `a` and `b`, and the `seed` used for curve generation.
   * @param field the finite field that this elliptic curve is over.
   * @param a the first coefficient of this elliptic curve.
   * @param b the second coefficient of this elliptic curve.
   * @param seed the bytes used during curve generation for later validation. Contents of this array are copied to protect against subsequent modification.
   * @throws NullPointerException if `field`, `a`, or `b` is null.
   * @throws IllegalArgumentException if `a` or `b` is not null and not in `field`.
   */
  public EllipticCurve(ECField field, BigInteger a, BigInteger b, byte[] seed);

  /**
   * Returns the finite field `field` that this elliptic curve is over.
   * @return the field `field` that this curve is over.
   */
  public ECField getField();

  /**
   * Returns the first coefficient `a` of the elliptic curve.
   * @return the first coefficient `a`.
   */
  public BigInteger getA();

  /**
   * Returns the second coefficient `b` of the elliptic curve.
   * @return the second coefficient `b`.
   */
  public BigInteger getB();

  /**
   * Returns the seeding bytes `seed` used during curve generation.
   * @return the seeding bytes `seed`. A new array is returned each time this method is called.
   */
  public byte[] getSeed();

  /**
   * Compares this elliptic curve for equality with the specified object.
   * @param obj the object to be compared.
   * @return true if `obj` is an instance of EllipticCurve and the field, A, and B match, false otherwise.
   */
  public boolean equals(Object obj);

  /**
   * Returns a hash code value for this elliptic curve.
   * @return a hash code value computed from the hash codes of the field, A, and B, as follows: `(field.hashCode() << 6) + (a.hashCode() << 4) + (b.hashCode() << 2) `
   */
  public int hashCode();
}

import java.security.spec.ECFieldF2m;

/**
 * This immutable class defines an elliptic curve (EC) characteristic 2 finite field.
 */
public class ECFieldF2m extends ECField {

  /**
   * Creates an elliptic curve characteristic 2 finite field which has 2^`m` elements with normal basis.
   * @param m with 2^`m` being the number of elements.
   * @throws IllegalArgumentException if `m` is not positive.
   */
  public ECFieldF2m(int m);

  /**
   * Creates an elliptic curve characteristic 2 finite field which has 2^`m` elements with polynomial basis.
   * @param m with 2^`m` being the number of elements.
   * @param rp the BigInteger whose i-th bit corresponds to the i-th coefficient of the reduction polynomial.
   * @throws NullPointerException if `rp` is null.
   * @throws IllegalArgumentException if `m` is not positive, or `rp` does not represent a valid reduction polynomial.
   */
  public ECFieldF2m(int m, BigInteger rp);

  /**
   * Creates an elliptic curve characteristic 2 finite field which has 2^`m` elements with polynomial basis.
   * @param m with 2^`m` being the number of elements.
   * @param ks the order of the middle term(s) of the reduction polynomial. Contents of this array are copied to protect against subsequent modification.
   * @throws NullPointerException if `ks` is null.
   * @throws IllegalArgumentException if`m` is not positive, or the length of `ks` is neither 1 nor 3, or values in `ks` are not between `m`-1 and 1 (inclusive) and in descending order.
   */
  public ECFieldF2m(int m, int[] ks);

  /**
   * Returns the field size in bits which is `m` for this characteristic 2 finite field.
   * @return the field size in bits.
   */
  public int getFieldSize();

  /**
   * Returns the value `m` of this characteristic 2 finite field.
   * @return `m` with 2^`m` being the number of elements.
   */
  public int getM();

  /**
   * Returns a BigInteger whose i-th bit corresponds to the i-th coefficient of the reduction polynomial for polynomial basis or null for normal basis.
   * @return a BigInteger whose i-th bit corresponds to the i-th coefficient of the reduction polynomial for polynomial basis or null for normal basis.
   */
  public BigInteger getReductionPolynomial();

  /**
   * Returns an integer array which contains the order of the middle term(s) of the reduction polynomial for polynomial basis or null for normal basis.
   * @return an integer array which contains the order of the middle term(s) of the reduction polynomial for polynomial basis or null for normal basis. A new array is returned each time this method is called.
   */
  public int[] getMidTermsOfReductionPolynomial();

  /**
   * Compares this finite field for equality with the specified object.
   * @param obj the object to be compared.
   * @return true if `obj` is an instance of ECFieldF2m and both `m` and the reduction polynomial match, false otherwise.
   */
  public boolean equals(Object obj);

  /**
   * Returns the hash code value for this characteristic 2 finite field.
   */
  public int hashCode();
}

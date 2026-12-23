import java.security.spec.ECFieldFp;

/**
 * This immutable class defines an elliptic curve (EC) prime finite field.
 */
public class ECFieldFp extends ECField {

  /**
   * Creates an elliptic curve prime finite field with the specified prime `p`.
   * @param p the prime.
   * @throws NullPointerException if `p` is null.
   * @throws IllegalArgumentException if `p` is not positive.
   */
  public ECFieldFp(BigInteger p);

  /**
   * Returns the field size in bits which is size of prime p for this prime finite field.
   * @return the field size in bits.
   */
  public int getFieldSize();

  /**
   * Returns the prime `p` of this prime finite field.
   * @return the prime.
   */
  public BigInteger getP();

  /**
   * Compares this prime finite field for equality with the specified object.
   * @param obj the object to be compared.
   * @return true if `obj` is an instance of ECFieldFp and the prime value match, false otherwise.
   */
  public boolean equals(Object obj);

  /**
   * Returns a hash code value for this prime finite field.
   */
  public int hashCode();
}

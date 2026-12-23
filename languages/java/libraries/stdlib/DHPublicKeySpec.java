import javax.crypto.spec.DHPublicKeySpec;

/**
 * This class specifies a Diffie-Hellman public key with its associated parameters.
 */
public class DHPublicKeySpec extends KeySpec {

  /**
   * Constructor that takes a public value `y`, a prime modulus `p`, and a base generator `g`.
   * @param y public value y
   * @param p prime modulus p
   * @param g base generator g
   */
  public DHPublicKeySpec(BigInteger y, BigInteger p, BigInteger g);

  /**
   * Returns the public value `y`.
   * @return the public value `y`
   */
  public BigInteger getY();

  /**
   * Returns the prime modulus `p`.
   * @return the prime modulus `p`
   */
  public BigInteger getP();

  /**
   * Returns the base generator `g`.
   * @return the base generator `g`
   */
  public BigInteger getG();
}

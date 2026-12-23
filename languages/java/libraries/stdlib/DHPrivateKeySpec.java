import javax.crypto.spec.DHPrivateKeySpec;

/**
 * This class specifies a Diffie-Hellman private key with its associated parameters.
 */
public class DHPrivateKeySpec extends KeySpec {

  /**
   * Constructor that takes a private value `x`, a prime modulus `p`, and a base generator `g`.
   * @param x private value x
   * @param p prime modulus p
   * @param g base generator g
   */
  public DHPrivateKeySpec(BigInteger x, BigInteger p, BigInteger g);

  /**
   * Returns the private value `x`.
   * @return the private value `x`
   */
  public BigInteger getX();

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

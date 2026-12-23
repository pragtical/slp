import java.security.spec.RSAOtherPrimeInfo;

/**
 * This class represents the triplet (prime, exponent, and coefficient) inside RSA's OtherPrimeInfo structure, as defined in the PKCS#1 v2.2 standard.
 */
public class RSAOtherPrimeInfo {

  /**
   * Creates a new `RSAOtherPrimeInfo` given the prime, primeExponent, and crtCoefficient as defined in PKCS#1.
   * @param prime the prime factor of n.
   * @param primeExponent the exponent.
   * @param crtCoefficient the Chinese Remainder Theorem coefficient.
   * @throws NullPointerException if any of the parameters, i.e. `prime`, `primeExponent`, `crtCoefficient`, is null.
   */
  public RSAOtherPrimeInfo(BigInteger prime, BigInteger primeExponent, BigInteger crtCoefficient);

  /**
   * Returns the prime.
   * @return the prime.
   */
  public BigInteger getPrime();

  /**
   * Returns the prime's exponent.
   * @return the primeExponent.
   */
  public BigInteger getExponent();

  /**
   * Returns the prime's crtCoefficient.
   * @return the crtCoefficient.
   */
  public BigInteger getCrtCoefficient();
}

import java.security.interfaces.RSAMultiPrimePrivateCrtKey;

/**
 * The interface to an RSA multi-prime private key, as defined in the PKCS#1 v2.2 standard, using the Chinese Remainder Theorem (CRT) information values.
 */
public interface RSAMultiPrimePrivateCrtKey extends RSAPrivateKey {

  /**
   * The type fingerprint that is set to indicate serialization compatibility with a previous version of the type.
   */
  public static final long serialVersionUID;

  /**
   * Returns the public exponent.
   * @return the public exponent.
   */
  public BigInteger getPublicExponent();

  /**
   * Returns the primeP.
   * @return the primeP.
   */
  public BigInteger getPrimeP();

  /**
   * Returns the primeQ.
   * @return the primeQ.
   */
  public BigInteger getPrimeQ();

  /**
   * Returns the primeExponentP.
   * @return the primeExponentP.
   */
  public BigInteger getPrimeExponentP();

  /**
   * Returns the primeExponentQ.
   * @return the primeExponentQ.
   */
  public BigInteger getPrimeExponentQ();

  /**
   * Returns the crtCoefficient.
   * @return the crtCoefficient.
   */
  public BigInteger getCrtCoefficient();

  /**
   * Returns the otherPrimeInfo or null if there are only two prime factors (p and q).
   * @return the otherPrimeInfo.
   */
  public RSAOtherPrimeInfo[] getOtherPrimeInfo();
}

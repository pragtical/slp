import java.security.spec.RSAMultiPrimePrivateCrtKeySpec;

/**
 * This class specifies an RSA multi-prime private key, as defined in the PKCS#1 v2.2 standard using the Chinese Remainder Theorem (CRT) information values for efficiency.
 */
public class RSAMultiPrimePrivateCrtKeySpec extends RSAPrivateKeySpec {

  /**
   * Creates a new `RSAMultiPrimePrivateCrtKeySpec`.
   * @param modulus the modulus n
   * @param publicExponent the public exponent e
   * @param privateExponent the private exponent d
   * @param primeP the prime factor p of n
   * @param primeQ the prime factor q of n
   * @param primeExponentP this is d mod (p-1)
   * @param primeExponentQ this is d mod (q-1)
   * @param crtCoefficient the Chinese Remainder Theorem coefficient q-1 mod p
   * @param otherPrimeInfo triplets of the rest of primes, null can be specified if there are only two prime factors (p and q)
   * @throws NullPointerException if any of the specified parameters except `otherPrimeInfo` is null
   * @throws IllegalArgumentException if an empty, i.e. 0-length, `otherPrimeInfo` is specified
   */
  public RSAMultiPrimePrivateCrtKeySpec(BigInteger modulus, BigInteger publicExponent, BigInteger privateExponent, BigInteger primeP, BigInteger primeQ, BigInteger primeExponentP, BigInteger primeExponentQ, BigInteger crtCoefficient, RSAOtherPrimeInfo[] otherPrimeInfo);

  /**
   * Creates a new `RSAMultiPrimePrivateCrtKeySpec` with additional key parameters.
   * @param modulus the modulus n
   * @param publicExponent the public exponent e
   * @param privateExponent the private exponent d
   * @param primeP the prime factor p of n
   * @param primeQ the prime factor q of n
   * @param primeExponentP this is d mod (p-1)
   * @param primeExponentQ this is d mod (q-1)
   * @param crtCoefficient the Chinese Remainder Theorem coefficient q-1 mod p
   * @param otherPrimeInfo triplets of the rest of primes, null can be specified if there are only two prime factors (p and q)
   * @param keyParams the parameters associated with key
   * @throws NullPointerException if any of the specified parameters except `otherPrimeInfo` and `keyParams` is null
   * @throws IllegalArgumentException if an empty, i.e. 0-length, `otherPrimeInfo` is specified
   */
  public RSAMultiPrimePrivateCrtKeySpec(BigInteger modulus, BigInteger publicExponent, BigInteger privateExponent, BigInteger primeP, BigInteger primeQ, BigInteger primeExponentP, BigInteger primeExponentQ, BigInteger crtCoefficient, RSAOtherPrimeInfo[] otherPrimeInfo, AlgorithmParameterSpec keyParams);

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
   * Returns a copy of the otherPrimeInfo or null if there are only two prime factors (p and q).
   * @return the otherPrimeInfo. Returns a new array each time this method is called.
   */
  public RSAOtherPrimeInfo[] getOtherPrimeInfo();
}

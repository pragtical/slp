import java.security.spec.RSAPrivateCrtKeySpec;

/**
 * This class specifies an RSA private key, as defined in the PKCS#1 v2.2 standard, using the Chinese Remainder Theorem (CRT) information values for efficiency.
 */
public class RSAPrivateCrtKeySpec extends RSAPrivateKeySpec {

  /**
   * Creates a new `RSAPrivateCrtKeySpec`.
   * @param modulus the modulus n
   * @param publicExponent the public exponent e
   * @param privateExponent the private exponent d
   * @param primeP the prime factor p of n
   * @param primeQ the prime factor q of n
   * @param primeExponentP this is d mod (p-1)
   * @param primeExponentQ this is d mod (q-1)
   * @param crtCoefficient the Chinese Remainder Theorem coefficient q-1 mod p
   */
  public RSAPrivateCrtKeySpec(BigInteger modulus, BigInteger publicExponent, BigInteger privateExponent, BigInteger primeP, BigInteger primeQ, BigInteger primeExponentP, BigInteger primeExponentQ, BigInteger crtCoefficient);

  /**
   * Creates a new `RSAPrivateCrtKeySpec` with additional key parameters.
   * @param modulus the modulus n
   * @param publicExponent the public exponent e
   * @param privateExponent the private exponent d
   * @param primeP the prime factor p of n
   * @param primeQ the prime factor q of n
   * @param primeExponentP this is d mod (p-1)
   * @param primeExponentQ this is d mod (q-1)
   * @param crtCoefficient the Chinese Remainder Theorem coefficient q-1 mod p
   * @param keyParams the parameters associated with key
   */
  public RSAPrivateCrtKeySpec(BigInteger modulus, BigInteger publicExponent, BigInteger privateExponent, BigInteger primeP, BigInteger primeQ, BigInteger primeExponentP, BigInteger primeExponentQ, BigInteger crtCoefficient, AlgorithmParameterSpec keyParams);

  /**
   * Returns the public exponent.
   * @return the public exponent
   */
  public BigInteger getPublicExponent();

  /**
   * Returns the primeP.
   * @return the primeP
   */
  public BigInteger getPrimeP();

  /**
   * Returns the primeQ.
   * @return the primeQ
   */
  public BigInteger getPrimeQ();

  /**
   * Returns the primeExponentP.
   * @return the primeExponentP
   */
  public BigInteger getPrimeExponentP();

  /**
   * Returns the primeExponentQ.
   * @return the primeExponentQ
   */
  public BigInteger getPrimeExponentQ();

  /**
   * Returns the crtCoefficient.
   * @return the crtCoefficient
   */
  public BigInteger getCrtCoefficient();
}

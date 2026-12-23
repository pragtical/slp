import java.security.spec.DSAGenParameterSpec;

/**
 * This immutable class specifies the set of parameters used for generating DSA parameters as specified in FIPS 186-3 Digital Signature Standard (DSS).
 */
public class DSAGenParameterSpec extends AlgorithmParameterSpec {

  /**
   * Creates a domain parameter specification for DSA parameter generation using `primePLen` and `subprimeQLen`.
   * @param primePLen the desired length of the prime P in bits.
   * @param subprimeQLen the desired length of the sub-prime Q in bits.
   * @throws IllegalArgumentException if `primePLen` or `subprimeQLen` is illegal per the specification of FIPS 186-3.
   */
  public DSAGenParameterSpec(int primePLen, int subprimeQLen);

  /**
   * Creates a domain parameter specification for DSA parameter generation using `primePLen`, `subprimeQLen`, and `seedLen`.
   * @param primePLen the desired length of the prime P in bits.
   * @param subprimeQLen the desired length of the sub-prime Q in bits.
   * @param seedLen the desired length of the domain parameter seed in bits, shall be equal to or greater than `subprimeQLen`.
   * @throws IllegalArgumentException if `primePLenLen`, `subprimeQLen`, or `seedLen` is illegal per the specification of FIPS 186-3.
   */
  public DSAGenParameterSpec(int primePLen, int subprimeQLen, int seedLen);

  /**
   * Returns the desired length of the prime P of the to-be-generated DSA domain parameters in bits.
   * @return the length of the prime P.
   */
  public int getPrimePLength();

  /**
   * Returns the desired length of the sub-prime Q of the to-be-generated DSA domain parameters in bits.
   * @return the length of the sub-prime Q.
   */
  public int getSubprimeQLength();

  /**
   * Returns the desired length of the domain parameter seed in bits.
   * @return the length of the domain parameter seed.
   */
  public int getSeedLength();
}

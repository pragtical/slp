import javax.crypto.spec.OAEPParameterSpec;

/**
 * This class specifies the set of parameters used with OAEP Padding, as defined in the PKCS#1 v2.2 standard.
 */
public class OAEPParameterSpec extends AlgorithmParameterSpec {

  /**
   * The OAEP parameter set with all default values, i.e.
   */
  public static final OAEPParameterSpec DEFAULT;

  /**
   * Constructs a parameter set for OAEP padding as defined in the PKCS #1 standard using the specified message digest algorithm `mdName`, mask generation function algorithm `mgfName`, parameters for the mask generation function `mgfSpec`, and source of the encoding input P `pSrc`.
   * @param mdName the algorithm name for the message digest
   * @param mgfName the algorithm name for the mask generation function
   * @param mgfSpec the parameters for the mask generation function; if `null` is specified, `null` will be returned by `#getMGFParameters()`
   * @param pSrc the source of the encoding input P
   * @throws NullPointerException if `mdName`, `mgfName`, or `pSrc` is `null`
   */
  public OAEPParameterSpec(String mdName, String mgfName, AlgorithmParameterSpec mgfSpec, PSource pSrc);

  /**
   * Returns the message digest algorithm name.
   * @return the message digest algorithm name.
   */
  public String getDigestAlgorithm();

  /**
   * Returns the mask generation function algorithm name.
   * @return the mask generation function algorithm name.
   */
  public String getMGFAlgorithm();

  /**
   * Returns the parameters for the mask generation function.
   * @return the parameters for the mask generation function.
   */
  public AlgorithmParameterSpec getMGFParameters();

  /**
   * Returns the source of encoding input P.
   * @return the source of encoding input P.
   */
  public PSource getPSource();
}

import java.security.spec.PSSParameterSpec;

/**
 * This class specifies a parameter spec for the RSASSA-PSS signature scheme, as defined in the PKCS#1 v2.2 standard.
 */
public class PSSParameterSpec extends AlgorithmParameterSpec {

  /**
   * The `TrailerFieldBC` constant as defined in the PKCS #1 standard.
   */
  public static final int TRAILER_FIELD_BC;

  /**
   * The PSS parameter set with all default values.
   */
  public static final PSSParameterSpec DEFAULT;

  /**
   * Creates a new `PSSParameterSpec` as defined in the PKCS #1 standard using the specified message digest, mask generation function, parameters for mask generation function, salt length, and trailer field values.
   * @param mdName the algorithm name of the hash function. See the PSSParameterSpec section of the Java Security Standard Algorithm Names Specification for information about standard names for the hash function.
   * @param mgfName the algorithm name of the mask generation function. See the PSSParameterSpec section of the Java Security Standard Algorithm Names Specification for information about standard names for the mask generation function.
   * @param mgfSpec the parameters for the mask generation function. If null is specified, null will be returned by getMGFParameters().
   * @param saltLen the length of salt in bytes
   * @param trailerField the value of the trailer field
   * @throws NullPointerException if `mdName`, or `mgfName` is null
   * @throws IllegalArgumentException if `saltLen` or `trailerField` is less than 0
   */
  public PSSParameterSpec(String mdName, String mgfName, AlgorithmParameterSpec mgfSpec, int saltLen, int trailerField);

  /**
   * Creates a new `PSSParameterSpec` using the specified salt length and other default values as defined in the PKCS #1 standard.
   * @param saltLen the length of salt in bytes
   * @throws IllegalArgumentException if `saltLen` is less than 0
   */
  public PSSParameterSpec(int saltLen);

  /**
   * Returns the message digest algorithm name.
   * @return the message digest algorithm name
   */
  public String getDigestAlgorithm();

  /**
   * Returns the mask generation function algorithm name.
   * @return the mask generation function algorithm name
   */
  public String getMGFAlgorithm();

  /**
   * Returns the parameters for the mask generation function.
   * @return the parameters for the mask generation function
   */
  public AlgorithmParameterSpec getMGFParameters();

  /**
   * Returns the salt length in bytes.
   * @return the salt length
   */
  public int getSaltLength();

  /**
   * Returns the value for the trailer field.
   * @return the value for the trailer field
   */
  public int getTrailerField();

  /**
   * Return a textual representation of this `PSSParameterSpec` for diagnostics. Avoid relying on its exact formatting for persistence.
   */
  public String toString();
}

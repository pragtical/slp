import java.security.spec.MGF1ParameterSpec;

/**
 * This class specifies the set of parameters used with mask generation function MGF1 in OAEP Padding and RSASSA-PSS signature scheme, as defined in the PKCS#1 v2.2 standard.
 */
public class MGF1ParameterSpec extends AlgorithmParameterSpec {

  /**
   * The `MGF1ParameterSpec` uses a "SHA-1" message digest.
   */
  public static final MGF1ParameterSpec SHA1;

  /**
   * The `MGF1ParameterSpec` uses a "SHA-224" message digest.
   */
  public static final MGF1ParameterSpec SHA224;

  /**
   * The `MGF1ParameterSpec` uses a "SHA-256" message digest.
   */
  public static final MGF1ParameterSpec SHA256;

  /**
   * The `MGF1ParameterSpec` uses a "SHA-384" message digest.
   */
  public static final MGF1ParameterSpec SHA384;

  /**
   * The `MGF1ParameterSpec` uses a "SHA-512" message digest.
   */
  public static final MGF1ParameterSpec SHA512;

  /**
   * The `MGF1ParameterSpec` uses a "SHA-512/224" message digest.
   */
  public static final MGF1ParameterSpec SHA512_224;

  /**
   * The `MGF1ParameterSpec` uses a "SHA-512/256" message digest.
   */
  public static final MGF1ParameterSpec SHA512_256;

  /**
   * The `MGF1ParameterSpec` uses a "SHA3-224" message digest.
   */
  public static final MGF1ParameterSpec SHA3_224;

  /**
   * The `MGF1ParameterSpec` uses a "SHA3-256" message digest.
   */
  public static final MGF1ParameterSpec SHA3_256;

  /**
   * The `MGF1ParameterSpec` uses a "SHA3-384" message digest.
   */
  public static final MGF1ParameterSpec SHA3_384;

  /**
   * The `MGF1ParameterSpec` uses a "SHA3-512" message digest.
   */
  public static final MGF1ParameterSpec SHA3_512;

  /**
   * Constructs a parameter set for mask generation function MGF1 as defined in the PKCS #1 standard.
   * @param mdName the algorithm name for the message digest used in this mask generation function MGF1.
   * @throws NullPointerException if `mdName` is null.
   */
  public MGF1ParameterSpec(String mdName);

  /**
   * Returns the algorithm name of the message digest used by the mask generation function.
   * @return the algorithm name of the message digest.
   */
  public String getDigestAlgorithm();

  /**
   * Return a textual representation of this `MGF1ParameterSpec` for diagnostics. Avoid relying on its exact formatting for persistence.
   */
  public String toString();
}

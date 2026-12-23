import java.security.spec.NamedParameterSpec;

/**
 * This class is used to specify any algorithm parameters that are determined by a standard name.
 */
public class NamedParameterSpec extends AlgorithmParameterSpec {

  /**
   * The X25519 parameters
   */
  public static final NamedParameterSpec X25519;

  /**
   * The X448 parameters
   */
  public static final NamedParameterSpec X448;

  /**
   * The Ed25519 parameters
   */
  public static final NamedParameterSpec ED25519;

  /**
   * The Ed448 parameters
   */
  public static final NamedParameterSpec ED448;

  /**
   * The ML-DSA-44 parameters
   */
  public static final NamedParameterSpec ML_DSA_44;

  /**
   * The ML-DSA-65 parameters
   */
  public static final NamedParameterSpec ML_DSA_65;

  /**
   * The ML-DSA-87 parameters
   */
  public static final NamedParameterSpec ML_DSA_87;

  /**
   * The ML-KEM-512 parameters
   */
  public static final NamedParameterSpec ML_KEM_512;

  /**
   * The ML-KEM-768 parameters
   */
  public static final NamedParameterSpec ML_KEM_768;

  /**
   * The ML-KEM-1024 parameters
   */
  public static final NamedParameterSpec ML_KEM_1024;

  /**
   * Creates a parameter specification using a standard (or predefined) name `stdName`.
   * @param stdName the standard name of the algorithm parameters. See the NamedParameterSpec section in the Java Security Standard Algorithm Names Specification for information about standard names.
   * @throws NullPointerException if `stdName` is null.
   */
  public NamedParameterSpec(String stdName);

  /**
   * Returns the standard name that determines the algorithm parameters.
   * @return the standard name.
   */
  public String getName();
}

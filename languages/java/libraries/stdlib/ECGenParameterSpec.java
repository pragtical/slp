import java.security.spec.ECGenParameterSpec;

/**
 * This immutable class specifies the set of parameters used for generating elliptic curve (EC) domain parameters.
 */
public class ECGenParameterSpec extends NamedParameterSpec {

  /**
   * Creates a parameter specification for EC parameter generation using a standard (or predefined) name `stdName` in order to generate the corresponding (precomputed) elliptic curve domain parameters.
   * @param stdName the standard name of the to-be-generated EC domain parameters. See the ECGenParameterSpec section in the Java Security Standard Algorithm Names Specification for information about standard names.
   * @throws NullPointerException if `stdName` is null.
   */
  public ECGenParameterSpec(String stdName);
}

import java.security.cert.CertPathValidatorResult;

/**
 * A specification of the result of a certification path validator algorithm.
 */
public interface CertPathValidatorResult extends Cloneable {

  /**
   * Makes a copy of this `CertPathValidatorResult`.
   * @return a copy of this `CertPathValidatorResult`
   */
  public Object clone();
}

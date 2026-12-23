import java.security.cert.CertPathChecker;

/**
 * Performs one or more checks on each `Certificate` of a `CertPath`.
 */
public interface CertPathChecker {

  /**
   * Initializes the internal state of this `CertPathChecker`.
   * @param forward the order that certificates are presented to the `check` method. If `true`, certificates are presented from target to trust anchor (forward); if `false`, from trust anchor to target (reverse).
   * @throws CertPathValidatorException if this `CertPathChecker` is unable to check certificates in the specified order
   */
  public void init(boolean forward);

  /**
   * Indicates if forward checking is supported.
   * @return `true` if forward checking is supported, `false` otherwise
   */
  public boolean isForwardCheckingSupported();

  /**
   * Performs the check(s) on the specified certificate using its internal state.
   * @param cert the `Certificate` to be checked
   * @throws CertPathValidatorException if the specified certificate does not pass the check
   */
  public void check(Certificate cert);
}

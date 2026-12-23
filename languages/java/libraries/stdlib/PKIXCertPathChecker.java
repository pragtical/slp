import java.security.cert.PKIXCertPathChecker;

/**
 * An abstract class that performs one or more checks on an `X509Certificate`.
 */
public class PKIXCertPathChecker extends CertPathChecker, Cloneable {

  /**
   * Initializes the internal state of this `PKIXCertPathChecker`.
   * @param forward the order that certificates are presented to the `check` method. If `true`, certificates are presented from target to most-trusted CA (forward); if `false`, from most-trusted CA to target (reverse).
   * @throws CertPathValidatorException if this `PKIXCertPathChecker` is unable to check certificates in the specified order; it should never be thrown if the forward flag is false since reverse checking must be supported
   */
  public void init(boolean forward);

  /**
   * Indicates if forward checking is supported.
   * @return `true` if forward checking is supported, `false` otherwise
   */
  public boolean isForwardCheckingSupported();

  /**
   * Returns an immutable `Set` of X.509 certificate extensions that this `PKIXCertPathChecker` supports (i.e.
   * @return an immutable `Set` of X.509 extension OIDs (in `String` format) supported by this `PKIXCertPathChecker`, or `null` if no extensions are supported
   */
  public Set<String> getSupportedExtensions();

  /**
   * Performs the check(s) on the specified certificate using its internal state and removes any critical extensions that it processes from the specified collection of OID strings that represent the unresolved critical extensions.
   * @param cert the `Certificate` to be checked
   * @param unresolvedCritExts a `Collection` of OID strings representing the current set of unresolved critical extensions
   * @throws CertPathValidatorException if the specified certificate does not pass the check
   */
  public void check(Certificate cert, Collection<String> unresolvedCritExts);

  /**
   * Performs the check(s) on the specified certificate using its internal state.
   * @param cert the `Certificate` to be checked
   * @throws CertPathValidatorException if the specified certificate does not pass the check
   */
  public void check(Certificate cert);

  /**
   * Returns a clone of this object.
   * @return a copy of this `PKIXCertPathChecker`
   */
  public Object clone();
}

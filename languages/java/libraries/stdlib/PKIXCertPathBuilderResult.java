import java.security.cert.PKIXCertPathBuilderResult;

/**
 * This class represents the successful result of the PKIX certification path builder algorithm.
 */
public class PKIXCertPathBuilderResult extends PKIXCertPathValidatorResult, CertPathBuilderResult {

  /**
   * Creates an instance of `PKIXCertPathBuilderResult` containing the specified parameters.
   * @param certPath the validated `CertPath`
   * @param trustAnchor a `TrustAnchor` describing the CA that served as a trust anchor for the certification path
   * @param policyTree the immutable valid policy tree, or `null` if there are no valid policies
   * @param subjectPublicKey the public key of the subject
   * @throws NullPointerException if the `certPath`, `trustAnchor` or `subjectPublicKey` parameters are `null`
   */
  public PKIXCertPathBuilderResult(CertPath certPath, TrustAnchor trustAnchor, PolicyNode policyTree, PublicKey subjectPublicKey);

  /**
   * Returns the built and validated certification path.
   * @return the built and validated `CertPath` (never `null`)
   */
  public CertPath getCertPath();

  /**
   * Return a printable representation of this `PKIXCertPathBuilderResult`.
   * @return a `String` describing the contents of this `PKIXCertPathBuilderResult`
   */
  public String toString();
}

import java.security.cert.PKIXCertPathValidatorResult;

/**
 * This class represents the successful result of the PKIX certification path validation algorithm.
 */
public class PKIXCertPathValidatorResult extends CertPathValidatorResult {

  /**
   * Creates an instance of `PKIXCertPathValidatorResult` containing the specified parameters.
   * @param trustAnchor a `TrustAnchor` describing the CA that served as a trust anchor for the certification path
   * @param policyTree the immutable valid policy tree, or `null` if there are no valid policies
   * @param subjectPublicKey the public key of the subject
   * @throws NullPointerException if the `subjectPublicKey` or `trustAnchor` parameters are `null`
   */
  public PKIXCertPathValidatorResult(TrustAnchor trustAnchor, PolicyNode policyTree, PublicKey subjectPublicKey);

  /**
   * Returns the `TrustAnchor` describing the CA that served as a trust anchor for the certification path.
   * @return the `TrustAnchor` (never `null`)
   */
  public TrustAnchor getTrustAnchor();

  /**
   * Returns the root node of the valid policy tree resulting from the PKIX certification path validation algorithm.
   * @return the root node of the valid policy tree, or `null` if there are no valid policies
   */
  public PolicyNode getPolicyTree();

  /**
   * Returns the public key of the subject (target) of the certification path, including any inherited public key parameters if applicable.
   * @return the public key of the subject (never `null`)
   */
  public PublicKey getPublicKey();

  /**
   * Returns a copy of this object.
   * @return the copy
   */
  public Object clone();

  /**
   * Return a printable representation of this `PKIXCertPathValidatorResult`.
   * @return a `String` describing the contents of this `PKIXCertPathValidatorResult`
   */
  public String toString();
}

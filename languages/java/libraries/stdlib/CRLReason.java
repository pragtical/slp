import java.security.cert.CRLReason;

/**
 * The CRLReason enumeration specifies the reason that a certificate is revoked, as defined in RFC 5280: Internet X.509 Public Key Infrastructure Certificate and CRL Profile.
 */
public class CRLReason {

  /**
   * Return the CRLReason constants in declaration order. Iterate over the array with a for-each loop.
   */
  public static CRLReason[] values();

  /**
   * Look up a CRLReason constant by its exact, case-sensitive name.
   * @param name The declared name without surrounding whitespace.
   * @throws IllegalArgumentException No constant has that name.
   */
  public static CRLReason valueOf(String name);

  /**
   * This reason indicates that it is unspecified as to why the certificate has been revoked.
   */
  public static final CRLReason UNSPECIFIED;

  /**
   * This reason indicates that it is known or suspected that the certificate subject's private key has been compromised.
   */
  public static final CRLReason KEY_COMPROMISE;

  /**
   * This reason indicates that it is known or suspected that the certificate subject's private key has been compromised.
   */
  public static final CRLReason CA_COMPROMISE;

  /**
   * This reason indicates that the subject's name or other information has changed.
   */
  public static final CRLReason AFFILIATION_CHANGED;

  /**
   * This reason indicates that the certificate has been superseded.
   */
  public static final CRLReason SUPERSEDED;

  /**
   * This reason indicates that the certificate is no longer needed.
   */
  public static final CRLReason CESSATION_OF_OPERATION;

  /**
   * This reason indicates that the certificate has been put on hold.
   */
  public static final CRLReason CERTIFICATE_HOLD;

  /**
   * Unused reason.
   */
  public static final CRLReason UNUSED;

  /**
   * This reason indicates that the certificate was previously on hold and should be removed from the CRL.
   */
  public static final CRLReason REMOVE_FROM_CRL;

  /**
   * This reason indicates that the privileges granted to the subject of the certificate have been withdrawn.
   */
  public static final CRLReason PRIVILEGE_WITHDRAWN;

  /**
   * This reason indicates that it is known or suspected that the certificate subject's private key has been compromised.
   */
  public static final CRLReason AA_COMPROMISE;
}

import java.security.cert.PKIXReason;

/**
 * The `PKIXReason` enumerates the potential PKIX-specific reasons that an X.509 certification path may be invalid according to the PKIX (RFC 5280) standard.
 */
public class PKIXReason extends CertPathValidatorException, Reason {

  /**
   * Return the PKIXReason constants in declaration order. Iterate over the array with a for-each loop.
   */
  public static PKIXReason[] values();

  /**
   * Look up a PKIXReason constant by its exact, case-sensitive name.
   * @param name The declared name without surrounding whitespace.
   * @throws IllegalArgumentException No constant has that name.
   */
  public static PKIXReason valueOf(String name);

  /**
   * The certificate does not chain correctly.
   */
  public static final PKIXReason NAME_CHAINING;

  /**
   * The certificate's key usage is invalid.
   */
  public static final PKIXReason INVALID_KEY_USAGE;

  /**
   * The policy constraints have been violated.
   */
  public static final PKIXReason INVALID_POLICY;

  /**
   * No acceptable trust anchor found.
   */
  public static final PKIXReason NO_TRUST_ANCHOR;

  /**
   * The certificate contains one or more unrecognized critical extensions.
   */
  public static final PKIXReason UNRECOGNIZED_CRIT_EXT;

  /**
   * The certificate is not a CA certificate.
   */
  public static final PKIXReason NOT_CA_CERT;

  /**
   * The path length constraint has been violated.
   */
  public static final PKIXReason PATH_TOO_LONG;

  /**
   * The name constraints have been violated.
   */
  public static final PKIXReason INVALID_NAME;
}

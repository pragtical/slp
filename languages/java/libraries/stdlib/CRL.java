import java.security.cert.CRL;

/**
 * This class is an abstraction of certificate revocation lists (CRLs) that have different formats but important common uses.
 */
public class CRL {

  /**
   * Returns the type of this CRL.
   * @return the type of this CRL.
   */
  public String getType();

  /**
   * Returns a string representation of this CRL.
   * @return a string representation of this CRL.
   */
  public String toString();

  /**
   * Checks whether the given certificate is on this CRL.
   * @param cert the certificate to check for.
   * @return true if the given certificate is on this CRL, false otherwise.
   */
  public boolean isRevoked(Certificate cert);
}

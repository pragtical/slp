import java.security.cert.X509Extension;

/**
 * Interface for an X.509 extension.
 */
public interface X509Extension {

  /**
   * Check if there is a critical extension that is not supported.
   * @return `true` if a critical extension is found that is not supported, otherwise `false`.
   */
  public boolean hasUnsupportedCriticalExtension();

  /**
   * Gets a Set of the OID strings for the extension(s) marked CRITICAL in the certificate/CRL managed by the object implementing this interface.
   * @return a Set (or an empty Set if none are marked critical) of the extension OID strings for extensions that are marked critical. If there are no extensions present at all, then this method returns null.
   */
  public Set<String> getCriticalExtensionOIDs();

  /**
   * Gets a Set of the OID strings for the extension(s) marked NON-CRITICAL in the certificate/CRL managed by the object implementing this interface.
   * @return a Set (or an empty Set if none are marked non-critical) of the extension OID strings for extensions that are marked non-critical. If there are no extensions present at all, then this method returns null.
   */
  public Set<String> getNonCriticalExtensionOIDs();

  /**
   * Gets the DER-encoded OCTET string for the extension value (extnValue) identified by the passed-in `oid` String.
   * @param oid the Object Identifier value for the extension.
   * @return the DER-encoded octet string of the extension value or null if it is not present.
   */
  public byte[] getExtensionValue(String oid);
}

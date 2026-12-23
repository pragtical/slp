import java.security.cert.X509CRLEntry;

/**
 * Abstract class for a revoked certificate in a CRL (Certificate Revocation List).
 */
public class X509CRLEntry extends X509Extension {

  /**
   * Compares this CRL entry for equality with the given object.
   * @param other the object to test for equality with this CRL entry.
   * @return true iff the encoded forms of the two CRL entries match, false otherwise.
   */
  public boolean equals(Object other);

  /**
   * {@return the hashcode value for this CRL entry from its encoded form}
   */
  public int hashCode();

  /**
   * Returns the ASN.1 DER-encoded form of this CRL Entry, that is the inner SEQUENCE.
   * @return the encoded form of this certificate
   * @throws CRLException if an encoding error occurs.
   */
  public byte[] getEncoded();

  /**
   * Gets the serial number from this X509CRLEntry, the userCertificate.
   * @return the serial number.
   */
  public BigInteger getSerialNumber();

  /**
   * Get the issuer of the X509Certificate described by this entry.
   * @return the issuer of the X509Certificate described by this entry or null if it is issued by the CRL issuer.
   */
  public X500Principal getCertificateIssuer();

  /**
   * Gets the revocation date from this X509CRLEntry, the revocationDate.
   * @return the revocation date.
   */
  public Date getRevocationDate();

  /**
   * Returns true if this CRL entry has extensions.
   * @return true if this entry has extensions, false otherwise.
   */
  public boolean hasExtensions();

  /**
   * Returns a string representation of this CRL entry.
   * @return a string representation of this CRL entry.
   */
  public String toString();

  /**
   * Returns the reason the certificate has been revoked, as specified in the Reason Code extension of this CRL entry.
   * @return the reason the certificate has been revoked, or `null` if this CRL entry does not have a Reason Code extension
   */
  public CRLReason getRevocationReason();
}

import java.security.cert.PolicyQualifierInfo;

/**
 * An immutable policy qualifier represented by the ASN.1 PolicyQualifierInfo structure.
 */
public class PolicyQualifierInfo {

  /**
   * Creates an instance of `PolicyQualifierInfo` from the encoded bytes.
   * @param encoded a byte array containing the qualifier in DER encoding
   * @throws IOException thrown if the byte array does not represent a valid and parsable policy qualifier
   */
  public PolicyQualifierInfo(byte[] encoded);

  /**
   * Returns the `policyQualifierId` field of this `PolicyQualifierInfo`.
   * @return the OID (never `null`)
   */
  public String getPolicyQualifierId();

  /**
   * Returns the ASN.1 DER encoded form of this `PolicyQualifierInfo`.
   * @return the ASN.1 DER encoded bytes (never `null`). Note that a copy is returned, so the data is cloned each time this method is called.
   */
  public byte[] getEncoded();

  /**
   * Returns the ASN.1 DER encoded form of the `qualifier` field of this `PolicyQualifierInfo`.
   * @return the ASN.1 DER encoded bytes of the `qualifier` field. Note that a copy is returned, so the data is cloned each time this method is called.
   */
  public byte[] getPolicyQualifier();

  /**
   * Return a printable representation of this `PolicyQualifierInfo`.
   * @return a `String` describing the contents of this `PolicyQualifierInfo`
   */
  public String toString();
}

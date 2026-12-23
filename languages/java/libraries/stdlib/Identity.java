import java.security.Identity;

/**
 * This class represents identities: real-world objects such as people, companies or organizations whose identities can be authenticated using their public keys.
 */
public class Identity extends Principal, Serializable {

  /**
   * Returns this identity's name.
   * @return the name of this `Identity`.
   */
  public String getName();

  /**
   * Returns this identity's scope.
   * @return the scope of this `Identity`.
   */
  public IdentityScope getScope();

  /**
   * Returns this identity's public key.
   * @return the public key for this `Identity`.
   */
  public PublicKey getPublicKey();

  /**
   * Sets this identity's public key.
   * @param key the public key for this `Identity`.
   * @throws KeyManagementException if another identity in the identity's scope has the same public key, or if another exception occurs.
   */
  public void setPublicKey(PublicKey key);

  /**
   * Specifies a general information string for this `Identity`.
   * @param info the information string.
   */
  public void setInfo(String info);

  /**
   * Returns general information previously specified for this `Identity`.
   * @return general information about this `Identity`.
   */
  public String getInfo();

  /**
   * Adds a certificate for this `Identity`.
   * @param certificate the certificate to be added.
   * @throws KeyManagementException if the certificate is not valid, if the public key in the certificate being added conflicts with this identity's public key, or if another exception occurs.
   */
  public void addCertificate(Certificate certificate);

  /**
   * Removes a certificate from this `Identity`.
   * @param certificate the certificate to be removed.
   * @throws KeyManagementException if the certificate is missing, or if another exception occurs.
   */
  public void removeCertificate(Certificate certificate);

  /**
   * Returns a copy of all the certificates for this `Identity`.
   * @return a copy of all the certificates for this `Identity`.
   */
  public Certificate[] certificates();

  /**
   * Tests for equality between the specified object and this `Identity`.
   * @param identity the object to test for equality with this `Identity`.
   * @return `true` if the objects are considered equal, `false` otherwise.
   */
  public boolean equals(Object identity);

  /**
   * Returns a short string describing this `Identity`, telling its name and its scope (if any).
   * @return information about this `Identity`, such as its name and the name of its scope (if any).
   */
  public String toString();

  /**
   * Returns a string representation of this `Identity`, with optionally more details than that provided by the `toString` method without any arguments.
   * @param detailed whether or not to provide detailed information.
   * @return information about this `Identity`. If `detailed` is `true`, then this method returns more information than that provided by the `toString` method without any arguments.
   */
  public String toString(boolean detailed);

  /**
   * Returns the hashcode for this `Identity`.
   */
  public int hashCode();
}

import java.security.cert.CertPath;

/**
 * An immutable sequence of certificates (a certification path).
 */
public class CertPath extends Serializable {

  /**
   * Returns the type of `Certificate`s in this certification path.
   * @return the type of `Certificate`s in this certification path (never null)
   */
  public String getType();

  /**
   * Returns an iteration of the encodings supported by this certification path, with the default encoding first.
   * @return an `Iterator` over the names of the supported encodings (as Strings)
   */
  public Iterator<String> getEncodings();

  /**
   * Compares this certification path for equality with the specified object.
   * @param other the object to test for equality with this certification path
   * @return true if the specified object is equal to this certification path, false otherwise
   */
  public boolean equals(Object other);

  /**
   * Returns the hashcode value for this certification path.
   */
  public int hashCode();

  /**
   * Returns a string representation of this certification path.
   * @return a string representation of this certification path
   */
  public String toString();

  /**
   * Returns the encoded form of this certification path, using the default encoding.
   * @return the encoded bytes
   * @throws CertificateEncodingException if an encoding error occurs
   */
  public byte[] getEncoded();

  /**
   * Returns the encoded form of this certification path, using the specified encoding.
   * @param encoding the name of the encoding to use
   * @return the encoded bytes
   * @throws CertificateEncodingException if an encoding error occurs or the encoding requested is not supported
   */
  public byte[] getEncoded(String encoding);

  /**
   * Returns the list of certificates in this certification path.
   * @return an immutable `List` of `Certificate`s (may be empty, but not null)
   */
  public List<? extends Certificate> getCertificates();
}

import java.security.cert.URICertStoreParameters;

/**
 * Parameters used as input for `CertStore` algorithms which use information contained in a URI to retrieve certificates and CRLs.
 */
public class URICertStoreParameters extends CertStoreParameters {

  /**
   * Creates an instance of `URICertStoreParameters` with the specified URI.
   * @param uri the URI which contains configuration information.
   * @throws NullPointerException if `uri` is null
   */
  public URICertStoreParameters(URI uri);

  /**
   * Returns the URI used to construct this `URICertStoreParameters` object.
   * @return the URI.
   */
  public URI getURI();

  /**
   * Returns a copy of this object.
   * @return the copy
   */
  public URICertStoreParameters clone();

  /**
   * Returns a hash code value for this parameters object.
   */
  public int hashCode();

  /**
   * Compares the specified object with this parameters object for equality.
   * @param p the object to test for equality with this parameters object.
   * @return true if the specified object is equal to this parameters object.
   */
  public boolean equals(Object p);

  /**
   * Returns a formatted string describing the parameters including the URI used to construct this object.
   * @return a formatted string describing the parameters
   */
  public String toString();
}

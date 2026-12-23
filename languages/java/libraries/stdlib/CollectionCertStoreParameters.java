import java.security.cert.CollectionCertStoreParameters;

/**
 * Parameters used as input for the Collection `CertStore` algorithm.
 */
public class CollectionCertStoreParameters extends CertStoreParameters {

  /**
   * Creates an instance of `CollectionCertStoreParameters` which will allow certificates and CRLs to be retrieved from the specified `Collection`.
   * @param collection a `Collection` of `Certificate`s and `CRL`s
   * @throws NullPointerException if `collection` is `null`
   */
  public CollectionCertStoreParameters(Collection<?> collection);

  /**
   * Creates an instance of `CollectionCertStoreParameters` with the default parameter values (an empty and immutable `Collection`).
   */
  public CollectionCertStoreParameters();

  /**
   * Returns the `Collection` from which `Certificate`s and `CRL`s are retrieved.
   * @return the `Collection` (never null)
   */
  public Collection<?> getCollection();

  /**
   * Returns a copy of this object.
   * @return the copy
   */
  public Object clone();

  /**
   * Returns a formatted string describing the parameters.
   * @return a formatted string describing the parameters
   */
  public String toString();
}

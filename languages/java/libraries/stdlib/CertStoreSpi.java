import java.security.cert.CertStoreSpi;

/**
 * The Service Provider Interface (SPI) for the `CertStore` class.
 */
public class CertStoreSpi {

  /**
   * Returns a `Collection` of `Certificate`s that match the specified selector.
   * @param selector A `CertSelector` used to select which `Certificate`s should be returned. Specify `null` to return all `Certificate`s (if supported).
   * @return A `Collection` of `Certificate`s that match the specified selector (never `null`)
   * @throws CertStoreException if an exception occurs
   */
  public Collection<? extends Certificate> engineGetCertificates(CertSelector selector);

  /**
   * Returns a `Collection` of `CRL`s that match the specified selector.
   * @param selector A `CRLSelector` used to select which `CRL`s should be returned. Specify `null` to return all `CRL`s (if supported).
   * @return A `Collection` of `CRL`s that match the specified selector (never `null`)
   * @throws CertStoreException if an exception occurs
   */
  public Collection<? extends CRL> engineGetCRLs(CRLSelector selector);
}

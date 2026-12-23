import java.security.cert.CertStoreParameters;

/**
 * A specification of `CertStore` parameters.
 */
public interface CertStoreParameters extends Cloneable {

  /**
   * Makes a copy of this `CertStoreParameters`.
   * @return a copy of this `CertStoreParameters`
   */
  public Object clone();
}

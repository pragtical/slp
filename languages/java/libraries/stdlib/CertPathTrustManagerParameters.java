import javax.net.ssl.CertPathTrustManagerParameters;

/**
 * A wrapper for CertPathParameters.
 */
public class CertPathTrustManagerParameters extends ManagerFactoryParameters {

  /**
   * Construct new CertPathTrustManagerParameters from the specified parameters.
   * @param parameters the CertPathParameters to be used
   * @throws NullPointerException if parameters is null
   */
  public CertPathTrustManagerParameters(CertPathParameters parameters);

  /**
   * Return a clone of the CertPathParameters encapsulated by this class.
   * @return a clone of the CertPathParameters encapsulated by this class.
   */
  public CertPathParameters getParameters();
}

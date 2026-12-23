import java.security.cert.CertPathBuilderResult;

/**
 * A specification of the result of a certification path builder algorithm.
 */
public interface CertPathBuilderResult extends Cloneable {

  /**
   * Returns the built certification path.
   * @return the certification path (never `null`)
   */
  public CertPath getCertPath();

  /**
   * Makes a copy of this `CertPathBuilderResult`.
   * @return a copy of this `CertPathBuilderResult`
   */
  public Object clone();
}

import java.security.cert.CertPathParameters;

/**
 * A specification of certification path algorithm parameters.
 */
public interface CertPathParameters extends Cloneable {

  /**
   * Makes a copy of this `CertPathParameters`.
   * @return a copy of this `CertPathParameters`
   */
  public Object clone();
}

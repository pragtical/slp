import javax.crypto.spec.PSource;

/**
 * This class specifies the source for encoding input P in OAEP Padding, as defined in the PKCS#1 v2.2 standard.
 */
public class PSource {

  /**
   * Returns the PSource algorithm name.
   * @return the PSource algorithm name.
   */
  public String getAlgorithm();
}

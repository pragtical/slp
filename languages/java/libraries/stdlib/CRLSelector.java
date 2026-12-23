import java.security.cert.CRLSelector;

/**
 * A selector that defines a set of criteria for selecting `CRL`s.
 */
public interface CRLSelector extends Cloneable {

  /**
   * Decides whether a `CRL` should be selected.
   * @param crl the `CRL` to be checked
   * @return `true` if the `CRL` should be selected, `false` otherwise
   */
  public boolean match(CRL crl);

  /**
   * Makes a copy of this `CRLSelector`.
   * @return a copy of this `CRLSelector`
   */
  public Object clone();
}

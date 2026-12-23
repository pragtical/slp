import java.security.cert.CertSelector;

/**
 * A selector that defines a set of criteria for selecting `Certificate`s.
 */
public interface CertSelector extends Cloneable {

  /**
   * Decides whether a `Certificate` should be selected.
   * @param cert the `Certificate` to be checked
   * @return `true` if the `Certificate` should be selected, `false` otherwise
   */
  public boolean match(Certificate cert);

  /**
   * Makes a copy of this `CertSelector`.
   * @return a copy of this `CertSelector`
   */
  public Object clone();
}

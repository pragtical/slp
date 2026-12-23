/**
 * A program element annotated `@Deprecated` is one that programmers are discouraged from using.
 */
public interface Deprecated {

  /**
   * Returns the version in which the annotated element became deprecated.
   * @return the version string
   */
  public String since();

  /**
   * Indicates whether the annotated element is subject to removal in a future version.
   * @return whether the element is subject to removal
   */
  public boolean forRemoval();
}

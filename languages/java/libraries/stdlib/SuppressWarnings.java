/**
 * Indicates the warnings to be suppressed at compile time in the annotated element, and in all elements contained in the annotated element.
 */
public interface SuppressWarnings {

  /**
   * The set of warnings that are to be suppressed by the compiler in the annotated element.
   * @return the set of warnings to be suppressed
   */
  public String[] value();
}

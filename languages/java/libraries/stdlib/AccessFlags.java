import java.lang.classfile.AccessFlags;

/**
 * Models the access flags for a class, method, or field.
 */
public interface AccessFlags extends ClassElement, MethodElement, FieldElement {

  /**
   * Returns the access flags, as a bit mask.
   */
  public int flagsMask();

  /**
   * Returns the access flags, as a set of flag enums.
   * @throws IllegalArgumentException if the flags mask has any undefined bit set
   */
  public Set<AccessFlag> flags();

  /**
   * Returns whether the specified flag is set.
   * @param flag the flag to test
   */
  public boolean has(AccessFlag flag);

  /**
   * {@return the `class` file location for this element, which is either class, method, or field}
   */
  public AccessFlag.Location location();
}

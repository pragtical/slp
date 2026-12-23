import java.lang.classfile.AttributedElement;

/**
 * A `ClassFileElement` describing a `class` file structure that has attributes, such as a `class` file, a field, a method, a `Code` attribute, or a record component.
 */
public interface AttributedElement extends ClassFileElement {

  /**
   * Returns the attributes of this structure.
   */
  public List<Attribute<?>> attributes();

  /**
   * Finds an attribute by name.
   * @param attr the attribute mapper
   * @return the attribute, or `Optional.empty()` if the attribute is not present
   */
  public Optional<T> findAttribute(AttributeMapper<T> attr);

  /**
   * Finds attributes by name.
   * @param attr the attribute mapper
   * @return the attributes, or an empty `List` if the attribute is not present
   */
  public List<T> findAttributes(AttributeMapper<T> attr);
}

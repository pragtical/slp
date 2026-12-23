import java.lang.classfile.CustomAttribute;

/**
 * Models a user-defined attribute in a `class` file.
 */
public class CustomAttribute extends Attribute, CodeElement, ClassElement, MethodElement, FieldElement {

  /**
   * Returns the `AttributeMapper` associated with this attribute.
   */
  public AttributeMapper<T> attributeMapper();

  /**
   * Returns the name of the attribute.
   */
  public Utf8Entry attributeName();

  /**
   * Return a textual representation of this `CustomAttribute` for diagnostics. Avoid relying on its exact formatting for persistence.
   */
  public String toString();
}

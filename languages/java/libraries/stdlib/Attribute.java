import java.lang.classfile.Attribute;

/**
 * Models an attribute (JVMS 4.7) in the `class` file format.
 */
public interface Attribute extends ClassFileElement {

  /**
   * Returns the name of the attribute.
   */
  public Utf8Entry attributeName();

  /**
   * Returns the `AttributeMapper` associated with this attribute.
   */
  public AttributeMapper<A> attributeMapper();
}

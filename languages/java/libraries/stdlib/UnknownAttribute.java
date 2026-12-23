import java.lang.classfile.attribute.UnknownAttribute;

/**
 * Models an unknown attribute read from a `class` file.
 */
public interface UnknownAttribute extends Attribute, ClassElement, MethodElement, FieldElement, CodeElement {

  /**
   * Returns the uninterpreted contents of the attribute payload.
   */
  public byte[] contents();
}

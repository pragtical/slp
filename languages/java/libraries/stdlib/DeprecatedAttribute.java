import java.lang.classfile.attribute.DeprecatedAttribute;

/**
 * Models the `Deprecated` attribute (JVMS 4.7.15), which indicates this structure has been superseded.
 */
public interface DeprecatedAttribute extends Attribute, ClassElement, MethodElement, FieldElement {

  /**
   * Returns a `Deprecated` attribute.
   */
  public static DeprecatedAttribute of();
}

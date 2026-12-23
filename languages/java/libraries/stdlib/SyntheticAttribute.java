import java.lang.classfile.attribute.SyntheticAttribute;

/**
 * Models the `Synthetic` attribute (JVMS 4.7.8), which marks a class member as implementation-specific artifacts.
 */
public interface SyntheticAttribute extends Attribute, ClassElement, MethodElement, FieldElement {

  /**
   * Returns a `Synthetic` attribute.
   */
  public static SyntheticAttribute of();
}

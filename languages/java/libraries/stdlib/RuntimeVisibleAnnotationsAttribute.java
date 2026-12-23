import java.lang.classfile.attribute.RuntimeVisibleAnnotationsAttribute;

/**
 * Models the `RuntimeVisibleAnnotations` attribute (JVMS 4.7.16), which stores declaration annotations on this structure that are visible to both `class` file consumers and `core reflection`.
 */
public interface RuntimeVisibleAnnotationsAttribute extends Attribute, ClassElement, MethodElement, FieldElement {

  /**
   * Returns the run-time visible declaration annotations on this structure.
   */
  public List<Annotation> annotations();

  /**
   * Returns a `RuntimeVisibleAnnotations` attribute.
   * @param annotations the annotations
   * @throws IllegalArgumentException if the number of annotations exceeds the limit of `u2`
   */
  public static RuntimeVisibleAnnotationsAttribute of(List<Annotation> annotations);

  /**
   * Returns a `RuntimeVisibleAnnotations` attribute.
   * @param annotations the annotations
   * @throws IllegalArgumentException if the number of annotations exceeds the limit of `u2`
   */
  public static RuntimeVisibleAnnotationsAttribute of(Annotation... annotations);
}

import java.lang.classfile.attribute.RuntimeInvisibleAnnotationsAttribute;

/**
 * Models the `RuntimeInvisibleAnnotations` attribute (JVMS 4.7.17), which stores declaration annotations on this structure that are visible to `class` file consumers but are not visible to `core reflection`.
 */
public interface RuntimeInvisibleAnnotationsAttribute extends Attribute, ClassElement, MethodElement, FieldElement {

  /**
   * Returns the run-time invisible declaration annotations on this structure.
   */
  public List<Annotation> annotations();

  /**
   * Returns a `RuntimeInvisibleAnnotations` attribute.
   * @param annotations the annotations
   * @throws IllegalArgumentException if the number of annotations exceeds the limit of `u2`
   */
  public static RuntimeInvisibleAnnotationsAttribute of(List<Annotation> annotations);

  /**
   * Returns a `RuntimeInvisibleAnnotations` attribute.
   * @param annotations the annotations
   * @throws IllegalArgumentException if the number of annotations exceeds the limit of `u2`
   */
  public static RuntimeInvisibleAnnotationsAttribute of(Annotation... annotations);
}

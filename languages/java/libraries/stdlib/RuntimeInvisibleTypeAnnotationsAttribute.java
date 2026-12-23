import java.lang.classfile.attribute.RuntimeInvisibleTypeAnnotationsAttribute;

/**
 * Models the `RuntimeInvisibleTypeAnnotations` attribute (JVMS 4.7.21), which stores type-use annotations for the annotated uses of types in this structure that are visible to `class` file consumers but are not visible to `core reflection`.
 */
public interface RuntimeInvisibleTypeAnnotationsAttribute extends Attribute, ClassElement, MethodElement, FieldElement, CodeElement {

  /**
   * {@return the run-time invisible annotations on uses of types in this structure}
   */
  public List<TypeAnnotation> annotations();

  /**
   * Returns a `RuntimeInvisibleTypeAnnotations` attribute.
   * @param annotations the annotations
   * @throws IllegalArgumentException if the number of annotations exceeds the limit of `u2`
   */
  public static RuntimeInvisibleTypeAnnotationsAttribute of(List<TypeAnnotation> annotations);

  /**
   * Returns a `RuntimeInvisibleTypeAnnotations` attribute.
   * @param annotations the annotations
   * @throws IllegalArgumentException if the number of annotations exceeds the limit of `u2`
   */
  public static RuntimeInvisibleTypeAnnotationsAttribute of(TypeAnnotation... annotations);
}

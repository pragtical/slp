import java.lang.classfile.attribute.RuntimeVisibleTypeAnnotationsAttribute;

/**
 * Models the `RuntimeVisibleTypeAnnotations` attribute (JVMS 4.7.20), which stores type-use annotations for the annotated uses of types in this structure that are visible to both `class` file consumers and `core reflection`.
 */
public interface RuntimeVisibleTypeAnnotationsAttribute extends Attribute, ClassElement, MethodElement, FieldElement, CodeElement {

  /**
   * {@return the run-time visible annotations on uses of types in this structure}
   */
  public List<TypeAnnotation> annotations();

  /**
   * Returns a `RuntimeVisibleTypeAnnotations` attribute.
   * @param annotations the annotations
   * @throws IllegalArgumentException if the number of annotations exceeds the limit of `u2`
   */
  public static RuntimeVisibleTypeAnnotationsAttribute of(List<TypeAnnotation> annotations);

  /**
   * Returns a `RuntimeVisibleTypeAnnotations` attribute.
   * @param annotations the annotations
   * @throws IllegalArgumentException if the number of annotations exceeds the limit of `u2`
   */
  public static RuntimeVisibleTypeAnnotationsAttribute of(TypeAnnotation... annotations);
}

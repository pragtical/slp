import java.lang.classfile.attribute.RuntimeVisibleParameterAnnotationsAttribute;

/**
 * Models the `RuntimeVisibleParameterAnnotations` attribute (JVMS 4.7.18), which stores declaration annotations on the method parameters of this method that are visible to both `class` file consumers and `core reflection`.
 */
public interface RuntimeVisibleParameterAnnotationsAttribute extends Attribute, MethodElement {

  /**
   * Returns the list of run-time visible annotations on the method parameters.
   */
  public List<List<Annotation>> parameterAnnotations();

  /**
   * Returns a `RuntimeVisibleParameterAnnotations` attribute.
   * @param parameterAnnotations a list of run-time visible annotations for each parameter
   * @throws IllegalArgumentException if the number of parameters exceeds the limit of `u1`, or the number of annotations on any parameter exceeds the limit of `u2`
   */
  public static RuntimeVisibleParameterAnnotationsAttribute of(List<List<Annotation>> parameterAnnotations);
}

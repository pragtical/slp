import java.lang.classfile.attribute.RuntimeInvisibleParameterAnnotationsAttribute;

/**
 * Models the `RuntimeInvisibleParameterAnnotations` attribute (JVMS 4.7.19), which stores declaration annotations on the method parameters of this method that are visible to `class` file consumers but are not visible to `core reflection`.
 */
public interface RuntimeInvisibleParameterAnnotationsAttribute extends Attribute, MethodElement {

  /**
   * Returns the list of run-time invisible annotations on the method parameters.
   */
  public List<List<Annotation>> parameterAnnotations();

  /**
   * Returns a `RuntimeInvisibleParameterAnnotations` attribute.
   * @param parameterAnnotations a list of run-time invisible annotations for each parameter
   * @throws IllegalArgumentException if the number of parameters exceeds the limit of `u1`, or the number of annotations on any parameter exceeds the limit of `u2`
   */
  public static RuntimeInvisibleParameterAnnotationsAttribute of(List<List<Annotation>> parameterAnnotations);
}

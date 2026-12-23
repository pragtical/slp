import java.lang.classfile.attribute.MethodParametersAttribute;

/**
 * Models the `MethodParameters` attribute (JVMS 4.7.24), which records reflective information about this method's parameters such as access modifiers.
 */
public interface MethodParametersAttribute extends Attribute, MethodElement {

  /**
   * Returns information about the parameters of the method.
   */
  public List<MethodParameterInfo> parameters();

  /**
   * Returns a `MethodParameters` attribute.
   * @param parameters the method parameter descriptions
   * @throws IllegalArgumentException if the number of parameters exceeds the limit of `u1`
   */
  public static MethodParametersAttribute of(List<MethodParameterInfo> parameters);

  /**
   * Returns a `MethodParameters` attribute.
   * @param parameters the method parameter descriptions
   * @throws IllegalArgumentException if the number of parameters exceeds the limit of `u1`
   */
  public static MethodParametersAttribute of(MethodParameterInfo... parameters);
}

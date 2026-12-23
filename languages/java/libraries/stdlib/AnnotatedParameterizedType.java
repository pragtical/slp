import java.lang.reflect.AnnotatedParameterizedType;

/**
 * `AnnotatedParameterizedType` represents the potentially annotated use of a parameterized type, whose type arguments may themselves represent annotated uses of types.
 */
public interface AnnotatedParameterizedType extends AnnotatedType {

  /**
   * Returns the potentially annotated actual type arguments of this parameterized type.
   * @return the potentially annotated actual type arguments of this parameterized type
   */
  public AnnotatedType[] getAnnotatedActualTypeArguments();

  /**
   * Returns the potentially annotated type that this type is a member of, if this type represents a nested type.
   * @return an `AnnotatedType` object representing the potentially annotated type that this type is a member of, or `null`
   * @throws TypeNotPresentException if the owner type refers to a non-existent class or interface declaration
   * @throws MalformedParameterizedTypeException if the owner type refers to a parameterized type that cannot be instantiated for any reason
   */
  public AnnotatedType getAnnotatedOwnerType();
}

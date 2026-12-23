import java.lang.reflect.ParameterizedType;

/**
 * ParameterizedType represents a parameterized type such as `Collection<String>`.
 */
public interface ParameterizedType extends Type {

  /**
   * Returns an array of `Type` objects representing the actual type arguments to this type.
   * @return an array of `Type` objects representing the actual type arguments to this type
   * @throws TypeNotPresentException if any of the actual type arguments refers to a non-existent class or interface declaration
   * @throws MalformedParameterizedTypeException if any of the actual type parameters refer to a parameterized type that cannot be instantiated for any reason
   */
  public Type[] getActualTypeArguments();

  /**
   * {@return the `Type` object representing the class or interface that declared this type}
   */
  public Type getRawType();

  /**
   * Returns a `Type` object representing the type that this type is a member of.
   * @return a `Type` object representing the type that this type is a member of. If this type is a top-level type, `null` is returned
   * @throws TypeNotPresentException if the owner type refers to a non-existent class or interface declaration
   * @throws MalformedParameterizedTypeException if the owner type refers to a parameterized type that cannot be instantiated for any reason
   */
  public Type getOwnerType();
}

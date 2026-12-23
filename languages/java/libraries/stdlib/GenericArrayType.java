import java.lang.reflect.GenericArrayType;

/**
 * `GenericArrayType` represents an array type whose component type is either a parameterized type or a type variable.
 */
public interface GenericArrayType extends Type {

  /**
   * Returns a `Type` object representing the component type of this array.
   * @return a `Type` object representing the component type of this array
   * @throws TypeNotPresentException if the underlying array type's component type refers to a non-existent class or interface declaration
   * @throws MalformedParameterizedTypeException if the underlying array type's component type refers to a parameterized type that cannot be instantiated for any reason
   */
  public Type getGenericComponentType();
}

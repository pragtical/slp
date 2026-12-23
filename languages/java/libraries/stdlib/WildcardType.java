import java.lang.reflect.WildcardType;

/**
 * WildcardType represents a wildcard type expression, such as `?`, `? extends Number`, or `? super Integer`.
 */
public interface WildcardType extends Type {

  /**
   * Returns an array of `Type` objects representing the upper bound(s) of this type variable.
   * @return an array of Types representing the upper bound(s) of this type variable
   * @throws TypeNotPresentException if any of the bounds refers to a non-existent type declaration
   * @throws MalformedParameterizedTypeException if any of the bounds refer to a parameterized type that cannot be instantiated for any reason
   */
  public Type[] getUpperBounds();

  /**
   * Returns an array of `Type` objects representing the lower bound(s) of this type variable.
   * @return an array of Types representing the lower bound(s) of this type variable
   * @throws TypeNotPresentException if any of the bounds refers to a non-existent type declaration
   * @throws MalformedParameterizedTypeException if any of the bounds refer to a parameterized type that cannot be instantiated for any reason
   */
  public Type[] getLowerBounds();
}

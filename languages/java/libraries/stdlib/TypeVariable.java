import java.lang.reflect.TypeVariable;

/**
 * TypeVariable is the common superinterface for type variables of kinds.
 */
public interface TypeVariable extends Type, AnnotatedElement {

  /**
   * Returns an array of `Type` objects representing the upper bound(s) of this type variable.
   * @throws TypeNotPresentException if any of the bounds refers to a non-existent type declaration
   * @throws MalformedParameterizedTypeException if any of the bounds refer to a parameterized type that cannot be instantiated for any reason
   * @return an array of `Type`s representing the upper bound(s) of this type variable
   */
  public Type[] getBounds();

  /**
   * Returns a `GenericDeclaration` object representing the generic declaration declared for this type variable.
   * @return the generic declaration declared for this type variable.
   */
  public D getGenericDeclaration();

  /**
   * Returns the name of this type variable, as it occurs in the source code.
   * @return the name of this type variable, as it appears in the source code
   */
  public String getName();

  /**
   * Returns an array of AnnotatedType objects that represent the use of types to denote the upper bounds of the type parameter represented by this TypeVariable.
   * @return an array of objects representing the upper bound(s) of the type variable
   */
  public AnnotatedType[] getAnnotatedBounds();
}

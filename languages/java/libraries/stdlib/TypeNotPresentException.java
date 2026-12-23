/**
 * Thrown when an application tries to access a type using a string representing the type's name, but no definition for the type with the specified name can be found.
 */
public class TypeNotPresentException extends RuntimeException {

  /**
   * Constructs a `TypeNotPresentException` for the named type or type variable with the specified cause.
   * @param typeName the fully qualified name of the unavailable type or type variable
   * @param cause the exception that was thrown when the system attempted to load the named type, or `null` if unavailable or inapplicable
   */
  public TypeNotPresentException(String typeName, Throwable cause);

  /**
   * Returns the fully qualified name of the unavailable type or type variable name.
   * @return the fully qualified name of the unavailable type or type variable name
   */
  public String typeName();
}

import java.lang.reflect.Type;

/**
 * Type is the common superinterface for all types in the Java programming language.
 */
public interface Type {

  /**
   * Returns a string describing this type, including information about any type parameters.
   * @return a string describing this type
   */
  public String getTypeName();
}

import java.lang.reflect.MalformedParameterizedTypeException;

/**
 * Thrown when a semantically malformed parameterized type is encountered by a reflective method that needs to instantiate it.
 */
public class MalformedParameterizedTypeException extends RuntimeException {

  /**
   * Constructs a `MalformedParameterizedTypeException` with no detail message.
   */
  public MalformedParameterizedTypeException();

  /**
   * Constructs a `MalformedParameterizedTypeException` with the given detail message.
   * @param message the detail message; may be `null`
   */
  public MalformedParameterizedTypeException(String message);
}

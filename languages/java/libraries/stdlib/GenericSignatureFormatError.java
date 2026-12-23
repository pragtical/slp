import java.lang.reflect.GenericSignatureFormatError;

/**
 * Thrown when a syntactically malformed signature attribute is encountered by a reflective method that needs to interpret the generic signature information for a class or interface, method or constructor.
 */
public class GenericSignatureFormatError extends ClassFormatError {

  /**
   * Constructs a new `GenericSignatureFormatError`.
   */
  public GenericSignatureFormatError();

  /**
   * Constructs a new `GenericSignatureFormatError` with the specified message.
   * @param message the detail message, may be `null`
   */
  public GenericSignatureFormatError(String message);
}

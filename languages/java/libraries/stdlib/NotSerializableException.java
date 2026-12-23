import java.io.NotSerializableException;

/**
 * Thrown when an instance is required to have a Serializable interface.
 */
public class NotSerializableException extends ObjectStreamException {

  /**
   * Constructs a NotSerializableException object with message string.
   * @param classname Class of the instance being serialized/deserialized.
   */
  public NotSerializableException(String classname);

  /**
   * Constructs a NotSerializableException object.
   */
  public NotSerializableException();
}

import java.util.concurrent.StructureViolationException;

/**
 * Thrown when a structure violation is detected.
 */
public class StructureViolationException extends RuntimeException {

  /**
   * Constructs a `StructureViolationException` with no detail message.
   */
  public StructureViolationException();

  /**
   * Constructs a `StructureViolationException` with the specified detail message.
   * @param message the detail message, can be null
   */
  public StructureViolationException(String message);
}

import java.io.ObjectInputValidation;

/**
 * Callback interface to allow validation of objects within a graph.
 */
public interface ObjectInputValidation {

  /**
   * Validates the object.
   * @throws InvalidObjectException If the object cannot validate itself.
   */
  public void validateObject();
}

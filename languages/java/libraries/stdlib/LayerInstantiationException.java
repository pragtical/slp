/**
 * Thrown when creating a `module layer` fails.
 */
public class LayerInstantiationException extends RuntimeException {

  /**
   * Constructs a `LayerInstantiationException` with no detail message.
   */
  public LayerInstantiationException();

  /**
   * Constructs a `LayerInstantiationException` with the given detail message.
   * @param msg The detail message; can be `null`
   */
  public LayerInstantiationException(String msg);

  /**
   * Constructs a `LayerInstantiationException` with the given cause.
   * @param cause The cause; can be `null`
   */
  public LayerInstantiationException(Throwable cause);

  /**
   * Constructs a `LayerInstantiationException` with the given detail message and cause.
   * @param msg The detail message; can be `null`
   * @param cause The cause; can be `null`
   */
  public LayerInstantiationException(String msg, Throwable cause);
}

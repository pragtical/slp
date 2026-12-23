/**
 * Thrown to indicate that an attempt has been made to store the wrong type of object into an array of objects.
 */
public class ArrayStoreException extends RuntimeException {

  /**
   * Constructs an `ArrayStoreException` with no detail message.
   */
  public ArrayStoreException();

  /**
   * Constructs an `ArrayStoreException` with the specified detail message.
   * @param s the detail message.
   */
  public ArrayStoreException(String s);
}

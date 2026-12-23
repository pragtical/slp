/**
 * Thrown to indicate that an array has been accessed with an illegal index.
 */
public class ArrayIndexOutOfBoundsException extends IndexOutOfBoundsException {

  /**
   * Constructs an `ArrayIndexOutOfBoundsException` with no detail message.
   */
  public ArrayIndexOutOfBoundsException();

  /**
   * Constructs an `ArrayIndexOutOfBoundsException` class with the specified detail message.
   * @param s the detail message.
   */
  public ArrayIndexOutOfBoundsException(String s);

  /**
   * Constructs a new `ArrayIndexOutOfBoundsException` class with an argument indicating the illegal index.
   * @param index the illegal index.
   */
  public ArrayIndexOutOfBoundsException(int index);
}

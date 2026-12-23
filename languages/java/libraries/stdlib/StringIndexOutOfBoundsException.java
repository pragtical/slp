/**
 * Thrown by `String` methods to indicate that an index is either negative or greater than the size of the string.
 */
public class StringIndexOutOfBoundsException extends IndexOutOfBoundsException {

  /**
   * Constructs a `StringIndexOutOfBoundsException` with no detail message.
   */
  public StringIndexOutOfBoundsException();

  /**
   * Constructs a `StringIndexOutOfBoundsException` with the specified detail message.
   * @param s the detail message.
   */
  public StringIndexOutOfBoundsException(String s);

  /**
   * Constructs a new `StringIndexOutOfBoundsException` class with an argument indicating the illegal index.
   * @param index the illegal index.
   */
  public StringIndexOutOfBoundsException(int index);
}

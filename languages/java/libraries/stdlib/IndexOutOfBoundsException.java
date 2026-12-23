/**
 * Thrown to indicate that an index of some sort (such as to an array, to a string, or to a vector) is out of range.
 */
public class IndexOutOfBoundsException extends RuntimeException {

  /**
   * Constructs an `IndexOutOfBoundsException` with no detail message.
   */
  public IndexOutOfBoundsException();

  /**
   * Constructs an `IndexOutOfBoundsException` with the specified detail message.
   * @param s the detail message
   */
  public IndexOutOfBoundsException(String s);

  /**
   * Constructs a new `IndexOutOfBoundsException` class with an argument indicating the illegal index.
   * @param index the illegal index.
   */
  public IndexOutOfBoundsException(int index);

  /**
   * Constructs a new `IndexOutOfBoundsException` class with an argument indicating the illegal index.
   * @param index the illegal index.
   */
  public IndexOutOfBoundsException(long index);
}

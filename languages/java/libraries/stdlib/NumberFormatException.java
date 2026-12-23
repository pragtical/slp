/**
 * Thrown to indicate that the application has attempted to convert a string to one of the numeric types, but that the string does not have the appropriate format.
 */
public class NumberFormatException extends IllegalArgumentException {

  /**
   * Constructs a `NumberFormatException` with no detail message.
   */
  public NumberFormatException();

  /**
   * Constructs a `NumberFormatException` with the specified detail message.
   * @param s the detail message.
   */
  public NumberFormatException(String s);
}

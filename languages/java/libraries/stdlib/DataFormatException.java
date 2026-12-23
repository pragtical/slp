import java.util.zip.DataFormatException;

/**
 * Signals that a data format error has occurred.
 */
public class DataFormatException extends Exception {

  /**
   * Constructs a DataFormatException with no detail message.
   */
  public DataFormatException();

  /**
   * Constructs a DataFormatException with the specified detail message.
   * @param s the String containing a detail message
   */
  public DataFormatException(String s);
}

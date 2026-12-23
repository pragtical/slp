import java.io.UTFDataFormatException;

/**
 * Signals that a malformed string in modified UTF-8 format has been read in a data input stream or by any class that implements the data input interface.
 */
public class UTFDataFormatException extends IOException {

  /**
   * Constructs a `UTFDataFormatException` with `null` as its error detail message.
   */
  public UTFDataFormatException();

  /**
   * Constructs a `UTFDataFormatException` with the specified detail message.
   * @param s the detail message.
   */
  public UTFDataFormatException(String s);
}

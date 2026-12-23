import java.util.zip.ZipException;

/**
 * Signals that a ZIP exception of some sort has occurred.
 */
public class ZipException extends IOException {

  /**
   * Constructs a `ZipException` with `null` as its error detail message.
   */
  public ZipException();

  /**
   * Constructs a `ZipException` with the specified detail message.
   * @param s the detail message.
   */
  public ZipException(String s);
}

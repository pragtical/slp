import java.util.zip.ZipError;

/**
 * Signals that an unrecoverable error has occurred.
 */
public class ZipError extends InternalError {

  /**
   * Constructs a ZipError with the given detail message.
   * @param s the `String` containing a detail message
   */
  public ZipError(String s);
}

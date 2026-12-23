import java.io.UnsupportedEncodingException;

/**
 * The Character Encoding is not supported.
 */
public class UnsupportedEncodingException extends IOException {

  /**
   * Constructs an UnsupportedEncodingException without a detail message.
   */
  public UnsupportedEncodingException();

  /**
   * Constructs an UnsupportedEncodingException with a detail message.
   * @param s Describes the reason for the exception.
   */
  public UnsupportedEncodingException(String s);
}

import java.nio.charset.UnsupportedCharsetException;

/**
 * Unchecked exception thrown when no support is available for a requested charset.
 */
public class UnsupportedCharsetException extends IllegalArgumentException {

  /**
   * Constructs an instance of this class.
   * @param charsetName The name of the unsupported charset
   */
  public UnsupportedCharsetException(String charsetName);

  /**
   * Retrieves the name of the unsupported charset.
   * @return The name of the unsupported charset
   */
  public String getCharsetName();
}

import java.nio.charset.IllegalCharsetNameException;

/**
 * Unchecked exception thrown when a string that is not a legal charset name is used as such.
 */
public class IllegalCharsetNameException extends IllegalArgumentException {

  /**
   * Constructs an instance of this class.
   * @param charsetName The illegal charset name
   */
  public IllegalCharsetNameException(String charsetName);

  /**
   * Retrieves the illegal charset name.
   * @return The illegal charset name
   */
  public String getCharsetName();
}

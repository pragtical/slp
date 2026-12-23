import java.nio.charset.MalformedInputException;

/**
 * Checked exception thrown when an input byte sequence is not legal for given charset, or an input character sequence is not a legal sixteen-bit Unicode sequence.
 */
public class MalformedInputException extends CharacterCodingException {

  /**
   * Constructs an `MalformedInputException` with the given length.
   * @param inputLength the length of the input
   */
  public MalformedInputException(int inputLength);

  /**
   * Returns the length of the input.
   */
  public int getInputLength();

  /**
   * Returns the message.
   */
  public String getMessage();
}

import java.nio.charset.UnmappableCharacterException;

/**
 * Checked exception thrown when an input character (or byte) sequence is valid but cannot be mapped to an output byte (or character) sequence.
 */
public class UnmappableCharacterException extends CharacterCodingException {

  /**
   * Constructs an `UnmappableCharacterException` with the given length.
   * @param inputLength the length of the input
   */
  public UnmappableCharacterException(int inputLength);

  /**
   * Returns the length of the input.
   */
  public int getInputLength();

  /**
   * Returns the message.
   */
  public String getMessage();
}

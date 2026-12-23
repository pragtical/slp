import java.nio.charset.CharsetEncoder;

/**
 * An engine that can transform a sequence of sixteen-bit Unicode characters into a sequence of bytes in a specific charset.
 */
public class CharsetEncoder {

  /**
   * Returns the charset that created this encoder.
   * @return This encoder's charset
   */
  public Charset charset();

  /**
   * Returns this encoder's replacement value.
   * @return This encoder's current replacement, which is never `null` and is never empty
   */
  public byte[] replacement();

  /**
   * Changes this encoder's replacement value.
   * @param newReplacement The new replacement; must not be `null`, must have non-zero length, must not be longer than the value returned by the `maxBytesPerChar` method, and must be `legal`
   * @return This encoder
   * @throws IllegalArgumentException If the preconditions on the parameter do not hold
   */
  public CharsetEncoder replaceWith(byte[] newReplacement);

  /**
   * Tells whether or not the given byte array is a legal replacement value for this encoder.
   * @param repl The byte array to be tested
   * @return `true` if, and only if, the given byte array is a legal replacement value for this encoder
   */
  public boolean isLegalReplacement(byte[] repl);

  /**
   * Returns this encoder's current action for malformed-input errors.
   * @return The current malformed-input action, which is never `null`
   */
  public CodingErrorAction malformedInputAction();

  /**
   * Changes this encoder's action for malformed-input errors.
   * @param newAction The new action; must not be `null`
   * @return This encoder
   * @throws IllegalArgumentException If the precondition on the parameter does not hold
   */
  public CharsetEncoder onMalformedInput(CodingErrorAction newAction);

  /**
   * Returns this encoder's current action for unmappable-character errors.
   * @return The current unmappable-character action, which is never `null`
   */
  public CodingErrorAction unmappableCharacterAction();

  /**
   * Changes this encoder's action for unmappable-character errors.
   * @param newAction The new action; must not be `null`
   * @return This encoder
   * @throws IllegalArgumentException If the precondition on the parameter does not hold
   */
  public CharsetEncoder onUnmappableCharacter(CodingErrorAction newAction);

  /**
   * Returns the average number of bytes that will be produced for each character of input.
   * @return The average number of bytes produced per character of input
   */
  public float averageBytesPerChar();

  /**
   * Returns the maximum number of bytes that will be produced for each character of input.
   * @return The maximum number of bytes that will be produced per character of input
   */
  public float maxBytesPerChar();

  /**
   * Encodes as many characters as possible from the given input buffer, writing the results to the given output buffer.
   * @param in The input character buffer
   * @param out The output byte buffer
   * @param endOfInput `true` if, and only if, the invoker can provide no additional input characters beyond those in the given buffer
   * @return A coder-result object describing the reason for termination
   * @throws CoderMalfunctionError If an invocation of the encodeLoop method threw an unexpected exception
   */
  public CoderResult encode(CharBuffer in, ByteBuffer out, boolean endOfInput);

  /**
   * Flushes this encoder.
   * @param out The output byte buffer
   * @return A coder-result object, either `CoderResult#UNDERFLOW` or `CoderResult#OVERFLOW`
   * @throws IllegalStateException If the previous step of the current encoding operation was an invocation neither of the `flush` method nor of the three-argument `encode` method with a value of `true` for the `endOfInput` parameter
   */
  public CoderResult flush(ByteBuffer out);

  /**
   * Resets this encoder, clearing any internal state.
   * @return This encoder
   */
  public CharsetEncoder reset();

  /**
   * Convenience method that encodes the remaining content of a single input character buffer into a newly-allocated byte buffer.
   * @param in The input character buffer
   * @return A newly-allocated byte buffer containing the result of the encoding operation. The buffer's position will be zero and its limit will follow the last byte written.
   * @throws IllegalStateException If an encoding operation is already in progress
   * @throws MalformedInputException If the character sequence starting at the input buffer's current position is not a legal sixteen-bit Unicode sequence and the current malformed-input action is `CodingErrorAction#REPORT`
   * @throws UnmappableCharacterException If the character sequence starting at the input buffer's current position cannot be mapped to an equivalent byte sequence and the current unmappable-character action is `CodingErrorAction#REPORT`
   * @throws OutOfMemoryError If the output byte buffer for the requested size of the input character buffer cannot be allocated
   */
  public ByteBuffer encode(CharBuffer in);

  /**
   * Tells whether or not this encoder can encode the given character.
   * @param c The given character
   * @return `true` if, and only if, this encoder can encode the given character
   * @throws IllegalStateException If an encoding operation is already in progress
   */
  public boolean canEncode(char c);

  /**
   * Tells whether or not this encoder can encode the given character sequence.
   * @param cs The given character sequence
   * @return `true` if, and only if, this encoder can encode the given character without throwing any exceptions and without performing any replacements
   * @throws IllegalStateException If an encoding operation is already in progress
   */
  public boolean canEncode(CharSequence cs);
}

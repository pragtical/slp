import java.nio.charset.CharsetDecoder;

/**
 * An engine that can transform a sequence of bytes in a specific charset into a sequence of sixteen-bit Unicode characters.
 */
public class CharsetDecoder {

  /**
   * Returns the charset that created this decoder.
   * @return This decoder's charset
   */
  public Charset charset();

  /**
   * Returns this decoder's replacement value.
   * @return This decoder's current replacement, which is never `null` and is never empty
   */
  public String replacement();

  /**
   * Changes this decoder's replacement value.
   * @param newReplacement The new replacement; must not be `null`, must have non-zero length, and must not be longer than the value returned by the `maxCharsPerByte` method
   * @return This decoder
   * @throws IllegalArgumentException If the preconditions on the parameter do not hold
   */
  public CharsetDecoder replaceWith(String newReplacement);

  /**
   * Returns this decoder's current action for malformed-input errors.
   * @return The current malformed-input action, which is never `null`
   */
  public CodingErrorAction malformedInputAction();

  /**
   * Changes this decoder's action for malformed-input errors.
   * @param newAction The new action; must not be `null`
   * @return This decoder
   * @throws IllegalArgumentException If the precondition on the parameter does not hold
   */
  public CharsetDecoder onMalformedInput(CodingErrorAction newAction);

  /**
   * Returns this decoder's current action for unmappable-character errors.
   * @return The current unmappable-character action, which is never `null`
   */
  public CodingErrorAction unmappableCharacterAction();

  /**
   * Changes this decoder's action for unmappable-character errors.
   * @param newAction The new action; must not be `null`
   * @return This decoder
   * @throws IllegalArgumentException If the precondition on the parameter does not hold
   */
  public CharsetDecoder onUnmappableCharacter(CodingErrorAction newAction);

  /**
   * Returns the average number of characters that will be produced for each byte of input.
   * @return The average number of characters produced per byte of input
   */
  public float averageCharsPerByte();

  /**
   * Returns the maximum number of characters that will be produced for each byte of input.
   * @return The maximum number of characters that will be produced per byte of input
   */
  public float maxCharsPerByte();

  /**
   * Decodes as many bytes as possible from the given input buffer, writing the results to the given output buffer.
   * @param in The input byte buffer
   * @param out The output character buffer
   * @param endOfInput `true` if, and only if, the invoker can provide no additional input bytes beyond those in the given buffer
   * @return A coder-result object describing the reason for termination
   * @throws CoderMalfunctionError If an invocation of the decodeLoop method threw an unexpected exception
   */
  public CoderResult decode(ByteBuffer in, CharBuffer out, boolean endOfInput);

  /**
   * Flushes this decoder.
   * @param out The output character buffer
   * @return A coder-result object, either `CoderResult#UNDERFLOW` or `CoderResult#OVERFLOW`
   * @throws IllegalStateException If the previous step of the current decoding operation was an invocation neither of the `flush` method nor of the three-argument `decode` method with a value of `true` for the `endOfInput` parameter
   */
  public CoderResult flush(CharBuffer out);

  /**
   * Resets this decoder, clearing any internal state.
   * @return This decoder
   */
  public CharsetDecoder reset();

  /**
   * Convenience method that decodes the remaining content of a single input byte buffer into a newly-allocated character buffer.
   * @param in The input byte buffer
   * @return A newly-allocated character buffer containing the result of the decoding operation. The buffer's position will be zero and its limit will follow the last character written.
   * @throws IllegalStateException If a decoding operation is already in progress
   * @throws MalformedInputException If the byte sequence starting at the input buffer's current position is not legal for this charset and the current malformed-input action is `CodingErrorAction#REPORT`
   * @throws UnmappableCharacterException If the byte sequence starting at the input buffer's current position cannot be mapped to an equivalent character sequence and the current unmappable-character action is `CodingErrorAction#REPORT`
   * @throws OutOfMemoryError If the output character buffer for the requested size of the input byte buffer cannot be allocated
   */
  public CharBuffer decode(ByteBuffer in);

  /**
   * Tells whether or not this decoder implements an auto-detecting charset.
   * @return `true` if, and only if, this decoder implements an auto-detecting charset
   */
  public boolean isAutoDetecting();

  /**
   * Tells whether or not this decoder has yet detected a charset (optional operation).
   * @return `true` if, and only if, this decoder has detected a specific charset
   * @throws UnsupportedOperationException If this decoder does not implement an auto-detecting charset
   */
  public boolean isCharsetDetected();

  /**
   * Retrieves the charset that was detected by this decoder (optional operation).
   * @return The charset detected by this auto-detecting decoder, or `null` if the charset has not yet been determined
   * @throws IllegalStateException If insufficient bytes have been read to determine a charset
   * @throws UnsupportedOperationException If this decoder does not implement an auto-detecting charset
   */
  public Charset detectedCharset();
}

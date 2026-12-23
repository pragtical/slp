import java.nio.charset.CoderResult;

/**
 * A description of the result state of a coder.
 */
public class CoderResult {

  /**
   * Returns a string describing this coder result.
   * @return A descriptive string
   */
  public String toString();

  /**
   * Tells whether or not this object describes an underflow condition.
   * @return `true` if, and only if, this object denotes underflow
   */
  public boolean isUnderflow();

  /**
   * Tells whether or not this object describes an overflow condition.
   * @return `true` if, and only if, this object denotes overflow
   */
  public boolean isOverflow();

  /**
   * Tells whether or not this object describes an error condition.
   * @return `true` if, and only if, this object denotes either a malformed-input error or an unmappable-character error
   */
  public boolean isError();

  /**
   * Tells whether or not this object describes a malformed-input error.
   * @return `true` if, and only if, this object denotes a malformed-input error
   */
  public boolean isMalformed();

  /**
   * Tells whether or not this object describes an unmappable-character error.
   * @return `true` if, and only if, this object denotes an unmappable-character error
   */
  public boolean isUnmappable();

  /**
   * Returns the length of the erroneous input described by this object (optional operation).
   * @return The length of the erroneous input, a positive integer
   * @throws UnsupportedOperationException If this object does not describe an error condition, that is, if the `isError` does not return `true`
   */
  public int length();

  /**
   * Result object indicating underflow, meaning that either the input buffer has been completely consumed or, if the input buffer is not yet empty, that additional input is required.
   */
  public static final CoderResult UNDERFLOW;

  /**
   * Result object indicating overflow, meaning that there is insufficient room in the output buffer.
   */
  public static final CoderResult OVERFLOW;

  /**
   * Static factory method that returns the unique object describing a malformed-input error of the given length.
   * @param length The given length
   * @return The requested coder-result object
   */
  public static CoderResult malformedForLength(int length);

  /**
   * Static factory method that returns the unique result object describing an unmappable-character error of the given length.
   * @param length The given length
   * @return The requested coder-result object
   */
  public static CoderResult unmappableForLength(int length);

  /**
   * Throws an exception appropriate to the result described by this object.
   * @throws BufferUnderflowException If this object is `#UNDERFLOW`
   * @throws BufferOverflowException If this object is `#OVERFLOW`
   * @throws MalformedInputException If this object represents a malformed-input error; the exception's length value will be that of this object
   * @throws UnmappableCharacterException If this object represents an unmappable-character error; the exception's length value will be that of this object
   * @throws CharacterCodingException `MalformedInputException` if this object represents a malformed-input error; `UnmappableCharacterException` if this object represents an unmappable-character error
   */
  public void throwException();
}

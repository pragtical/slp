import java.util.Base64;

/**
 * This class consists exclusively of static methods for obtaining encoders and decoders for the Base64 encoding scheme.
 */
public class Base64 {

  /**
   * Returns a `Encoder` that encodes using the Basic type base64 encoding scheme.
   * @return A Base64 encoder.
   */
  public static Encoder getEncoder();

  /**
   * Returns a `Encoder` that encodes using the URL and Filename safe type base64 encoding scheme.
   * @return A Base64 encoder.
   */
  public static Encoder getUrlEncoder();

  /**
   * Returns a `Encoder` that encodes using the MIME type base64 encoding scheme.
   * @return A Base64 encoder.
   */
  public static Encoder getMimeEncoder();

  /**
   * Returns a `Encoder` that encodes using the MIME type base64 encoding scheme with specified line length and line separators.
   * @param lineLength the length of each output line (rounded down to nearest multiple of 4). If the rounded down line length is not a positive value, the output will not be separated in lines
   * @param lineSeparator the line separator for each output line
   * @return A Base64 encoder.
   * @throws IllegalArgumentException if `lineSeparator` includes any character of "The Base64 Alphabet" as specified in Table 1 of RFC 2045.
   */
  public static Encoder getMimeEncoder(int lineLength, byte[] lineSeparator);

  /**
   * Returns a `Decoder` that decodes using the Basic type base64 encoding scheme.
   * @return A Base64 decoder.
   */
  public static Decoder getDecoder();

  /**
   * Returns a `Decoder` that decodes using the URL and Filename safe type base64 encoding scheme.
   * @return A Base64 decoder.
   */
  public static Decoder getUrlDecoder();

  /**
   * Returns a `Decoder` that decodes using the MIME type base64 decoding scheme.
   * @return A Base64 decoder.
   */
  public static Decoder getMimeDecoder();
}

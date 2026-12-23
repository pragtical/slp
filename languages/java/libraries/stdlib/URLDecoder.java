import java.net.URLDecoder;

/**
 * Utility class for HTML form decoding.
 */
public class URLDecoder {

  /**
   * Decodes a `x-www-form-urlencoded` string.
   * @param s the `String` to decode
   * @return the newly decoded `String`
   * @throws IllegalArgumentException if the implementation encounters malformed escape sequences
   */
  public static String decode(String s);

  /**
   * Decodes an `application/x-www-form-urlencoded` string using a specific encoding scheme.
   * @param s the `String` to decode
   * @param enc The name of a supported character encoding.
   * @return the newly decoded `String`
   * @throws UnsupportedEncodingException If character encoding needs to be consulted, but named character encoding is not supported
   * @throws IllegalArgumentException if the implementation encounters malformed escape sequences
   */
  public static String decode(String s, String enc);

  /**
   * Decodes an `application/x-www-form-urlencoded` string using a specific `Charset`.
   * @param s the `String` to decode
   * @param charset the given charset
   * @return the newly decoded `String`
   * @throws NullPointerException if `s` or `charset` is `null`
   * @throws IllegalArgumentException if the implementation encounters malformed escape sequences
   */
  public static String decode(String s, Charset charset);
}

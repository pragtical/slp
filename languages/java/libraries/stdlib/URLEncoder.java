import java.net.URLEncoder;

/**
 * Utility class for HTML form encoding.
 */
public class URLEncoder {

  /**
   * Translates a string into `x-www-form-urlencoded` format.
   * @param s `String` to be translated.
   * @return the translated `String`.
   */
  public static String encode(String s);

  /**
   * Translates a string into `application/x-www-form-urlencoded` format using a specific encoding scheme.
   * @param s `String` to be translated.
   * @param enc The name of a supported character encoding.
   * @return the translated `String`.
   * @throws UnsupportedEncodingException If the named encoding is not supported
   */
  public static String encode(String s, String enc);

  /**
   * Translates a string into `application/x-www-form-urlencoded` format using a specific `Charset`.
   * @param s `String` to be translated.
   * @param charset the given charset
   * @return the translated `String`.
   * @throws NullPointerException if `s` or `charset` is `null`.
   */
  public static String encode(String s, Charset charset);
}

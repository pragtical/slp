import java.net.IDN;

/**
 * Provides methods to convert internationalized domain names (IDNs) between a normal Unicode representation and an ASCII Compatible Encoding (ACE) representation.
 */
public class IDN {

  /**
   * Flag to allow processing of unassigned code points
   */
  public static final int ALLOW_UNASSIGNED;

  /**
   * Flag to turn on the check against STD-3 ASCII rules
   */
  public static final int USE_STD3_ASCII_RULES;

  /**
   * Translates a string from Unicode to ASCII Compatible Encoding (ACE), as defined by the ToASCII operation of RFC 3490.
   * @param input the string to be processed
   * @param flag process flag; can be 0 or any logical OR of possible flags
   * @return the translated `String`
   * @throws IllegalArgumentException if the input string doesn't conform to RFC 3490 specification
   */
  public static String toASCII(String input, int flag);

  /**
   * Translates a string from Unicode to ASCII Compatible Encoding (ACE), as defined by the ToASCII operation of RFC 3490.
   * @param input the string to be processed
   * @return the translated `String`
   * @throws IllegalArgumentException if the input string doesn't conform to RFC 3490 specification
   */
  public static String toASCII(String input);

  /**
   * Translates a string from ASCII Compatible Encoding (ACE) to Unicode, as defined by the ToUnicode operation of RFC 3490.
   * @param input the string to be processed
   * @param flag process flag; can be 0 or any logical OR of possible flags
   * @return the translated `String`
   */
  public static String toUnicode(String input, int flag);

  /**
   * Translates a string from ASCII Compatible Encoding (ACE) to Unicode, as defined by the ToUnicode operation of RFC 3490.
   * @param input the string to be processed
   * @return the translated `String`
   */
  public static String toUnicode(String input);
}

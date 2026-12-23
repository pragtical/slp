import java.util.StringTokenizer;

/**
 * The string tokenizer class allows an application to break a string into tokens.
 */
public class StringTokenizer extends Enumeration {

  /**
   * Constructs a string tokenizer for the specified string.
   * @param str a string to be parsed.
   * @param delim the delimiters.
   * @param returnDelims flag indicating whether to return the delimiters as tokens.
   * @throws NullPointerException if str is `null`
   */
  public StringTokenizer(String str, String delim, boolean returnDelims);

  /**
   * Constructs a string tokenizer for the specified string.
   * @param str a string to be parsed.
   * @param delim the delimiters.
   * @throws NullPointerException if str is `null`
   */
  public StringTokenizer(String str, String delim);

  /**
   * Constructs a string tokenizer for the specified string.
   * @param str a string to be parsed.
   * @throws NullPointerException if str is `null`
   */
  public StringTokenizer(String str);

  /**
   * Tests if there are more tokens available from this tokenizer's string.
   * @return `true` if and only if there is at least one token in the string after the current position; `false` otherwise.
   */
  public boolean hasMoreTokens();

  /**
   * Returns the next token from this string tokenizer.
   * @return the next token from this string tokenizer.
   * @throws NoSuchElementException if there are no more tokens in this tokenizer's string.
   */
  public String nextToken();

  /**
   * Returns the next token in this string tokenizer's string.
   * @param delim the new delimiters.
   * @return the next token, after switching to the new delimiter set.
   * @throws NoSuchElementException if there are no more tokens in this tokenizer's string.
   * @throws NullPointerException if delim is `null`
   */
  public String nextToken(String delim);

  /**
   * Returns the same value as the `hasMoreTokens` method.
   * @return `true` if there are more tokens; `false` otherwise.
   */
  public boolean hasMoreElements();

  /**
   * Returns the same value as the `nextToken` method, except that its declared return value is `Object` rather than `String`.
   * @return the next token in the string.
   * @throws NoSuchElementException if there are no more tokens in this tokenizer's string.
   */
  public Object nextElement();

  /**
   * Calculates the number of times that this tokenizer's `nextToken` method can be called before it generates an exception.
   * @return the number of tokens remaining in the string using the current delimiter set.
   */
  public int countTokens();
}

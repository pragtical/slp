import java.io.StreamTokenizer;

/**
 * The `StreamTokenizer` class takes an input stream and parses it into "tokens", allowing the tokens to be read one at a time.
 */
public class StreamTokenizer {

  /**
   * After a call to the `nextToken` method, this field contains the type of the token just read.
   */
  public int ttype;

  /**
   * A constant indicating that the end of the stream has been read.
   */
  public static final int TT_EOF;

  /**
   * A constant indicating that the end of the line has been read.
   */
  public static final int TT_EOL;

  /**
   * A constant indicating that a number token has been read.
   */
  public static final int TT_NUMBER;

  /**
   * A constant indicating that a word token has been read.
   */
  public static final int TT_WORD;

  /**
   * If the current token is a word token, this field contains a string giving the characters of the word token.
   */
  public String sval;

  /**
   * If the current token is a number, this field contains the value of that number.
   */
  public double nval;

  /**
   * Creates a stream tokenizer that parses the specified input stream.
   * @param is an input stream.
   */
  public StreamTokenizer(InputStream is);

  /**
   * Create a tokenizer that parses the given character stream.
   * @param r a Reader object providing the input stream.
   */
  public StreamTokenizer(Reader r);

  /**
   * Resets this tokenizer's syntax table so that all characters are "ordinary." See the `ordinaryChar` method for more information on a character being ordinary.
   */
  public void resetSyntax();

  /**
   * Specifies that all characters c in the range `low <= c <= high` are word constituents.
   * @param low the low end of the range.
   * @param hi the high end of the range.
   */
  public void wordChars(int low, int hi);

  /**
   * Specifies that all characters c in the range `low <= c <= high` are white space characters.
   * @param low the low end of the range.
   * @param hi the high end of the range.
   */
  public void whitespaceChars(int low, int hi);

  /**
   * Specifies that all characters c in the range `low <= c <= high` are "ordinary" in this tokenizer.
   * @param low the low end of the range.
   * @param hi the high end of the range.
   */
  public void ordinaryChars(int low, int hi);

  /**
   * Specifies that the character argument is "ordinary" in this tokenizer.
   * @param ch the character.
   */
  public void ordinaryChar(int ch);

  /**
   * Specifies that the character argument starts a single-line comment.
   * @param ch the character.
   */
  public void commentChar(int ch);

  /**
   * Specifies that matching pairs of this character delimit string constants in this tokenizer.
   * @param ch the character.
   */
  public void quoteChar(int ch);

  /**
   * Specifies that numbers should be parsed by this tokenizer.
   */
  public void parseNumbers();

  /**
   * Determines whether or not ends of line are treated as tokens.
   * @param flag `true` indicates that end-of-line characters are separate tokens; `false` indicates that end-of-line characters are white space.
   */
  public void eolIsSignificant(boolean flag);

  /**
   * Determines whether or not the tokenizer recognizes C-style comments.
   * @param flag `true` indicates to recognize and ignore C-style comments.
   */
  public void slashStarComments(boolean flag);

  /**
   * Determines whether or not the tokenizer recognizes C++-style comments.
   * @param flag `true` indicates to recognize and ignore C++-style comments.
   */
  public void slashSlashComments(boolean flag);

  /**
   * Determines whether or not word token are automatically lowercased.
   * @param fl `true` indicates that all word tokens should be lowercased.
   */
  public void lowerCaseMode(boolean fl);

  /**
   * Parses the next token from the input stream of this tokenizer.
   * @return the value of the `ttype` field.
   * @throws IOException if an I/O error occurs.
   */
  public int nextToken();

  /**
   * Causes the next call to the `nextToken` method of this tokenizer to return the current value in the `ttype` field, and not to modify the value in the `nval` or `sval` field.
   */
  public void pushBack();

  /**
   * Returns the current line number.
   * @return the current line number of this stream tokenizer.
   */
  public int lineno();

  /**
   * Returns the string representation of the current stream token and the line number it occurs on.
   * @return a string representation of the token
   */
  public String toString();
}

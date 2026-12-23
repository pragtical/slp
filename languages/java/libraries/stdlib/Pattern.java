import java.util.regex.Pattern;

/**
 * A compiled representation of a regular expression.
 */
public class Pattern extends Serializable {

  /**
   * Enables Unix lines mode.
   */
  public static final int UNIX_LINES;

  /**
   * Enables case-insensitive matching.
   */
  public static final int CASE_INSENSITIVE;

  /**
   * Permits whitespace and comments in pattern.
   */
  public static final int COMMENTS;

  /**
   * Enables multiline mode.
   */
  public static final int MULTILINE;

  /**
   * Enables literal parsing of the pattern.
   */
  public static final int LITERAL;

  /**
   * Enables dotall mode.
   */
  public static final int DOTALL;

  /**
   * Enables Unicode-aware case folding.
   */
  public static final int UNICODE_CASE;

  /**
   * Enables canonical equivalence.
   */
  public static final int CANON_EQ;

  /**
   * Enables the Unicode version of Predefined character classes and POSIX character classes.
   */
  public static final int UNICODE_CHARACTER_CLASS;

  /**
   * Compiles the given regular expression into a pattern.
   * @param regex The expression to be compiled
   * @return the given regular expression compiled into a pattern
   * @throws PatternSyntaxException If the expression's syntax is invalid
   */
  public static Pattern compile(String regex);

  /**
   * Compiles the given regular expression into a pattern with the given flags.
   * @param regex The expression to be compiled
   * @param flags Match flags, a bit mask that may include `#CASE_INSENSITIVE`, `#MULTILINE`, `#DOTALL`, `#UNICODE_CASE`, `#CANON_EQ`, `#UNIX_LINES`, `#LITERAL`, `#UNICODE_CHARACTER_CLASS` and `#COMMENTS`
   * @return the given regular expression compiled into a pattern with the given flags
   * @throws IllegalArgumentException If bit values other than those corresponding to the defined match flags are set in `flags`
   * @throws PatternSyntaxException If the expression's syntax is invalid
   */
  public static Pattern compile(String regex, int flags);

  /**
   * Returns the regular expression from which this pattern was compiled.
   * @return The source of this pattern
   */
  public String pattern();

  /**
   * Returns the string representation of this pattern.
   * @return The string representation of this pattern
   */
  public String toString();

  /**
   * Creates a matcher that will match the given input against this pattern.
   * @param input The character sequence to be matched
   * @return A new matcher for this pattern
   */
  public Matcher matcher(CharSequence input);

  /**
   * Returns this pattern's match flags.
   * @return The match flags specified when this pattern was compiled
   */
  public int flags();

  /**
   * Compiles the given regular expression and attempts to match the given input against it.
   * @param regex The expression to be compiled
   * @param input The character sequence to be matched
   * @return whether or not the regular expression matches on the input
   * @throws PatternSyntaxException If the expression's syntax is invalid
   */
  public static boolean matches(String regex, CharSequence input);

  /**
   * Splits the given input sequence around matches of this pattern.
   * @param input The character sequence to be split
   * @param limit The result threshold, as described above
   * @return The array of strings computed by splitting the input around matches of this pattern
   */
  public String[] split(CharSequence input, int limit);

  /**
   * Splits the given input sequence around matches of this pattern and returns both the strings and the matching delimiters.
   * @param input The character sequence to be split
   * @param limit The result threshold, as described above
   * @return The array of strings computed by splitting the input around matches of this pattern, alternating substrings and matching delimiters
   */
  public String[] splitWithDelimiters(CharSequence input, int limit);

  /**
   * Splits the given input sequence around matches of this pattern.
   * @param input The character sequence to be split
   * @return The array of strings computed by splitting the input around matches of this pattern
   */
  public String[] split(CharSequence input);

  /**
   * Returns a literal pattern `String` for the specified `String`.
   * @param s The string to be literalized
   * @return A literal string replacement
   */
  public static String quote(String s);

  /**
   * Returns an unmodifiable map from capturing group names to group numbers.
   * @return an unmodifiable map from capturing group names to group numbers
   */
  public Map<String, Integer> namedGroups();

  /**
   * Creates a predicate that tests if this pattern is found in a given input string.
   * @return The predicate which can be used for finding a match on a subsequence of a string
   */
  public Predicate<String> asPredicate();

  /**
   * Creates a predicate that tests if this pattern matches a given input string.
   * @return The predicate which can be used for matching an input string against this pattern.
   */
  public Predicate<String> asMatchPredicate();

  /**
   * Creates a stream from the given input sequence around matches of this pattern.
   * @param input The character sequence to be split
   * @return The stream of strings computed by splitting the input around matches of this pattern
   */
  public Stream<String> splitAsStream(CharSequence input);
}

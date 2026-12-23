import java.util.regex.Matcher;

/**
 * An engine that performs match operations on a `character sequence` by interpreting a `Pattern`.
 */
public class Matcher extends MatchResult {

  /**
   * Returns the pattern that is interpreted by this matcher.
   * @return The pattern for which this matcher was created
   */
  public Pattern pattern();

  /**
   * Returns the match state of this matcher as a `MatchResult`.
   * @return a `MatchResult` with the state of this matcher
   */
  public MatchResult toMatchResult();

  /**
   * Changes the `Pattern` that this `Matcher` uses to find matches with.
   * @param newPattern The new pattern used by this matcher
   * @return This matcher
   * @throws IllegalArgumentException If newPattern is `null`
   */
  public Matcher usePattern(Pattern newPattern);

  /**
   * Resets this matcher.
   * @return This matcher
   */
  public Matcher reset();

  /**
   * Resets this matcher with a new input sequence.
   * @param input The new input character sequence
   * @return This matcher
   */
  public Matcher reset(CharSequence input);

  /**
   * Returns the start index of the previous match.
   * @return The index of the first character matched
   * @throws IllegalStateException If no match has yet been attempted, or if the previous match operation failed
   */
  public int start();

  /**
   * Returns the start index of the subsequence captured by the given group during the previous match operation.
   * @param group The index of a capturing group in this matcher's pattern
   * @return The index of the first character captured by the group, or `-1` if the match was successful but the group itself did not match anything
   * @throws IllegalStateException If no match has yet been attempted, or if the previous match operation failed
   * @throws IndexOutOfBoundsException If there is no capturing group in the pattern with the given index
   */
  public int start(int group);

  /**
   * Returns the start index of the subsequence captured by the given named-capturing group during the previous match operation.
   * @param name The name of a named-capturing group in this matcher's pattern
   * @return The index of the first character captured by the group, or `-1` if the match was successful but the group itself did not match anything
   * @throws IllegalStateException If no match has yet been attempted, or if the previous match operation failed
   * @throws IllegalArgumentException If there is no capturing group in the pattern with the given name
   */
  public int start(String name);

  /**
   * Returns the offset after the last character matched.
   * @return The offset after the last character matched
   * @throws IllegalStateException If no match has yet been attempted, or if the previous match operation failed
   */
  public int end();

  /**
   * Returns the offset after the last character of the subsequence captured by the given group during the previous match operation.
   * @param group The index of a capturing group in this matcher's pattern
   * @return The offset after the last character captured by the group, or `-1` if the match was successful but the group itself did not match anything
   * @throws IllegalStateException If no match has yet been attempted, or if the previous match operation failed
   * @throws IndexOutOfBoundsException If there is no capturing group in the pattern with the given index
   */
  public int end(int group);

  /**
   * Returns the offset after the last character of the subsequence captured by the given named-capturing group during the previous match operation.
   * @param name The name of a named-capturing group in this matcher's pattern
   * @return The offset after the last character captured by the group, or `-1` if the match was successful but the group itself did not match anything
   * @throws IllegalStateException If no match has yet been attempted, or if the previous match operation failed
   * @throws IllegalArgumentException If there is no capturing group in the pattern with the given name
   */
  public int end(String name);

  /**
   * Returns the input subsequence matched by the previous match.
   * @return The (possibly empty) subsequence matched by the previous match, in string form or `null` if a matcher with a previous match has changed its `java.util.regex.Pattern`, but no new match has yet been attempted
   * @throws IllegalStateException If no match has yet been attempted, or if the previous match operation failed
   */
  public String group();

  /**
   * Returns the input subsequence captured by the given group during the previous match operation.
   * @param group The index of a capturing group in this matcher's pattern
   * @throws IllegalStateException If no match has yet been attempted, or if the previous match operation failed
   * @throws IndexOutOfBoundsException If there is no capturing group in the pattern with the given index
   */
  public String group(int group);

  /**
   * Returns the input subsequence captured by the given named-capturing group during the previous match operation.
   * @param name The name of a named-capturing group in this matcher's pattern
   * @return The (possibly empty) subsequence captured by the named group during the previous match, or `null` if the group failed to match part of the input
   * @throws IllegalStateException If no match has yet been attempted, or if the previous match operation failed
   * @throws IllegalArgumentException If there is no capturing group in the pattern with the given name
   */
  public String group(String name);

  /**
   * Returns the number of capturing groups in this matcher's pattern.
   * @return The number of capturing groups in this matcher's pattern
   */
  public int groupCount();

  /**
   * Attempts to match the entire region against the pattern.
   * @return `true` if, and only if, the entire region sequence matches this matcher's pattern
   */
  public boolean matches();

  /**
   * Attempts to find the next subsequence of the input sequence that matches the pattern.
   * @return `true` if, and only if, a subsequence of the input sequence matches this matcher's pattern
   */
  public boolean find();

  /**
   * Resets this matcher and then attempts to find the next subsequence of the input sequence that matches the pattern, starting at the specified index.
   * @param start the index to start searching for a match
   * @throws IndexOutOfBoundsException If start is less than zero or if start is greater than the length of the input sequence.
   * @return `true` if, and only if, a subsequence of the input sequence starting at the given index matches this matcher's pattern
   */
  public boolean find(int start);

  /**
   * Attempts to match the input sequence, starting at the beginning of the region, against the pattern.
   * @return `true` if, and only if, a prefix of the input sequence matches this matcher's pattern
   */
  public boolean lookingAt();

  /**
   * Returns a literal replacement `String` for the specified `String`.
   * @param s The string to be literalized
   * @return A literal string replacement
   */
  public static String quoteReplacement(String s);

  /**
   * Implements a non-terminal append-and-replace step.
   * @param sb The target string buffer
   * @param replacement The replacement string
   * @return This matcher
   * @throws IllegalStateException If no match has yet been attempted, or if the previous match operation failed
   * @throws IllegalArgumentException If the replacement string refers to a named-capturing group that does not exist in the pattern
   * @throws IndexOutOfBoundsException If the replacement string refers to a capturing group that does not exist in the pattern
   */
  public Matcher appendReplacement(StringBuffer sb, String replacement);

  /**
   * Implements a non-terminal append-and-replace step.
   * @param sb The target string builder
   * @param replacement The replacement string
   * @return This matcher
   * @throws IllegalStateException If no match has yet been attempted, or if the previous match operation failed
   * @throws IllegalArgumentException If the replacement string refers to a named-capturing group that does not exist in the pattern
   * @throws IndexOutOfBoundsException If the replacement string refers to a capturing group that does not exist in the pattern
   */
  public Matcher appendReplacement(StringBuilder sb, String replacement);

  /**
   * Implements a terminal append-and-replace step.
   * @param sb The target string buffer
   * @return The target string buffer
   */
  public StringBuffer appendTail(StringBuffer sb);

  /**
   * Implements a terminal append-and-replace step.
   * @param sb The target string builder
   * @return The target string builder
   */
  public StringBuilder appendTail(StringBuilder sb);

  /**
   * Replaces every subsequence of the input sequence that matches the pattern with the given replacement string.
   * @param replacement The replacement string
   * @return The string constructed by replacing each matching subsequence by the replacement string, substituting captured subsequences as needed
   */
  public String replaceAll(String replacement);

  /**
   * Replaces every subsequence of the input sequence that matches the pattern with the result of applying the given replacer function to the match result of this matcher corresponding to that subsequence.
   * @param replacer The function to be applied to the match result of this matcher that returns a replacement string.
   * @return The string constructed by replacing each matching subsequence with the result of applying the replacer function to that matched subsequence, substituting captured subsequences as needed.
   * @throws NullPointerException if the replacer function is null
   * @throws ConcurrentModificationException if it is detected, on a best-effort basis, that the replacer function modified this matcher's state
   */
  public String replaceAll(Function<MatchResult, String> replacer);

  /**
   * Returns a stream of match results for each subsequence of the input sequence that matches the pattern.
   * @return a sequential stream of match results.
   */
  public Stream<MatchResult> results();

  /**
   * Replaces the first subsequence of the input sequence that matches the pattern with the given replacement string.
   * @param replacement The replacement string
   * @return The string constructed by replacing the first matching subsequence by the replacement string, substituting captured subsequences as needed
   */
  public String replaceFirst(String replacement);

  /**
   * Replaces the first subsequence of the input sequence that matches the pattern with the result of applying the given replacer function to the match result of this matcher corresponding to that subsequence.
   * @param replacer The function to be applied to the match result of this matcher that returns a replacement string.
   * @return The string constructed by replacing the first matching subsequence with the result of applying the replacer function to the matched subsequence, substituting captured subsequences as needed.
   * @throws NullPointerException if the replacer function is null
   * @throws ConcurrentModificationException if it is detected, on a best-effort basis, that the replacer function modified this matcher's state
   */
  public String replaceFirst(Function<MatchResult, String> replacer);

  /**
   * Sets the limits of this matcher's region.
   * @param start The index to start searching at (inclusive)
   * @param end The index to end searching at (exclusive)
   * @throws IndexOutOfBoundsException If start or end is less than zero, if start is greater than the length of the input sequence, if end is greater than the length of the input sequence, or if start is greater than end.
   * @return this matcher
   */
  public Matcher region(int start, int end);

  /**
   * Reports the start index of this matcher's region.
   * @return The starting point of this matcher's region
   */
  public int regionStart();

  /**
   * Reports the end index (exclusive) of this matcher's region.
   * @return the ending point of this matcher's region
   */
  public int regionEnd();

  /**
   * Queries the transparency of region bounds for this matcher.
   * @return `true` iff this matcher is using transparent bounds, `false` otherwise.
   */
  public boolean hasTransparentBounds();

  /**
   * Sets the transparency of region bounds for this matcher.
   * @param b a boolean indicating whether to use opaque or transparent regions
   * @return this matcher
   */
  public Matcher useTransparentBounds(boolean b);

  /**
   * Queries the anchoring of region bounds for this matcher.
   * @return `true` iff this matcher is using anchoring bounds, `false` otherwise.
   */
  public boolean hasAnchoringBounds();

  /**
   * Sets the anchoring of region bounds for this matcher.
   * @param b a boolean indicating whether or not to use anchoring bounds.
   * @return this matcher
   */
  public Matcher useAnchoringBounds(boolean b);

  /**
   * Returns the string representation of this matcher.
   * @return The string representation of this matcher
   */
  public String toString();

  /**
   * Returns true if the end of input was hit by the search engine in the last match operation performed by this matcher.
   * @return true iff the end of input was hit in the last match; false otherwise
   */
  public boolean hitEnd();

  /**
   * Returns true if more input could change a positive match into a negative one.
   * @return true iff more input could change a positive match into a negative one.
   */
  public boolean requireEnd();

  /**
   * Returns an unmodifiable map from capturing group names to group numbers.
   * @return an unmodifiable map from capturing group names to group numbers
   * @throws UnsupportedOperationException if the implementation does not support named groups.
   */
  public Map<String, Integer> namedGroups();

  /**
   * Returns whether `this` contains a valid match from a previous match or find operation.
   * @return whether `this` contains a valid match
   * @throws UnsupportedOperationException if the implementation cannot report whether it has a match
   */
  public boolean hasMatch();
}

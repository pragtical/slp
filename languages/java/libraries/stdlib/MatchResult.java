import java.util.regex.MatchResult;

/**
 * The result of a match operation.
 */
public interface MatchResult {

  /**
   * Returns the start index of the match.
   * @return The index of the first character matched
   * @throws IllegalStateException If no match has yet been attempted, or if the previous match operation failed
   */
  public int start();

  /**
   * Returns the start index of the subsequence captured by the given group during this match.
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
   * Returns the offset after the last character of the subsequence captured by the given group during this match.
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
   * @return The (possibly empty) subsequence matched by the previous match, in string form
   * @throws IllegalStateException If no match has yet been attempted, or if the previous match operation failed
   */
  public String group();

  /**
   * Returns the input subsequence captured by the given group during the previous match operation.
   * @param group The index of a capturing group in this matcher's pattern
   * @return The (possibly empty) subsequence captured by the group during the previous match, or `null` if the group failed to match part of the input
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
   * Returns the number of capturing groups in this match result's pattern.
   * @return The number of capturing groups in this matcher's pattern
   */
  public int groupCount();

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

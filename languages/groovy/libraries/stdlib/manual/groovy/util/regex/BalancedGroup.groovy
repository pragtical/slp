import groovy.util.regex.BalancedGroup;

/** Use `groovy.util.regex.BalancedGroup` to access these members. */
class BalancedGroup {

  /** Finds balanced groups using MatchOptions.defaults. */
  static List<BalancedGroup> find(CharSequence text, String openRegex, String closeRegex);

  /** Finds balanced (nested) groups in text and returns them as a forest of BalancedGroup nodes. */
  static List<BalancedGroup> find(CharSequence text, String openRegex, String closeRegex, BalancedGroup.MatchOptions options);

  /** Returns the immediately nested balanced groups. */
  List<BalancedGroup> getChildren();

  /** Nesting depth of this node (0 for a root). */
  int getDepth();

  /** End index of getMatchedString() in the original input (exclusive). Length is getEnd() - getStart(), like .NET Capture.Length. */
  int getEnd();

  /** End index of the full balanced pair, always including the closing delimiter (exclusive). */
  int getFullEnd();

  /** Start index of the full balanced pair, always including the opening delimiter. */
  int getFullStart();

  /** Length of getMatchedString() (end - start). */
  int getLength();

  /** Returns the text captured for this group. */
  String getMatchedString();

  /** Returns the enclosing group, if any. */
  BalancedGroup getParent();

  /** Start index of getMatchedString() in the original input (inclusive). Comparable to .NET Capture.Index. */
  int getStart();

  /** Default options: nothing ignored, delimiters included. */
  static BalancedGroup.MatchOptions defaults();

  /** Returns a copy with the given ignore regex. */
  BalancedGroup.MatchOptions withIgnoreRegex(String ignoreRegex);

  /** Returns a copy with the given edge-inclusion policy. */
  BalancedGroup.MatchOptions withIncludeEdges(boolean includeEdges);

  /** Returns the matched text of this group. */
  String toString();

}

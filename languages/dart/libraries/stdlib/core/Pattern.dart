/// An interface for basic searches within strings.
class Pattern {

  /// Matches this pattern against the string repeatedly.
  ///
  /// If `start` is provided, matching will start at that index.
  Iterable<Match> allMatches(String string, [ int start = 0 ]);

  /// Matches this pattern against the start of `string`.
  ///
  /// Returns a match if the pattern matches a substring of `string` starting at `start`, and `null` if the pattern doesn't match at that point.
  Match? matchAsPrefix(String string, [ int start = 0 ]);

}

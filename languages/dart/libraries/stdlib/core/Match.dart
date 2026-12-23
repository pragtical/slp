/// A result from searching within a string.
///
/// A `Match` or an Iterable of `Match` objects is returned from the Pattern matching methods (Pattern.allMatches and Pattern.matchAsPrefix).
class Match {

  /// The index in the string after the last character of the match.
  int end;

  /// The string matched by the given `group`.
  ///
  /// If `group` is 0, returns the entire match of the pattern.
  String? group(int group);

  /// Returns the number of captured groups in the match.
  ///
  /// Some patterns may capture parts of the input that was used to compute the full match. This is the number of captured groups, which is also the maximal allowed argument to the group method.
  int groupCount;

  /// A list of the groups with the given indices.
  ///
  /// The list contains the strings returned by group for each index in `groupIndices`.
  List<String?> groups(List<int> groupIndices);

  /// The string on which this match was computed.
  String input;

  /// The string matched by the given `group`.
  ///
  /// If `group` is 0, returns the match of the pattern.
  String? operator [](int group);

  /// The pattern used to search in input.
  Pattern pattern;

  /// The index in the string where the match starts.
  int start;

}

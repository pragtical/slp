/// A regular expression match.
///
/// Regular expression matches are Matches. They also include the ability to retrieve the names for any named capture groups and to retrieve matches for named capture groups by name instead of by their index.
class RegExpMatch implements Match {

  /// The names of the named capture groups of pattern.
  Iterable<String> groupNames;

  /// The string captured by the named capture group `name`.
  ///
  /// Returns the substring of the input that the labeled capture group, labeled `name`, matched, or `null` if that capture group was not part of the match.
  String? namedGroup(String name);

  /// The pattern used to search in input.
  RegExp pattern;

}

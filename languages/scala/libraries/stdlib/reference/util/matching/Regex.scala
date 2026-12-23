import scala.util.matching.Regex

/** Members of `scala.util.matching.Regex` from the Scala standard library. */
class Regex {

  /** Tries to match a `java.lang.CharSequence`. */
  def unapplySeq(s: CharSequence): Option[List[String]]

  /** Tries to match the String representation of a `scala.Char`. */
  def unapplySeq(c: Char): Option[List[Char]]

  /** Tries to match on a `scala.util.matching.Regex.Match`. */
  def unapplySeq(m: Match): Option[List[String]]

  /** Returns all non-overlapping matches of this `Regex` in the given character sequence as a `scala.util.matching.Regex.MatchIterator`, which is a special `scala.collection.Iterator` that returns the matched strings but can also be queried for more data about the last match, such as capturing groups and start position. */
  def findAllIn(source: CharSequence): MatchIterator

  /** Returns all non-overlapping matches of this regexp in given character sequence as a `scala.collection.Iterator` of `scala.util.matching.Regex.Match`. */
  def findAllMatchIn(source: CharSequence): Iterator[Match]

  /** Returns an optional first matching string of this `Regex` in the given character sequence, or None if there is no match. */
  def findFirstIn(source: CharSequence): Option[String]

  /** Returns an optional first match of this `Regex` in the given character sequence, or None if it does not exist. */
  def findFirstMatchIn(source: CharSequence): Option[Match]

  /** Returns an optional match of this `Regex` at the beginning of the given character sequence, or None if it matches no prefix of the character sequence. */
  def findPrefixOf(source: CharSequence): Option[String]

  /** Returns an optional match of this `Regex` at the beginning of the given character sequence, or None if it matches no prefix of the character sequence. */
  def findPrefixMatchOf(source: CharSequence): Option[Match]

  /** Returns whether this `Regex` matches the given character sequence. */
  def matches(source: CharSequence): Boolean

  /** Replaces all matches by a string. */
  def replaceAllIn(target: CharSequence, replacement: String): String

  /** Replaces all matches using a replacer function. The replacer function takes a `scala.util.matching.Regex.Match` so that extra information can be obtained from the match. For example: */
  def replaceAllIn(target: CharSequence, replacer: Match => String): String

  /** Replaces some of the matches using a replacer function that returns an `scala.Option`. The replacer function takes a `scala.util.matching.Regex.Match` so that extra information can be obtained from the match. For example: */
  def replaceSomeIn(target: CharSequence, replacer: Match => Option[String]): String

  /** Replaces the first match by a string. */
  def replaceFirstIn(target: CharSequence, replacement: String): String

  /** Splits the provided character sequence around matches of this regexp. */
  def split(toSplit: CharSequence): Array[String]

  /** Creates a new Regex with the same pattern, but no requirement that the entire String matches in extractor patterns and `Regex#matches`. */
  def unanchored(): UnanchoredRegex

  /** The string defining the regular expression */
  def toString(): String

  /** The number of capturing groups in the pattern. (For a given successful match, some of those groups may not have matched any input.) */
  def groupCount(): Int

  /** The index of the first matched character, or -1 if nothing was matched */
  def start(): Int

  /** The index of the first matched character in group `i`, or -1 if nothing was matched for that group. */
  def start(i: Int): Int

  /** The index following the last matched character, or -1 if nothing was matched. */
  def end(): Int

  /** The index following the last matched character in group `i`, or -1 if nothing was matched for that group. */
  def end(i: Int): Int

  /** The matched string, or `null` if nothing was matched. */
  def matched(): String

  /** The matched string in group `i`, or `null` if nothing was matched. */
  def group(i: Int): String

  /** All capturing groups, i.e., not including `group(0)`. */
  def subgroups(): List[String]

  /** The char sequence before first character of match, or `null` if nothing was matched. */
  def before(): CharSequence

  /** The char sequence before first character of match in group `i`, or `null` if nothing was matched for that group. */
  def before(i: Int): CharSequence

  /** Returns char sequence after last character of match, or `null` if nothing was matched. */
  def after(): CharSequence

  /** The char sequence after last character of match in group `i`, or `null` if nothing was matched for that group. */
  def after(i: Int): CharSequence

  /** Returns the group with the given name. */
  def group(id: String): String

  /** The match itself with matcher-dependent lazy vals forced, so that match is valid even once matcher is advanced. */
  def force(): this.type

  /** Returns `true` if `next` will find a match. As a side effect, advance the underlying matcher if necessary; queries about the current match data pertain to the underlying matcher. */
  def hasNext(): Boolean

  /** The next matched substring of `source`. As a side effect, advance the underlying matcher if necessary. */
  def next(): String

  /** Converts to an iterator that yields `MatchData` elements instead of `String`s. */
  def matchData(): Iterator[Match]

  /** Quotes strings to be used literally in regex patterns. */
  def quote(text: String): String

  /** Quotes replacement strings to be used in replacement methods. */
  def quoteReplacement(text: String): String

}

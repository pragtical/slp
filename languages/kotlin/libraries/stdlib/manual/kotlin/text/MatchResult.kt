package kotlin.text

/** Represents the results from a single regular expression match. */
interface MatchResult {
}

/** Provides components for destructuring assignment of group values. */
class MatchResult.Destructured {
}

/** An instance of MatchResult.Destructured wrapper providing components for destructuring assignment of group values. */
val MatchResult.destructured: MatchResult.Destructured

/** A collection of groups matched by the regular expression. */
val MatchResult.groups: MatchGroupCollection

/** A list of matched indexed group values. */
val MatchResult.groupValues: List<String>

/** Returns a new MatchResult with the results for the next match, starting at the position at which the last match ended (at the character after the last matched character). */
fun MatchResult.next(): MatchResult?

/** The range of indices in the original string where match was captured. */
val MatchResult.range: IntRange

/** The substring from the input string captured by this match. */
val MatchResult.value: String

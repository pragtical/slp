package kotlin.text

/** Represents the results from a single capturing group within a MatchResult of Regex. */
class MatchGroup {
}

/** The value of captured group. */
class MatchGroup(value: String) {
}

/** The value of captured group. */
class MatchGroup(value: String, range: IntRange) {
}

/** The range of indices in the input string where group was captured. */
val MatchGroup.range: IntRange

/** Use `MatchGroup.value` to obtain `String`. */
val MatchGroup.value: String

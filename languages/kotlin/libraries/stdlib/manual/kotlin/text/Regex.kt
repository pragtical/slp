package kotlin.text

/** Represents a compiled regular expression. Provides functions to match strings in text with a pattern, replace the found occurrences and split text around matches. */
class Regex {
}

/** Use `Regex.Companion` from `kotlin.text`. See the [Kotlin reference](https://kotlinlang.org/api/core/kotlin-stdlib/kotlin.text/-regex/-companion/index.html). */
object Regex.Companion {
}

/** Indicates whether the regular expression can find at least one match in the specified input. */
fun Regex.containsMatchIn(input: CharSequence): Boolean

/** Returns the first match of a regular expression in the input, beginning at the specified startIndex. */
fun Regex.find(input: CharSequence, startIndex: Int = 0): MatchResult?

/** Returns a sequence of all occurrences of a regular expression within the input string, beginning at the specified startIndex. */
fun Regex.findAll(input: CharSequence, startIndex: Int = 0): Sequence<MatchResult>

/** Attempts to match a regular expression exactly at the specified index in the input char sequence. */
fun Regex.matchAt(input: CharSequence, index: Int): MatchResult?

/** Attempts to match the entire input CharSequence against the pattern. */
fun Regex.matchEntire(input: CharSequence): MatchResult?

/** Indicates whether the regular expression matches the entire input. */
fun Regex.matches(input: CharSequence): Boolean

/** Checks if a regular expression matches a part of the specified input char sequence exactly at the specified index. */
fun Regex.matchesAt(input: CharSequence, index: Int): Boolean

/** The set of options that were used to create this regular expression. */
val Regex.options: Set<RegexOption>

/** The pattern string of this regular expression. */
val Regex.pattern: String

/** Creates a regular expression from the specified pattern string and the default options. */
class Regex(pattern: String) {
}

/** Creates a regular expression from the specified pattern string and the specified single option. */
class Regex(pattern: String, option: RegexOption) {
}

/** Creates a regular expression from the specified pattern string and the specified set of options. */
class Regex(pattern: String, options: Set<RegexOption>) {
}

/** Replaces all occurrences of this regular expression in the specified input string with specified replacement expression. */
fun Regex.replace(input: CharSequence, replacement: String): String

/** Replaces all occurrences of this regular expression in the specified input string with the result of the given function transform that takes MatchResult and returns a string to be used as a replacement for that match. */
fun Regex.replace(input: CharSequence, transform: (MatchResult) -> CharSequence): String

/** Replaces the first occurrence of this regular expression in the specified input string with specified replacement expression. */
fun Regex.replaceFirst(input: CharSequence, replacement: String): String

/** Splits the input CharSequence to a list of strings around matches of this regular expression. */
fun Regex.split(input: CharSequence, limit: Int = 0): List<String>

/** Splits the input CharSequence to a sequence of strings around matches of this regular expression. */
fun Regex.splitToSequence(input: CharSequence, limit: Int = 0): Sequence<String>

/** Returns an instance of Pattern with the same pattern string and options as this instance of Regex has. */
fun Regex.toPattern(): Pattern

/** Returns the string representation of this regular expression, namely the pattern of this regular expression. */
fun Regex.toString(): String

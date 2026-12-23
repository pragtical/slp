package kotlin.text

/** A Comparator that orders strings ignoring character case.
 * @see kotlin.text.CASE_INSENSITIVE_ORDER */
val String.Companion.CASE_INSENSITIVE_ORDER: Comparator<String>

/** Returns the CharCategory corresponding to the specified category that represents a Java general category constant. */
fun CharCategory.Companion.valueOf(category: Int): CharCategory

/** Use `CharDirectionality.Companion.valueOf(directionality: Int)` to obtain `CharDirectionality`. */
fun CharDirectionality.Companion.valueOf(directionality: Int): CharDirectionality

/** Uses the provided format as a format string and returns a string obtained by substituting format specifiers in the format string with the provided arguments, using the default locale.
 * @see kotlin.text.format */
fun String.Companion.format(format: String, vararg args: Any?): String

/** Uses the provided format as a format string and returns a string obtained by substituting format specifiers in the format string with the provided arguments, using the specified locale. If locale is null then no localization is applied.
 * @see kotlin.text.format */
fun String.Companion.format(locale: Locale?, format: String, vararg args: Any?): String

/** The default hexadecimal format options. */
val HexFormat.Companion.Default: HexFormat

/** The hexadecimal format options configured to use upper-case hexadecimal digits. */
val HexFormat.Companion.UpperCase: HexFormat

/** Checks if the codepoint specified is a supplementary codepoint or not.
 * @see kotlin.text.isSupplementaryCodePoint */
fun Char.Companion.isSupplementaryCodePoint(codepoint: Int): Boolean

/** Checks if the specified high and low chars are Char.isHighSurrogate and Char.isLowSurrogate correspondingly.
 * @see kotlin.text.isSurrogatePair */
fun Char.Companion.isSurrogatePair(high: Char, low: Char): Boolean

/** Returns a regular expression pattern string that matches the specified literal string literally. No characters of that string will have special meaning when searching for an occurrence of the regular expression. */
fun Regex.Companion.escape(literal: String): String

/** Returns a literal replacement expression for the specified literal string. No characters of that string will have special meaning when it is used as a replacement string in Regex.replace function. */
fun Regex.Companion.escapeReplacement(literal: String): String

/** Returns a regular expression that matches the specified literal string literally. No characters of that string will have special meaning when searching for an occurrence of the regular expression. */
fun Regex.Companion.fromLiteral(literal: String): Regex

/** Converts the codepoint specified to a char array. If the codepoint is not supplementary, the method will return an array with one element otherwise it will return an array A with a high surrogate in A0 and a low surrogate in A1.
 * @see kotlin.text.toChars */
fun Char.Companion.toChars(codePoint: Int): CharArray

/** Converts a surrogate pair to a unicode code point. Doesn't validate that the characters are a valid surrogate pair.
 * @see kotlin.text.toCodePoint */
fun Char.Companion.toCodePoint(high: Char, low: Char): Int

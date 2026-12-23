package kotlin.text

/** Represents the character general category in the Unicode specification. */
class CharCategory : Enum<CharCategory> {
}

/** Two-letter code of this general category in the Unicode specification. */
val CharCategory.code: String

/** General category "Mc" in the Unicode specification. */
const val CharCategory.COMBINING_SPACING_MARK: CharCategory

/** Use `CharCategory.Companion` from `kotlin.text`. See the [Kotlin reference](https://kotlinlang.org/api/core/kotlin-stdlib/kotlin.text/-char-category/-companion/index.html). */
object CharCategory.Companion {
}

/** General category "Pc" in the Unicode specification. */
const val CharCategory.CONNECTOR_PUNCTUATION: CharCategory

/** Returns true if char character belongs to this category. */
fun CharCategory.contains(char: Char): Boolean

/** General category "Cc" in the Unicode specification. */
const val CharCategory.CONTROL: CharCategory

/** General category "Sc" in the Unicode specification. */
const val CharCategory.CURRENCY_SYMBOL: CharCategory

/** General category "Pd" in the Unicode specification. */
const val CharCategory.DASH_PUNCTUATION: CharCategory

/** General category "Nd" in the Unicode specification. */
const val CharCategory.DECIMAL_DIGIT_NUMBER: CharCategory

/** General category "Me" in the Unicode specification. */
const val CharCategory.ENCLOSING_MARK: CharCategory

/** General category "Pe" in the Unicode specification. */
const val CharCategory.END_PUNCTUATION: CharCategory

/** Returns an immutable kotlin.enums.EnumEntries list containing the constants of this enum type, in the order they're declared. */
val CharCategory.entries: EnumEntries<CharCategory>

/** General category "Pf" in the Unicode specification. */
const val CharCategory.FINAL_QUOTE_PUNCTUATION: CharCategory

/** General category "Cf" in the Unicode specification. */
const val CharCategory.FORMAT: CharCategory

/** General category "Pi" in the Unicode specification. */
const val CharCategory.INITIAL_QUOTE_PUNCTUATION: CharCategory

/** General category "Nl" in the Unicode specification. */
const val CharCategory.LETTER_NUMBER: CharCategory

/** General category "Zl" in the Unicode specification. */
const val CharCategory.LINE_SEPARATOR: CharCategory

/** General category "Ll" in the Unicode specification. */
const val CharCategory.LOWERCASE_LETTER: CharCategory

/** General category "Sm" in the Unicode specification. */
const val CharCategory.MATH_SYMBOL: CharCategory

/** General category "Lm" in the Unicode specification. */
const val CharCategory.MODIFIER_LETTER: CharCategory

/** General category "Sk" in the Unicode specification. */
const val CharCategory.MODIFIER_SYMBOL: CharCategory

/** General category "Mn" in the Unicode specification. */
const val CharCategory.NON_SPACING_MARK: CharCategory

/** General category "Lo" in the Unicode specification. */
const val CharCategory.OTHER_LETTER: CharCategory

/** General category "No" in the Unicode specification. */
const val CharCategory.OTHER_NUMBER: CharCategory

/** General category "Po" in the Unicode specification. */
const val CharCategory.OTHER_PUNCTUATION: CharCategory

/** General category "So" in the Unicode specification. */
const val CharCategory.OTHER_SYMBOL: CharCategory

/** General category "Zp" in the Unicode specification. */
const val CharCategory.PARAGRAPH_SEPARATOR: CharCategory

/** General category "Co" in the Unicode specification. */
const val CharCategory.PRIVATE_USE: CharCategory

/** General category "Zs" in the Unicode specification. */
const val CharCategory.SPACE_SEPARATOR: CharCategory

/** General category "Ps" in the Unicode specification. */
const val CharCategory.START_PUNCTUATION: CharCategory

/** General category "Cs" in the Unicode specification. */
const val CharCategory.SURROGATE: CharCategory

/** General category "Lt" in the Unicode specification. */
const val CharCategory.TITLECASE_LETTER: CharCategory

/** General category "Cn" in the Unicode specification. */
const val CharCategory.UNASSIGNED: CharCategory

/** General category "Lu" in the Unicode specification. */
const val CharCategory.UPPERCASE_LETTER: CharCategory

/** Use `CharCategory.value` to obtain `Int`. */
val CharCategory.value: Int

/** Returns the enum constant of this type with the specified name. The string must match exactly an identifier used to declare an enum constant in this type. (Extraneous whitespace characters are not permitted.) */
fun CharCategory.valueOf(value: String): CharCategory

/** Returns an array containing the constants of this enum type, in the order they're declared. */
fun CharCategory.values(): Array<CharCategory>

package kotlin.text

/** Represents the Unicode directionality of a character. Character directionality is used to calculate the visual ordering of text. */
class CharDirectionality : Enum<CharDirectionality> {
}

/** Weak bidirectional character type "AN" in the Unicode specification. */
const val CharDirectionality.ARABIC_NUMBER: CharDirectionality

/** Weak bidirectional character type "BN" in the Unicode specification. */
const val CharDirectionality.BOUNDARY_NEUTRAL: CharDirectionality

/** Weak bidirectional character type "CS" in the Unicode specification. */
const val CharDirectionality.COMMON_NUMBER_SEPARATOR: CharDirectionality

/** Use `CharDirectionality.Companion` from `kotlin.text`. See the [Kotlin reference](https://kotlinlang.org/api/core/kotlin-stdlib/kotlin.text/-char-directionality/-companion/index.html). */
object CharDirectionality.Companion {
}

/** Returns an immutable kotlin.enums.EnumEntries list containing the constants of this enum type, in the order they're declared. */
val CharDirectionality.entries: EnumEntries<CharDirectionality>

/** Weak bidirectional character type "EN" in the Unicode specification. */
const val CharDirectionality.EUROPEAN_NUMBER: CharDirectionality

/** Weak bidirectional character type "ES" in the Unicode specification. */
const val CharDirectionality.EUROPEAN_NUMBER_SEPARATOR: CharDirectionality

/** Weak bidirectional character type "ET" in the Unicode specification. */
const val CharDirectionality.EUROPEAN_NUMBER_TERMINATOR: CharDirectionality

/** Strong bidirectional character type "L" in the Unicode specification. */
const val CharDirectionality.LEFT_TO_RIGHT: CharDirectionality

/** Strong bidirectional character type "LRE" in the Unicode specification. */
const val CharDirectionality.LEFT_TO_RIGHT_EMBEDDING: CharDirectionality

/** Strong bidirectional character type "LRO" in the Unicode specification. */
const val CharDirectionality.LEFT_TO_RIGHT_OVERRIDE: CharDirectionality

/** Weak bidirectional character type "NSM" in the Unicode specification. */
const val CharDirectionality.NONSPACING_MARK: CharDirectionality

/** Neutral bidirectional character type "ON" in the Unicode specification. */
const val CharDirectionality.OTHER_NEUTRALS: CharDirectionality

/** Neutral bidirectional character type "B" in the Unicode specification. */
const val CharDirectionality.PARAGRAPH_SEPARATOR: CharDirectionality

/** Weak bidirectional character type "PDF" in the Unicode specification. */
const val CharDirectionality.POP_DIRECTIONAL_FORMAT: CharDirectionality

/** Strong bidirectional character type "R" in the Unicode specification. */
const val CharDirectionality.RIGHT_TO_LEFT: CharDirectionality

/** Strong bidirectional character type "AL" in the Unicode specification. */
const val CharDirectionality.RIGHT_TO_LEFT_ARABIC: CharDirectionality

/** Strong bidirectional character type "RLE" in the Unicode specification. */
const val CharDirectionality.RIGHT_TO_LEFT_EMBEDDING: CharDirectionality

/** Strong bidirectional character type "RLO" in the Unicode specification. */
const val CharDirectionality.RIGHT_TO_LEFT_OVERRIDE: CharDirectionality

/** Neutral bidirectional character type "S" in the Unicode specification. */
const val CharDirectionality.SEGMENT_SEPARATOR: CharDirectionality

/** Undefined bidirectional character type. Undefined char values have undefined directionality in the Unicode specification. */
const val CharDirectionality.UNDEFINED: CharDirectionality

/** Use `CharDirectionality.value` to obtain `Int`. */
val CharDirectionality.value: Int

/** Returns the enum constant of this type with the specified name. The string must match exactly an identifier used to declare an enum constant in this type. (Extraneous whitespace characters are not permitted.) */
fun CharDirectionality.valueOf(value: String): CharDirectionality

/** Returns an array containing the constants of this enum type, in the order they're declared. */
fun CharDirectionality.values(): Array<CharDirectionality>

/** Neutral bidirectional character type "WS" in the Unicode specification. */
const val CharDirectionality.WHITESPACE: CharDirectionality

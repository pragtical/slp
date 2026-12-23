package kotlin.text

/** Provides enumeration values to use to set regular expression options. */
class RegexOption : Enum<RegexOption> {
}

/** Enables equivalence by canonical decomposition. */
const val RegexOption.CANON_EQ: RegexOption

/** Permits whitespace and comments in pattern. */
const val RegexOption.COMMENTS: RegexOption

/** Enables the mode, when the expression . matches any character, including a line terminator. */
const val RegexOption.DOT_MATCHES_ALL: RegexOption

/** Returns an immutable kotlin.enums.EnumEntries list containing the constants of this enum type, in the order they're declared. */
val RegexOption.entries: EnumEntries<RegexOption>

/** Enables case-insensitive matching. Case comparison is Unicode-aware. */
const val RegexOption.IGNORE_CASE: RegexOption

/** Enables literal parsing of the pattern. */
const val RegexOption.LITERAL: RegexOption

/** Use `RegexOption.mask` to obtain `Int`. */
val RegexOption.mask: Int

/** Enables multiline mode. */
const val RegexOption.MULTILINE: RegexOption

/** Enables Unix lines mode. In this mode, only the '\n' is recognized as a line terminator. */
const val RegexOption.UNIX_LINES: RegexOption

/** Use `RegexOption.value` to obtain `String`. */
val RegexOption.value: String

/** Use `RegexOption.value` to obtain `Int`. */
val RegexOption.value: Int

/** Returns the enum constant of this type with the specified name. The string must match exactly an identifier used to declare an enum constant in this type. (Extraneous whitespace characters are not permitted.) */
fun RegexOption.valueOf(value: String): RegexOption

/** Returns an array containing the constants of this enum type, in the order they're declared. */
fun RegexOption.values(): Array<RegexOption>

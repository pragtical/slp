package kotlin

/** Possible levels of a deprecation. The level specifies how the deprecated element usages are reported in code. */
class DeprecationLevel : Enum<DeprecationLevel> {
}

/** Returns an immutable kotlin.enums.EnumEntries list containing the constants of this enum type, in the order they're declared. */
val DeprecationLevel.entries: EnumEntries<DeprecationLevel>

/** Usage of the deprecated element will be reported as an error. */
const val DeprecationLevel.ERROR: DeprecationLevel

/** Deprecated element will not be accessible from code. */
const val DeprecationLevel.HIDDEN: DeprecationLevel

/** Returns the enum constant of this type with the specified name. The string must match exactly an identifier used to declare an enum constant in this type. (Extraneous whitespace characters are not permitted.) */
fun DeprecationLevel.valueOf(value: String): DeprecationLevel

/** Returns an array containing the constants of this enum type, in the order they're declared. */
fun DeprecationLevel.values(): Array<DeprecationLevel>

/** Usage of the deprecated element will be reported as a warning. */
const val DeprecationLevel.WARNING: DeprecationLevel

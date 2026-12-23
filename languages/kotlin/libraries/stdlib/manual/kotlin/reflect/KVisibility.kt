package kotlin.reflect

/** Visibility is an aspect of a Kotlin declaration regulating where that declaration is accessible in the source code. Visibility can be changed with one of the following modifiers: public, protected, internal, private. */
class KVisibility : Enum<KVisibility> {
}

/** Returns an immutable kotlin.enums.EnumEntries list containing the constants of this enum type, in the order they're declared. */
val KVisibility.entries: EnumEntries<KVisibility>

/** Visibility of declarations marked with the internal modifier. */
const val KVisibility.INTERNAL: KVisibility

/** Visibility of declarations marked with the private modifier. */
const val KVisibility.PRIVATE: KVisibility

/** Visibility of declarations marked with the protected modifier. */
const val KVisibility.PROTECTED: KVisibility

/** Visibility of declarations marked with the public modifier, or with no modifier at all. */
const val KVisibility.PUBLIC: KVisibility

/** Returns the enum constant of this type with the specified name. The string must match exactly an identifier used to declare an enum constant in this type. (Extraneous whitespace characters are not permitted.) */
fun KVisibility.valueOf(value: String): KVisibility

/** Returns an array containing the constants of this enum type, in the order they're declared. */
fun KVisibility.values(): Array<KVisibility>

package kotlin

/** Returns an immutable kotlin.enums.EnumEntries list containing the constants of this enum type, in the order they're declared. */
val RequiresOptIn.Level.entries: EnumEntries<RequiresOptIn.Level>

/** Returns the enum constant of this type with the specified name. The string must match exactly an identifier used to declare an enum constant in this type. (Extraneous whitespace characters are not permitted.) */
fun RequiresOptIn.Level.valueOf(value: String): RequiresOptIn.Level

/** Returns an array containing the constants of this enum type, in the order they're declared. */
fun RequiresOptIn.Level.values(): Array<RequiresOptIn.Level>

package kotlin.reflect

/** Returns an immutable kotlin.enums.EnumEntries list containing the constants of this enum type, in the order they're declared. */
val KParameter.Kind.entries: EnumEntries<KParameter.Kind>

/** Returns the enum constant of this type with the specified name. The string must match exactly an identifier used to declare an enum constant in this type. (Extraneous whitespace characters are not permitted.) */
fun KParameter.Kind.valueOf(value: String): KParameter.Kind

/** Returns an array containing the constants of this enum type, in the order they're declared. */
fun KParameter.Kind.values(): Array<KParameter.Kind>

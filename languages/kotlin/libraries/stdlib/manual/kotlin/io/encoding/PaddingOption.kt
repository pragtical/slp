package kotlin.io.encoding

/** Returns an immutable kotlin.enums.EnumEntries list containing the constants of this enum type, in the order they're declared. */
val Base64.PaddingOption.entries: EnumEntries<Base64.PaddingOption>

/** Returns the enum constant of this type with the specified name. The string must match exactly an identifier used to declare an enum constant in this type. (Extraneous whitespace characters are not permitted.) */
fun Base64.PaddingOption.valueOf(value: String): Base64.PaddingOption

/** Returns an array containing the constants of this enum type, in the order they're declared. */
fun Base64.PaddingOption.values(): Array<Base64.PaddingOption>

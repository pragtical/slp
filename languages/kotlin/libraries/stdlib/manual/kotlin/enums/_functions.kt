package kotlin.enums

/** Returns EnumEntries list containing all enum entries for the given enum type T. */
fun <reified T : Enum<T>> enumEntries(): EnumEntries<T>

package kotlinx.cinterop.internal

/** Denotes property that is an alias to some enum entry. */
class CEnumEntryAlias {
}

/** Use `CEnumEntryAlias.entryName` to obtain `String`. */
val CEnumEntryAlias.entryName: String

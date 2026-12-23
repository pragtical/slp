package kotlin.io

/** An enumeration to describe possible walk directions. There are two of them: beginning from parents, ending with children, and beginning from children, ending with parents. Both use depth-first search. */
class FileWalkDirection : Enum<FileWalkDirection> {
}

/** Depth-first search, directory is visited AFTER its files */
const val FileWalkDirection.BOTTOM_UP: FileWalkDirection

/** Returns an immutable kotlin.enums.EnumEntries list containing the constants of this enum type, in the order they're declared. */
val FileWalkDirection.entries: EnumEntries<FileWalkDirection>

/** Depth-first search, directory is visited BEFORE its files */
const val FileWalkDirection.TOP_DOWN: FileWalkDirection

/** Returns the enum constant of this type with the specified name. The string must match exactly an identifier used to declare an enum constant in this type. (Extraneous whitespace characters are not permitted.) */
fun FileWalkDirection.valueOf(value: String): FileWalkDirection

/** Returns an array containing the constants of this enum type, in the order they're declared. */
fun FileWalkDirection.values(): Array<FileWalkDirection>

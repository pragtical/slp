package kotlin.io.path

/** An enumeration to provide walk options for the Path.walk function. The options can be combined to form the desired walk order and behavior. */
class PathWalkOption : Enum<PathWalkOption> {
}

/** Walks in breadth-first order. */
const val PathWalkOption.BREADTH_FIRST: PathWalkOption

/** Returns an immutable kotlin.enums.EnumEntries list containing the constants of this enum type, in the order they're declared. */
val PathWalkOption.entries: EnumEntries<PathWalkOption>

/** Follows symbolic links to the directories they point to. */
const val PathWalkOption.FOLLOW_LINKS: PathWalkOption

/** Includes directory paths in the resulting sequence of the walk. */
const val PathWalkOption.INCLUDE_DIRECTORIES: PathWalkOption

/** Returns the enum constant of this type with the specified name. The string must match exactly an identifier used to declare an enum constant in this type. (Extraneous whitespace characters are not permitted.) */
fun PathWalkOption.valueOf(value: String): PathWalkOption

/** Returns an array containing the constants of this enum type, in the order they're declared. */
fun PathWalkOption.values(): Array<PathWalkOption>

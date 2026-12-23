package kotlin.io.path

/** The result of the copyAction function passed to Path.copyToRecursively that specifies further actions when copying an entry. */
class CopyActionResult : Enum<CopyActionResult> {
}

/** Continue with the next entry in the traversal order. */
const val CopyActionResult.CONTINUE: CopyActionResult

/** Returns an immutable kotlin.enums.EnumEntries list containing the constants of this enum type, in the order they're declared. */
val CopyActionResult.entries: EnumEntries<CopyActionResult>

/** Skip the directory content, continue with the next entry outside the directory in the traversal order. For files this option is equivalent to CONTINUE. */
const val CopyActionResult.SKIP_SUBTREE: CopyActionResult

/** Stop the recursive copy function. The function will return without throwing exception. */
const val CopyActionResult.TERMINATE: CopyActionResult

/** Returns the enum constant of this type with the specified name. The string must match exactly an identifier used to declare an enum constant in this type. (Extraneous whitespace characters are not permitted.) */
fun CopyActionResult.valueOf(value: String): CopyActionResult

/** Returns an array containing the constants of this enum type, in the order they're declared. */
fun CopyActionResult.values(): Array<CopyActionResult>

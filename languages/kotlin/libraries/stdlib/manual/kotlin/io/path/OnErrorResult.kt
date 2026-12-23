package kotlin.io.path

/** The result of the onError function passed to Path.copyToRecursively that specifies further actions when an exception occurs. */
class OnErrorResult : Enum<OnErrorResult> {
}

/** Returns an immutable kotlin.enums.EnumEntries list containing the constants of this enum type, in the order they're declared. */
val OnErrorResult.entries: EnumEntries<OnErrorResult>

/** If the entry that caused the error is a directory, skip the directory and its content, and continue with the next entry outside this directory in the traversal order. Otherwise, skip this entry and continue with the next entry in the traversal order. */
const val OnErrorResult.SKIP_SUBTREE: OnErrorResult

/** Stop the recursive copy function. The function will return without throwing exception. To terminate the function with an exception rethrow instead. */
const val OnErrorResult.TERMINATE: OnErrorResult

/** Returns the enum constant of this type with the specified name. The string must match exactly an identifier used to declare an enum constant in this type. (Extraneous whitespace characters are not permitted.) */
fun OnErrorResult.valueOf(value: String): OnErrorResult

/** Returns an array containing the constants of this enum type, in the order they're declared. */
fun OnErrorResult.values(): Array<OnErrorResult>

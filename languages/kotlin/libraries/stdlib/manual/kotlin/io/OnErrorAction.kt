package kotlin.io

/** Enum that can be used to specify behaviour of the copyRecursively() function in exceptional conditions. */
class OnErrorAction : Enum<OnErrorAction> {
}

/** Returns an immutable kotlin.enums.EnumEntries list containing the constants of this enum type, in the order they're declared. */
val OnErrorAction.entries: EnumEntries<OnErrorAction>

/** Skip this file and go to the next. */
const val OnErrorAction.SKIP: OnErrorAction

/** Terminate the evaluation of the function. */
const val OnErrorAction.TERMINATE: OnErrorAction

/** Returns the enum constant of this type with the specified name. The string must match exactly an identifier used to declare an enum constant in this type. (Extraneous whitespace characters are not permitted.) */
fun OnErrorAction.valueOf(value: String): OnErrorAction

/** Returns an array containing the constants of this enum type, in the order they're declared. */
fun OnErrorAction.values(): Array<OnErrorAction>

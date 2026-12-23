package kotlin.contracts

/** Specifies how many times a function invokes its function parameter in place. */
class InvocationKind : Enum<InvocationKind> {
}

/** A function parameter will be invoked one or more times. */
const val InvocationKind.AT_LEAST_ONCE: InvocationKind

/** A function parameter will be invoked one time or not invoked at all. */
const val InvocationKind.AT_MOST_ONCE: InvocationKind

/** Returns an immutable kotlin.enums.EnumEntries list containing the constants of this enum type, in the order they're declared. */
val InvocationKind.entries: EnumEntries<InvocationKind>

/** A function parameter will be invoked exactly one time. */
const val InvocationKind.EXACTLY_ONCE: InvocationKind

/** A function parameter is called in place, but it's unknown how many times it can be called. */
const val InvocationKind.UNKNOWN: InvocationKind

/** Returns the enum constant of this type with the specified name. The string must match exactly an identifier used to declare an enum constant in this type. (Extraneous whitespace characters are not permitted.) */
fun InvocationKind.valueOf(value: String): InvocationKind

/** Returns an array containing the constants of this enum type, in the order they're declared. */
fun InvocationKind.values(): Array<InvocationKind>

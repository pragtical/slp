package kotlin.native.concurrent

/** Note: modern Kotlin/Native memory manager allows to share objects between threads without additional ceremonies, so TransferMode has effect only in legacy memory manager. */
class TransferMode : Enum<TransferMode> {
}

/** Returns an immutable kotlin.enums.EnumEntries list containing the constants of this enum type, in the order they're declared. */
val TransferMode.entries: EnumEntries<TransferMode>

/** Reachability check is performed. */
const val TransferMode.SAFE: TransferMode

/** Skip reachability check, can lead to mysterious crashes in an application. USE UNSAFE MODE ONLY IF ABSOLUTELY SURE WHAT YOU'RE DOING!!! */
const val TransferMode.UNSAFE: TransferMode

/** Use `TransferMode.value` to obtain `Int`. */
val TransferMode.value: Int

/** Returns the enum constant of this type with the specified name. The string must match exactly an identifier used to declare an enum constant in this type. (Extraneous whitespace characters are not permitted.) */
fun TransferMode.valueOf(value: String): TransferMode

/** Returns an array containing the constants of this enum type, in the order they're declared. */
fun TransferMode.values(): Array<TransferMode>

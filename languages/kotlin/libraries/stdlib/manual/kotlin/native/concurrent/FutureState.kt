package kotlin.native.concurrent

/** State of the future object. */
class FutureState : Enum<FutureState> {
}

/** Future is cancelled. */
const val FutureState.CANCELLED: FutureState

/** Future result is computed. */
const val FutureState.COMPUTED: FutureState

/** Returns an immutable kotlin.enums.EnumEntries list containing the constants of this enum type, in the order they're declared. */
val FutureState.entries: EnumEntries<FutureState>

/** Use `FutureState.INVALID` from `kotlin.native.concurrent`. See the [Kotlin reference](https://kotlinlang.org/api/core/kotlin-stdlib/kotlin.native.concurrent/-future-state/-i-n-v-a-l-i-d/index.html). */
const val FutureState.INVALID: FutureState

/** Future is scheduled for execution. */
const val FutureState.SCHEDULED: FutureState

/** Computation thrown an exception. */
const val FutureState.THROWN: FutureState

/** Use `FutureState.value` to obtain `Int`. */
val FutureState.value: Int

/** Returns the enum constant of this type with the specified name. The string must match exactly an identifier used to declare an enum constant in this type. (Extraneous whitespace characters are not permitted.) */
fun FutureState.valueOf(value: String): FutureState

/** Returns an array containing the constants of this enum type, in the order they're declared. */
fun FutureState.values(): Array<FutureState>

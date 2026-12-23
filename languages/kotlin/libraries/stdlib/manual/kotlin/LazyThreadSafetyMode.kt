package kotlin

/** Specifies how a Lazy instance synchronizes initialization and publication among multiple threads. On platforms with no notion of synchronization and threads (JS and WASM), all modes are considered equal to the default implementation. */
class LazyThreadSafetyMode : Enum<LazyThreadSafetyMode> {
}

/** Returns an immutable kotlin.enums.EnumEntries list containing the constants of this enum type, in the order they're declared. */
val LazyThreadSafetyMode.entries: EnumEntries<LazyThreadSafetyMode>

/** No locks are used to synchronize access and initialization of a Lazy instance value. If the instance is accessed from multiple threads, its behavior is unspecified. */
const val LazyThreadSafetyMode.NONE: LazyThreadSafetyMode

/** Initializer function can be called several times on concurrent access to an uninitialized Lazy instance value, but only one computed value will be used as the value of a Lazy instance and will be visible by all threads. */
const val LazyThreadSafetyMode.PUBLICATION: LazyThreadSafetyMode

/** Uses a lock to ensure that only a single thread can initialize a Lazy instance, and ensures that initialized value is visible by all threads. The lock used is both platform- and implementation- specific detail. */
const val LazyThreadSafetyMode.SYNCHRONIZED: LazyThreadSafetyMode

/** Returns the enum constant of this type with the specified name. The string must match exactly an identifier used to declare an enum constant in this type. (Extraneous whitespace characters are not permitted.) */
fun LazyThreadSafetyMode.valueOf(value: String): LazyThreadSafetyMode

/** Returns an array containing the constants of this enum type, in the order they're declared. */
fun LazyThreadSafetyMode.values(): Array<LazyThreadSafetyMode>

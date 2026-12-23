package kotlin

/** An extension to delegate a read-only property of type T to an instance of Lazy.
 * @see kotlin.getValue */
fun <T> Lazy<T>.getValue(thisRef: Any?, property: KProperty<*>): T

/** Represents a value with lazy initialization. */
interface Lazy<out T> {
}

/** Returns true if a value for this Lazy instance has been already initialized, and false otherwise. Once this function has returned true it stays true for the rest of lifetime of this Lazy instance. */
fun Lazy.isInitialized(): Boolean

/** Gets the lazily initialized value of the current Lazy instance. Once the value was initialized it must not change during the rest of lifetime of this Lazy instance. */
val Lazy.value: T

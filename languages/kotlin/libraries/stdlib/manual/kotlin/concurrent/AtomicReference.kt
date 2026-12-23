package kotlin.concurrent

/** An object reference that is always updated atomically. */
class AtomicReference<T> {
}

/** Creates a new AtomicReference initialized with the specified value. */
class AtomicReference(value: T) {
}

/** Atomically sets the value to the given new value if the current value equals the expected value and returns the old value in any case. */
fun AtomicReference.compareAndExchange(expected: T, newValue: T): T

/** Atomically sets the value to the given new value if the current value equals the expected value, returns true if the operation was successful and false only if the current value was not equal to the expected value. */
fun AtomicReference.compareAndSet(expected: T, newValue: T): Boolean

/** Atomically sets the value to the given new value and returns the old value. */
fun AtomicReference.getAndSet(newValue: T): T

/** Returns the string representation of the current value. */
fun AtomicReference.toString(): String

/** Use `AtomicReference.value` to obtain `T`. */
var AtomicReference.value: T

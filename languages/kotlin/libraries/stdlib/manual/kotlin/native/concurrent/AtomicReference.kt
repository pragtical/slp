package kotlin.native.concurrent

/** Use kotlin.concurrent.atomics.AtomicReference instead. */
class AtomicReference<T> {
}

/** Construct `AtomicReference` with `AtomicReference(value: T)`. */
class AtomicReference(value: T) {
}

/** Atomically sets the value to the given new value if the current value equals the expected value, returns true if the operation was successful and false only if the current value was not equal to the expected value. */
fun AtomicReference.compareAndSet(expected: T, newValue: T): Boolean

/** Atomically sets the value to the given new value if the current value equals the expected value and returns the old value in any case. */
fun AtomicReference.compareAndSwap(expected: T, newValue: T): T

/** Atomically sets the value to the given new value and returns the old value. */
fun AtomicReference.getAndSet(newValue: T): T

/** Returns the string representation of this object. */
fun AtomicReference.toString(): String

/** Use `AtomicReference.value` to obtain `T`. */
var AtomicReference.value: T

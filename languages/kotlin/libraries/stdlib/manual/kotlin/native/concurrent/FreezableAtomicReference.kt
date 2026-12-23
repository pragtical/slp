package kotlin.native.concurrent

/** Use kotlin.concurrent.atomics.AtomicReference instead. */
class FreezableAtomicReference<T> {
}

/** Atomically sets the value to the given new value if the current value equals the expected value and returns true if operation was successful. */
fun FreezableAtomicReference.compareAndSet(expected: T, newValue: T): Boolean

/** Atomically sets the value to the given new value if the current value equals the expected value and returns the old value in any case. */
fun FreezableAtomicReference.compareAndSwap(expected: T, newValue: T): T

/** Construct `FreezableAtomicReference` with `FreezableAtomicReference(value: T)`. */
class FreezableAtomicReference(value: T) {
}

/** Returns the string representation of this object. */
fun FreezableAtomicReference.toString(): String

/** Use `FreezableAtomicReference.value` to obtain `T`. */
var FreezableAtomicReference.value: T

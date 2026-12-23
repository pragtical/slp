package kotlin.concurrent.atomics

/** Casts the given AtomicBoolean instance to java.util.concurrent.atomic.AtomicBoolean.
 * @see kotlin.concurrent.atomics.asJavaAtomic */
fun AtomicBoolean.asJavaAtomic(): AtomicBoolean

/** Casts the given java.util.concurrent.atomic.AtomicBoolean instance to AtomicBoolean.
 * @see kotlin.concurrent.atomics.asKotlinAtomic */
fun AtomicBoolean.asKotlinAtomic(): AtomicBoolean

/** A Boolean value that may be updated atomically. */
class AtomicBoolean {
}

/** Creates a new AtomicBoolean initialized with the specified value. */
class AtomicBoolean(value: Boolean) {
}

/** Atomically stores the given new value into this AtomicBoolean if the current value equals the expected value and returns the old value in any case. */
fun AtomicBoolean.compareAndExchange(expectedValue: Boolean, newValue: Boolean): Boolean

/** Atomically stores the given new value into this AtomicBoolean if the current value equals the expected value, returns true if the operation was successful and false only if the current value was not equal to the expected value. */
fun AtomicBoolean.compareAndSet(expectedValue: Boolean, newValue: Boolean): Boolean

/** Atomically stores the given new value into this AtomicBoolean and returns the old value. */
fun AtomicBoolean.exchange(newValue: Boolean): Boolean

/** Atomically loads the value from this AtomicBoolean. */
fun AtomicBoolean.load(): Boolean

/** Atomically stores the new value into this AtomicBoolean. */
fun AtomicBoolean.store(newValue: Boolean): Unit

/** Returns the string representation of the current Boolean value. */
fun AtomicBoolean.toString(): String

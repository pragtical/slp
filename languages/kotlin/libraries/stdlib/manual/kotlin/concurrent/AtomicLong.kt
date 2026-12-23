package kotlin.concurrent

/** A Long value that is always updated atomically. For additional details about atomicity guarantees for reads and writes see kotlin.concurrent.Volatile. */
class AtomicLong {
}

/** Atomically adds the given value to the current value and returns the new value. */
fun AtomicLong.addAndGet(delta: Long): Long

/** Creates a new AtomicLong initialized with the specified value. */
class AtomicLong(value: Long) {
}

/** Atomically sets the value to the given new value if the current value equals the expected value and returns the old value in any case. */
fun AtomicLong.compareAndExchange(expected: Long, newValue: Long): Long

/** Atomically sets the value to the given new value if the current value equals the expected value, returns true if the operation was successful and false only if the current value was not equal to the expected value. */
fun AtomicLong.compareAndSet(expected: Long, newValue: Long): Boolean

/** Atomically decrements the current value by one and returns the new value. */
fun AtomicLong.decrementAndGet(): Long

/** Atomically adds the given value to the current value and returns the old value. */
fun AtomicLong.getAndAdd(delta: Long): Long

/** Atomically decrements the current value by one and returns the old value. */
fun AtomicLong.getAndDecrement(): Long

/** Atomically increments the current value by one and returns the old value. */
fun AtomicLong.getAndIncrement(): Long

/** Atomically sets the value to the given new value and returns the old value. */
fun AtomicLong.getAndSet(newValue: Long): Long

/** Atomically increments the current value by one and returns the new value. */
fun AtomicLong.incrementAndGet(): Long

/** Returns the string representation of the current value. */
fun AtomicLong.toString(): String

/** Use `AtomicLong.value` to obtain `Long`. */
var AtomicLong.value: Long

package kotlin.native.concurrent

/** Use kotlin.concurrent.atomics.AtomicLong instead. */
class AtomicLong {
}

/** Atomically adds the given value to the current value and returns the new value. */
fun AtomicLong.addAndGet(delta: Long): Long

/** Use addAndGet(delta: Long) instead. */
fun AtomicLong.addAndGet(delta: Int): Long

/** Construct `AtomicLong` with `AtomicLong(value: Long = 0)`. */
class AtomicLong(value: Long = 0) {
}

/** Atomically sets the value to the given new value if the current value equals the expected value, returns true if the operation was successful and false only if the current value was not equal to the expected value. */
fun AtomicLong.compareAndSet(expected: Long, newValue: Long): Boolean

/** Atomically sets the value to the given new value if the current value equals the expected value and returns the old value in any case. */
fun AtomicLong.compareAndSwap(expected: Long, newValue: Long): Long

/** Use decrementAndGet() or getAndDecrement() instead. */
fun AtomicLong.decrement(): Unit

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

/** Use incrementAndGet() or getAndIncrement() instead. */
fun AtomicLong.increment(): Unit

/** Atomically increments the current value by one and returns the new value. */
fun AtomicLong.incrementAndGet(): Long

/** Returns the string representation of this object. */
fun AtomicLong.toString(): String

/** Use `AtomicLong.value` to obtain `Long`. */
var AtomicLong.value: Long

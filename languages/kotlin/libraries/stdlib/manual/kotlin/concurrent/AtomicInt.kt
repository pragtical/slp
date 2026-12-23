package kotlin.concurrent

/** An Int value that is always updated atomically. For additional details about atomicity guarantees for reads and writes see kotlin.concurrent.Volatile. */
class AtomicInt {
}

/** Atomically adds the given value to the current value and returns the new value. */
fun AtomicInt.addAndGet(delta: Int): Int

/** Creates a new AtomicInt initialized with the specified value. */
class AtomicInt(value: Int) {
}

/** Atomically sets the value to the given new value if the current value equals the expected value and returns the old value in any case. */
fun AtomicInt.compareAndExchange(expected: Int, newValue: Int): Int

/** Atomically sets the value to the given new value if the current value equals the expected value, returns true if the operation was successful and false only if the current value was not equal to the expected value. */
fun AtomicInt.compareAndSet(expected: Int, newValue: Int): Boolean

/** Atomically decrements the current value by one and returns the new value. */
fun AtomicInt.decrementAndGet(): Int

/** Atomically adds the given value to the current value and returns the old value. */
fun AtomicInt.getAndAdd(delta: Int): Int

/** Atomically decrements the current value by one and returns the old value. */
fun AtomicInt.getAndDecrement(): Int

/** Atomically increments the current value by one and returns the old value. */
fun AtomicInt.getAndIncrement(): Int

/** Atomically sets the value to the given new value and returns the old value. */
fun AtomicInt.getAndSet(newValue: Int): Int

/** Atomically increments the current value by one and returns the new value. */
fun AtomicInt.incrementAndGet(): Int

/** Returns the string representation of the current value. */
fun AtomicInt.toString(): String

/** Use `AtomicInt.value` to obtain `Int`. */
var AtomicInt.value: Int

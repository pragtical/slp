package kotlin.native.concurrent

/** Use kotlin.concurrent.atomics.AtomicInt instead. */
class AtomicInt {
}

/** Atomically adds the given value to the current value and returns the new value. */
fun AtomicInt.addAndGet(delta: Int): Int

/** Construct `AtomicInt` with `AtomicInt(value: Int)`. */
class AtomicInt(value: Int) {
}

/** Atomically sets the value to the given new value if the current value equals the expected value, returns true if the operation was successful and false only if the current value was not equal to the expected value. */
fun AtomicInt.compareAndSet(expected: Int, newValue: Int): Boolean

/** Atomically sets the value to the given new value if the current value equals the expected value and returns the old value in any case. */
fun AtomicInt.compareAndSwap(expected: Int, newValue: Int): Int

/** Use decrementAndGet() or getAndDecrement() instead. */
fun AtomicInt.decrement(): Unit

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

/** Use incrementAndGet() or getAndIncrement() instead. */
fun AtomicInt.increment(): Unit

/** Atomically increments the current value by one and returns the new value. */
fun AtomicInt.incrementAndGet(): Int

/** Returns the string representation of this object. */
fun AtomicInt.toString(): String

/** Use `AtomicInt.value` to obtain `Int`. */
var AtomicInt.value: Int

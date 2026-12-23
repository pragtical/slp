package kotlin.concurrent.atomics

/** Casts the given AtomicInt instance to java.util.concurrent.atomic.AtomicInteger.
 * @see kotlin.concurrent.atomics.asJavaAtomic */
fun AtomicInt.asJavaAtomic(): AtomicInteger

/** An Int value that may be updated atomically. */
class AtomicInt {
}

/** Atomically adds the given value to the current value of this AtomicInt and returns the new value. */
fun AtomicInt.addAndFetch(delta: Int): Int

/** Use addAndFetch(newValue: Int) instead. */
fun AtomicInt.addAndGet(delta: Int): Int

/** Creates a new AtomicInt initialized with the specified value. */
class AtomicInt(value: Int) {
}

/** Atomically stores the given new value into this AtomicInt if the current value equals the expected value and returns the old value in any case. */
fun AtomicInt.compareAndExchange(expectedValue: Int, newValue: Int): Int

/** Atomically stores the given new value into this AtomicInt if the current value equals the expected value, returns true if the operation was successful and false only if the current value was not equal to the expected value. */
fun AtomicInt.compareAndSet(expectedValue: Int, newValue: Int): Boolean

/** Use decrementAndFetch() instead. */
fun AtomicInt.decrementAndGet(): Int

/** Atomically stores the given new value into this AtomicInt and returns the old value. */
fun AtomicInt.exchange(newValue: Int): Int

/** Atomically adds the given value to the current value of this AtomicInt and returns the old value. */
fun AtomicInt.fetchAndAdd(delta: Int): Int

/** Use fetchAndAdd(newValue: Int) instead. */
fun AtomicInt.getAndAdd(delta: Int): Int

/** Use fetchAndDecrement() instead. */
fun AtomicInt.getAndDecrement(): Int

/** Use fetchAndIncrement() instead. */
fun AtomicInt.getAndIncrement(): Int

/** Use exchange(newValue: Int) instead. */
fun AtomicInt.getAndSet(newValue: Int): Int

/** Use incrementAndFetch() instead. */
fun AtomicInt.incrementAndGet(): Int

/** Atomically loads the value from this AtomicInt. */
fun AtomicInt.load(): Int

/** Atomically stores the new value into this AtomicInt. */
fun AtomicInt.store(newValue: Int): Unit

/** Returns the string representation of the underlying Int value. */
fun AtomicInt.toString(): String

/** Use `AtomicInt.value` to obtain `Int`. */
var AtomicInt.value: Int

/** Atomically decrements the current value of this AtomicInt by one and returns the new value.
 * @see kotlin.concurrent.atomics.decrementAndFetch */
fun AtomicInt.decrementAndFetch(): Int

/** Atomically decrements the current value of this AtomicInt by one and returns the old value.
 * @see kotlin.concurrent.atomics.fetchAndDecrement */
fun AtomicInt.fetchAndDecrement(): Int

/** Atomically increments the current value of this AtomicInt by one and returns the old value.
 * @see kotlin.concurrent.atomics.fetchAndIncrement */
fun AtomicInt.fetchAndIncrement(): Int

/** Atomically updates the value of this AtomicInt with the value obtained by calling the transform function on the current value and returns the value replaced by the updated one.
 * @see kotlin.concurrent.atomics.fetchAndUpdate */
fun AtomicInt.fetchAndUpdate(transform: (Int) -> Int): Int

/** Atomically increments the current value of this AtomicInt by one and returns the new value.
 * @see kotlin.concurrent.atomics.incrementAndFetch */
fun AtomicInt.incrementAndFetch(): Int

/** Atomically subtracts the given value from the current value of this AtomicInt.
 * @see kotlin.concurrent.atomics.minusAssign */
fun AtomicInt.minusAssign(delta: Int): Unit

/** Atomically adds the given value to the current value of this AtomicInt.
 * @see kotlin.concurrent.atomics.plusAssign */
fun AtomicInt.plusAssign(delta: Int): Unit

/** Atomically updates the value of this AtomicInt with the value obtained by calling the transform function on the current value.
 * @see kotlin.concurrent.atomics.update */
fun AtomicInt.update(transform: (Int) -> Int): Unit

/** Atomically updates the value of this AtomicInt with the value obtained by calling the transform function on the current value and returns the new value.
 * @see kotlin.concurrent.atomics.updateAndFetch */
fun AtomicInt.updateAndFetch(transform: (Int) -> Int): Int

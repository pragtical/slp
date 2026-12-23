package kotlin.concurrent.atomics

/** Casts the given AtomicLong instance to java.util.concurrent.atomic.AtomicLong.
 * @see kotlin.concurrent.atomics.asJavaAtomic */
fun AtomicLong.asJavaAtomic(): AtomicLong

/** Casts the given java.util.concurrent.atomic.AtomicLong instance to AtomicLong.
 * @see kotlin.concurrent.atomics.asKotlinAtomic */
fun AtomicLong.asKotlinAtomic(): AtomicLong

/** A Long value that may be updated atomically. */
class AtomicLong {
}

/** Atomically adds the given value to the current value of this AtomicLong and returns the new value. */
fun AtomicLong.addAndFetch(delta: Long): Long

/** Use addAndFetch(newValue: Long) instead. */
fun AtomicLong.addAndGet(delta: Long): Long

/** Creates a new AtomicLong initialized with the specified value. */
class AtomicLong(value: Long) {
}

/** Atomically stores the given new value into this AtomicLong if the current value equals the expected value and returns the old value in any case. */
fun AtomicLong.compareAndExchange(expectedValue: Long, newValue: Long): Long

/** Atomically stores the given new value into this AtomicLong if the current value equals the expected value, returns true if the operation was successful and false only if the current value was not equal to the expected value. */
fun AtomicLong.compareAndSet(expectedValue: Long, newValue: Long): Boolean

/** Use decrementAndFetch() instead. */
fun AtomicLong.decrementAndGet(): Long

/** Atomically stores the given new value into this AtomicLong. and returns the old value. */
fun AtomicLong.exchange(newValue: Long): Long

/** Atomically adds the given value to the current value of this AtomicLong and returns the old value. */
fun AtomicLong.fetchAndAdd(delta: Long): Long

/** Use fetchAndAdd(newValue: Long) instead. */
fun AtomicLong.getAndAdd(delta: Long): Long

/** Use fetchAndDecrement() instead. */
fun AtomicLong.getAndDecrement(): Long

/** Use fetchAndIncrement() instead. */
fun AtomicLong.getAndIncrement(): Long

/** Use exchange(newValue: Long) instead. */
fun AtomicLong.getAndSet(newValue: Long): Long

/** Use incrementAndFetch() instead. */
fun AtomicLong.incrementAndGet(): Long

/** Atomically loads the value from this AtomicLong. */
fun AtomicLong.load(): Long

/** Atomically stores the new value into this AtomicLong. */
fun AtomicLong.store(newValue: Long): Unit

/** Returns the string representation of the underlying Long value. */
fun AtomicLong.toString(): String

/** Use `AtomicLong.value` to obtain `Long`. */
var AtomicLong.value: Long

/** Atomically decrements the current value of this AtomicLong by one and returns the new value.
 * @see kotlin.concurrent.atomics.decrementAndFetch */
fun AtomicLong.decrementAndFetch(): Long

/** Atomically decrements the current value of this AtomicLong by one and returns the old value.
 * @see kotlin.concurrent.atomics.fetchAndDecrement */
fun AtomicLong.fetchAndDecrement(): Long

/** Atomically increments the current value of this AtomicLong by one and returns the old value.
 * @see kotlin.concurrent.atomics.fetchAndIncrement */
fun AtomicLong.fetchAndIncrement(): Long

/** Atomically updates the value of this AtomicLong with the value obtained by calling the transform function on the current value and returns the value replaced by the updated one.
 * @see kotlin.concurrent.atomics.fetchAndUpdate */
fun AtomicLong.fetchAndUpdate(transform: (Long) -> Long): Long

/** Atomically increments the current value of this AtomicLong by one and returns the new value.
 * @see kotlin.concurrent.atomics.incrementAndFetch */
fun AtomicLong.incrementAndFetch(): Long

/** Atomically subtracts the given value from the current value of this AtomicLong.
 * @see kotlin.concurrent.atomics.minusAssign */
fun AtomicLong.minusAssign(delta: Long): Unit

/** Atomically adds the given value to the current value of this AtomicLong.
 * @see kotlin.concurrent.atomics.plusAssign */
fun AtomicLong.plusAssign(delta: Long): Unit

/** Atomically updates the value of this AtomicLong with the value obtained by calling the transform function on the current value.
 * @see kotlin.concurrent.atomics.update */
fun AtomicLong.update(transform: (Long) -> Long): Unit

/** Atomically updates the value of this AtomicLong with the value obtained by calling the transform function on the current value and returns the new value.
 * @see kotlin.concurrent.atomics.updateAndFetch */
fun AtomicLong.updateAndFetch(transform: (Long) -> Long): Long

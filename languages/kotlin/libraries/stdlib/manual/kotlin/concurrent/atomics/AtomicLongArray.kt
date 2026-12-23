package kotlin.concurrent.atomics

/** Casts the given AtomicLongArray instance to java.util.concurrent.atomic.AtomicLongArray.
 * @see kotlin.concurrent.atomics.asJavaAtomicArray */
fun AtomicLongArray.asJavaAtomicArray(): AtomicLongArray

/** Casts the given java.util.concurrent.atomic.AtomicLongArray instance to AtomicLongArray.
 * @see kotlin.concurrent.atomics.asKotlinAtomicArray */
fun AtomicLongArray.asKotlinAtomicArray(): AtomicLongArray

/** An array of longs in which elements may be updated atomically. */
class AtomicLongArray {
}

/** Atomically adds the given delta to the element of this AtomicLongArray at the given index and returns the new value of the element. */
fun AtomicLongArray.addAndFetchAt(index: Int, delta: Long): Long

/** Use addAndFetchAt(index: Int, delta: Long) instead. */
fun AtomicLongArray.addAndGet(index: Int, delta: Long): Long

/** Creates a new AtomicLongArray of the specified size, with all elements initialized to zero. */
class AtomicLongArray(size: Int) {
}

/** Creates a new AtomicLongArray filled with elements of the given array. */
class AtomicLongArray(array: LongArray) {
}

/** Use compareAndExchangeAt(index: Int, expectedValue: Long, newValue: Long) instead. */
fun AtomicLongArray.compareAndExchange(index: Int, expectedValue: Long, newValue: Long): Long

/** Atomically stores the new value into the element of this AtomicLongArray at the given index if the current value equals the expected value and returns the old value of the element in any case. */
fun AtomicLongArray.compareAndExchangeAt(index: Int, expectedValue: Long, newValue: Long): Long

/** Use compareAndSetAt(index: Int, expectedValue: Long, newValue: Long) instead. */
fun AtomicLongArray.compareAndSet(index: Int, expectedValue: Long, newValue: Long): Boolean

/** Atomically stores the new value into the element of this AtomicLongArray at the given index if the current value equals the expected value. Returns true if the operation was successful and false only if the current value of the element was not equal to the expected value. */
fun AtomicLongArray.compareAndSetAt(index: Int, expectedValue: Long, newValue: Long): Boolean

/** Use decrementAndFetchAt(index: Int) instead. */
fun AtomicLongArray.decrementAndGet(index: Int): Long

/** Atomically stores the new value into the element of this AtomicLongArray at the given index and returns the old value of the element. */
fun AtomicLongArray.exchangeAt(index: Int, newValue: Long): Long

/** Atomically adds the given delta to the element of this AtomicLongArray at the given index and returns the old value of the element. */
fun AtomicLongArray.fetchAndAddAt(index: Int, delta: Long): Long

/** Use loadAt(index: Int) instead. */
fun AtomicLongArray.get(index: Int): Long

/** Use fetchAndAddAt(index: Int, delta: Long) instead. */
fun AtomicLongArray.getAndAdd(index: Int, delta: Long): Long

/** Use fetchAndDecrementAt(index: Int) instead. */
fun AtomicLongArray.getAndDecrement(index: Int): Long

/** Use fetchAndIncrementAt(index: Int) instead. */
fun AtomicLongArray.getAndIncrement(index: Int): Long

/** Use exchangeAt(index: Int, newValue: Long) instead. */
fun AtomicLongArray.getAndSet(index: Int, newValue: Long): Long

/** Use incrementAndFetchAt(index: Int) instead. */
fun AtomicLongArray.incrementAndGet(index: Int): Long

/** Use size instead. */
val AtomicLongArray.length: Int

/** Atomically loads the value from the element of this AtomicLongArray at the given index. */
fun AtomicLongArray.loadAt(index: Int): Long

/** Use storeAt(index: Int, newValue: Long) instead. */
fun AtomicLongArray.set(index: Int, newValue: Long): Unit

/** Returns the number of elements in the array. */
val AtomicLongArray.size: Int

/** Atomically stores the new value into the element of this AtomicLongArray at the given index. */
fun AtomicLongArray.storeAt(index: Int, newValue: Long): Unit

/** Returns the string representation of the underlying array of longs. */
fun AtomicLongArray.toString(): String

/** Atomically decrements the element of this AtomicLongArray at the given index by one and returns the new value of the element.
 * @see kotlin.concurrent.atomics.decrementAndFetchAt */
fun AtomicLongArray.decrementAndFetchAt(index: Int): Long

/** Atomically decrements the element of this AtomicLongArray at the given index by one and returns the old value of the element.
 * @see kotlin.concurrent.atomics.fetchAndDecrementAt */
fun AtomicLongArray.fetchAndDecrementAt(index: Int): Long

/** Atomically increments the element of this AtomicLongArray at the given index by one and returns the old value of the element.
 * @see kotlin.concurrent.atomics.fetchAndIncrementAt */
fun AtomicLongArray.fetchAndIncrementAt(index: Int): Long

/** Atomically updates the element of this AtomicLongArray at the given index using the transform function and returns the old value of the element.
 * @see kotlin.concurrent.atomics.fetchAndUpdateAt */
fun AtomicLongArray.fetchAndUpdateAt(index: Int, transform: (Long) -> Long): Long

/** Atomically increments the element of this AtomicLongArray at the given index by one and returns the new value of the element.
 * @see kotlin.concurrent.atomics.incrementAndFetchAt */
fun AtomicLongArray.incrementAndFetchAt(index: Int): Long

/** Atomically updates the element of this AtomicLongArray at the given index using the transform function and returns the updated value of the element.
 * @see kotlin.concurrent.atomics.updateAndFetchAt */
fun AtomicLongArray.updateAndFetchAt(index: Int, transform: (Long) -> Long): Long

/** Atomically updates the element of this AtomicLongArray at the given index using the transform function.
 * @see kotlin.concurrent.atomics.updateAt */
fun AtomicLongArray.updateAt(index: Int, transform: (Long) -> Long): Unit

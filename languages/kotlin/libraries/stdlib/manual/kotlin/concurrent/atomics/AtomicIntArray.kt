package kotlin.concurrent.atomics

/** Casts the given AtomicIntArray instance to java.util.concurrent.atomic.AtomicIntegerArray.
 * @see kotlin.concurrent.atomics.asJavaAtomicArray */
fun AtomicIntArray.asJavaAtomicArray(): AtomicIntegerArray

/** An array of ints in which elements may be updated atomically. */
class AtomicIntArray {
}

/** Atomically adds the given delta to the element of this AtomicIntArray at the given index and returns the new value of the element. */
fun AtomicIntArray.addAndFetchAt(index: Int, delta: Int): Int

/** Use addAndFetchAt(index: Int, delta: Int) instead. */
fun AtomicIntArray.addAndGet(index: Int, delta: Int): Int

/** Creates a new AtomicIntArray of the specified size, with all elements initialized to zero. */
class AtomicIntArray(size: Int) {
}

/** Creates a new AtomicIntArray filled with elements of the given array. */
class AtomicIntArray(array: IntArray) {
}

/** Use compareAndExchangeAt(index: Int, expectedValue: Int, newValue: Int) instead. */
fun AtomicIntArray.compareAndExchange(index: Int, expectedValue: Int, newValue: Int): Int

/** Atomically stores the new value into the element of this AtomicIntArray at the given index if the current value equals the expected value and returns the old value of the element in any case. */
fun AtomicIntArray.compareAndExchangeAt(index: Int, expectedValue: Int, newValue: Int): Int

/** Use compareAndSetAt(index: Int, expectedValue: Int, newValue: Int) instead. */
fun AtomicIntArray.compareAndSet(index: Int, expectedValue: Int, newValue: Int): Boolean

/** Atomically stores the new value into the element of this AtomicIntArray at the given index if the current value equals the expected value. Returns true if the operation was successful and false only if the current value of the element was not equal to the expected value. */
fun AtomicIntArray.compareAndSetAt(index: Int, expectedValue: Int, newValue: Int): Boolean

/** Use decrementAndFetchAt(index: Int) instead. */
fun AtomicIntArray.decrementAndGet(index: Int): Int

/** Atomically stores the new value into the element of this AtomicIntArray at the given index and returns the old value of the element. */
fun AtomicIntArray.exchangeAt(index: Int, newValue: Int): Int

/** Atomically adds the given delta to the element of this AtomicIntArray at the given index and returns the old value of the element. */
fun AtomicIntArray.fetchAndAddAt(index: Int, delta: Int): Int

/** Use loadAt(index: Int) instead. */
fun AtomicIntArray.get(index: Int): Int

/** Use fetchAndAddAt(index: Int, delta: Int) instead. */
fun AtomicIntArray.getAndAdd(index: Int, delta: Int): Int

/** Use fetchAndDecrementAt(index: Int) instead. */
fun AtomicIntArray.getAndDecrement(index: Int): Int

/** Use fetchAndIncrementAt(index: Int) instead. */
fun AtomicIntArray.getAndIncrement(index: Int): Int

/** Use exchangeAt(index: Int, newValue: Int) instead. */
fun AtomicIntArray.getAndSet(index: Int, newValue: Int): Int

/** Use incrementAndFetchAt(index: Int) instead. */
fun AtomicIntArray.incrementAndGet(index: Int): Int

/** Use size instead. */
val AtomicIntArray.length: Int

/** Atomically loads the value from the element of this AtomicIntArray at the given index. */
fun AtomicIntArray.loadAt(index: Int): Int

/** Use storeAt(index: Int, newValue: Int) instead. */
fun AtomicIntArray.set(index: Int, newValue: Int): Unit

/** Returns the number of elements in the array. */
val AtomicIntArray.size: Int

/** Atomically stores the new value into the element of this AtomicIntArray at the given index. */
fun AtomicIntArray.storeAt(index: Int, newValue: Int): Unit

/** Returns the string representation of the underlying array of ints. */
fun AtomicIntArray.toString(): String

/** Atomically decrements the element of this AtomicIntArray at the given index by one and returns the new value of the element.
 * @see kotlin.concurrent.atomics.decrementAndFetchAt */
fun AtomicIntArray.decrementAndFetchAt(index: Int): Int

/** Atomically decrements the element of this AtomicIntArray at the given index by one and returns the old value of the element.
 * @see kotlin.concurrent.atomics.fetchAndDecrementAt */
fun AtomicIntArray.fetchAndDecrementAt(index: Int): Int

/** Atomically increments the element of this AtomicIntArray at the given index by one and returns the old value of the element.
 * @see kotlin.concurrent.atomics.fetchAndIncrementAt */
fun AtomicIntArray.fetchAndIncrementAt(index: Int): Int

/** Atomically updates the element of this AtomicIntArray at the given index using the transform function and returns the old value of the element.
 * @see kotlin.concurrent.atomics.fetchAndUpdateAt */
fun AtomicIntArray.fetchAndUpdateAt(index: Int, transform: (Int) -> Int): Int

/** Atomically increments the element of this AtomicIntArray at the given index by one and returns the new value of the element.
 * @see kotlin.concurrent.atomics.incrementAndFetchAt */
fun AtomicIntArray.incrementAndFetchAt(index: Int): Int

/** Atomically updates the element of this AtomicIntArray at the given index using the transform function and returns the updated value of the element.
 * @see kotlin.concurrent.atomics.updateAndFetchAt */
fun AtomicIntArray.updateAndFetchAt(index: Int, transform: (Int) -> Int): Int

/** Atomically updates the element of this AtomicIntArray at the given index using the transform function.
 * @see kotlin.concurrent.atomics.updateAt */
fun AtomicIntArray.updateAt(index: Int, transform: (Int) -> Int): Unit

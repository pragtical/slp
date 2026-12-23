package kotlin.concurrent.atomics

/** Casts the given AtomicArray instance to java.util.concurrent.atomic.AtomicReferenceArray.
 * @see kotlin.concurrent.atomics.asJavaAtomicArray */
fun <T> AtomicArray<T>.asJavaAtomicArray(): AtomicReferenceArray<T>

/** A generic array of objects in which elements may be updated atomically. */
class AtomicArray<T> {
}

/** Creates a new AtomicArray filled with elements of the given array. */
class AtomicArray(array: Array<T>) {
}

/** Use compareAndExchangeAt(index: Int, expectedValue: T, newValue: T) instead. */
fun AtomicArray.compareAndExchange(index: Int, expectedValue: T, newValue: T): T

/** Atomically stores the new value into the element of this AtomicArray at the given index if the current value equals the expected value and returns the old value of the element in any case. */
fun AtomicArray.compareAndExchangeAt(index: Int, expectedValue: T, newValue: T): T

/** Use compareAndSetAt(index: Int, expectedValue: T, newValue: T) instead. */
fun AtomicArray.compareAndSet(index: Int, expectedValue: T, newValue: T): Boolean

/** Atomically stores the new value into the element of this AtomicArray at the given index if the current value equals the expected value. Returns true if the operation was successful and false only if the current value of the element was not equal to the expected value. */
fun AtomicArray.compareAndSetAt(index: Int, expectedValue: T, newValue: T): Boolean

/** Atomically stores the new value into the element of this AtomicArray at the given index and returns the old value of the element. */
fun AtomicArray.exchangeAt(index: Int, newValue: T): T

/** Use loadAt(index: Int) instead. */
fun AtomicArray.get(index: Int): T

/** Use exchangeAt(index: Int, newValue: T) instead. */
fun AtomicArray.getAndSet(index: Int, newValue: T): T

/** Use size instead. */
val AtomicArray.length: Int

/** Atomically loads the value from the element of this AtomicArray at the given index. */
fun AtomicArray.loadAt(index: Int): T

/** Use storeAt(index: Int, newValue: T) instead. */
fun AtomicArray.set(index: Int, newValue: T): Unit

/** Returns the number of elements in the array. */
val AtomicArray.size: Int

/** Atomically stores the new value into the element of this AtomicArray at the given index. */
fun AtomicArray.storeAt(index: Int, newValue: T): Unit

/** Returns the string representation of the underlying array of objects. */
fun AtomicArray.toString(): String

/** Atomically updates the element of this AtomicLongArray at the given index using the transform function and returns the old value of the element.
 * @see kotlin.concurrent.atomics.fetchAndUpdateAt */
fun <T> AtomicArray<T>.fetchAndUpdateAt(index: Int, transform: (T) -> T): T

/** Atomically updates the element of this AtomicArray at the given index using the transform function and returns the updated value of the element.
 * @see kotlin.concurrent.atomics.updateAndFetchAt */
fun <T> AtomicArray<T>.updateAndFetchAt(index: Int, transform: (T) -> T): T

/** Atomically updates the element of this AtomicArray at the given index using the transform function.
 * @see kotlin.concurrent.atomics.updateAt */
fun <T> AtomicArray<T>.updateAt(index: Int, transform: (T) -> T): Unit

package kotlin.concurrent

/** An Array in which elements are always updated atomically. For additional details about atomicity guarantees for reads and writes see kotlin.concurrent.Volatile. */
class AtomicArray<T> {
}

/** Atomically sets the value of the element at the given index to the new value if the current value equals the expected value and returns the old value of the element in any case. */
fun AtomicArray.compareAndExchange(index: Int, expectedValue: T, newValue: T): T

/** Atomically sets the value of the element at the given index to the new value if the current value equals the expected value. Returns true if the operation was successful and false only if the current value of the element was not equal to the expected value. */
fun AtomicArray.compareAndSet(index: Int, expectedValue: T, newValue: T): Boolean

/** Atomically gets the value of the element at the given index. */
fun AtomicArray.get(index: Int): T

/** Atomically sets the value of the element at the given index to the new value and returns the old value of the element. */
fun AtomicArray.getAndSet(index: Int, newValue: T): T

/** Returns the number of elements in the array. */
val AtomicArray.length: Int

/** Atomically sets the value of the element at the given index to the new value. */
fun AtomicArray.set(index: Int, newValue: T): Unit

/** Returns the string representation of the underlying IntArray. */
fun AtomicArray.toString(): String

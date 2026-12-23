package kotlin.concurrent

/** An IntArray in which elements are always updated atomically. For additional details about atomicity guarantees for reads and writes see kotlin.concurrent.Volatile. */
class AtomicIntArray {
}

/** Atomically adds the given delta to the element at the given index and returns the new value of the element. */
fun AtomicIntArray.addAndGet(index: Int, delta: Int): Int

/** Creates a new AtomicIntArray of the given size, with all elements initialized to zero. */
class AtomicIntArray(size: Int) {
}

/** Atomically sets the value of the element at the given index to the new value if the current value equals the expected value and returns the old value of the element in any case. */
fun AtomicIntArray.compareAndExchange(index: Int, expectedValue: Int, newValue: Int): Int

/** Atomically sets the value of the element at the given index to the new value if the current value equals the expected value. Returns true if the operation was successful and false only if the current value of the element was not equal to the expected value. */
fun AtomicIntArray.compareAndSet(index: Int, expectedValue: Int, newValue: Int): Boolean

/** Atomically decrements the element at the given index by one and returns the new value of the element. */
fun AtomicIntArray.decrementAndGet(index: Int): Int

/** Atomically gets the value of the element at the given index. */
fun AtomicIntArray.get(index: Int): Int

/** Atomically adds the given delta to the element at the given index and returns the old value of the element. */
fun AtomicIntArray.getAndAdd(index: Int, delta: Int): Int

/** Atomically decrements the element at the given index by one and returns the old value of the element. */
fun AtomicIntArray.getAndDecrement(index: Int): Int

/** Atomically increments the element at the given index by one and returns the old value of the element. */
fun AtomicIntArray.getAndIncrement(index: Int): Int

/** Atomically sets the value of the element at the given index to the new value and returns the old value of the element. */
fun AtomicIntArray.getAndSet(index: Int, newValue: Int): Int

/** Atomically increments the element at the given index by one and returns the new value of the element. */
fun AtomicIntArray.incrementAndGet(index: Int): Int

/** Returns the number of elements in the array. */
val AtomicIntArray.length: Int

/** Atomically sets the value of the element at the given index to the new value. */
fun AtomicIntArray.set(index: Int, newValue: Int): Unit

/** Returns the string representation of the underlying IntArray. */
fun AtomicIntArray.toString(): String

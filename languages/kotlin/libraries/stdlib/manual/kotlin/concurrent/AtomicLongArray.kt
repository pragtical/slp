package kotlin.concurrent

/** An LongArray in which elements are always updated atomically. For additional details about atomicity guarantees for reads and writes see kotlin.concurrent.Volatile. */
class AtomicLongArray {
}

/** Atomically adds the given delta to the element at the given index and returns the new value of the element. */
fun AtomicLongArray.addAndGet(index: Int, delta: Long): Long

/** Creates a new AtomicLongArray of the given size, with all elements initialized to zero. */
class AtomicLongArray(size: Int) {
}

/** Atomically sets the value of the element at the given index to the new value if the current value equals the expected value and returns the old value of the element in any case. */
fun AtomicLongArray.compareAndExchange(index: Int, expectedValue: Long, newValue: Long): Long

/** Atomically sets the value of the element at the given index to the new value if the current value equals the expected value. Returns true if the operation was successful and false only if the current value of the element was not equal to the expected value. */
fun AtomicLongArray.compareAndSet(index: Int, expectedValue: Long, newValue: Long): Boolean

/** Atomically decrements the element at the given index by one and returns the new value of the element. */
fun AtomicLongArray.decrementAndGet(index: Int): Long

/** Atomically gets the value of the element at the given index. */
fun AtomicLongArray.get(index: Int): Long

/** Atomically adds the given delta to the element at the given index and returns the old value of the element. */
fun AtomicLongArray.getAndAdd(index: Int, delta: Long): Long

/** Atomically decrements the element at the given index by one and returns the old value of the element. */
fun AtomicLongArray.getAndDecrement(index: Int): Long

/** Atomically increments the element at the given index by one and returns the old value of the element. */
fun AtomicLongArray.getAndIncrement(index: Int): Long

/** Atomically sets the value of the element at the given index to the new value and returns the old value of the element. */
fun AtomicLongArray.getAndSet(index: Int, newValue: Long): Long

/** Atomically increments the element at the given index by one and returns the new value of the element. */
fun AtomicLongArray.incrementAndGet(index: Int): Long

/** Returns the number of elements in the array. */
val AtomicLongArray.length: Int

/** Atomically sets the value of the element at the given index to the new value. */
fun AtomicLongArray.set(index: Int, newValue: Long): Unit

/** Returns the string representation of the underlying IntArray. */
fun AtomicLongArray.toString(): String

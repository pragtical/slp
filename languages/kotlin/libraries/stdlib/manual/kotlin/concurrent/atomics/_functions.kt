package kotlin.concurrent.atomics

/** Creates a new AtomicArray if the given type with the given size, where each element is initialized by calling the given init function. */
fun <reified T> AtomicArray(size: Int, init: (Int) -> T): AtomicArray<T>

/** Returns a new AtomicArray of the given type with the given size, initialized with null values. */
fun <reified T> atomicArrayOfNulls(size: Int): AtomicArray<T?>

/** Creates a new AtomicIntArray of the given size, where each element is initialized by calling the given init function. */
fun AtomicIntArray(size: Int, init: (Int) -> Int): AtomicIntArray

/** Creates a new AtomicLongArray of the given size, where each element is initialized by calling the given init function. */
fun AtomicLongArray(size: Int, init: (Int) -> Long): AtomicLongArray

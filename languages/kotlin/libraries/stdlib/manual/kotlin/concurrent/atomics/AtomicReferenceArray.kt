package kotlin.concurrent.atomics

/** Casts the given java.util.concurrent.atomic.AtomicReferenceArray instance to AtomicArray.
 * @see kotlin.concurrent.atomics.asKotlinAtomicArray */
fun <T> AtomicReferenceArray<T>.asKotlinAtomicArray(): AtomicArray<T>

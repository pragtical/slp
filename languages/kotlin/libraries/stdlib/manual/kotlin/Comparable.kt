package kotlin

/** Classes which inherit from this interface have a defined total ordering between their instances. */
interface Comparable<in T> {
}

/** Compares this object with the specified object for order. Returns zero if this object is equal to the specified other object, a negative number if it's less than other, or a positive number if it's greater than other. */
fun Comparable.compareTo(other: T): Int

/** Compares this object with the specified object for order. Returns zero if this object is equal to the specified other object, a negative number if it's less than other, or a positive number if it's greater than other.
 * @see kotlin.compareTo */
fun <T> Comparable<T>.compareTo(other: T): Int

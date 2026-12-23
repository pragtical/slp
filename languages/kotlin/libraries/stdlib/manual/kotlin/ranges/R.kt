package kotlin.ranges

/** Use `R.contains(element: T?)` to obtain `Boolean`.
 * @see kotlin.ranges.contains */
fun <T : Comparable<T>, R : ClosedRange<T>, Iterable<T>> R.contains(element: T?): Boolean

/** Returns true if this iterable range contains the specified element.
 * @see kotlin.ranges.contains */
fun <T : Comparable<T>, R : OpenEndRange<T>, Iterable<T>> R.contains(element: T?): Boolean

/** Hidden since 2.3
 * @see kotlin.ranges.contains */
fun <T : Any, R : ClosedRange<T>, Iterable<T>> R.contains(element: T?): Boolean

/** Hidden since 2.3
 * @see kotlin.ranges.contains */
fun <T : Any, R : OpenEndRange<T>, Iterable<T>> R.contains(element: T?): Boolean

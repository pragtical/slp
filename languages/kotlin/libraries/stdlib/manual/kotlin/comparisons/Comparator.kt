package kotlin.comparisons

/** Returns a comparator that imposes the reverse ordering of this comparator.
 * @see kotlin.comparisons.reversed */
fun <T> Comparator<T>.reversed(): Comparator<T>

/** Combines this comparator and the given comparator such that the latter is applied only when the former considered values equal.
 * @see kotlin.comparisons.then */
fun <T> Comparator<T>.then(comparator: Comparator<in T>): Comparator<T>

/** Creates a comparator comparing values after the primary comparator defined them equal. It uses the function to transform value to a Comparable instance for comparison.
 * @see kotlin.comparisons.thenBy */
fun <T> Comparator<T>.thenBy(crossinline selector: (T) -> Comparable<*>?): Comparator<T>

/** Creates a comparator comparing values after the primary comparator defined them equal. It uses the selector function to transform values and then compares them with the given comparator.
 * @see kotlin.comparisons.thenBy */
fun <T, K> Comparator<T>.thenBy(comparator: Comparator<in K>, crossinline selector: (T) -> K): Comparator<T>

/** Creates a descending comparator using the primary comparator and the function to transform value to a Comparable instance for comparison.
 * @see kotlin.comparisons.thenByDescending */
fun <T> Comparator<T>.thenByDescending(crossinline selector: (T) -> Comparable<*>?): Comparator<T>

/** Creates a descending comparator comparing values after the primary comparator defined them equal. It uses the selector function to transform values and then compares them with the given comparator.
 * @see kotlin.comparisons.thenByDescending */
fun <T, K> Comparator<T>.thenByDescending(comparator: Comparator<in K>, crossinline selector: (T) -> K): Comparator<T>

/** Creates a comparator using the primary comparator and function to calculate a result of comparison.
 * @see kotlin.comparisons.thenComparator */
fun <T> Comparator<T>.thenComparator(crossinline comparison: (a: T, b: T) -> Int): Comparator<T>

/** Combines this comparator and the given comparator such that the latter is applied only when the former considered values equal.
 * @see kotlin.comparisons.thenDescending */
fun <T> Comparator<T>.thenDescending(comparator: Comparator<in T>): Comparator<T>

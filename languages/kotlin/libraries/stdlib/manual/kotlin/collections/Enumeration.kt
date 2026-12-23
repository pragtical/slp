package kotlin.collections

/** Creates an Iterator for an java.util.Enumeration, allowing to use it in for loops.
 * @see kotlin.collections.iterator */
fun <T> Enumeration<T>.iterator(): Iterator<T>

/** Returns a list containing the elements returned by this enumeration in the order they are returned by the enumeration.
 * @see kotlin.collections.toList */
fun <T> Enumeration<T>.toList(): List<T>

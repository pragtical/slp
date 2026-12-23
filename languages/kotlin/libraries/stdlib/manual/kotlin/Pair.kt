package kotlin

/** Represents a generic pair of two values. */
class Pair<out A, out B> {
}

/** Use `Pair.first` to obtain `A`. */
val Pair.first: A

/** Creates a new instance of Pair. */
class Pair(first: A, second: B) {
}

/** Use `Pair.second` to obtain `B`. */
val Pair.second: B

/** Returns string representation of the Pair including its first and second values. */
fun Pair.toString(): String

/** Converts this pair into a list.
 * @see kotlin.toList */
fun <T> Pair<T, T>.toList(): List<T>

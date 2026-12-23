package kotlin

/** Converts this triple into a list.
 * @see kotlin.toList */
fun <T> Triple<T, T, T>.toList(): List<T>

/** Represents a triad of values */
class Triple<out A, out B, out C> {
}

/** Use `Triple.first` to obtain `A`. */
val Triple.first: A

/** Use `Triple.second` to obtain `B`. */
val Triple.second: B

/** Use `Triple.third` to obtain `C`. */
val Triple.third: C

/** Returns string representation of the Triple including its first, second and third values. */
fun Triple.toString(): String

/** type of the first value. */
class Triple(first: A, second: B, third: C) {
}

package kotlin.ranges

/** Use `OpenEndRange<Int>.contains(value: Byte)` to obtain `Boolean`.
 * @see kotlin.ranges.contains */
fun OpenEndRange<Int>.contains(value: Byte): Boolean

/** Use `OpenEndRange<Long>.contains(value: Byte)` to obtain `Boolean`.
 * @see kotlin.ranges.contains */
fun OpenEndRange<Long>.contains(value: Byte): Boolean

/** Use `OpenEndRange<Short>.contains(value: Byte)` to obtain `Boolean`.
 * @see kotlin.ranges.contains */
fun OpenEndRange<Short>.contains(value: Byte): Boolean

/** Use `OpenEndRange<Double>.contains(value: Float)` to obtain `Boolean`.
 * @see kotlin.ranges.contains */
fun OpenEndRange<Double>.contains(value: Float): Boolean

/** Use `OpenEndRange<Long>.contains(value: Int)` to obtain `Boolean`.
 * @see kotlin.ranges.contains */
fun OpenEndRange<Long>.contains(value: Int): Boolean

/** Use `OpenEndRange<Byte>.contains(value: Int)` to obtain `Boolean`.
 * @see kotlin.ranges.contains */
fun OpenEndRange<Byte>.contains(value: Int): Boolean

/** Use `OpenEndRange<Short>.contains(value: Int)` to obtain `Boolean`.
 * @see kotlin.ranges.contains */
fun OpenEndRange<Short>.contains(value: Int): Boolean

/** Use `OpenEndRange<Int>.contains(value: Long)` to obtain `Boolean`.
 * @see kotlin.ranges.contains */
fun OpenEndRange<Int>.contains(value: Long): Boolean

/** Use `OpenEndRange<Byte>.contains(value: Long)` to obtain `Boolean`.
 * @see kotlin.ranges.contains */
fun OpenEndRange<Byte>.contains(value: Long): Boolean

/** Use `OpenEndRange<Short>.contains(value: Long)` to obtain `Boolean`.
 * @see kotlin.ranges.contains */
fun OpenEndRange<Short>.contains(value: Long): Boolean

/** Use `OpenEndRange<Int>.contains(value: Short)` to obtain `Boolean`.
 * @see kotlin.ranges.contains */
fun OpenEndRange<Int>.contains(value: Short): Boolean

/** Use `OpenEndRange<Long>.contains(value: Short)` to obtain `Boolean`.
 * @see kotlin.ranges.contains */
fun OpenEndRange<Long>.contains(value: Short): Boolean

/** Checks if the specified value belongs to this range.
 * @see kotlin.ranges.contains */
fun OpenEndRange<Byte>.contains(value: Short): Boolean

/** Represents a range of values (for example, numbers or characters) where the upper bound is not included in the range. See the Kotlin language documentation for more information. */
interface OpenEndRange<T : Comparable<T>> : Comparable<T>> {
}

/** Checks whether the specified value belongs to the range. */
fun OpenEndRange.contains(value: T): Boolean

/** The maximum value in the range (exclusive). */
val OpenEndRange.endExclusive: T

/** Checks whether the range is empty. */
fun OpenEndRange.isEmpty(): Boolean

/** The minimum value in the range. */
val OpenEndRange.start: T

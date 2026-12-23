package kotlin.ranges

/** Represents a range of values (for example, numbers or characters) where both the lower and upper bounds are included in the range. See the Kotlin language documentation for more information. */
interface ClosedRange<T : Comparable<T>> : Comparable<T>> {
}

/** Checks whether the specified value belongs to the range. */
fun ClosedRange.contains(value: T): Boolean

/** The maximum value in the range (inclusive). */
val ClosedRange.endInclusive: T

/** Checks whether the range is empty. */
fun ClosedRange.isEmpty(): Boolean

/** The minimum value in the range. */
val ClosedRange.start: T

/** Use `ClosedRange<Int>.contains(value: Byte)` to obtain `Boolean`.
 * @see kotlin.ranges.contains */
fun ClosedRange<Int>.contains(value: Byte): Boolean

/** Use `ClosedRange<Long>.contains(value: Byte)` to obtain `Boolean`.
 * @see kotlin.ranges.contains */
fun ClosedRange<Long>.contains(value: Byte): Boolean

/** Use `ClosedRange<Short>.contains(value: Byte)` to obtain `Boolean`.
 * @see kotlin.ranges.contains */
fun ClosedRange<Short>.contains(value: Byte): Boolean

/** Use `ClosedRange<Float>.contains(value: Double)` to obtain `Boolean`.
 * @see kotlin.ranges.contains */
fun ClosedRange<Float>.contains(value: Double): Boolean

/** Use `ClosedRange<Double>.contains(value: Float)` to obtain `Boolean`.
 * @see kotlin.ranges.contains */
fun ClosedRange<Double>.contains(value: Float): Boolean

/** Use `ClosedRange<Long>.contains(value: Int)` to obtain `Boolean`.
 * @see kotlin.ranges.contains */
fun ClosedRange<Long>.contains(value: Int): Boolean

/** Use `ClosedRange<Byte>.contains(value: Int)` to obtain `Boolean`.
 * @see kotlin.ranges.contains */
fun ClosedRange<Byte>.contains(value: Int): Boolean

/** Use `ClosedRange<Short>.contains(value: Int)` to obtain `Boolean`.
 * @see kotlin.ranges.contains */
fun ClosedRange<Short>.contains(value: Int): Boolean

/** Use `ClosedRange<Int>.contains(value: Long)` to obtain `Boolean`.
 * @see kotlin.ranges.contains */
fun ClosedRange<Int>.contains(value: Long): Boolean

/** Use `ClosedRange<Byte>.contains(value: Long)` to obtain `Boolean`.
 * @see kotlin.ranges.contains */
fun ClosedRange<Byte>.contains(value: Long): Boolean

/** Use `ClosedRange<Short>.contains(value: Long)` to obtain `Boolean`.
 * @see kotlin.ranges.contains */
fun ClosedRange<Short>.contains(value: Long): Boolean

/** Use `ClosedRange<Int>.contains(value: Short)` to obtain `Boolean`.
 * @see kotlin.ranges.contains */
fun ClosedRange<Int>.contains(value: Short): Boolean

/** Use `ClosedRange<Long>.contains(value: Short)` to obtain `Boolean`.
 * @see kotlin.ranges.contains */
fun ClosedRange<Long>.contains(value: Short): Boolean

/** Use `ClosedRange<Byte>.contains(value: Short)` to obtain `Boolean`.
 * @see kotlin.ranges.contains */
fun ClosedRange<Byte>.contains(value: Short): Boolean

/** Use `ClosedRange<Double>.contains(value: Byte)` to obtain `Boolean`.
 * @see kotlin.ranges.contains */
fun ClosedRange<Double>.contains(value: Byte): Boolean

/** Use `ClosedRange<Float>.contains(value: Byte)` to obtain `Boolean`.
 * @see kotlin.ranges.contains */
fun ClosedRange<Float>.contains(value: Byte): Boolean

/** Use `ClosedRange<Int>.contains(value: Double)` to obtain `Boolean`.
 * @see kotlin.ranges.contains */
fun ClosedRange<Int>.contains(value: Double): Boolean

/** Use `ClosedRange<Long>.contains(value: Double)` to obtain `Boolean`.
 * @see kotlin.ranges.contains */
fun ClosedRange<Long>.contains(value: Double): Boolean

/** Use `ClosedRange<Byte>.contains(value: Double)` to obtain `Boolean`.
 * @see kotlin.ranges.contains */
fun ClosedRange<Byte>.contains(value: Double): Boolean

/** Use `ClosedRange<Short>.contains(value: Double)` to obtain `Boolean`.
 * @see kotlin.ranges.contains */
fun ClosedRange<Short>.contains(value: Double): Boolean

/** Use `ClosedRange<Int>.contains(value: Float)` to obtain `Boolean`.
 * @see kotlin.ranges.contains */
fun ClosedRange<Int>.contains(value: Float): Boolean

/** Use `ClosedRange<Long>.contains(value: Float)` to obtain `Boolean`.
 * @see kotlin.ranges.contains */
fun ClosedRange<Long>.contains(value: Float): Boolean

/** Use `ClosedRange<Byte>.contains(value: Float)` to obtain `Boolean`.
 * @see kotlin.ranges.contains */
fun ClosedRange<Byte>.contains(value: Float): Boolean

/** Use `ClosedRange<Short>.contains(value: Float)` to obtain `Boolean`.
 * @see kotlin.ranges.contains */
fun ClosedRange<Short>.contains(value: Float): Boolean

/** Use `ClosedRange<Double>.contains(value: Int)` to obtain `Boolean`.
 * @see kotlin.ranges.contains */
fun ClosedRange<Double>.contains(value: Int): Boolean

/** Use `ClosedRange<Float>.contains(value: Int)` to obtain `Boolean`.
 * @see kotlin.ranges.contains */
fun ClosedRange<Float>.contains(value: Int): Boolean

/** Use `ClosedRange<Double>.contains(value: Long)` to obtain `Boolean`.
 * @see kotlin.ranges.contains */
fun ClosedRange<Double>.contains(value: Long): Boolean

/** Use `ClosedRange<Float>.contains(value: Long)` to obtain `Boolean`.
 * @see kotlin.ranges.contains */
fun ClosedRange<Float>.contains(value: Long): Boolean

/** Use `ClosedRange<Double>.contains(value: Short)` to obtain `Boolean`.
 * @see kotlin.ranges.contains */
fun ClosedRange<Double>.contains(value: Short): Boolean

/** Warning since 1.3
 * @see kotlin.ranges.contains */
fun ClosedRange<Float>.contains(value: Short): Boolean

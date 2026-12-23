package kotlin.ranges

/** Represents a range of floating point numbers. Extends ClosedRange interface providing custom operation lessThanOrEquals for comparing values of range domain type. */
interface ClosedFloatingPointRange<T : Comparable<T>> : Comparable<T>> : ClosedRange<T> {
}

/** Checks whether the specified value belongs to the range. */
fun ClosedFloatingPointRange.contains(value: T): Boolean

/** Checks whether the range is empty. */
fun ClosedFloatingPointRange.isEmpty(): Boolean

/** Compares two values of range domain type and returns true if first is less than or equal to second. */
fun ClosedFloatingPointRange.lessThanOrEquals(a: T, b: T): Boolean

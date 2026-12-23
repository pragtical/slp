package kotlin.time

/** A TimeMark that can be compared for difference with other time marks obtained from the same TimeSource.WithComparableMarks time source. */
interface ComparableTimeMark : TimeMark, Comparable<ComparableTimeMark> {
}

/** Compares this time mark with the other time mark for order. */
fun ComparableTimeMark.compareTo(other: ComparableTimeMark): Int

/** Returns true if two time marks from the same time source represent the same moment of time, and false otherwise, including the situation when the time marks were obtained from different time sources. */
fun ComparableTimeMark.equals(other: Any?): Boolean

/** Returns a hash code value for the object. */
fun ComparableTimeMark.hashCode(): Int

/** Returns a time mark on the same time source that is behind this time mark by the specified duration. */
fun ComparableTimeMark.minus(duration: Duration): ComparableTimeMark

/** Returns the duration elapsed between the other time mark and this time mark. */
fun ComparableTimeMark.minus(other: ComparableTimeMark): Duration

/** Returns a time mark on the same time source that is ahead of this time mark by the specified duration. */
fun ComparableTimeMark.plus(duration: Duration): ComparableTimeMark

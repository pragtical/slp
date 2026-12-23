package kotlin.time

/** Compares this time mark with the other time mark for order. */
fun TimeSource.Monotonic.ValueTimeMark.compareTo(other: TimeSource.Monotonic.ValueTimeMark): Int

/** Returns the amount of time passed from this mark measured with the time source from which this mark was taken. */
fun TimeSource.Monotonic.ValueTimeMark.elapsedNow(): Duration

/** Returns false if this time mark has not passed according to the time source from which this mark was taken. */
fun TimeSource.Monotonic.ValueTimeMark.hasNotPassedNow(): Boolean

/** Returns true if this time mark has passed according to the time source from which this mark was taken. */
fun TimeSource.Monotonic.ValueTimeMark.hasPassedNow(): Boolean

/** Returns a time mark on the same time source that is behind this time mark by the specified duration. */
fun TimeSource.Monotonic.ValueTimeMark.minus(duration: Duration): TimeSource.Monotonic.ValueTimeMark

/** Returns the duration elapsed between the other time mark and this time mark. */
fun TimeSource.Monotonic.ValueTimeMark.minus(other: ComparableTimeMark): Duration

/** Returns the duration elapsed between the other time mark obtained from the same TimeSource.Monotonic time source and this time mark. */
fun TimeSource.Monotonic.ValueTimeMark.minus(other: TimeSource.Monotonic.ValueTimeMark): Duration

/** Returns a time mark on the same time source that is ahead of this time mark by the specified duration. */
fun TimeSource.Monotonic.ValueTimeMark.plus(duration: Duration): TimeSource.Monotonic.ValueTimeMark

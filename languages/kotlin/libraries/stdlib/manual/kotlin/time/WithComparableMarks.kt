package kotlin.time

/** Marks a point in time on this time source. */
fun TimeSource.WithComparableMarks.markNow(): ComparableTimeMark

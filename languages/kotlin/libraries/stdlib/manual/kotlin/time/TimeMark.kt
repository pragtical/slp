package kotlin.time

/** Represents a time point notched on a particular TimeSource. Remains bound to the time source it was taken from and allows querying for the duration of time elapsed from that point (see the function elapsedNow). */
interface TimeMark {
}

/** Returns the amount of time passed from this mark measured with the time source from which this mark was taken. */
fun TimeMark.elapsedNow(): Duration

/** Returns false if this time mark has not passed according to the time source from which this mark was taken. */
fun TimeMark.hasNotPassedNow(): Boolean

/** Returns true if this time mark has passed according to the time source from which this mark was taken. */
fun TimeMark.hasPassedNow(): Boolean

/** Returns a time mark on the same time source that is behind this time mark by the specified duration. */
fun TimeMark.minus(duration: Duration): TimeMark

/** Returns a time mark on the same time source that is ahead of this time mark by the specified duration. */
fun TimeMark.plus(duration: Duration): TimeMark

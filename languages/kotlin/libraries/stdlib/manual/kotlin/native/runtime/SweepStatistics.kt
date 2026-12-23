package kotlin.native.runtime

/** This class represents statistics of sweeping in one memory pool. */
class SweepStatistics {
}

/** Use `SweepStatistics.keptCount` to obtain `Long`. */
val SweepStatistics.keptCount: Long

/** Construct `SweepStatistics` with `SweepStatistics(sweptCount: Long, keptCount: Long)`. */
class SweepStatistics(sweptCount: Long, keptCount: Long) {
}

/** Use `SweepStatistics.sweptCount` to obtain `Long`. */
val SweepStatistics.sweptCount: Long

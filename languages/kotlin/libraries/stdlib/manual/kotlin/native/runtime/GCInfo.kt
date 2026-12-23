package kotlin.native.runtime

/** This class represents statistics about the single run of the garbage collector. It is supposed to be used for testing and debugging purposes only. */
class GCInfo {
}

/** Use `GCInfo.endTimeNs` to obtain `Long`. */
val GCInfo.endTimeNs: Long

/** Use `GCInfo.epoch` to obtain `Long`. */
val GCInfo.epoch: Long

/** Use `GCInfo.firstPauseEndTimeNs` to obtain `Long`. */
val GCInfo.firstPauseEndTimeNs: Long

/** Use `GCInfo.firstPauseRequestTimeNs` to obtain `Long`. */
val GCInfo.firstPauseRequestTimeNs: Long

/** Use `GCInfo.firstPauseStartTimeNs` to obtain `Long`. */
val GCInfo.firstPauseStartTimeNs: Long

/** Construct `GCInfo` with `GCInfo(epoch: Long, startTimeNs: Long, endTimeNs: Long, firstPauseRequestTimeNs: Long, firstPauseStartTimeNs: Long, firstPauseEndTimeNs: Long, secondPauseRequestTimeNs: Long?, secondPauseStartTimeNs: Long?, secondPauseEndTimeNs: Long?, postGcCleanupTimeNs: Long?, rootSet: RootSetStatistics, markedCount: Long, sweepStatistics: Map<String, SweepStatistics>, memoryUsageBefore: Map<String, MemoryUsage>, memoryUsageAfter: Map<String, MemoryUsage>)`. */
class GCInfo(epoch: Long, startTimeNs: Long, endTimeNs: Long, firstPauseRequestTimeNs: Long, firstPauseStartTimeNs: Long, firstPauseEndTimeNs: Long, secondPauseRequestTimeNs: Long?, secondPauseStartTimeNs: Long?, secondPauseEndTimeNs: Long?, postGcCleanupTimeNs: Long?, rootSet: RootSetStatistics, markedCount: Long, sweepStatistics: Map<String, SweepStatistics>, memoryUsageBefore: Map<String, MemoryUsage>, memoryUsageAfter: Map<String, MemoryUsage>) {
}

/** Use `GCInfo.markedCount` to obtain `Long`. */
val GCInfo.markedCount: Long

/** Use `GCInfo.memoryUsageAfter` to obtain `Map<String, MemoryUsage>`. */
val GCInfo.memoryUsageAfter: Map<String, MemoryUsage>

/** Use `GCInfo.memoryUsageBefore` to obtain `Map<String, MemoryUsage>`. */
val GCInfo.memoryUsageBefore: Map<String, MemoryUsage>

/** Use `GCInfo.postGcCleanupTimeNs` to obtain `Long?`. */
val GCInfo.postGcCleanupTimeNs: Long?

/** Use `GCInfo.rootSet` to obtain `RootSetStatistics`. */
val GCInfo.rootSet: RootSetStatistics

/** Use `GCInfo.secondPauseEndTimeNs` to obtain `Long?`. */
val GCInfo.secondPauseEndTimeNs: Long?

/** Use `GCInfo.secondPauseRequestTimeNs` to obtain `Long?`. */
val GCInfo.secondPauseRequestTimeNs: Long?

/** Use `GCInfo.secondPauseStartTimeNs` to obtain `Long?`. */
val GCInfo.secondPauseStartTimeNs: Long?

/** Use `GCInfo.startTimeNs` to obtain `Long`. */
val GCInfo.startTimeNs: Long

/** Use `GCInfo.sweepStatistics` to obtain `Map<String, SweepStatistics>`. */
val GCInfo.sweepStatistics: Map<String, SweepStatistics>

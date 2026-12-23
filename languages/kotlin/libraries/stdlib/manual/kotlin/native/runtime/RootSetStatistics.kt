package kotlin.native.runtime

/** This class represents statistics of the root set for garbage collector run, separated by root set pools. These nodes are assumed to be used, even if there are no references for them. */
class RootSetStatistics {
}

/** Use `RootSetStatistics.globalReferences` to obtain `Long`. */
val RootSetStatistics.globalReferences: Long

/** Construct `RootSetStatistics` with `RootSetStatistics(threadLocalReferences: Long, stackReferences: Long, globalReferences: Long, stableReferences: Long)`. */
class RootSetStatistics(threadLocalReferences: Long, stackReferences: Long, globalReferences: Long, stableReferences: Long) {
}

/** Use `RootSetStatistics.stableReferences` to obtain `Long`. */
val RootSetStatistics.stableReferences: Long

/** Use `RootSetStatistics.stackReferences` to obtain `Long`. */
val RootSetStatistics.stackReferences: Long

/** Use `RootSetStatistics.threadLocalReferences` to obtain `Long`. */
val RootSetStatistics.threadLocalReferences: Long

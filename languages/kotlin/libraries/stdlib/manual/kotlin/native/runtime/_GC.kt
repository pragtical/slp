package kotlin.native.runtime

/** Note: this API is unstable and may change in any release. */
object GC {
}

/** If true update targetHeapBytes after each collection. */
var GC.autotune: Boolean

/** Trigger new collection and wait for its completion. */
fun GC.collect(): Unit

/** No-op in modern GC implementation */
var GC.collectCyclesThreshold: Long

/** No-op in modern GC implementation */
fun GC.collectCyclic(): Unit

/** No-op in modern GC implementation */
var GC.cyclicCollectorEnabled: Boolean

/** No-op in modern GC implementation */
fun GC.detectCycles(): Array<Any>?

/** No-op in modern GC implementation */
fun GC.findCycle(root: Any): Array<Any>?

/** The GC is scheduled when Kotlin heap overflows heapTriggerCoefficient * targetHeapBytes. */
var GC.heapTriggerCoefficient: Double

/** Returns statistics of the last finished garbage collection run. This information is supposed to be used for testing and debugging purposes only */
val GC.lastGCInfo: GCInfo?

/** This objects allows to customize the behavior of the finalizer processor that runs on the main thread. */
object GC.MainThreadFinalizerProcessor {
}

/** The maximum value for targetHeapBytes. Only used if autotune is true. See targetHeapBytes for more details. */
var GC.maxHeapBytes: Long

/** The minimum value for targetHeapBytes Only used if autotune is true. See targetHeapBytes for more details. */
var GC.minHeapBytes: Long

/** If true, the GC will pause Kotlin threads when Kotlin heap overflows targetHeapBytes and will resume them only after current GC is done. */
var GC.pauseOnTargetHeapOverflow: Boolean

/** When Kotlin code is not allocating enough to trigger GC, the GC scheduler uses timer to drive collection. Timer-triggered collection will happen roughly in regularGCInterval .. 2 * regularGCInterval since any previous collection. */
var GC.regularGCInterval: Duration

/** No-op in modern GC implementation */
fun GC.resume(): Unit

/** Trigger new collection without waiting for its completion. */
fun GC.schedule(): Unit

/** No-op in modern GC implementation */
fun GC.start(): Unit

/** No-op in modern GC implementation */
fun GC.stop(): Unit

/** No-op in modern GC implementation */
fun GC.suspend(): Unit

/** Total amount of heap available for Kotlin objects. The GC tries to schedule execution so that Kotlin heap doesn't overflow this heap. Automatically adjusts when autotune is true: after each collection the targetHeapBytes is set to heapBytes / targetHeapUtilization and capped between minHeapBytes and maxHeapBytes, where heapBytes is heap usage after the garbage is collected. Note, that if after a collection heapBytes >targetHeapBytes (which may happen if autotune is false, or maxHeapBytes is set too low), the next collection will be triggered almost immediately. */
var GC.targetHeapBytes: Long

/** What fraction of the Kotlin heap should be populated. Only used if autotune is true. See targetHeapBytes for more details. */
var GC.targetHeapUtilization: Double

/** No-op in modern GC implementation */
var GC.threshold: Int

/** No-op in modern GC implementation */
var GC.thresholdAllocations: Long

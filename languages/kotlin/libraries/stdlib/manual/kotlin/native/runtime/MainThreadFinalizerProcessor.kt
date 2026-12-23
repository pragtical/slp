package kotlin.native.runtime

/** true if Kotlin/Native will use MainThreadFinalizerProcessor to process finalizers. */
val GC.MainThreadFinalizerProcessor.available: Boolean

/** How many finalizers will be processed inside a single autoreleasepool. */
var GC.MainThreadFinalizerProcessor.batchSize: ULong

/** How much time can each task take. */
var GC.MainThreadFinalizerProcessor.maxTimeInTask: Duration

/** The minimum interval between two tasks. */
var GC.MainThreadFinalizerProcessor.minTimeBetweenTasks: Duration

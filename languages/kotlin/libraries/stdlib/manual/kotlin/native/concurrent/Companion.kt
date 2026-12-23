package kotlin.native.concurrent

/** Get a list of all unterminated workers. */
val Worker.Companion.activeWorkers: List<Worker>

/** Return the current worker. Worker context is accessible to any valid Kotlin context, but only actual active worker produced with Worker.start automatically processes execution requests. For other situations processQueue must be called explicitly to process request queue. */
val Worker.Companion.current: Worker

/** Use kotlinx.cinterop.StableRef instead */
fun Worker.Companion.fromCPointer(pointer: COpaquePointer?): Worker

/** Start new scheduling primitive, such as thread, to accept new tasks via execute interface. Typically new worker may be needed for computations offload to another core, for IO it may be better to use non-blocking IO combined with more lightweight coroutines. */
fun Worker.Companion.start(errorReporting: Boolean = true, name: String? = null): Worker

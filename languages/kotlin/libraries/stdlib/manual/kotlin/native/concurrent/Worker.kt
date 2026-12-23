package kotlin.native.concurrent

/** Class representing a worker. */
class Worker {
}

/** Use kotlinx.cinterop.StableRef instead */
fun Worker.asCPointer(): COpaquePointer?

/** Use `Worker.Companion` from `kotlin.native.concurrent`. See the [Kotlin reference](https://kotlinlang.org/api/core/kotlin-stdlib/kotlin.native.concurrent/-worker/-companion/index.html). */
object Worker.Companion {
}

/** Plan job for further execution in the worker. Execute is a two-phase operation: */
fun <T1, T2> Worker.execute(mode: TransferMode, producer: () -> T1, job: (T1) -> T2): Future<T2>

/** Plan job for further execution in the worker. */
fun Worker.executeAfter(afterMicroseconds: Long = 0, operation: () -> Unit): Unit

/** Use `Worker.id` to obtain `Int`. */
val Worker.id: Int

/** Name of the worker, as specified in Worker.start or "worker $id" by default, */
val Worker.name: String

/** Park execution of the current worker until a new request arrives or timeout specified in timeoutMicroseconds elapsed. If process is true, pending queue elements are processed, including delayed requests. Note that multiple requests could be processed this way. */
fun Worker.park(timeoutMicroseconds: Long, process: Boolean = false): Boolean

/** Get platform thread id of the worker thread. */
val Worker.platformThreadId: ULong

/** Process pending job(s) on the queue of this worker. Note that jobs scheduled with executeAfter using non-zero timeout are not processed this way. If termination request arrives while processing the queue via this API, worker is marked as terminated and will exit once the current request is done with. */
fun Worker.processQueue(): Boolean

/** Requests termination of the worker. */
fun Worker.requestTermination(processScheduledJobs: Boolean = true): Future<Unit>

/** String representation of the worker. */
fun Worker.toString(): String

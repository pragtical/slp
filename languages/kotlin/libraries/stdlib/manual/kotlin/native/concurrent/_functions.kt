package kotlin.native.concurrent

/** Error since 2.1 */
fun <T> atomicLazy(initializer: () -> T): Lazy<T>

/** Wait for availability of futures in the collection. Returns set with all futures which have value available for the consumption, i.e. FutureState.COMPUTED. */
fun <T> waitForMultipleFutures(futures: Collection<Future<T>>, timeoutMillis: Int): Set<Future<T>>

/** Use `waitWorkerTermination(worker: Worker)` for its side effects. */
fun waitWorkerTermination(worker: Worker): Unit

/** Executes block with new Worker as resource, by starting the new worker, calling provided block (in current context) with newly started worker as this and terminating worker after the block completes. Note that this operation is pretty heavyweight, use preconfigured worker or worker pool if need to execute it frequently. */
fun <R> withWorker(name: String? = null, errorReporting: Boolean = true, block: Worker.() -> R): R

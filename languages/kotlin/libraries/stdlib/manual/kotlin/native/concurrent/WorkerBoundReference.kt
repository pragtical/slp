package kotlin.native.concurrent

/** Error since 2.1 */
class WorkerBoundReference<out T : Any> : Any>(val value: T) {
}

/** The referenced value. */
val WorkerBoundReference.value: T

/** The referenced value. Never null. */
val WorkerBoundReference.valueOrNull: T?

/** Worker that value is bound to. */
val WorkerBoundReference.worker: Worker

/** Construct `WorkerBoundReference` with `WorkerBoundReference(value: T)`. */
class WorkerBoundReference(value: T) {
}

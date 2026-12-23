package kotlin.native.concurrent

/** Class representing abstract computation, whose result may become available in the future. */
class Future<T> {
}

/** Blocks execution until the future is ready. */
fun <R> Future.consume(code: (T) -> R): R

/** Use `Future.id` to obtain `Int`. */
val Future.id: Int

/** The result of the future computation. Blocks execution until the future is ready. Second attempt to get will result in an error. */
val Future.result: T

/** A FutureState of this future */
val Future.state: FutureState

/** Returns a string representation of the object. */
fun Future.toString(): String

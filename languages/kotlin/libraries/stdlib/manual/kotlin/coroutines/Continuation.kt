package kotlin.coroutines

/** Interface representing a continuation after a suspension point that returns a value of type T. */
interface Continuation<in T> {
}

/** The context of the coroutine that corresponds to this continuation. */
val Continuation.context: CoroutineContext

/** Resumes the execution of the corresponding coroutine passing a successful or failed result as the return value of the last suspension point. */
fun Continuation.resumeWith(result: Result<T>): Unit

/** Resumes the execution of the corresponding coroutine passing value as the return value of the last suspension point.
 * @see kotlin.coroutines.resume */
fun <T> Continuation<T>.resume(value: T): Unit

/** Resumes the execution of the corresponding coroutine so that the exception is re-thrown right after the last suspension point.
 * @see kotlin.coroutines.resumeWithException */
fun <T> Continuation<T>.resumeWithException(exception: Throwable): Unit

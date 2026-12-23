package kotlin.coroutines

/** Creates a Continuation instance with the given context and implementation of resumeWith method. */
fun <T> Continuation(context: CoroutineContext, crossinline resumeWith: (Result<T>) -> Unit): Continuation<T>

/** Returns the context of the current coroutine. */
val coroutineContext: CoroutineContext

/** Obtains the current continuation instance inside suspend functions and suspends the currently running coroutine. */
fun <T> suspendCoroutine(crossinline block: (Continuation<T>) -> Unit): T

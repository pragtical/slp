package kotlin.coroutines

/** Creates a coroutine without a receiver and with result type T. This function creates a new, fresh instance of suspendable computation every time it is invoked.
 * @see kotlin.coroutines.createCoroutine */
fun <T> suspend () -> T.createCoroutine(completion: Continuation<T>): Continuation<Unit>

/** Creates a coroutine with receiver type R and result type T. This function creates a new, fresh instance of suspendable computation every time it is invoked.
 * @see kotlin.coroutines.createCoroutine */
fun <R, T> suspend R.() -> T.createCoroutine(receiver: R, completion: Continuation<T>): Continuation<Unit>

/** Starts a coroutine without a receiver and with result type T. This function creates and starts a new, fresh instance of suspendable computation every time it is invoked. The completion continuation is invoked when the coroutine completes with a result or an exception.
 * @see kotlin.coroutines.startCoroutine */
fun <T> suspend () -> T.startCoroutine(completion: Continuation<T>): Unit

/** Starts a coroutine with receiver type R and result type T. This function creates and starts a new, fresh instance of suspendable computation every time it is invoked. The completion continuation is invoked when the coroutine completes with a result or an exception.
 * @see kotlin.coroutines.startCoroutine */
fun <R, T> suspend R.() -> T.startCoroutine(receiver: R, completion: Continuation<T>): Unit

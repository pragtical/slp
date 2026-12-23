package kotlin.coroutines.intrinsics

/** Use `suspend () -> T.createCoroutineUnintercepted(completion: Continuation<T>)` to obtain `Continuation<Unit>`.
 * @see kotlin.coroutines.intrinsics.createCoroutineUnintercepted */
fun <T> suspend () -> T.createCoroutineUnintercepted(completion: Continuation<T>): Continuation<Unit>

/** Use `suspend R.() -> T.createCoroutineUnintercepted(receiver: R, completion: Continuation<T>)` to obtain `Continuation<Unit>`.
 * @see kotlin.coroutines.intrinsics.createCoroutineUnintercepted */
fun <R, T> suspend R.() -> T.createCoroutineUnintercepted(receiver: R, completion: Continuation<T>): Continuation<Unit>

/** Starts an unintercepted coroutine without a receiver and with result type T and executes it until its first suspension. Returns the result of the coroutine or throws its exception if it does not suspend or COROUTINE_SUSPENDED if it suspends. In the latter case, the completion continuation is invoked when the coroutine completes with a result or an exception.
 * @see kotlin.coroutines.intrinsics.startCoroutineUninterceptedOrReturn */
fun <T> suspend () -> T.startCoroutineUninterceptedOrReturn(completion: Continuation<T>): Any?

/** Starts an unintercepted coroutine with receiver type R and result type T and executes it until its first suspension. Returns the result of the coroutine or throws its exception if it does not suspend or COROUTINE_SUSPENDED if it suspends. In the latter case, the completion continuation is invoked when the coroutine completes with a result or an exception.
 * @see kotlin.coroutines.intrinsics.startCoroutineUninterceptedOrReturn */
fun <R, T> suspend R.() -> T.startCoroutineUninterceptedOrReturn(receiver: R, completion: Continuation<T>): Any?

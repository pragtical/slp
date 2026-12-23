package kotlin.coroutines.intrinsics

/** This value is used as a return value of suspendCoroutineUninterceptedOrReturn block argument to state that the execution was suspended and will not return any result immediately. */
val COROUTINE_SUSPENDED: Any

/** Obtains the current continuation instance inside suspend functions and either suspends currently running coroutine or returns result immediately without suspension. */
fun <T> suspendCoroutineUninterceptedOrReturn(crossinline block: (Continuation<T>) -> Any?): T

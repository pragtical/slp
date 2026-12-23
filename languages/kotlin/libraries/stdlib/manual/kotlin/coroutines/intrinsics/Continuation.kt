package kotlin.coroutines.intrinsics

/** Intercepts this continuation with ContinuationInterceptor.
 * @see kotlin.coroutines.intrinsics.intercepted */
fun <T> Continuation<T>.intercepted(): Continuation<T>

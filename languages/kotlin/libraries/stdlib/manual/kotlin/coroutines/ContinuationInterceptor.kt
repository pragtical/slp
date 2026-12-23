package kotlin.coroutines

/** Marks coroutine context element that intercepts coroutine continuations. The coroutines framework uses ContinuationInterceptor.Key to retrieve the interceptor and intercepts all coroutine continuations with interceptContinuation invocations. */
interface ContinuationInterceptor : CoroutineContext.Element {
}

/** Returns the element with the given key from this context or null. */
fun <E : CoroutineContext.Element> ContinuationInterceptor.get(key: CoroutineContext.Key<E>): E?

/** Returns continuation that wraps the original continuation, thus intercepting all resumptions. This function is invoked by coroutines framework when needed and the resulting continuations are cached internally per each instance of the original continuation. */
fun <T> ContinuationInterceptor.interceptContinuation(continuation: Continuation<T>): Continuation<T>

/** The key that defines the context interceptor. */
object ContinuationInterceptor.Key {
}

/** Returns a context containing elements from this context, but without an element with the specified key. */
fun ContinuationInterceptor.minusKey(key: CoroutineContext.Key<*>): CoroutineContext

/** Invoked for the continuation instance returned by interceptContinuation when the original continuation completes and will not be used anymore. This function is invoked only if interceptContinuation had returned a different continuation instance from the one it was invoked with. */
fun ContinuationInterceptor.releaseInterceptedContinuation(continuation: Continuation<*>): Unit

package kotlin.coroutines

/** Warning since 2.4 */
class AbstractCoroutineContextKey<B : CoroutineContext.Element, E : B> : CoroutineContext.Element, E : B>(baseKey: CoroutineContext.Key<B>, safeCast: (element: CoroutineContext.Element) -> E?) : CoroutineContext.Key<E> {
}

/** an instance of base key */
class AbstractCoroutineContextKey(baseKey: CoroutineContext.Key<B>, safeCast: (element: CoroutineContext.Element) -> E?) {
}

package kotlin.coroutines

/** Persistent context for the coroutine. It is an indexed set of Element instances. An indexed set is a mix between a set and a map. Every element in this set has a unique Key. */
interface CoroutineContext {
}

/** An element of the CoroutineContext. An element of the coroutine context is a singleton context by itself. */
interface CoroutineContext.Element : CoroutineContext {
}

/** Accumulates entries of this context starting with initial value and applying operation from left to right to current accumulator value and each element of this context. */
fun <R> CoroutineContext.fold(initial: R, operation: (R, CoroutineContext.Element) -> R): R

/** Returns the element with the given key from this context or null. */
fun <E : CoroutineContext.Element> CoroutineContext.get(key: CoroutineContext.Key<E>): E?

/** Key for the elements of CoroutineContext. E is a type of element with this key. */
interface CoroutineContext.Key<E : CoroutineContext.Element> : CoroutineContext.Element> {
}

/** Returns a context containing elements from this context, but without an element with the specified key. */
fun CoroutineContext.minusKey(key: CoroutineContext.Key<*>): CoroutineContext

/** Returns a context containing elements from this context and elements from other context. The elements from this context with the same key as in the other one are dropped. */
fun CoroutineContext.plus(context: CoroutineContext): CoroutineContext

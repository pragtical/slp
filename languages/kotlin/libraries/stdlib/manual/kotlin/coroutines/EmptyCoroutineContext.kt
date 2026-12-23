package kotlin.coroutines

/** An empty coroutine context. */
object EmptyCoroutineContext {
}

/** Accumulates entries of this context starting with initial value and applying operation from left to right to current accumulator value and each element of this context. */
fun <R> EmptyCoroutineContext.fold(initial: R, operation: (R, CoroutineContext.Element) -> R): R

/** Returns the element with the given key from this context or null. */
fun <E : CoroutineContext.Element> EmptyCoroutineContext.get(key: CoroutineContext.Key<E>): E?

/** Returns a hash code value for the object. */
fun EmptyCoroutineContext.hashCode(): Int

/** Returns a context containing elements from this context, but without an element with the specified key. */
fun EmptyCoroutineContext.minusKey(key: CoroutineContext.Key<*>): CoroutineContext

/** Returns a context containing elements from this context and elements from other context. The elements from this context with the same key as in the other one are dropped. */
fun EmptyCoroutineContext.plus(context: CoroutineContext): CoroutineContext

/** Returns a string representation of the object. */
fun EmptyCoroutineContext.toString(): String

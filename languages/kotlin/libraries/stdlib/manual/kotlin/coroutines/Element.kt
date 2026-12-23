package kotlin.coroutines

/** Accumulates entries of this context starting with initial value and applying operation from left to right to current accumulator value and each element of this context. */
fun <R> CoroutineContext.Element.fold(initial: R, operation: (R, CoroutineContext.Element) -> R): R

/** Returns the element with the given key from this context or null. */
fun <E : CoroutineContext.Element> CoroutineContext.Element.get(key: CoroutineContext.Key<E>): E?

/** A key of this coroutine context element. */
val CoroutineContext.Element.key: CoroutineContext.Key<*>

/** Returns a context containing elements from this context, but without an element with the specified key. */
fun CoroutineContext.Element.minusKey(key: CoroutineContext.Key<*>): CoroutineContext

/** Warning since 2.4
 * @see kotlin.coroutines.getPolymorphicElement */
fun <E : CoroutineContext.Element> CoroutineContext.Element.getPolymorphicElement(key: CoroutineContext.Key<E>): E?

/** Warning since 2.4
 * @see kotlin.coroutines.minusPolymorphicKey */
fun CoroutineContext.Element.minusPolymorphicKey(key: CoroutineContext.Key<*>): CoroutineContext

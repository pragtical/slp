package kotlin.coroutines

/** Base class for CoroutineContext.Element implementations. */
class AbstractCoroutineContextElement {
}

/** Construct `AbstractCoroutineContextElement` with `AbstractCoroutineContextElement(key: CoroutineContext.Key<*>)`. */
class AbstractCoroutineContextElement(key: CoroutineContext.Key<*>) {
}

/** A key of this coroutine context element. */
val AbstractCoroutineContextElement.key: CoroutineContext.Key<*>

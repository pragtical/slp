package kotlin.native.ref

/** Class WeakReference encapsulates weak reference to an object, which could be used to either retrieve a strong reference to an object, or return null, if object was already destroyed by the memory manager. */
class WeakReference<T : Any> : Any> {
}

/** Clears reference to an object. */
fun WeakReference.clear(): Unit

/** Returns either reference to an object or null, if it was collected. */
fun WeakReference.get(): T?

/** Returns either reference to an object or null, if it was collected. */
val WeakReference.value: T?

/** Creates a weak reference object pointing to an object. Weak reference doesn't prevent removing object, and is nullified once object is collected. */
class WeakReference(referred: T) {
}

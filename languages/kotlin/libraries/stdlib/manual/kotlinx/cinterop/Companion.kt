package kotlinx.cinterop

/** Creates a handle for given object. */
fun <T : Any> StableRef.Companion.create(any: T): StableRef<T>

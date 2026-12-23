package kotlinx.cinterop

/** This class provides a way to create a stable handle to any Kotlin object. After converting to CPointer it can be safely passed to native code e.g. to be received in a Kotlin callback. */
class StableRef<out T : Any> : Any> {
}

/** Converts the handle to C pointer. */
fun StableRef.asCPointer(): COpaquePointer

/** Use `StableRef.Companion` from `kotlinx.cinterop`. See the [Kotlin reference](https://kotlinlang.org/api/core/kotlin-stdlib/kotlinx.cinterop/-stable-ref/-companion/index.html). */
object StableRef.Companion {
}

/** Disposes the handle. It must not be used after that. */
fun StableRef.dispose(): Unit

/** Returns the object this handle was created for. */
fun StableRef.get(): T

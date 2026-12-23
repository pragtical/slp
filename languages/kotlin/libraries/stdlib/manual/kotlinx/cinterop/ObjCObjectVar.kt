package kotlinx.cinterop

/** Use `ObjCObjectVar` from `kotlinx.cinterop`. See the [Kotlin reference](https://kotlinlang.org/api/core/kotlin-stdlib/kotlinx.cinterop/-obj-c-object-var/index.html). */
class ObjCObjectVar<T> {
}

/** Use sizeOf<T>() or alignOf<T>() instead. */
object ObjCObjectVar.Companion {
}

/** Construct `ObjCObjectVar` with `ObjCObjectVar(rawPtr: NativePtr)`. */
class ObjCObjectVar(rawPtr: NativePtr) {
}

/** Use `ObjCObjectVar<T>.value` to obtain `T`.
 * @see kotlinx.cinterop.value */
var <T> ObjCObjectVar<T>.value: T

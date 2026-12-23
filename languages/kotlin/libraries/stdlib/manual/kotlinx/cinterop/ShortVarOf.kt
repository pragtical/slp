package kotlinx.cinterop

/** Use `ShortVarOf` from `kotlinx.cinterop`. See the [Kotlin reference](https://kotlinlang.org/api/core/kotlin-stdlib/kotlinx.cinterop/-short-var-of/index.html). */
class ShortVarOf<T : Short> : Short>(rawPtr: NativePtr) : CPrimitiveVar {
}

/** Use sizeOf<T>() or alignOf<T>() instead. */
object ShortVarOf.Companion {
}

/** Construct `ShortVarOf` with `ShortVarOf(rawPtr: NativePtr)`. */
class ShortVarOf(rawPtr: NativePtr) {
}

/** Use `ShortVarOf<T>.value` to obtain `T`.
 * @see kotlinx.cinterop.value */
var <T : Short> ShortVarOf<T>.value: T

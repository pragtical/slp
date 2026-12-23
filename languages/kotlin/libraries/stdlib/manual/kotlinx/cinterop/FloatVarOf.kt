package kotlinx.cinterop

/** Use `FloatVarOf` from `kotlinx.cinterop`. See the [Kotlin reference](https://kotlinlang.org/api/core/kotlin-stdlib/kotlinx.cinterop/-float-var-of/index.html). */
class FloatVarOf<T : Float> : Float>(rawPtr: NativePtr) : CPrimitiveVar {
}

/** Use sizeOf<T>() or alignOf<T>() instead. */
object FloatVarOf.Companion {
}

/** Construct `FloatVarOf` with `FloatVarOf(rawPtr: NativePtr)`. */
class FloatVarOf(rawPtr: NativePtr) {
}

/** Use `FloatVarOf<T>.value` to obtain `T`.
 * @see kotlinx.cinterop.value */
var <T : Float> FloatVarOf<T>.value: T

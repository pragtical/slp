package kotlinx.cinterop

/** Use `DoubleVarOf` from `kotlinx.cinterop`. See the [Kotlin reference](https://kotlinlang.org/api/core/kotlin-stdlib/kotlinx.cinterop/-double-var-of/index.html). */
class DoubleVarOf<T : Double> : Double>(rawPtr: NativePtr) : CPrimitiveVar {
}

/** Use sizeOf<T>() or alignOf<T>() instead. */
object DoubleVarOf.Companion {
}

/** Construct `DoubleVarOf` with `DoubleVarOf(rawPtr: NativePtr)`. */
class DoubleVarOf(rawPtr: NativePtr) {
}

/** Use `DoubleVarOf<T>.value` to obtain `T`.
 * @see kotlinx.cinterop.value */
var <T : Double> DoubleVarOf<T>.value: T

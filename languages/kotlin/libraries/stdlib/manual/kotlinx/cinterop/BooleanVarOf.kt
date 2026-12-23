package kotlinx.cinterop

/** Use `BooleanVarOf` from `kotlinx.cinterop`. See the [Kotlin reference](https://kotlinlang.org/api/core/kotlin-stdlib/kotlinx.cinterop/-boolean-var-of/index.html). */
class BooleanVarOf<T : Boolean> : Boolean>(rawPtr: NativePtr) : CPrimitiveVar {
}

/** Construct `BooleanVarOf` with `BooleanVarOf(rawPtr: NativePtr)`. */
class BooleanVarOf(rawPtr: NativePtr) {
}

/** Use sizeOf<T>() or alignOf<T>() instead. */
object BooleanVarOf.Companion {
}

/** Use `BooleanVarOf<T>.value` to obtain `T`.
 * @see kotlinx.cinterop.value */
var <T : Boolean> BooleanVarOf<T>.value: T

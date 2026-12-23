package kotlinx.cinterop

/** Use `Vector128VarOf<T>.value` to obtain `T`.
 * @see kotlinx.cinterop.value */
var <T : Vector128> Vector128VarOf<T>.value: T

/** Use `Vector128VarOf` from `kotlinx.cinterop`. See the [Kotlin reference](https://kotlinlang.org/api/core/kotlin-stdlib/kotlinx.cinterop/-vector128-var-of/index.html). */
class Vector128VarOf<T : Vector128> : Vector128>(rawPtr: NativePtr) : CVariable {
}

/** Use sizeOf<T>() or alignOf<T>() instead. */
object Vector128VarOf.Companion {
}

/** Construct `Vector128VarOf` with `Vector128VarOf(rawPtr: NativePtr)`. */
class Vector128VarOf(rawPtr: NativePtr) {
}

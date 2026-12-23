package kotlinx.cinterop

/** Use `UShortVarOf` from `kotlinx.cinterop`. See the [Kotlin reference](https://kotlinlang.org/api/core/kotlin-stdlib/kotlinx.cinterop/-u-short-var-of/index.html). */
class UShortVarOf<T : UShort> : UShort>(rawPtr: NativePtr) : CPrimitiveVar {
}

/** Use sizeOf<T>() or alignOf<T>() instead. */
object UShortVarOf.Companion {
}

/** Construct `UShortVarOf` with `UShortVarOf(rawPtr: NativePtr)`. */
class UShortVarOf(rawPtr: NativePtr) {
}

/** Use `UShortVarOf<T>.value` to obtain `T`.
 * @see kotlinx.cinterop.value */
var <T : UShort> UShortVarOf<T>.value: T

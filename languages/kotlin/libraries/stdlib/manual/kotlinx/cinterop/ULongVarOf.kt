package kotlinx.cinterop

/** Use `ULongVarOf` from `kotlinx.cinterop`. See the [Kotlin reference](https://kotlinlang.org/api/core/kotlin-stdlib/kotlinx.cinterop/-u-long-var-of/index.html). */
class ULongVarOf<T : ULong> : ULong>(rawPtr: NativePtr) : CPrimitiveVar {
}

/** Use sizeOf<T>() or alignOf<T>() instead. */
object ULongVarOf.Companion {
}

/** Construct `ULongVarOf` with `ULongVarOf(rawPtr: NativePtr)`. */
class ULongVarOf(rawPtr: NativePtr) {
}

/** Use `ULongVarOf<T>.value` to obtain `T`.
 * @see kotlinx.cinterop.value */
var <T : ULong> ULongVarOf<T>.value: T

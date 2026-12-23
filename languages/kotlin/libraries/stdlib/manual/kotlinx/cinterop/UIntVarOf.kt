package kotlinx.cinterop

/** Use `UIntVarOf` from `kotlinx.cinterop`. See the [Kotlin reference](https://kotlinlang.org/api/core/kotlin-stdlib/kotlinx.cinterop/-u-int-var-of/index.html). */
class UIntVarOf<T : UInt> : UInt>(rawPtr: NativePtr) : CPrimitiveVar {
}

/** Use sizeOf<T>() or alignOf<T>() instead. */
object UIntVarOf.Companion {
}

/** Construct `UIntVarOf` with `UIntVarOf(rawPtr: NativePtr)`. */
class UIntVarOf(rawPtr: NativePtr) {
}

/** Use `UIntVarOf<T>.value` to obtain `T`.
 * @see kotlinx.cinterop.value */
var <T : UInt> UIntVarOf<T>.value: T

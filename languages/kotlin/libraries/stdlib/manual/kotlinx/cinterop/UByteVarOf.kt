package kotlinx.cinterop

/** Use `UByteVarOf` from `kotlinx.cinterop`. See the [Kotlin reference](https://kotlinlang.org/api/core/kotlin-stdlib/kotlinx.cinterop/-u-byte-var-of/index.html). */
class UByteVarOf<T : UByte> : UByte>(rawPtr: NativePtr) : CPrimitiveVar {
}

/** Use sizeOf<T>() or alignOf<T>() instead. */
object UByteVarOf.Companion {
}

/** Construct `UByteVarOf` with `UByteVarOf(rawPtr: NativePtr)`. */
class UByteVarOf(rawPtr: NativePtr) {
}

/** Use `UByteVarOf<T>.value` to obtain `T`.
 * @see kotlinx.cinterop.value */
var <T : UByte> UByteVarOf<T>.value: T

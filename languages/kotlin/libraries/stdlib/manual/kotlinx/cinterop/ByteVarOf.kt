package kotlinx.cinterop

/** Use `ByteVarOf` from `kotlinx.cinterop`. See the [Kotlin reference](https://kotlinlang.org/api/core/kotlin-stdlib/kotlinx.cinterop/-byte-var-of/index.html). */
class ByteVarOf<T : Byte> : Byte>(rawPtr: NativePtr) : CPrimitiveVar {
}

/** Construct `ByteVarOf` with `ByteVarOf(rawPtr: NativePtr)`. */
class ByteVarOf(rawPtr: NativePtr) {
}

/** Use sizeOf<T>() or alignOf<T>() instead. */
object ByteVarOf.Companion {
}

/** Use `ByteVarOf<T>.value` to obtain `T`.
 * @see kotlinx.cinterop.value */
var <T : Byte> ByteVarOf<T>.value: T

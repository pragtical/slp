package kotlinx.cinterop

/** Use `LongVarOf` from `kotlinx.cinterop`. See the [Kotlin reference](https://kotlinlang.org/api/core/kotlin-stdlib/kotlinx.cinterop/-long-var-of/index.html). */
class LongVarOf<T : Long> : Long>(rawPtr: NativePtr) : CPrimitiveVar {
}

/** Use sizeOf<T>() or alignOf<T>() instead. */
object LongVarOf.Companion {
}

/** Construct `LongVarOf` with `LongVarOf(rawPtr: NativePtr)`. */
class LongVarOf(rawPtr: NativePtr) {
}

/** Use `LongVarOf<T>.value` to obtain `T`.
 * @see kotlinx.cinterop.value */
var <T : Long> LongVarOf<T>.value: T

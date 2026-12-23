package kotlinx.cinterop

/** Use `IntVarOf` from `kotlinx.cinterop`. See the [Kotlin reference](https://kotlinlang.org/api/core/kotlin-stdlib/kotlinx.cinterop/-int-var-of/index.html). */
class IntVarOf<T : Int> : Int>(rawPtr: NativePtr) : CPrimitiveVar {
}

/** Use sizeOf<T>() or alignOf<T>() instead. */
object IntVarOf.Companion {
}

/** Construct `IntVarOf` with `IntVarOf(rawPtr: NativePtr)`. */
class IntVarOf(rawPtr: NativePtr) {
}

/** Use `IntVarOf<T>.value` to obtain `T`.
 * @see kotlinx.cinterop.value */
var <T : Int> IntVarOf<T>.value: T

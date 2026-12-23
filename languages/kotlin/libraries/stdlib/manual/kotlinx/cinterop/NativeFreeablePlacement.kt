package kotlinx.cinterop

/** Use `NativeFreeablePlacement.free(pointer: CPointer<*>)` for its side effects.
 * @see kotlinx.cinterop.free */
fun NativeFreeablePlacement.free(pointer: CPointer<*>): Unit

/** Use `NativeFreeablePlacement.free(pointed: NativePointed)` for its side effects.
 * @see kotlinx.cinterop.free */
fun NativeFreeablePlacement.free(pointed: NativePointed): Unit

/** Use `NativeFreeablePlacement` from `kotlinx.cinterop`. See the [Kotlin reference](https://kotlinlang.org/api/core/kotlin-stdlib/kotlinx.cinterop/-native-freeable-placement/index.html). */
interface NativeFreeablePlacement : NativePlacement {
}

/** Use `NativeFreeablePlacement.free(mem: NativePtr)` for its side effects. */
fun NativeFreeablePlacement.free(mem: NativePtr): Unit

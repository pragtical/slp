package kotlinx.cinterop

/** Use `CPointerVarOf` from `kotlinx.cinterop`. See the [Kotlin reference](https://kotlinlang.org/api/core/kotlin-stdlib/kotlinx.cinterop/-c-pointer-var-of/index.html). */
class CPointerVarOf<T : CPointer<*>> : CPointer<*>>(rawPtr: NativePtr) : CVariable {
}

/** Use sizeOf<T>() or alignOf<T>() instead. */
object CPointerVarOf.Companion {
}

/** Construct `CPointerVarOf` with `CPointerVarOf(rawPtr: NativePtr)`. */
class CPointerVarOf(rawPtr: NativePtr) {
}

/** The code or data pointed by the value of this variable.
 * @see kotlinx.cinterop.pointed */
var <reified T : CPointed, reified P : CPointer<T>> CPointerVarOf<P>.pointed: T?

/** The value of this variable.
 * @see kotlinx.cinterop.value */
var <P : CPointer<*>> CPointerVarOf<P>.value: P?

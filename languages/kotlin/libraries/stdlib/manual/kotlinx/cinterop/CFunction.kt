package kotlinx.cinterop

/** The C function. */
class CFunction<T : Function<*>> : Function<*>>(rawPtr: NativePtr) : CPointed {
}

/** Construct `CFunction` with `CFunction(rawPtr: NativePtr)`. */
class CFunction(rawPtr: NativePtr) {
}

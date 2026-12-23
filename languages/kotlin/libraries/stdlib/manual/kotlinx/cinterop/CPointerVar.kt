package kotlinx.cinterop

/** The C data variable containing the pointer to T. */
typealias CPointerVar<T> = CPointerVarOf<CPointer<T>>

package kotlinx.cinterop

/** Represents a reference to (possibly empty) sequence of C values. It can be either a stable pointer CPointer or a sequence of immutable values CValues. */
class CValuesRef<T : CPointed> : CPointed> {
}

/** Construct `CValuesRef` with `CValuesRef()`. */
class CValuesRef() {
}

/** If this reference is CPointer, returns this pointer, otherwise allocate storage value in the scope and return it. */
fun CValuesRef.getPointer(scope: AutofreeScope): CPointer<T>

package kotlinx.cinterop

/** The (possibly empty) sequence of immutable C values. It is self-contained and doesn't depend on native memory. */
class CValues<T : CVariable> : CVariable> : CValuesRef<T> {
}

/** Use `CValues.align` to obtain `Int`. */
val CValues.align: Int

/** Construct `CValues` with `CValues()`. */
class CValues() {
}

/** Indicates whether some other object is "equal to" this one. */
fun CValues.equals(other: Any?): Boolean

/** Copies the values to placement and returns the pointer to the copy. */
fun CValues.getPointer(scope: AutofreeScope): CPointer<T>

/** Returns a hash code value for the object. */
fun CValues.hashCode(): Int

/** Copy the referenced values to placement and return placement pointer. */
fun CValues.place(placement: CPointer<T>): CPointer<T>

/** Use `CValues.size` to obtain `Int`. */
val CValues.size: Int

/** Use `CValues<T>.getBytes()` to obtain `ByteArray`.
 * @see kotlinx.cinterop.getBytes */
fun <T : CVariable> CValues<T>.getBytes(): ByteArray

/** Use `CValues<T>.ptr` to obtain `CPointer<T>`.
 * @see kotlinx.cinterop.MemScope.ptr */
val <T : CVariable> CValues<T>.ptr: CPointer<T>

/** Use `CValues<T>.placeTo(scope: AutofreeScope)` to obtain `CPointer<T>`.
 * @see kotlinx.cinterop.placeTo */
fun <T : CVariable> CValues<T>.placeTo(scope: AutofreeScope): CPointer<T>

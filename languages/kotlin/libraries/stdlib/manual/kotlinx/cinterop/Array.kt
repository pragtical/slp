package kotlinx.cinterop

/** Convert this array of Kotlin strings to C array of C strings, allocating memory for the array and C strings with given AutofreeScope.
 * @see kotlinx.cinterop.toCStringArray */
fun Array<String>.toCStringArray(autofreeScope: AutofreeScope): CPointer<CPointerVar<ByteVar>>

/** Use `Array<CPointer<T>?>.toCValues()` to obtain `CValues<CPointerVar<T>>`.
 * @see kotlinx.cinterop.toCValues */
fun <T : CPointed> Array<CPointer<T>?>.toCValues(): CValues<CPointerVar<T>>

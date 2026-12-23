package kotlinx.cinterop

/** Convert this list of Kotlin strings to C array of C strings, allocating memory for the array and C strings with given AutofreeScope.
 * @see kotlinx.cinterop.toCStringArray */
fun List<String>.toCStringArray(autofreeScope: AutofreeScope): CPointer<CPointerVar<ByteVar>>

/** Use `List<CPointer<T>?>.toCValues()` to obtain `CValues<CPointerVar<T>>`.
 * @see kotlinx.cinterop.toCValues */
fun <T : CPointed> List<CPointer<T>?>.toCValues(): CValues<CPointerVar<T>>

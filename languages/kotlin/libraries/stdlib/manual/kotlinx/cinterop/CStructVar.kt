package kotlinx.cinterop

/** Use `CStructVar.arrayMemberAt(offset: Long)` to obtain `CArrayPointer<T>`.
 * @see kotlinx.cinterop.arrayMemberAt */
fun <reified T : CVariable> CStructVar.arrayMemberAt(offset: Long): CArrayPointer<T>

/** The C struct-typed variable located in memory. */
class CStructVar {
}

/** Construct `CStructVar` with `CStructVar(rawPtr: NativePtr)`. */
class CStructVar(rawPtr: NativePtr) {
}

/** Use sizeOf<T>() or alignOf<T>() instead. */
class CStructVar.Type {
}

/** Returns the member of this CStructVar which is located by given offset in bytes.
 * @see kotlinx.cinterop.memberAt */
fun <reified T : CPointed> CStructVar.memberAt(offset: Long): T

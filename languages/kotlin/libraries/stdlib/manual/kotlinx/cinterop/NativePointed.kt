package kotlinx.cinterop

/** Use `NativePointed.getRawPointer()` to obtain `NativePtr`.
 * @see kotlinx.cinterop.getRawPointer */
fun NativePointed.getRawPointer(): NativePtr

/** The entity which has an associated native pointer. Subtypes are supposed to represent interpretations of the pointed data or code. */
class NativePointed {
}

/** Use `NativePointed.rawPtr` to obtain `NativePtr`. */
var NativePointed.rawPtr: NativePtr

/** Use `NativePointed?.rawPtr` to obtain `NativePtr`.
 * @see kotlinx.cinterop.rawPtr */
val NativePointed?.rawPtr: NativePtr

/** Changes the interpretation of the pointed data or code.
 * @see kotlinx.cinterop.reinterpret */
fun <reified T : NativePointed> NativePointed.reinterpret(): T

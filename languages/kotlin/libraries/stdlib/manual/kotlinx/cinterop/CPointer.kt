package kotlinx.cinterop

/** Converts to StableRef this opaque pointer produced by StableRef.asCPointer.
 * @see kotlinx.cinterop.asStableRef */
fun <reified T : Any> CPointer<*>.asStableRef(): StableRef<T>

/** C pointer. */
class CPointer<T : CPointed> : CPointed> : CValuesRef<T> {
}

/** Indicates whether some other object is "equal to" this one. */
fun CPointer.equals(other: Any?): Boolean

/** If this reference is CPointer, returns this pointer, otherwise allocate storage value in the scope and return it. */
fun CPointer.getPointer(scope: AutofreeScope): CPointer<T>

/** Returns a hash code value for the object. */
fun CPointer.hashCode(): Int

/** Use `CPointer.rawValue` to obtain `NativePtr`. */
val CPointer.rawValue: NativePtr

/** Returns a string representation of the object. */
fun CPointer.toString(): String

/** Use `CPointer<ByteVarOf<T>>.get(index: Int)` to obtain `T`.
 * @see kotlinx.cinterop.get */
fun <T : Byte> CPointer<ByteVarOf<T>>.get(index: Int): T

/** Use `CPointer<ByteVarOf<T>>.get(index: Long)` to obtain `T`.
 * @see kotlinx.cinterop.get */
fun <T : Byte> CPointer<ByteVarOf<T>>.get(index: Long): T

/** Use `CPointer<ShortVarOf<T>>.get(index: Int)` to obtain `T`.
 * @see kotlinx.cinterop.get */
fun <T : Short> CPointer<ShortVarOf<T>>.get(index: Int): T

/** Use `CPointer<ShortVarOf<T>>.get(index: Long)` to obtain `T`.
 * @see kotlinx.cinterop.get */
fun <T : Short> CPointer<ShortVarOf<T>>.get(index: Long): T

/** Use `CPointer<IntVarOf<T>>.get(index: Int)` to obtain `T`.
 * @see kotlinx.cinterop.get */
fun <T : Int> CPointer<IntVarOf<T>>.get(index: Int): T

/** Use `CPointer<IntVarOf<T>>.get(index: Long)` to obtain `T`.
 * @see kotlinx.cinterop.get */
fun <T : Int> CPointer<IntVarOf<T>>.get(index: Long): T

/** Use `CPointer<LongVarOf<T>>.get(index: Int)` to obtain `T`.
 * @see kotlinx.cinterop.get */
fun <T : Long> CPointer<LongVarOf<T>>.get(index: Int): T

/** Use `CPointer<LongVarOf<T>>.get(index: Long)` to obtain `T`.
 * @see kotlinx.cinterop.get */
fun <T : Long> CPointer<LongVarOf<T>>.get(index: Long): T

/** Use `CPointer<UByteVarOf<T>>.get(index: Int)` to obtain `T`.
 * @see kotlinx.cinterop.get */
fun <T : UByte> CPointer<UByteVarOf<T>>.get(index: Int): T

/** Use `CPointer<UByteVarOf<T>>.get(index: Long)` to obtain `T`.
 * @see kotlinx.cinterop.get */
fun <T : UByte> CPointer<UByteVarOf<T>>.get(index: Long): T

/** Use `CPointer<UShortVarOf<T>>.get(index: Int)` to obtain `T`.
 * @see kotlinx.cinterop.get */
fun <T : UShort> CPointer<UShortVarOf<T>>.get(index: Int): T

/** Use `CPointer<UShortVarOf<T>>.get(index: Long)` to obtain `T`.
 * @see kotlinx.cinterop.get */
fun <T : UShort> CPointer<UShortVarOf<T>>.get(index: Long): T

/** Use `CPointer<UIntVarOf<T>>.get(index: Int)` to obtain `T`.
 * @see kotlinx.cinterop.get */
fun <T : UInt> CPointer<UIntVarOf<T>>.get(index: Int): T

/** Use `CPointer<UIntVarOf<T>>.get(index: Long)` to obtain `T`.
 * @see kotlinx.cinterop.get */
fun <T : UInt> CPointer<UIntVarOf<T>>.get(index: Long): T

/** Use `CPointer<ULongVarOf<T>>.get(index: Int)` to obtain `T`.
 * @see kotlinx.cinterop.get */
fun <T : ULong> CPointer<ULongVarOf<T>>.get(index: Int): T

/** Use `CPointer<ULongVarOf<T>>.get(index: Long)` to obtain `T`.
 * @see kotlinx.cinterop.get */
fun <T : ULong> CPointer<ULongVarOf<T>>.get(index: Long): T

/** Use `CPointer<FloatVarOf<T>>.get(index: Int)` to obtain `T`.
 * @see kotlinx.cinterop.get */
fun <T : Float> CPointer<FloatVarOf<T>>.get(index: Int): T

/** Use `CPointer<FloatVarOf<T>>.get(index: Long)` to obtain `T`.
 * @see kotlinx.cinterop.get */
fun <T : Float> CPointer<FloatVarOf<T>>.get(index: Long): T

/** Use `CPointer<DoubleVarOf<T>>.get(index: Int)` to obtain `T`.
 * @see kotlinx.cinterop.get */
fun <T : Double> CPointer<DoubleVarOf<T>>.get(index: Int): T

/** Use `CPointer<DoubleVarOf<T>>.get(index: Long)` to obtain `T`.
 * @see kotlinx.cinterop.get */
fun <T : Double> CPointer<DoubleVarOf<T>>.get(index: Long): T

/** Use `CPointer<T>.get(index: Long)` to obtain `T`.
 * @see kotlinx.cinterop.get */
fun <reified T : CVariable> CPointer<T>.get(index: Long): T

/** Use `CPointer<T>.get(index: Int)` to obtain `T`.
 * @see kotlinx.cinterop.get */
fun <reified T : CVariable> CPointer<T>.get(index: Int): T

/** Use `CPointer<CPointerVarOf<T>>.get(index: Int)` to obtain `T?`.
 * @see kotlinx.cinterop.get */
fun <T : CPointer<*>> CPointer<CPointerVarOf<T>>.get(index: Int): T?

/** Use `CPointer<CPointerVarOf<T>>.get(index: Long)` to obtain `T?`.
 * @see kotlinx.cinterop.get */
fun <T : CPointer<*>> CPointer<CPointerVarOf<T>>.get(index: Long): T?

/** Use `CPointer<*>.getRawValue()` to obtain `NativePtr`.
 * @see kotlinx.cinterop.getRawValue */
fun CPointer<*>.getRawValue(): NativePtr

/** Use `CPointer<T>?.plus(index: Long)` to obtain `CPointer<T>?`.
 * @see kotlinx.cinterop.plus */
fun <T : ByteVarOf<*>> CPointer<T>?.plus(index: Long): CPointer<T>?

/** Use `CPointer<T>?.plus(index: Int)` to obtain `CPointer<T>?`.
 * @see kotlinx.cinterop.plus */
fun <T : ByteVarOf<*>> CPointer<T>?.plus(index: Int): CPointer<T>?

/** Use `CPointer<T>?.plus(index: Long)` to obtain `CPointer<T>?`.
 * @see kotlinx.cinterop.plus */
fun <T : ShortVarOf<*>> CPointer<T>?.plus(index: Long): CPointer<T>?

/** Use `CPointer<T>?.plus(index: Int)` to obtain `CPointer<T>?`.
 * @see kotlinx.cinterop.plus */
fun <T : ShortVarOf<*>> CPointer<T>?.plus(index: Int): CPointer<T>?

/** Use `CPointer<T>?.plus(index: Long)` to obtain `CPointer<T>?`.
 * @see kotlinx.cinterop.plus */
fun <T : IntVarOf<*>> CPointer<T>?.plus(index: Long): CPointer<T>?

/** Use `CPointer<T>?.plus(index: Int)` to obtain `CPointer<T>?`.
 * @see kotlinx.cinterop.plus */
fun <T : IntVarOf<*>> CPointer<T>?.plus(index: Int): CPointer<T>?

/** Use `CPointer<T>?.plus(index: Long)` to obtain `CPointer<T>?`.
 * @see kotlinx.cinterop.plus */
fun <T : LongVarOf<*>> CPointer<T>?.plus(index: Long): CPointer<T>?

/** Use `CPointer<T>?.plus(index: Int)` to obtain `CPointer<T>?`.
 * @see kotlinx.cinterop.plus */
fun <T : LongVarOf<*>> CPointer<T>?.plus(index: Int): CPointer<T>?

/** Use `CPointer<T>?.plus(index: Long)` to obtain `CPointer<T>?`.
 * @see kotlinx.cinterop.plus */
fun <T : UByteVarOf<*>> CPointer<T>?.plus(index: Long): CPointer<T>?

/** Use `CPointer<T>?.plus(index: Int)` to obtain `CPointer<T>?`.
 * @see kotlinx.cinterop.plus */
fun <T : UByteVarOf<*>> CPointer<T>?.plus(index: Int): CPointer<T>?

/** Use `CPointer<T>?.plus(index: Long)` to obtain `CPointer<T>?`.
 * @see kotlinx.cinterop.plus */
fun <T : UShortVarOf<*>> CPointer<T>?.plus(index: Long): CPointer<T>?

/** Use `CPointer<T>?.plus(index: Int)` to obtain `CPointer<T>?`.
 * @see kotlinx.cinterop.plus */
fun <T : UShortVarOf<*>> CPointer<T>?.plus(index: Int): CPointer<T>?

/** Use `CPointer<T>?.plus(index: Long)` to obtain `CPointer<T>?`.
 * @see kotlinx.cinterop.plus */
fun <T : UIntVarOf<*>> CPointer<T>?.plus(index: Long): CPointer<T>?

/** Use `CPointer<T>?.plus(index: Int)` to obtain `CPointer<T>?`.
 * @see kotlinx.cinterop.plus */
fun <T : UIntVarOf<*>> CPointer<T>?.plus(index: Int): CPointer<T>?

/** Use `CPointer<T>?.plus(index: Long)` to obtain `CPointer<T>?`.
 * @see kotlinx.cinterop.plus */
fun <T : ULongVarOf<*>> CPointer<T>?.plus(index: Long): CPointer<T>?

/** Use `CPointer<T>?.plus(index: Int)` to obtain `CPointer<T>?`.
 * @see kotlinx.cinterop.plus */
fun <T : ULongVarOf<*>> CPointer<T>?.plus(index: Int): CPointer<T>?

/** Use `CPointer<T>?.plus(index: Long)` to obtain `CPointer<T>?`.
 * @see kotlinx.cinterop.plus */
fun <T : FloatVarOf<*>> CPointer<T>?.plus(index: Long): CPointer<T>?

/** Use `CPointer<T>?.plus(index: Int)` to obtain `CPointer<T>?`.
 * @see kotlinx.cinterop.plus */
fun <T : FloatVarOf<*>> CPointer<T>?.plus(index: Int): CPointer<T>?

/** Use `CPointer<T>?.plus(index: Long)` to obtain `CPointer<T>?`.
 * @see kotlinx.cinterop.plus */
fun <T : DoubleVarOf<*>> CPointer<T>?.plus(index: Long): CPointer<T>?

/** Use `CPointer<T>?.plus(index: Int)` to obtain `CPointer<T>?`.
 * @see kotlinx.cinterop.plus */
fun <T : DoubleVarOf<*>> CPointer<T>?.plus(index: Int): CPointer<T>?

/** Use `CPointer<T>?.plus(index: Long)` to obtain `CPointer<T>?`.
 * @see kotlinx.cinterop.plus */
fun <T : CPointerVarOf<*>> CPointer<T>?.plus(index: Long): CPointer<T>?

/** Use `CPointer<T>?.plus(index: Int)` to obtain `CPointer<T>?`.
 * @see kotlinx.cinterop.plus */
fun <T : CPointerVarOf<*>> CPointer<T>?.plus(index: Int): CPointer<T>?

/** Returns the corresponding CPointed.
 * @see kotlinx.cinterop.pointed */
val <reified T : CPointed> CPointer<T>.pointed: T

/** Use `CPointer<*>?.rawValue` to obtain `NativePtr`.
 * @see kotlinx.cinterop.rawValue */
val CPointer<*>?.rawValue: NativePtr

/** Use `CPointer<*>.reinterpret()` to obtain `CPointer<T>`.
 * @see kotlinx.cinterop.reinterpret */
fun <T : CPointed> CPointer<*>.reinterpret(): CPointer<T>

/** Use `CPointer<ByteVarOf<T>>.set(index: Int, value: T)` for its side effects.
 * @see kotlinx.cinterop.set */
fun <T : Byte> CPointer<ByteVarOf<T>>.set(index: Int, value: T): Unit

/** Use `CPointer<ByteVarOf<T>>.set(index: Long, value: T)` for its side effects.
 * @see kotlinx.cinterop.set */
fun <T : Byte> CPointer<ByteVarOf<T>>.set(index: Long, value: T): Unit

/** Use `CPointer<ShortVarOf<T>>.set(index: Int, value: T)` for its side effects.
 * @see kotlinx.cinterop.set */
fun <T : Short> CPointer<ShortVarOf<T>>.set(index: Int, value: T): Unit

/** Use `CPointer<ShortVarOf<T>>.set(index: Long, value: T)` for its side effects.
 * @see kotlinx.cinterop.set */
fun <T : Short> CPointer<ShortVarOf<T>>.set(index: Long, value: T): Unit

/** Use `CPointer<IntVarOf<T>>.set(index: Int, value: T)` for its side effects.
 * @see kotlinx.cinterop.set */
fun <T : Int> CPointer<IntVarOf<T>>.set(index: Int, value: T): Unit

/** Use `CPointer<IntVarOf<T>>.set(index: Long, value: T)` for its side effects.
 * @see kotlinx.cinterop.set */
fun <T : Int> CPointer<IntVarOf<T>>.set(index: Long, value: T): Unit

/** Use `CPointer<LongVarOf<T>>.set(index: Int, value: T)` for its side effects.
 * @see kotlinx.cinterop.set */
fun <T : Long> CPointer<LongVarOf<T>>.set(index: Int, value: T): Unit

/** Use `CPointer<LongVarOf<T>>.set(index: Long, value: T)` for its side effects.
 * @see kotlinx.cinterop.set */
fun <T : Long> CPointer<LongVarOf<T>>.set(index: Long, value: T): Unit

/** Use `CPointer<UByteVarOf<T>>.set(index: Int, value: T)` for its side effects.
 * @see kotlinx.cinterop.set */
fun <T : UByte> CPointer<UByteVarOf<T>>.set(index: Int, value: T): Unit

/** Use `CPointer<UByteVarOf<T>>.set(index: Long, value: T)` for its side effects.
 * @see kotlinx.cinterop.set */
fun <T : UByte> CPointer<UByteVarOf<T>>.set(index: Long, value: T): Unit

/** Use `CPointer<UShortVarOf<T>>.set(index: Int, value: T)` for its side effects.
 * @see kotlinx.cinterop.set */
fun <T : UShort> CPointer<UShortVarOf<T>>.set(index: Int, value: T): Unit

/** Use `CPointer<UShortVarOf<T>>.set(index: Long, value: T)` for its side effects.
 * @see kotlinx.cinterop.set */
fun <T : UShort> CPointer<UShortVarOf<T>>.set(index: Long, value: T): Unit

/** Use `CPointer<UIntVarOf<T>>.set(index: Int, value: T)` for its side effects.
 * @see kotlinx.cinterop.set */
fun <T : UInt> CPointer<UIntVarOf<T>>.set(index: Int, value: T): Unit

/** Use `CPointer<UIntVarOf<T>>.set(index: Long, value: T)` for its side effects.
 * @see kotlinx.cinterop.set */
fun <T : UInt> CPointer<UIntVarOf<T>>.set(index: Long, value: T): Unit

/** Use `CPointer<ULongVarOf<T>>.set(index: Int, value: T)` for its side effects.
 * @see kotlinx.cinterop.set */
fun <T : ULong> CPointer<ULongVarOf<T>>.set(index: Int, value: T): Unit

/** Use `CPointer<ULongVarOf<T>>.set(index: Long, value: T)` for its side effects.
 * @see kotlinx.cinterop.set */
fun <T : ULong> CPointer<ULongVarOf<T>>.set(index: Long, value: T): Unit

/** Use `CPointer<FloatVarOf<T>>.set(index: Int, value: T)` for its side effects.
 * @see kotlinx.cinterop.set */
fun <T : Float> CPointer<FloatVarOf<T>>.set(index: Int, value: T): Unit

/** Use `CPointer<FloatVarOf<T>>.set(index: Long, value: T)` for its side effects.
 * @see kotlinx.cinterop.set */
fun <T : Float> CPointer<FloatVarOf<T>>.set(index: Long, value: T): Unit

/** Use `CPointer<DoubleVarOf<T>>.set(index: Int, value: T)` for its side effects.
 * @see kotlinx.cinterop.set */
fun <T : Double> CPointer<DoubleVarOf<T>>.set(index: Int, value: T): Unit

/** Use `CPointer<DoubleVarOf<T>>.set(index: Long, value: T)` for its side effects.
 * @see kotlinx.cinterop.set */
fun <T : Double> CPointer<DoubleVarOf<T>>.set(index: Long, value: T): Unit

/** Use `CPointer<CPointerVarOf<T>>.set(index: Int, value: T?)` for its side effects.
 * @see kotlinx.cinterop.set */
fun <T : CPointer<*>> CPointer<CPointerVarOf<T>>.set(index: Int, value: T?): Unit

/** Use `CPointer<CPointerVarOf<T>>.set(index: Long, value: T?)` for its side effects.
 * @see kotlinx.cinterop.set */
fun <T : CPointer<*>> CPointer<CPointerVarOf<T>>.set(index: Long, value: T?): Unit

/** the kotlin.String decoded from given zero-terminated UTF-8-encoded C string.
 * @see kotlinx.cinterop.toKString */
fun CPointer<ByteVar>.toKString(): String

/** Use `CPointer<ShortVar>.toKString()` to obtain `String`.
 * @see kotlinx.cinterop.toKString */
fun CPointer<ShortVar>.toKString(): String

/** Use `CPointer<UShortVar>.toKString()` to obtain `String`.
 * @see kotlinx.cinterop.toKString */
fun CPointer<UShortVar>.toKString(): String

/** the kotlin.String decoded from given zero-terminated UTF-16-encoded C string.
 * @see kotlinx.cinterop.toKStringFromUtf16 */
fun CPointer<ShortVar>.toKStringFromUtf16(): String

/** Use `CPointer<UShortVar>.toKStringFromUtf16()` to obtain `String`.
 * @see kotlinx.cinterop.toKStringFromUtf16 */
fun CPointer<UShortVar>.toKStringFromUtf16(): String

/** the kotlin.String decoded from given zero-terminated UTF-32-encoded C string.
 * @see kotlinx.cinterop.toKStringFromUtf32 */
fun CPointer<IntVar>.toKStringFromUtf32(): String

/** the kotlin.String decoded from given zero-terminated UTF-8-encoded C string.
 * @see kotlinx.cinterop.toKStringFromUtf8 */
fun CPointer<ByteVar>.toKStringFromUtf8(): String

/** Use `CPointer<T>?.toLong()` to obtain `Long`.
 * @see kotlinx.cinterop.toLong */
fun <T : CPointed> CPointer<T>?.toLong(): Long

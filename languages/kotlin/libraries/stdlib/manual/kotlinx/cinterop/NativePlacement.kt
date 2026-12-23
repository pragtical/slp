package kotlinx.cinterop

/** Allocates variable of given type.
 * @see kotlinx.cinterop.alloc */
fun <reified T : CVariable> NativePlacement.alloc(): T

/** Allocates variable of given type and initializes it applying given block.
 * @see kotlinx.cinterop.alloc */
fun <reified T : CVariable> NativePlacement.alloc(initialize: T.() -> Unit): T

/** Use `NativePlacement.alloc(value: T)` to obtain `BooleanVarOf<T>`.
 * @see kotlinx.cinterop.alloc */
fun <T : Boolean> NativePlacement.alloc(value: T): BooleanVarOf<T>

/** Use `NativePlacement.alloc(value: T)` to obtain `ByteVarOf<T>`.
 * @see kotlinx.cinterop.alloc */
fun <T : Byte> NativePlacement.alloc(value: T): ByteVarOf<T>

/** Use `NativePlacement.alloc(value: T)` to obtain `ShortVarOf<T>`.
 * @see kotlinx.cinterop.alloc */
fun <T : Short> NativePlacement.alloc(value: T): ShortVarOf<T>

/** Use `NativePlacement.alloc(value: T)` to obtain `IntVarOf<T>`.
 * @see kotlinx.cinterop.alloc */
fun <T : Int> NativePlacement.alloc(value: T): IntVarOf<T>

/** Use `NativePlacement.alloc(value: T)` to obtain `LongVarOf<T>`.
 * @see kotlinx.cinterop.alloc */
fun <T : Long> NativePlacement.alloc(value: T): LongVarOf<T>

/** Use `NativePlacement.alloc(value: T)` to obtain `UByteVarOf<T>`.
 * @see kotlinx.cinterop.alloc */
fun <T : UByte> NativePlacement.alloc(value: T): UByteVarOf<T>

/** Use `NativePlacement.alloc(value: T)` to obtain `UShortVarOf<T>`.
 * @see kotlinx.cinterop.alloc */
fun <T : UShort> NativePlacement.alloc(value: T): UShortVarOf<T>

/** Use `NativePlacement.alloc(value: T)` to obtain `UIntVarOf<T>`.
 * @see kotlinx.cinterop.alloc */
fun <T : UInt> NativePlacement.alloc(value: T): UIntVarOf<T>

/** Use `NativePlacement.alloc(value: T)` to obtain `ULongVarOf<T>`.
 * @see kotlinx.cinterop.alloc */
fun <T : ULong> NativePlacement.alloc(value: T): ULongVarOf<T>

/** Use `NativePlacement.alloc(value: T)` to obtain `FloatVarOf<T>`.
 * @see kotlinx.cinterop.alloc */
fun <T : Float> NativePlacement.alloc(value: T): FloatVarOf<T>

/** Allocates variable with given value type and initializes it with given value.
 * @see kotlinx.cinterop.alloc */
fun <T : Double> NativePlacement.alloc(value: T): DoubleVarOf<T>

/** Use `NativePlacement.allocArray(length: Long)` to obtain `CArrayPointer<T>`.
 * @see kotlinx.cinterop.allocArray */
fun <reified T : CVariable> NativePlacement.allocArray(length: Long): CArrayPointer<T>

/** Allocates C array of given elements type and length.
 * @see kotlinx.cinterop.allocArray */
fun <reified T : CVariable> NativePlacement.allocArray(length: Int): CArrayPointer<T>

/** Use `NativePlacement.allocArray(length: Long, initializer: T.(index: Long) -> Unit)` to obtain `CArrayPointer<T>`.
 * @see kotlinx.cinterop.allocArray */
fun <reified T : CVariable> NativePlacement.allocArray(length: Long, initializer: T.(index: Long) -> Unit): CArrayPointer<T>

/** Allocates C array of given elements type and length, and initializes its elements applying given block.
 * @see kotlinx.cinterop.allocArray */
fun <reified T : CVariable> NativePlacement.allocArray(length: Int, initializer: T.(index: Int) -> Unit): CArrayPointer<T>

/** Use `NativePlacement.allocArrayOf(vararg elements: T?)` to obtain `CArrayPointer<CPointerVarOf<T>>`.
 * @see kotlinx.cinterop.allocArrayOf */
fun <reified T : CPointer<*>> NativePlacement.allocArrayOf(vararg elements: T?): CArrayPointer<CPointerVarOf<T>>

/** Allocates C array of given values.
 * @see kotlinx.cinterop.allocArrayOf */
fun <reified T : CPointer<*>> NativePlacement.allocArrayOf(elements: List<T?>): CArrayPointer<CPointerVarOf<T>>

/** Use `NativePlacement.allocArrayOf(elements: ByteArray)` to obtain `CArrayPointer<ByteVar>`.
 * @see kotlinx.cinterop.allocArrayOf */
fun NativePlacement.allocArrayOf(elements: ByteArray): CArrayPointer<ByteVar>

/** Use `NativePlacement.allocArrayOf(vararg elements: Float)` to obtain `CArrayPointer<FloatVar>`.
 * @see kotlinx.cinterop.allocArrayOf */
fun NativePlacement.allocArrayOf(vararg elements: Float): CArrayPointer<FloatVar>

/** Use `NativePlacement.allocArrayOfPointersTo(elements: List<T?>)` to obtain `CArrayPointer<CPointerVar<T>>`.
 * @see kotlinx.cinterop.allocArrayOfPointersTo */
fun <T : CPointed> NativePlacement.allocArrayOfPointersTo(elements: List<T?>): CArrayPointer<CPointerVar<T>>

/** Allocates C array of pointers to given elements.
 * @see kotlinx.cinterop.allocArrayOfPointersTo */
fun <T : CPointed> NativePlacement.allocArrayOfPointersTo(vararg elements: T?): CArrayPointer<CPointerVar<T>>

/** Use `NativePlacement.allocPointerTo()` to obtain `CPointerVar<T>`.
 * @see kotlinx.cinterop.allocPointerTo */
fun <T : CPointed> NativePlacement.allocPointerTo(): CPointerVar<T>

/** Use `NativePlacement` from `kotlinx.cinterop`. See the [Kotlin reference](https://kotlinlang.org/api/core/kotlin-stdlib/kotlinx.cinterop/-native-placement/index.html). */
interface NativePlacement {
}

/** Use `NativePlacement.alloc(size: Long, align: Int)` to obtain `NativePointed`. */
fun NativePlacement.alloc(size: Long, align: Int): NativePointed

/** Use `NativePlacement.alloc(size: Int, align: Int)` to obtain `NativePointed`. */
fun NativePlacement.alloc(size: Int, align: Int): NativePointed

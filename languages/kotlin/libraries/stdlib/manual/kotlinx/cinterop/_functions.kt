package kotlinx.cinterop

/** Use `alignOf()` to obtain `Int`. */
fun <reified T : CVariable> alignOf(): Int

/** Use `autoreleasepool(block: () -> R)` to obtain `R`. */
fun <R> autoreleasepool(block: () -> R): R

/** Use `bitsToDouble(bits: Long)` to obtain `Double`. */
fun bitsToDouble(bits: Long): Double

/** Use `bitsToFloat(bits: Int)` to obtain `Float`. */
fun bitsToFloat(bits: Int): Float

/** Use `createKotlinObjectHolder(any: Any?)` to obtain `NativePtr`. */
fun createKotlinObjectHolder(any: Any?): NativePtr

/** Use `createValues(count: Int, initializer: T.(index: Int) -> Unit)` to obtain `CValues<T>`. */
fun <reified T : CVariable> createValues(count: Int, initializer: T.(index: Int) -> Unit): CValues<T>

/** Use `cValue()` to obtain `CValue<T>`. */
fun <reified T : CVariable> cValue(): CValue<T>

/** Use `cValue(initialize: T.() -> Unit)` to obtain `CValue<T>`. */
fun <reified T : CStructVar> cValue(initialize: T.() -> Unit): CValue<T>

/** Returns sequence of immutable values CValues to pass them to C code. */
fun cValuesOf(vararg elements: Byte): CValues<ByteVar>

/** Use `cValuesOf(vararg elements: Short)` to obtain `CValues<ShortVar>`. */
fun cValuesOf(vararg elements: Short): CValues<ShortVar>

/** Use `cValuesOf(vararg elements: Int)` to obtain `CValues<IntVar>`. */
fun cValuesOf(vararg elements: Int): CValues<IntVar>

/** Use `cValuesOf(vararg elements: Long)` to obtain `CValues<LongVar>`. */
fun cValuesOf(vararg elements: Long): CValues<LongVar>

/** Use `cValuesOf(vararg elements: Float)` to obtain `CValues<FloatVar>`. */
fun cValuesOf(vararg elements: Float): CValues<FloatVar>

/** Use `cValuesOf(vararg elements: Double)` to obtain `CValues<DoubleVar>`. */
fun cValuesOf(vararg elements: Double): CValues<DoubleVar>

/** Use `cValuesOf(vararg elements: CPointer<T>?)` to obtain `CValues<CPointerVar<T>>`. */
fun <T : CPointed> cValuesOf(vararg elements: CPointer<T>?): CValues<CPointerVar<T>>

/** Use `cValuesOf(vararg elements: UByte)` to obtain `CValues<UByteVar>`. */
fun cValuesOf(vararg elements: UByte): CValues<UByteVar>

/** Use `cValuesOf(vararg elements: UShort)` to obtain `CValues<UShortVar>`. */
fun cValuesOf(vararg elements: UShort): CValues<UShortVar>

/** Use `cValuesOf(vararg elements: UInt)` to obtain `CValues<UIntVar>`. */
fun cValuesOf(vararg elements: UInt): CValues<UIntVar>

/** Use `cValuesOf(vararg elements: ULong)` to obtain `CValues<ULongVar>`. */
fun cValuesOf(vararg elements: ULong): CValues<ULongVar>

/** If objCClass is a class generated to Objective-C header for Kotlin class, returns KClass for that original Kotlin class. */
fun getOriginalKotlinClass(objCClass: ObjCClass): KClass<*>?

/** If objCProtocol is a protocol generated to Objective-C header for Kotlin class, returns KClass for that original Kotlin class. */
fun getOriginalKotlinClass(objCProtocol: ObjCProtocol): KClass<*>?

/** Performs type cast of the CPointer from the given raw pointer. */
fun <T : CPointed> interpretCPointer(rawValue: NativePtr): CPointer<T>?

/** Use `interpretNullableOpaquePointed(ptr: NativePtr)` to obtain `NativePointed?`. */
fun interpretNullableOpaquePointed(ptr: NativePtr): NativePointed?

/** Performs type cast of the native pointer to given interop type, including null values. */
fun <T : NativePointed> interpretNullablePointed(ptr: NativePtr): T?

/** Use `interpretObjCPointer(objcPtr: NativePtr)` to obtain `T`. */
fun <T : Any> interpretObjCPointer(objcPtr: NativePtr): T

/** Use `interpretObjCPointerOrNull(objcPtr: NativePtr)` to obtain `T?`. */
fun <T> interpretObjCPointerOrNull(objcPtr: NativePtr): T?

/** Use `interpretOpaquePointed(ptr: NativePtr)` to obtain `NativePointed`. */
fun interpretOpaquePointed(ptr: NativePtr): NativePointed

/** Returns interpretation of entity with given pointer. */
fun <reified T : NativePointed> interpretPointed(ptr: NativePtr): T

/** Use `invoke()` to obtain `R`.
 * @see kotlinx.cinterop.invoke */
fun <R> invoke(): R

/** Use `invoke(p1: P1)` to obtain `R`.
 * @see kotlinx.cinterop.invoke */
fun <P1, R> invoke(p1: P1): R

/** Use `invoke(p1: P1, p2: P2)` to obtain `R`.
 * @see kotlinx.cinterop.invoke */
fun <P1, P2, R> invoke(p1: P1, p2: P2): R

/** Use `invoke(p1: P1, p2: P2, p3: P3)` to obtain `R`.
 * @see kotlinx.cinterop.invoke */
fun <P1, P2, P3, R> invoke(p1: P1, p2: P2, p3: P3): R

/** Use `invoke(p1: P1, p2: P2, p3: P3, p4: P4)` to obtain `R`.
 * @see kotlinx.cinterop.invoke */
fun <P1, P2, P3, P4, R> invoke(p1: P1, p2: P2, p3: P3, p4: P4): R

/** Use `invoke(p1: P1, p2: P2, p3: P3, p4: P4, p5: P5)` to obtain `R`.
 * @see kotlinx.cinterop.invoke */
fun <P1, P2, P3, P4, P5, R> invoke(p1: P1, p2: P2, p3: P3, p4: P4, p5: P5): R

/** Use `invoke(p1: P1, p2: P2, p3: P3, p4: P4, p5: P5, p6: P6)` to obtain `R`.
 * @see kotlinx.cinterop.invoke */
fun <P1, P2, P3, P4, P5, P6, R> invoke(p1: P1, p2: P2, p3: P3, p4: P4, p5: P5, p6: P6): R

/** Use `invoke(p1: P1, p2: P2, p3: P3, p4: P4, p5: P5, p6: P6, p7: P7)` to obtain `R`.
 * @see kotlinx.cinterop.invoke */
fun <P1, P2, P3, P4, P5, P6, P7, R> invoke(p1: P1, p2: P2, p3: P3, p4: P4, p5: P5, p6: P6, p7: P7): R

/** Use `invoke(p1: P1, p2: P2, p3: P3, p4: P4, p5: P5, p6: P6, p7: P7, p8: P8)` to obtain `R`.
 * @see kotlinx.cinterop.invoke */
fun <P1, P2, P3, P4, P5, P6, P7, P8, R> invoke(p1: P1, p2: P2, p3: P3, p4: P4, p5: P5, p6: P6, p7: P7, p8: P8): R

/** Use `invoke(p1: P1, p2: P2, p3: P3, p4: P4, p5: P5, p6: P6, p7: P7, p8: P8, p9: P9)` to obtain `R`.
 * @see kotlinx.cinterop.invoke */
fun <P1, P2, P3, P4, P5, P6, P7, P8, P9, R> invoke(p1: P1, p2: P2, p3: P3, p4: P4, p5: P5, p6: P6, p7: P7, p8: P8, p9: P9): R

/** Use `invoke(p1: P1, p2: P2, p3: P3, p4: P4, p5: P5, p6: P6, p7: P7, p8: P8, p9: P9, p10: P10)` to obtain `R`.
 * @see kotlinx.cinterop.invoke */
fun <P1, P2, P3, P4, P5, P6, P7, P8, P9, P10, R> invoke(p1: P1, p2: P2, p3: P3, p4: P4, p5: P5, p6: P6, p7: P7, p8: P8, p9: P9, p10: P10): R

/** Use `invoke(p1: P1, p2: P2, p3: P3, p4: P4, p5: P5, p6: P6, p7: P7, p8: P8, p9: P9, p10: P10, p11: P11)` to obtain `R`.
 * @see kotlinx.cinterop.invoke */
fun <P1, P2, P3, P4, P5, P6, P7, P8, P9, P10, P11, R> invoke(p1: P1, p2: P2, p3: P3, p4: P4, p5: P5, p6: P6, p7: P7, p8: P8, p9: P9, p10: P10, p11: P11): R

/** Use `invoke(p1: P1, p2: P2, p3: P3, p4: P4, p5: P5, p6: P6, p7: P7, p8: P8, p9: P9, p10: P10, p11: P11, p12: P12)` to obtain `R`.
 * @see kotlinx.cinterop.invoke */
fun <P1, P2, P3, P4, P5, P6, P7, P8, P9, P10, P11, P12, R> invoke(p1: P1, p2: P2, p3: P3, p4: P4, p5: P5, p6: P6, p7: P7, p8: P8, p9: P9, p10: P10, p11: P11, p12: P12): R

/** Use `invoke(p1: P1, p2: P2, p3: P3, p4: P4, p5: P5, p6: P6, p7: P7, p8: P8, p9: P9, p10: P10, p11: P11, p12: P12, p13: P13)` to obtain `R`.
 * @see kotlinx.cinterop.invoke */
fun <P1, P2, P3, P4, P5, P6, P7, P8, P9, P10, P11, P12, P13, R> invoke(p1: P1, p2: P2, p3: P3, p4: P4, p5: P5, p6: P6, p7: P7, p8: P8, p9: P9, p10: P10, p11: P11, p12: P12, p13: P13): R

/** Use `invoke(p1: P1, p2: P2, p3: P3, p4: P4, p5: P5, p6: P6, p7: P7, p8: P8, p9: P9, p10: P10, p11: P11, p12: P12, p13: P13, p14: P14)` to obtain `R`.
 * @see kotlinx.cinterop.invoke */
fun <P1, P2, P3, P4, P5, P6, P7, P8, P9, P10, P11, P12, P13, P14, R> invoke(p1: P1, p2: P2, p3: P3, p4: P4, p5: P5, p6: P6, p7: P7, p8: P8, p9: P9, p10: P10, p11: P11, p12: P12, p13: P13, p14: P14): R

/** Use `invoke(p1: P1, p2: P2, p3: P3, p4: P4, p5: P5, p6: P6, p7: P7, p8: P8, p9: P9, p10: P10, p11: P11, p12: P12, p13: P13, p14: P14, p15: P15)` to obtain `R`.
 * @see kotlinx.cinterop.invoke */
fun <P1, P2, P3, P4, P5, P6, P7, P8, P9, P10, P11, P12, P13, P14, P15, R> invoke(p1: P1, p2: P2, p3: P3, p4: P4, p5: P5, p6: P6, p7: P7, p8: P8, p9: P9, p10: P10, p11: P11, p12: P12, p13: P13, p14: P14, p15: P15): R

/** Use `invoke(p1: P1, p2: P2, p3: P3, p4: P4, p5: P5, p6: P6, p7: P7, p8: P8, p9: P9, p10: P10, p11: P11, p12: P12, p13: P13, p14: P14, p15: P15, p16: P16)` to obtain `R`.
 * @see kotlinx.cinterop.invoke */
fun <P1, P2, P3, P4, P5, P6, P7, P8, P9, P10, P11, P12, P13, P14, P15, P16, R> invoke(p1: P1, p2: P2, p3: P3, p4: P4, p5: P5, p6: P6, p7: P7, p8: P8, p9: P9, p10: P10, p11: P11, p12: P12, p13: P13, p14: P14, p15: P15, p16: P16): R

/** Use `invoke(p1: P1, p2: P2, p3: P3, p4: P4, p5: P5, p6: P6, p7: P7, p8: P8, p9: P9, p10: P10, p11: P11, p12: P12, p13: P13, p14: P14, p15: P15, p16: P16, p17: P17)` to obtain `R`.
 * @see kotlinx.cinterop.invoke */
fun <P1, P2, P3, P4, P5, P6, P7, P8, P9, P10, P11, P12, P13, P14, P15, P16, P17, R> invoke(p1: P1, p2: P2, p3: P3, p4: P4, p5: P5, p6: P6, p7: P7, p8: P8, p9: P9, p10: P10, p11: P11, p12: P12, p13: P13, p14: P14, p15: P15, p16: P16, p17: P17): R

/** Use `invoke(p1: P1, p2: P2, p3: P3, p4: P4, p5: P5, p6: P6, p7: P7, p8: P8, p9: P9, p10: P10, p11: P11, p12: P12, p13: P13, p14: P14, p15: P15, p16: P16, p17: P17, p18: P18)` to obtain `R`.
 * @see kotlinx.cinterop.invoke */
fun <P1, P2, P3, P4, P5, P6, P7, P8, P9, P10, P11, P12, P13, P14, P15, P16, P17, P18, R> invoke(p1: P1, p2: P2, p3: P3, p4: P4, p5: P5, p6: P6, p7: P7, p8: P8, p9: P9, p10: P10, p11: P11, p12: P12, p13: P13, p14: P14, p15: P15, p16: P16, p17: P17, p18: P18): R

/** Use `invoke(p1: P1, p2: P2, p3: P3, p4: P4, p5: P5, p6: P6, p7: P7, p8: P8, p9: P9, p10: P10, p11: P11, p12: P12, p13: P13, p14: P14, p15: P15, p16: P16, p17: P17, p18: P18, p19: P19)` to obtain `R`.
 * @see kotlinx.cinterop.invoke */
fun <P1, P2, P3, P4, P5, P6, P7, P8, P9, P10, P11, P12, P13, P14, P15, P16, P17, P18, P19, R> invoke(p1: P1, p2: P2, p3: P3, p4: P4, p5: P5, p6: P6, p7: P7, p8: P8, p9: P9, p10: P10, p11: P11, p12: P12, p13: P13, p14: P14, p15: P15, p16: P16, p17: P17, p18: P18, p19: P19): R

/** Use `invoke(p1: P1, p2: P2, p3: P3, p4: P4, p5: P5, p6: P6, p7: P7, p8: P8, p9: P9, p10: P10, p11: P11, p12: P12, p13: P13, p14: P14, p15: P15, p16: P16, p17: P17, p18: P18, p19: P19, p20: P20)` to obtain `R`.
 * @see kotlinx.cinterop.invoke */
fun <P1, P2, P3, P4, P5, P6, P7, P8, P9, P10, P11, P12, P13, P14, P15, P16, P17, P18, P19, P20, R> invoke(p1: P1, p2: P2, p3: P3, p4: P4, p5: P5, p6: P6, p7: P7, p8: P8, p9: P9, p10: P10, p11: P11, p12: P12, p13: P13, p14: P14, p15: P15, p16: P16, p17: P17, p18: P18, p19: P19, p20: P20): R

/** Use `invoke(p1: P1, p2: P2, p3: P3, p4: P4, p5: P5, p6: P6, p7: P7, p8: P8, p9: P9, p10: P10, p11: P11, p12: P12, p13: P13, p14: P14, p15: P15, p16: P16, p17: P17, p18: P18, p19: P19, p20: P20, p21: P21)` to obtain `R`.
 * @see kotlinx.cinterop.invoke */
fun <P1, P2, P3, P4, P5, P6, P7, P8, P9, P10, P11, P12, P13, P14, P15, P16, P17, P18, P19, P20, P21, R> invoke(p1: P1, p2: P2, p3: P3, p4: P4, p5: P5, p6: P6, p7: P7, p8: P8, p9: P9, p10: P10, p11: P11, p12: P12, p13: P13, p14: P14, p15: P15, p16: P16, p17: P17, p18: P18, p19: P19, p20: P20, p21: P21): R

/** Use `invoke(p1: P1, p2: P2, p3: P3, p4: P4, p5: P5, p6: P6, p7: P7, p8: P8, p9: P9, p10: P10, p11: P11, p12: P12, p13: P13, p14: P14, p15: P15, p16: P16, p17: P17, p18: P18, p19: P19, p20: P20, p21: P21, p22: P22)` to obtain `R`.
 * @see kotlinx.cinterop.invoke */
fun <P1, P2, P3, P4, P5, P6, P7, P8, P9, P10, P11, P12, P13, P14, P15, P16, P17, P18, P19, P20, P21, P22, R> invoke(p1: P1, p2: P2, p3: P3, p4: P4, p5: P5, p6: P6, p7: P7, p8: P8, p9: P9, p10: P10, p11: P11, p12: P12, p13: P13, p14: P14, p15: P15, p16: P16, p17: P17, p18: P18, p19: P19, p20: P20, p21: P21, p22: P22): R

/** Runs given block providing allocation of memory which will be automatically disposed at the end of this scope. */
fun <R> memScoped(block: MemScope.() -> R): R

/** Use `nativeNullPtr` to obtain `NativePtr`. */
val nativeNullPtr: NativePtr

/** Use `objc_autoreleasePoolPop(ptr: NativePtr)` for its side effects. */
fun objc_autoreleasePoolPop(ptr: NativePtr): Unit

/** Use `objc_autoreleasePoolPush()` to obtain `NativePtr`. */
fun objc_autoreleasePoolPush(): NativePtr

/** Use `objc_release(ptr: NativePtr)` for its side effects. */
fun objc_release(ptr: NativePtr): Unit

/** Use `objc_retain(ptr: NativePtr)` to obtain `NativePtr`. */
fun objc_retain(ptr: NativePtr): NativePtr

/** Use `objc_retainAutoreleaseReturnValue(ptr: NativePtr)` to obtain `NativePtr`. */
fun objc_retainAutoreleaseReturnValue(ptr: NativePtr): NativePtr

/** Use `optional()` to obtain `Nothing`. */
fun optional(): Nothing

/** Use `readBits(ptr: NativePtr, offset: Long, size: Int, signed: Boolean)` to obtain `Long`. */
fun readBits(ptr: NativePtr, offset: Long, size: Int, signed: Boolean): Long

/** Use `sizeOf()` to obtain `Long`. */
fun <reified T : CVariable> sizeOf(): Long

/** Returns a pointer to C function which calls given Kotlin static function. */
fun <R> staticCFunction(function: () -> R): CPointer<CFunction<() -> R>>

/** Use `staticCFunction(function: (P1) -> R)` to obtain `CPointer<CFunction<(P1) -> R>>`. */
fun <P1, R> staticCFunction(function: (P1) -> R): CPointer<CFunction<(P1) -> R>>

/** Use `staticCFunction(function: (P1, P2) -> R)` to obtain `CPointer<CFunction<(P1, P2) -> R>>`. */
fun <P1, P2, R> staticCFunction(function: (P1, P2) -> R): CPointer<CFunction<(P1, P2) -> R>>

/** Use `staticCFunction(function: (P1, P2, P3) -> R)` to obtain `CPointer<CFunction<(P1, P2, P3) -> R>>`. */
fun <P1, P2, P3, R> staticCFunction(function: (P1, P2, P3) -> R): CPointer<CFunction<(P1, P2, P3) -> R>>

/** Use `staticCFunction(function: (P1, P2, P3, P4) -> R)` to obtain `CPointer<CFunction<(P1, P2, P3, P4) -> R>>`. */
fun <P1, P2, P3, P4, R> staticCFunction(function: (P1, P2, P3, P4) -> R): CPointer<CFunction<(P1, P2, P3, P4) -> R>>

/** Use `staticCFunction(function: (P1, P2, P3, P4, P5) -> R)` to obtain `CPointer<CFunction<(P1, P2, P3, P4, P5) -> R>>`. */
fun <P1, P2, P3, P4, P5, R> staticCFunction(function: (P1, P2, P3, P4, P5) -> R): CPointer<CFunction<(P1, P2, P3, P4, P5) -> R>>

/** Use `staticCFunction(function: (P1, P2, P3, P4, P5, P6) -> R)` to obtain `CPointer<CFunction<(P1, P2, P3, P4, P5, P6) -> R>>`. */
fun <P1, P2, P3, P4, P5, P6, R> staticCFunction(function: (P1, P2, P3, P4, P5, P6) -> R): CPointer<CFunction<(P1, P2, P3, P4, P5, P6) -> R>>

/** Use `staticCFunction(function: (P1, P2, P3, P4, P5, P6, P7) -> R)` to obtain `CPointer<CFunction<(P1, P2, P3, P4, P5, P6, P7) -> R>>`. */
fun <P1, P2, P3, P4, P5, P6, P7, R> staticCFunction(function: (P1, P2, P3, P4, P5, P6, P7) -> R): CPointer<CFunction<(P1, P2, P3, P4, P5, P6, P7) -> R>>

/** Use `staticCFunction(function: (P1, P2, P3, P4, P5, P6, P7, P8) -> R)` to obtain `CPointer<CFunction<(P1, P2, P3, P4, P5, P6, P7, P8) -> R>>`. */
fun <P1, P2, P3, P4, P5, P6, P7, P8, R> staticCFunction(function: (P1, P2, P3, P4, P5, P6, P7, P8) -> R): CPointer<CFunction<(P1, P2, P3, P4, P5, P6, P7, P8) -> R>>

/** Use `staticCFunction(function: (P1, P2, P3, P4, P5, P6, P7, P8, P9) -> R)` to obtain `CPointer<CFunction<(P1, P2, P3, P4, P5, P6, P7, P8, P9) -> R>>`. */
fun <P1, P2, P3, P4, P5, P6, P7, P8, P9, R> staticCFunction(function: (P1, P2, P3, P4, P5, P6, P7, P8, P9) -> R): CPointer<CFunction<(P1, P2, P3, P4, P5, P6, P7, P8, P9) -> R>>

/** Use `staticCFunction(function: (P1, P2, P3, P4, P5, P6, P7, P8, P9, P10) -> R)` to obtain `CPointer<CFunction<(P1, P2, P3, P4, P5, P6, P7, P8, P9, P10) -> R>>`. */
fun <P1, P2, P3, P4, P5, P6, P7, P8, P9, P10, R> staticCFunction(function: (P1, P2, P3, P4, P5, P6, P7, P8, P9, P10) -> R): CPointer<CFunction<(P1, P2, P3, P4, P5, P6, P7, P8, P9, P10) -> R>>

/** Use `staticCFunction(function: (P1, P2, P3, P4, P5, P6, P7, P8, P9, P10, P11) -> R)` to obtain `CPointer<CFunction<(P1, P2, P3, P4, P5, P6, P7, P8, P9, P10, P11) -> R>>`. */
fun <P1, P2, P3, P4, P5, P6, P7, P8, P9, P10, P11, R> staticCFunction(function: (P1, P2, P3, P4, P5, P6, P7, P8, P9, P10, P11) -> R): CPointer<CFunction<(P1, P2, P3, P4, P5, P6, P7, P8, P9, P10, P11) -> R>>

/** Use `staticCFunction(function: (P1, P2, P3, P4, P5, P6, P7, P8, P9, P10, P11, P12) -> R)` to obtain `CPointer<CFunction<(P1, P2, P3, P4, P5, P6, P7, P8, P9, P10, P11, P12) -> R>>`. */
fun <P1, P2, P3, P4, P5, P6, P7, P8, P9, P10, P11, P12, R> staticCFunction(function: (P1, P2, P3, P4, P5, P6, P7, P8, P9, P10, P11, P12) -> R): CPointer<CFunction<(P1, P2, P3, P4, P5, P6, P7, P8, P9, P10, P11, P12) -> R>>

/** Use `staticCFunction(function: (P1, P2, P3, P4, P5, P6, P7, P8, P9, P10, P11, P12, P13) -> R)` to obtain `CPointer<CFunction<(P1, P2, P3, P4, P5, P6, P7, P8, P9, P10, P11, P12, P13) -> R>>`. */
fun <P1, P2, P3, P4, P5, P6, P7, P8, P9, P10, P11, P12, P13, R> staticCFunction(function: (P1, P2, P3, P4, P5, P6, P7, P8, P9, P10, P11, P12, P13) -> R): CPointer<CFunction<(P1, P2, P3, P4, P5, P6, P7, P8, P9, P10, P11, P12, P13) -> R>>

/** Use `staticCFunction(function: (P1, P2, P3, P4, P5, P6, P7, P8, P9, P10, P11, P12, P13, P14) -> R)` to obtain `CPointer<CFunction<(P1, P2, P3, P4, P5, P6, P7, P8, P9, P10, P11, P12, P13, P14) -> R>>`. */
fun <P1, P2, P3, P4, P5, P6, P7, P8, P9, P10, P11, P12, P13, P14, R> staticCFunction(function: (P1, P2, P3, P4, P5, P6, P7, P8, P9, P10, P11, P12, P13, P14) -> R): CPointer<CFunction<(P1, P2, P3, P4, P5, P6, P7, P8, P9, P10, P11, P12, P13, P14) -> R>>

/** Use `staticCFunction(function: (P1, P2, P3, P4, P5, P6, P7, P8, P9, P10, P11, P12, P13, P14, P15) -> R)` to obtain `CPointer<CFunction<(P1, P2, P3, P4, P5, P6, P7, P8, P9, P10, P11, P12, P13, P14, P15) -> R>>`. */
fun <P1, P2, P3, P4, P5, P6, P7, P8, P9, P10, P11, P12, P13, P14, P15, R> staticCFunction(function: (P1, P2, P3, P4, P5, P6, P7, P8, P9, P10, P11, P12, P13, P14, P15) -> R): CPointer<CFunction<(P1, P2, P3, P4, P5, P6, P7, P8, P9, P10, P11, P12, P13, P14, P15) -> R>>

/** Use `staticCFunction(function: (P1, P2, P3, P4, P5, P6, P7, P8, P9, P10, P11, P12, P13, P14, P15, P16) -> R)` to obtain `CPointer<CFunction<(P1, P2, P3, P4, P5, P6, P7, P8, P9, P10, P11, P12, P13, P14, P15, P16) -> R>>`. */
fun <P1, P2, P3, P4, P5, P6, P7, P8, P9, P10, P11, P12, P13, P14, P15, P16, R> staticCFunction(function: (P1, P2, P3, P4, P5, P6, P7, P8, P9, P10, P11, P12, P13, P14, P15, P16) -> R): CPointer<CFunction<(P1, P2, P3, P4, P5, P6, P7, P8, P9, P10, P11, P12, P13, P14, P15, P16) -> R>>

/** Use `staticCFunction(function: (P1, P2, P3, P4, P5, P6, P7, P8, P9, P10, P11, P12, P13, P14, P15, P16, P17) -> R)` to obtain `CPointer<CFunction<(P1, P2, P3, P4, P5, P6, P7, P8, P9, P10, P11, P12, P13, P14, P15, P16, P17) -> R>>`. */
fun <P1, P2, P3, P4, P5, P6, P7, P8, P9, P10, P11, P12, P13, P14, P15, P16, P17, R> staticCFunction(function: (P1, P2, P3, P4, P5, P6, P7, P8, P9, P10, P11, P12, P13, P14, P15, P16, P17) -> R): CPointer<CFunction<(P1, P2, P3, P4, P5, P6, P7, P8, P9, P10, P11, P12, P13, P14, P15, P16, P17) -> R>>

/** Use `staticCFunction(function: (P1, P2, P3, P4, P5, P6, P7, P8, P9, P10, P11, P12, P13, P14, P15, P16, P17, P18) -> R)` to obtain `CPointer<CFunction<(P1, P2, P3, P4, P5, P6, P7, P8, P9, P10, P11, P12, P13, P14, P15, P16, P17, P18) -> R>>`. */
fun <P1, P2, P3, P4, P5, P6, P7, P8, P9, P10, P11, P12, P13, P14, P15, P16, P17, P18, R> staticCFunction(function: (P1, P2, P3, P4, P5, P6, P7, P8, P9, P10, P11, P12, P13, P14, P15, P16, P17, P18) -> R): CPointer<CFunction<(P1, P2, P3, P4, P5, P6, P7, P8, P9, P10, P11, P12, P13, P14, P15, P16, P17, P18) -> R>>

/** Use `staticCFunction(function: (P1, P2, P3, P4, P5, P6, P7, P8, P9, P10, P11, P12, P13, P14, P15, P16, P17, P18, P19) -> R)` to obtain `CPointer<CFunction<(P1, P2, P3, P4, P5, P6, P7, P8, P9, P10, P11, P12, P13, P14, P15, P16, P17, P18, P19) -> R>>`. */
fun <P1, P2, P3, P4, P5, P6, P7, P8, P9, P10, P11, P12, P13, P14, P15, P16, P17, P18, P19, R> staticCFunction(function: (P1, P2, P3, P4, P5, P6, P7, P8, P9, P10, P11, P12, P13, P14, P15, P16, P17, P18, P19) -> R): CPointer<CFunction<(P1, P2, P3, P4, P5, P6, P7, P8, P9, P10, P11, P12, P13, P14, P15, P16, P17, P18, P19) -> R>>

/** Use `staticCFunction(function: (P1, P2, P3, P4, P5, P6, P7, P8, P9, P10, P11, P12, P13, P14, P15, P16, P17, P18, P19, P20) -> R)` to obtain `CPointer<CFunction<(P1, P2, P3, P4, P5, P6, P7, P8, P9, P10, P11, P12, P13, P14, P15, P16, P17, P18, P19, P20) -> R>>`. */
fun <P1, P2, P3, P4, P5, P6, P7, P8, P9, P10, P11, P12, P13, P14, P15, P16, P17, P18, P19, P20, R> staticCFunction(function: (P1, P2, P3, P4, P5, P6, P7, P8, P9, P10, P11, P12, P13, P14, P15, P16, P17, P18, P19, P20) -> R): CPointer<CFunction<(P1, P2, P3, P4, P5, P6, P7, P8, P9, P10, P11, P12, P13, P14, P15, P16, P17, P18, P19, P20) -> R>>

/** Use `staticCFunction(function: (P1, P2, P3, P4, P5, P6, P7, P8, P9, P10, P11, P12, P13, P14, P15, P16, P17, P18, P19, P20, P21) -> R)` to obtain `CPointer<CFunction<(P1, P2, P3, P4, P5, P6, P7, P8, P9, P10, P11, P12, P13, P14, P15, P16, P17, P18, P19, P20, P21) -> R>>`. */
fun <P1, P2, P3, P4, P5, P6, P7, P8, P9, P10, P11, P12, P13, P14, P15, P16, P17, P18, P19, P20, P21, R> staticCFunction(function: (P1, P2, P3, P4, P5, P6, P7, P8, P9, P10, P11, P12, P13, P14, P15, P16, P17, P18, P19, P20, P21) -> R): CPointer<CFunction<(P1, P2, P3, P4, P5, P6, P7, P8, P9, P10, P11, P12, P13, P14, P15, P16, P17, P18, P19, P20, P21) -> R>>

/** Use `staticCFunction(function: (P1, P2, P3, P4, P5, P6, P7, P8, P9, P10, P11, P12, P13, P14, P15, P16, P17, P18, P19, P20, P21, P22) -> R)` to obtain `CPointer<CFunction<(P1, P2, P3, P4, P5, P6, P7, P8, P9, P10, P11, P12, P13, P14, P15, P16, P17, P18, P19, P20, P21, P22) -> R>>`. */
fun <P1, P2, P3, P4, P5, P6, P7, P8, P9, P10, P11, P12, P13, P14, P15, P16, P17, P18, P19, P20, P21, P22, R> staticCFunction(function: (P1, P2, P3, P4, P5, P6, P7, P8, P9, P10, P11, P12, P13, P14, P15, P16, P17, P18, P19, P20, P21, P22) -> R): CPointer<CFunction<(P1, P2, P3, P4, P5, P6, P7, P8, P9, P10, P11, P12, P13, P14, P15, P16, P17, P18, P19, P20, P21, P22) -> R>>

/** Use sizeOf<T>() or alignOf<T>() instead. */
fun <T : CVariable> typeOf(): CVariable.Type

/** Use `unwrapKotlinObjectHolder(holder: Any?)` to obtain `T`. */
fun <reified T : Any> unwrapKotlinObjectHolder(holder: Any?): T

/** Use `vectorOf(f0: Float, f1: Float, f2: Float, f3: Float)` to obtain `Vector128`. */
fun vectorOf(f0: Float, f1: Float, f2: Float, f3: Float): Vector128

/** Use `vectorOf(f0: Int, f1: Int, f2: Int, f3: Int)` to obtain `Vector128`. */
fun vectorOf(f0: Int, f1: Int, f2: Int, f3: Int): Vector128

/** Use `writeBits(ptr: NativePtr, offset: Long, size: Int, value: Long)` for its side effects. */
fun writeBits(ptr: NativePtr, offset: Long, size: Int, value: Long): Unit

/** Use `zeroValue(size: Int, align: Int)` to obtain `CValue<T>`. */
fun <T : CVariable> zeroValue(size: Int, align: Int): CValue<T>

/** Use `zeroValue()` to obtain `CValue<T>`. */
fun <reified T : CVariable> zeroValue(): CValue<T>

package kotlinx.cinterop.internal

/** Use `convertBlockPtrToKotlinFunction(blockPtr: NativePtr)` to obtain `R`. */
fun <reified R : Function<*>> convertBlockPtrToKotlinFunction(blockPtr: NativePtr): R

/** Detaches the Objective-C object from this Kotlin wrapper. More specifically, releases the Obj-C reference and zeroes the field where it is stored. */
fun detachObjCObject(obj: ObjCObject): Unit

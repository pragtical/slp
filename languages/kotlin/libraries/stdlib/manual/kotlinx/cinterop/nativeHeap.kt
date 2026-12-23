package kotlinx.cinterop

/** Use `nativeHeap` from `kotlinx.cinterop`. See the [Kotlin reference](https://kotlinlang.org/api/core/kotlin-stdlib/kotlinx.cinterop/native-heap/index.html). */
object nativeHeap {
}

/** Use `nativeHeap.alloc(size: Long, align: Int)` to obtain `NativePointed`. */
fun nativeHeap.alloc(size: Long, align: Int): NativePointed

/** Use `nativeHeap.free(mem: NativePtr)` for its side effects. */
fun nativeHeap.free(mem: NativePtr): Unit

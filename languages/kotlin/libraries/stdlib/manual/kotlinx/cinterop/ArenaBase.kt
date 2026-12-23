package kotlinx.cinterop

/** Use `ArenaBase` from `kotlinx.cinterop`. See the [Kotlin reference](https://kotlinlang.org/api/core/kotlin-stdlib/kotlinx.cinterop/-arena-base/index.html). */
class ArenaBase {
}

/** Use `ArenaBase.alloc(size: Long, align: Int)` to obtain `NativePointed`. */
fun ArenaBase.alloc(size: Long, align: Int): NativePointed

/** Construct `ArenaBase` with `ArenaBase(parent: NativeFreeablePlacement = nativeHeap)`. */
class ArenaBase(parent: NativeFreeablePlacement = nativeHeap) {
}

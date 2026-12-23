package kotlinx.cinterop

/** Use `AutofreeScope` from `kotlinx.cinterop`. See the [Kotlin reference](https://kotlinlang.org/api/core/kotlin-stdlib/kotlinx.cinterop/-autofree-scope/index.html). */
class AutofreeScope : DeferScope, NativePlacement {
}

/** Use `AutofreeScope.alloc(size: Long, align: Int)` to obtain `NativePointed`. */
fun AutofreeScope.alloc(size: Long, align: Int): NativePointed

/** Construct `AutofreeScope` with `AutofreeScope()`. */
class AutofreeScope() {
}

package kotlinx.cinterop

/** Use `Arena` from `kotlinx.cinterop`. See the [Kotlin reference](https://kotlinlang.org/api/core/kotlin-stdlib/kotlinx.cinterop/-arena/index.html). */
class Arena {
}

/** Construct `Arena` with `Arena(parent: NativeFreeablePlacement = nativeHeap)`. */
class Arena(parent: NativeFreeablePlacement = nativeHeap) {
}

/** Use `Arena.clear()` for its side effects. */
fun Arena.clear(): Unit

package kotlinx.cinterop

/** Use `DeferScope` from `kotlinx.cinterop`. See the [Kotlin reference](https://kotlinlang.org/api/core/kotlin-stdlib/kotlinx.cinterop/-defer-scope/index.html). */
class DeferScope {
}

/** Use `DeferScope.defer(crossinline block: () -> Unit)` for its side effects. */
fun DeferScope.defer(crossinline block: () -> Unit): Unit

/** Construct `DeferScope` with `DeferScope()`. */
class DeferScope() {
}

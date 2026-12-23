package kotlin.native.concurrent

/** This API is deprecated without replacement */
class Continuation2<T1, T2> {
}

/** Construct `Continuation2` with `Continuation2(block: (p1: T1, p2: T2) -> Unit, invoker: CPointer<CFunction<(COpaquePointer?) -> Unit>>, singleShot: Boolean = false)`. */
class Continuation2(block: (p1: T1, p2: T2) -> Unit, invoker: CPointer<CFunction<(COpaquePointer?) -> Unit>>, singleShot: Boolean = false) {
}

/** Use `Continuation2.dispose()` for its side effects. */
fun Continuation2.dispose(): Unit

/** Use `Continuation2.invoke(p1: T1, p2: T2)` for its side effects. */
fun Continuation2.invoke(p1: T1, p2: T2): Unit

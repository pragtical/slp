package kotlin.native.concurrent

/** This API is deprecated without replacement */
class Continuation1<T1> {
}

/** Construct `Continuation1` with `Continuation1(block: (p1: T1) -> Unit, invoker: CPointer<CFunction<(COpaquePointer?) -> Unit>>, singleShot: Boolean = false)`. */
class Continuation1(block: (p1: T1) -> Unit, invoker: CPointer<CFunction<(COpaquePointer?) -> Unit>>, singleShot: Boolean = false) {
}

/** Use `Continuation1.dispose()` for its side effects. */
fun Continuation1.dispose(): Unit

/** Use `Continuation1.invoke(p1: T1)` for its side effects. */
fun Continuation1.invoke(p1: T1): Unit

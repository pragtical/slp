package kotlin.native.concurrent

/** Error since 2.1
 * @see kotlin.native.concurrent.attach */
fun <reified T> DetachedObjectGraph<T>.attach(): T

/** Error since 2.1 */
class DetachedObjectGraph<T> {
}

/** Returns raw C pointer value, usable for interoperability with C scenarious. */
fun DetachedObjectGraph.asCPointer(): COpaquePointer?

/** Creates stable pointer to object, ensuring associated object subgraph is disjoint in specified mode (TransferMode.SAFE by default). Raw value returned by asCPointer could be stored to a C variable or passed to another Kotlin machine. */
class DetachedObjectGraph(mode: TransferMode = TransferMode.SAFE, producer: () -> T) {
}

/** Restores detached object graph from the value stored earlier in a C raw pointer. */
class DetachedObjectGraph(pointer: COpaquePointer?) {
}

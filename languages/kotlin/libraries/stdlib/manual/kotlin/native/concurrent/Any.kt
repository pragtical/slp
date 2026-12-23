package kotlin.native.concurrent

/** Error since 2.1
 * @see kotlin.native.concurrent.ensureNeverFrozen */
fun Any.ensureNeverFrozen(): Unit

/** Error since 2.1
 * @see kotlin.native.concurrent.isFrozen */
val Any?.isFrozen: Boolean

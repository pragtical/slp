package kotlin.native

/** Compute stable wrt potential object relocations by the memory manager identity hash code.
 * @see kotlin.native.identityHashCode */
fun Any?.identityHashCode(): Int

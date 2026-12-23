package kotlin.jvm

/** Checks if array can contain element of type T.
 * @see kotlin.jvm.isArrayOf */
fun <reified T : Any> Array<*>.isArrayOf(): Boolean

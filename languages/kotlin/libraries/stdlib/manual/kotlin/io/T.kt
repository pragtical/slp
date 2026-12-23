package kotlin.io

/** Executes the given block function on this resource and then closes it down correctly whether an exception is thrown or not.
 * @see kotlin.io.use */
fun <T : Closeable?, R> T.use(block: (T) -> R): R

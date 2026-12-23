package kotlin

/** Calls the specified function block with this value as its argument and returns this value.
 * @see kotlin.also */
fun <T> T.also(block: (T) -> Unit): T

/** Calls the specified function block with this value as its receiver and returns this value.
 * @see kotlin.apply */
fun <T> T.apply(block: T.() -> Unit): T

/** Calls the specified function block with this value as its argument and returns its result.
 * @see kotlin.let */
fun <T, R> T.let(block: (T) -> R): R

/** Calls the specified function block with this value as its receiver and returns its result.
 * @see kotlin.run */
fun <T, R> T.run(block: T.() -> R): R

/** Calls the specified function block with this value as its receiver and returns its encapsulated result if invocation was successful, catching any Throwable exception that was thrown from the block function execution and encapsulating it as a failure.
 * @see kotlin.runCatching */
fun <T, R> T.runCatching(block: T.() -> R): Result<R>

/** Returns this value if it satisfies the given predicate or null, if it doesn't.
 * @see kotlin.takeIf */
fun <T> T.takeIf(predicate: (T) -> Boolean): T?

/** Returns this value if it does not satisfy the given predicate or null, if it does.
 * @see kotlin.takeUnless */
fun <T> T.takeUnless(predicate: (T) -> Boolean): T?

/** Executes the given block function on this resource and then closes it down correctly whether an exception is thrown or not.
 * @see kotlin.use */
fun <T : AutoCloseable?, R> T.use(block: (T) -> R): R

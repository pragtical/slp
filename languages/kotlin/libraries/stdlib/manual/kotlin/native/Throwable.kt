package kotlin.native

/** Returns a list of stack trace addresses representing the stack trace pertaining to this throwable.
 * @see kotlin.native.getStackTraceAddresses */
fun Throwable.getStackTraceAddresses(): List<Long>

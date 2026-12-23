/**
 * Write the supplied values followed by a line break.
 */
fun println(message: Any?): Unit
/**
 * Write the supplied values to the output stream. Use a formatter to control numeric
 * precision or alignment.
 */
fun print(message: Any?): Unit
/**
 * Read a line of standard input without its terminator. Use `readlnOrNull` when EOF is
 * expected.
 */
fun readln(): String
/**
 * Build a read-only collection from the arguments. Choose a mutable collection if it must
 * change later.
 */
fun listOf(vararg elements: T): List<T>
/**
 * Build a read-only collection from the arguments. Choose a mutable collection if it must
 * change later.
 */
fun mapOf(vararg pairs: Pair<K, V>): Map<K, V>
/**
 * Build a read-only collection from the arguments. Choose a mutable collection if it must
 * change later.
 */
fun setOf(vararg elements: T): Set<T>
/**
 * Build a mutable list that supports `add` and `removeAt`.
 */
fun mutableListOf(vararg elements: T): MutableList<T>

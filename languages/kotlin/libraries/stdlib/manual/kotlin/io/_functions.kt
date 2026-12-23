package kotlin.io

/** Warning since 1.4 */
fun createTempDir(prefix: String = "tmp", suffix: String? = null, directory: File? = null): File

/** Warning since 1.4 */
fun createTempFile(prefix: String = "tmp", suffix: String? = null, directory: File? = null): File

/** Returns the default buffer size when working with buffered streams. */
val DEFAULT_BUFFER_SIZE: Int

/** Prints the given message to the standard output stream. */
fun print(message: Any?): Unit

/** Use `print(message: Int)` for its side effects. */
fun print(message: Int): Unit

/** Use `print(message: Long)` for its side effects. */
fun print(message: Long): Unit

/** Use `print(message: Byte)` for its side effects. */
fun print(message: Byte): Unit

/** Use `print(message: Short)` for its side effects. */
fun print(message: Short): Unit

/** Use `print(message: Char)` for its side effects. */
fun print(message: Char): Unit

/** Use `print(message: Boolean)` for its side effects. */
fun print(message: Boolean): Unit

/** Use `print(message: Float)` for its side effects. */
fun print(message: Float): Unit

/** Use `print(message: Double)` for its side effects. */
fun print(message: Double): Unit

/** Use `print(message: CharArray)` for its side effects. */
fun print(message: CharArray): Unit

/** Prints the line separator to the standard output stream. */
fun println(): Unit

/** Prints the given message and the line separator to the standard output stream. */
fun println(message: Any?): Unit

/** Use `println(message: Int)` for its side effects. */
fun println(message: Int): Unit

/** Use `println(message: Long)` for its side effects. */
fun println(message: Long): Unit

/** Use `println(message: Byte)` for its side effects. */
fun println(message: Byte): Unit

/** Use `println(message: Short)` for its side effects. */
fun println(message: Short): Unit

/** Use `println(message: Char)` for its side effects. */
fun println(message: Char): Unit

/** Use `println(message: Boolean)` for its side effects. */
fun println(message: Boolean): Unit

/** Use `println(message: Float)` for its side effects. */
fun println(message: Float): Unit

/** Use `println(message: Double)` for its side effects. */
fun println(message: Double): Unit

/** Use `println(message: CharArray)` for its side effects. */
fun println(message: CharArray): Unit

/** Warning since 2.4 */
fun readLine(): String?

/** Reads a line of input from the standard input stream and returns it, or throws a RuntimeException if EOF has already been reached when readln is called. */
fun readln(): String

/** Reads a line of input from the standard input stream and returns it, or return null if EOF has already been reached when readlnOrNull is called. */
fun readlnOrNull(): String?

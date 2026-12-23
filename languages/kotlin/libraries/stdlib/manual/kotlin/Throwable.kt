package kotlin

/** When supported by the platform, adds the specified exception to the list of exceptions that were suppressed in order to deliver this exception.
 * @see kotlin.addSuppressed */
fun Throwable.addSuppressed(exception: Throwable): Unit

/** Prints the detailed description of this throwable to the standard output or standard error output.
 * @see kotlin.printStackTrace */
fun Throwable.printStackTrace(): Unit

/** Prints the detailed description of this throwable to the specified writer.
 * @see kotlin.printStackTrace */
fun Throwable.printStackTrace(writer: PrintWriter): Unit

/** Prints the detailed description of this throwable to the specified stream.
 * @see kotlin.printStackTrace */
fun Throwable.printStackTrace(stream: PrintStream): Unit

/** Returns an array of stack trace elements representing the stack trace pertaining to this throwable.
 * @see kotlin.stackTrace */
val Throwable.stackTrace: Array<StackTraceElement>

/** Returns the detailed description of this throwable with its stack trace.
 * @see kotlin.stackTraceToString */
fun Throwable.stackTraceToString(): String

/** Returns a list of all exceptions that were suppressed in order to deliver this exception.
 * @see kotlin.suppressedExceptions */
val Throwable.suppressedExceptions: List<Throwable>

/** The base class for all errors and exceptions. Only instances of this class can be thrown or caught. */
class Throwable {
}

/** Use `Throwable.cause` to obtain `Throwable?`. */
val Throwable.cause: Throwable?

/** Returns an array of stack trace strings representing the stack trace pertaining to this throwable. */
fun Throwable.getStackTrace(): Array<String>

/** Use `Throwable.message` to obtain `String?`. */
val Throwable.message: String?

/** Construct `Throwable` with `Throwable()`. */
class Throwable() {
}

/** Construct `Throwable` with `Throwable(message: String?)`. */
class Throwable(message: String?) {
}

/** Construct `Throwable` with `Throwable(cause: Throwable?)`. */
class Throwable(cause: Throwable?) {
}

/** Construct `Throwable` with `Throwable(message: String?, cause: Throwable?)`. */
class Throwable(message: String?, cause: Throwable?) {
}

/** Construct `Throwable` with `Throwable(message: String, cause: Throwable, enableSuppression: Boolean, writableStackTrace: Boolean)`. */
class Throwable(message: String, cause: Throwable, enableSuppression: Boolean, writableStackTrace: Boolean) {
}

/** Returns a string representation of the object. */
fun Throwable.toString(): String

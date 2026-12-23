package kotlinx.cinterop

/** Use `ForeignException` from `kotlinx.cinterop`. See the [Kotlin reference](https://kotlinlang.org/api/core/kotlin-stdlib/kotlinx.cinterop/-foreign-exception/index.html). */
class ForeignException : Exception {
}

/** the detail message string. */
val ForeignException.message: String

/** Use `ForeignException.nativeException` to obtain `Any?`. */
val ForeignException.nativeException: Any?

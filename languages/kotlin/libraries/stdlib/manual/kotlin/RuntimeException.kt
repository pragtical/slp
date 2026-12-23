package kotlin

/** Use `RuntimeException` from `kotlin`. See the [Kotlin reference](https://kotlinlang.org/api/core/kotlin-stdlib/kotlin/-runtime-exception/index.html). */
class RuntimeException : Exception {
}

/** Construct `RuntimeException` with `RuntimeException()`. */
class RuntimeException() {
}

/** Construct `RuntimeException` with `RuntimeException(message: String?)`. */
class RuntimeException(message: String?) {
}

/** Construct `RuntimeException` with `RuntimeException(message: String?, cause: Throwable?)`. */
class RuntimeException(message: String?, cause: Throwable?) {
}

/** Construct `RuntimeException` with `RuntimeException(cause: Throwable?)`. */
class RuntimeException(cause: Throwable?) {
}

package kotlin

/** Use `IllegalArgumentException` from `kotlin`. See the [Kotlin reference](https://kotlinlang.org/api/core/kotlin-stdlib/kotlin/-illegal-argument-exception/index.html). */
class IllegalArgumentException : RuntimeException {
}

/** Construct `IllegalArgumentException` with `IllegalArgumentException()`. */
class IllegalArgumentException() {
}

/** Construct `IllegalArgumentException` with `IllegalArgumentException(message: String?)`. */
class IllegalArgumentException(message: String?) {
}

/** Construct `IllegalArgumentException` with `IllegalArgumentException(message: String?, cause: Throwable?)`. */
class IllegalArgumentException(message: String?, cause: Throwable?) {
}

/** Construct `IllegalArgumentException` with `IllegalArgumentException(cause: Throwable?)`. */
class IllegalArgumentException(cause: Throwable?) {
}

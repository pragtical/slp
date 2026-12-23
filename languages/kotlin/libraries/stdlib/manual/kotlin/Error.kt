package kotlin

/** Use `Error` from `kotlin`. See the [Kotlin reference](https://kotlinlang.org/api/core/kotlin-stdlib/kotlin/-error/index.html). */
class Error : Throwable {
}

/** Construct `Error` with `Error()`. */
class Error() {
}

/** Construct `Error` with `Error(message: String?)`. */
class Error(message: String?) {
}

/** Construct `Error` with `Error(message: String?, cause: Throwable?)`. */
class Error(message: String?, cause: Throwable?) {
}

/** Construct `Error` with `Error(cause: Throwable?)`. */
class Error(cause: Throwable?) {
}

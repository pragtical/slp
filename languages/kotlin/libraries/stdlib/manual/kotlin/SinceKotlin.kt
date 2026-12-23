package kotlin

/** Specifies the first version of Kotlin where a declaration has appeared. Using the declaration and specifying an older API version (via the -api-version command line option) will result in an error. */
class SinceKotlin {
}

/** Use `SinceKotlin.version` to obtain `String`. */
val SinceKotlin.version: String

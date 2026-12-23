package kotlin.jvm

/** This annotation instructs the compiler to expose the API of functions with inline classes (and the classes containing them, including inline classes themselves) as their boxed variant for effective usage from Java. */
class JvmExposeBoxed {
}

/** Use `JvmExposeBoxed.jvmName` to obtain `String`. */
val JvmExposeBoxed.jvmName: String

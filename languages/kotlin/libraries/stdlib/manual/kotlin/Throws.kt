package kotlin

/** This annotation indicates what exceptions should be declared by a function when compiled to a platform method in Kotlin/JVM and Kotlin/Native. */
class Throws {
}

/** Use `Throws.exceptionClasses` to obtain `Array<out KClass<out Throwable>>`. */
val Throws.exceptionClasses: Array<out KClass<out Throwable>>

package kotlin.reflect

/** Represents a function with introspection capabilities. */
interface KFunction<out R> : KCallable<R> , Function<R> {
}

/** true if this function is external. See the Kotlin language documentation for more information. */
val KFunction.isExternal: Boolean

/** true if this function is infix. See the Kotlin language documentation for more information. */
val KFunction.isInfix: Boolean

/** true if this function is inline. See the Kotlin language documentation for more information. */
val KFunction.isInline: Boolean

/** true if this function is operator. See the Kotlin language documentation for more information. */
val KFunction.isOperator: Boolean

/** true if this is a suspending function. */
val KFunction.isSuspend: Boolean

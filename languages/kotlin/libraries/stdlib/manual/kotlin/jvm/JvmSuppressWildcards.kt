package kotlin.jvm

/** Instructs compiler to generate or omit wildcards for type arguments corresponding to parameters with declaration-site variance, for example such as Collection<out T> has. */
class JvmSuppressWildcards {
}

/** Use `JvmSuppressWildcards.suppress` to obtain `Boolean`. */
val JvmSuppressWildcards.suppress: Boolean

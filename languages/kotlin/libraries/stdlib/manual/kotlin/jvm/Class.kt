package kotlin.jvm

/** Returns a KClass instance corresponding to the given Java Class instance.
 * @see kotlin.jvm.kotlin */
val <T : Any> Class<T>.kotlin: KClass<T>

package kotlin.jvm

/** Returns a Java Class instance of the enum the given constant belongs to.
 * @see kotlin.jvm.declaringJavaClass */
val <E : Enum<E>> Enum<E>.declaringJavaClass: Class<E>

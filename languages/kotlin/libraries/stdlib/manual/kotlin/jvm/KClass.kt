package kotlin.jvm

/** Returns a Java Class instance corresponding to the given KClass instance.
 * @see kotlin.jvm.java */
val <T> KClass<T & Any>.java: Class<T>

/** Warning since 2.5
 * @see kotlin.jvm.java */
val <T> KClass<T>.java: Class<T>

/** Use 'java' property to get Java class corresponding to this Kotlin class or cast this instance to Any if you really want to get the runtime Java class of this implementation of KClass.
 * @see kotlin.jvm.javaClass */
val <T : Any> KClass<T>.javaClass: Class<KClass<T>>

/** Returns a Java Class instance corresponding to the given KClass instance. In case of primitive types it returns corresponding wrapper classes.
 * @see kotlin.jvm.javaObjectType */
val <T : Any> KClass<T>.javaObjectType: Class<T>

/** Returns a Java Class instance representing the primitive type corresponding to the given KClass if it exists.
 * @see kotlin.jvm.javaPrimitiveType */
val <T : Any> KClass<T>.javaPrimitiveType: Class<T>?

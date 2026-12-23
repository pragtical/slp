package kotlin.jvm

/** Returns a KClass instance corresponding to the annotation type of this annotation.
 * @see kotlin.jvm.annotationClass */
val <T : Annotation> T.annotationClass: KClass<out T>

/** Returns the runtime Java class of this object.
 * @see kotlin.jvm.javaClass */
val <T : Any> T.javaClass: Class<T>

package kotlin.reflect

/** Casts the given value to the class represented by this KClass object. Throws an exception if the value is null or if it is not an instance of this class.
 * @see kotlin.reflect.cast */
fun <T : Any> KClass<T>.cast(value: Any?): T

/** Creates a new instance of the class, calling a constructor which either has no parameters or all parameters of which have a default value. If there are no or many such constructors, an exception is thrown.
 * @see kotlin.reflect.createInstance */
fun <T : Any> KClass<T>.createInstance(): T

/** If T is an @AssociatedObjectKey-annotated annotation class and this class is annotated with @T (S::class), returns object S.
 * @see kotlin.reflect.findAssociatedObject */
fun <reified T : Annotation> KClass<*>.findAssociatedObject(): Any?

/** Represents a class and provides introspection capabilities. Instances of this class are obtainable by the ::class syntax. See the Kotlin language documentation for more information. */
interface KClass<T : Any> : Any> : KClassifier {
}

/** All constructors declared in this class. */
val KClass.constructors: Collection<KFunction<T>>

/** Indicates whether some other object is "equal to" this one. */
fun KClass.equals(other: Any?): Boolean

/** Returns a hash code value for the object. */
fun KClass.hashCode(): Int

/** true if this class is abstract. */
val KClass.isAbstract: Boolean

/** true if this class is a companion object. See the Kotlin language documentation for more information. */
val KClass.isCompanion: Boolean

/** true if this class or object has the data keyword. For more information, see data class and data object in the Kotlin language documentation. */
val KClass.isData: Boolean

/** true if this class is final. */
val KClass.isFinal: Boolean

/** true if this class is a Kotlin functional interface. */
val KClass.isFun: Boolean

/** true if this class is an inner class. See the Kotlin language documentation for more information. */
val KClass.isInner: Boolean

/** Returns true if value is an instance of this class on a given platform. */
fun KClass.isInstance(value: Any?): Boolean

/** Returns true if this KClass instance represents a Kotlin interface. */
val KClass.isInterface: Boolean

/** true if this class is open. */
val KClass.isOpen: Boolean

/** true if this class is sealed. See the Kotlin language documentation for more information. */
val KClass.isSealed: Boolean

/** true if this class is a value class. */
val KClass.isValue: Boolean

/** All functions and properties accessible in this class, including those declared in this class and all of its superclasses. Does not include constructors. */
val KClass.members: Collection<KCallable<*>>

/** All classes declared inside this class. This includes both inner and static nested classes. */
val KClass.nestedClasses: Collection<KClass<*>>

/** The instance of the object declaration, or null if this class is not an object declaration. */
val KClass.objectInstance: T?

/** The fully qualified dot-separated name of the class, or null if the class is local or a class of an anonymous object. */
val KClass.qualifiedName: String?

/** The list of the immediate subclasses if this class is a sealed class, or an empty list otherwise. */
val KClass.sealedSubclasses: List<KClass<out T>>

/** The simple name of the class as it was declared in the source code, or null if the class has no name (if, for example, it is a class of an anonymous object). */
val KClass.simpleName: String?

/** The list of immediate supertypes of this class, in the order they are listed in the source code. */
val KClass.supertypes: List<KType>

/** The list of type parameters of this class. This list does not include type parameters of outer classes. */
val KClass.typeParameters: List<KTypeParameter>

/** Visibility of this class, or null if its visibility cannot be represented in Kotlin. */
val KClass.visibility: KVisibility?

/** Casts the given value to the class represented by this KClass object. Returns null if the value is null or if it is not an instance of this class.
 * @see kotlin.reflect.safeCast */
fun <T : Any> KClass<T>.safeCast(value: Any?): T?

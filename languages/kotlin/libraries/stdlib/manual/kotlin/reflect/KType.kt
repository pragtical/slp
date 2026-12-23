package kotlin.reflect

/** Returns a Java Type instance corresponding to the given Kotlin type.
 * @see kotlin.reflect.javaType */
val KType.javaType: Type

/** Represents a type. Type is usually either a class with optional type arguments, or a type parameter of some declaration, plus nullability. */
interface KType {
}

/** Type arguments passed for the parameters of the classifier in this type. For example, in the type Array<out Number> the only type argument is out Number. */
val KType.arguments: List<KTypeProjection>

/** The declaration of the classifier used in this type. For example, in the type List<String> the classifier would be the KClass instance for List. */
val KType.classifier: KClassifier?

/** true if this type was marked nullable in the source code. */
val KType.isMarkedNullable: Boolean

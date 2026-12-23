package kotlin.reflect

/** Represents a declaration of a type parameter of a class or a callable. See the Kotlin language documentation for more information. */
interface KTypeParameter : KClassifier {
}

/** true if this type parameter is reified. See the Kotlin language documentation for more information. */
val KTypeParameter.isReified: Boolean

/** The name of this type parameter as it was declared in the source code. */
val KTypeParameter.name: String

/** Upper bounds, or generic constraints imposed on this type parameter. See the Kotlin language documentation for more information. */
val KTypeParameter.upperBounds: List<KType>

/** Declaration-site variance of this type parameter. See the Kotlin language documentation for more information. */
val KTypeParameter.variance: KVariance

package kotlin.reflect

/** Represents a type projection. Type projection is usually the argument to another type in a type usage. For example, in the type Array<out Number>, out Number is the covariant projection of the type represented by the class Number. */
class KTypeProjection {
}

/** Use `KTypeProjection.Companion` from `kotlin.reflect`. See the [Kotlin reference](https://kotlinlang.org/api/core/kotlin-stdlib/kotlin.reflect/-k-type-projection/-companion/index.html). */
object KTypeProjection.Companion {
}

/** Construct `KTypeProjection` with `KTypeProjection(variance: KVariance?, type: KType?)`. */
class KTypeProjection(variance: KVariance?, type: KType?) {
}

/** Returns a string representation of the object. */
fun KTypeProjection.toString(): String

/** The type specified in the projection, or null if this is a star projection. */
val KTypeProjection.type: KType?

/** The use-site variance specified in the projection, or null if this is a star projection. */
val KTypeProjection.variance: KVariance?

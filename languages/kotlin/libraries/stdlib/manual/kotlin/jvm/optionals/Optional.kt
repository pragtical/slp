package kotlin.jvm.optionals

/** Returns a new sequence for this Optional's value if present, or otherwise an empty sequence.
 * @see kotlin.jvm.optionals.asSequence */
fun <T : Any> Optional<out T>.asSequence(): Sequence<T>

/** Returns this Optional's value if present, or otherwise defaultValue.
 * @see kotlin.jvm.optionals.getOrDefault */
fun <T> Optional<out T & Any>.getOrDefault(defaultValue: T): T

/** Returns this Optional's value if present, or otherwise the result of the defaultValue function.
 * @see kotlin.jvm.optionals.getOrElse */
fun <T> Optional<out T & Any>.getOrElse(defaultValue: () -> T): T

/** Returns this Optional's value if present, or otherwise null.
 * @see kotlin.jvm.optionals.getOrNull */
fun <T : Any> Optional<T>.getOrNull(): T?

/** Appends this Optional's value to the given destination collection if present.
 * @see kotlin.jvm.optionals.toCollection */
fun <T : Any, C : MutableCollection<in T>> Optional<T>.toCollection(destination: C): C

/** Returns a new read-only list of this Optional's value if present, or otherwise an empty list. The returned list is serializable (JVM).
 * @see kotlin.jvm.optionals.toList */
fun <T : Any> Optional<out T>.toList(): List<T>

/** Returns a new read-only set of this Optional's value if present, or otherwise an empty set. The returned set is serializable (JVM).
 * @see kotlin.jvm.optionals.toSet */
fun <T : Any> Optional<out T>.toSet(): Set<T>

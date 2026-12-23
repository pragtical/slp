package kotlin.js

/** Represents the constructor of a class. Instances of JsClass can be passed to JavaScript APIs that expect a constructor reference. */
interface JsClass<T : Any> : Any> {
}

/** Returns the unqualified name of the class represented by this instance. */
val JsClass.name: String

/** Obtains a KClass instance for the given constructor reference.
 * @see kotlin.js.kotlin */
val <T : Any> JsClass<T>.kotlin: KClass<T>

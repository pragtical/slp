package kotlin.reflect

/** Represents a callable entity, such as a function or a property. */
interface KCallable<out R> {
}

/** Calls this callable with the specified list of arguments and returns the result. Throws an exception if the number of specified arguments is not equal to the size of parameters, or if their types do not match the types of the parameters. */
fun KCallable.call(vararg args: Any?): R

/** Calls this callable with the specified mapping of parameters to arguments and returns the result. Parameter can be omitted from the mapping if it is either optional (KParameter.isOptional) or vararg (KParameter.isVararg). If a parameter is not found in the mapping and cannot be omitted, or its type does not match the type of the provided value, an exception is thrown. */
fun KCallable.callBy(args: Map<KParameter, Any?>): R

/** Companion extension class of the function or property, if this is a companion extension. */
val KCallable.companionExtensionClass: KClass<*>?

/** An entity containing this callable declaration. null for local functions and local delegated properties. */
val KCallable.container: KDeclarationContainer?

/** true if this callable is abstract. */
val KCallable.isAbstract: Boolean

/** true if this callable is final. */
val KCallable.isFinal: Boolean

/** true if this callable is open. */
val KCallable.isOpen: Boolean

/** true if this is a suspending function. */
val KCallable.isSuspend: Boolean

/** The name of this callable as it was declared in the source code. If the callable has no name, a special invented name is created. Nameless callables include: */
val KCallable.name: String

/** Parameters required to make a call to this callable. If this callable requires a this instance or an extension receiver parameter, they come first in the list in that order. */
val KCallable.parameters: List<KParameter>

/** The type of values returned by this callable. */
val KCallable.returnType: KType

/** The list of type parameters of this callable. */
val KCallable.typeParameters: List<KTypeParameter>

/** Visibility of this callable, or null if its visibility cannot be represented in Kotlin. */
val KCallable.visibility: KVisibility?

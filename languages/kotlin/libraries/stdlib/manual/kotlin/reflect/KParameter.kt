package kotlin.reflect

/** Represents a parameter passed to a function or a property getter/setter, including this and extension receiver parameters. */
interface KParameter : KAnnotatedElement {
}

/** 0-based index of this parameter in the parameter list of its containing callable. */
val KParameter.index: Int

/** true if this parameter is optional and can be omitted when making a call via KCallable.callBy, or false otherwise. */
val KParameter.isOptional: Boolean

/** true if this parameter is vararg. See the Kotlin language documentation for more information. */
val KParameter.isVararg: Boolean

/** Kind represents a particular position of the parameter declaration in the source code, such as an instance, an extension receiver parameter or a value parameter. */
class KParameter.Kind : Enum<KParameter.Kind> {
}

/** Kind of this parameter. */
val KParameter.kind: KParameter.Kind

/** Name of this parameter as it was declared in the source code, or null if the parameter has no name or its name is not available at runtime. Examples of nameless parameters include this instance for member functions, extension receiver for extension functions or properties, parameters of Java methods compiled without the debug information, and others. */
val KParameter.name: String?

/** Type of this parameter. For a vararg parameter, this is the type of the corresponding array, not the individual element. */
val KParameter.type: KType

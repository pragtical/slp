package kotlin.annotation

/** Contains the list of code elements which are the possible annotation targets */
class AnnotationTarget : Enum<AnnotationTarget> {
}

/** Annotation class only */
const val AnnotationTarget.ANNOTATION_CLASS: AnnotationTarget

/** Class, interface or object, annotation class is also included */
const val AnnotationTarget.CLASS: AnnotationTarget

/** Constructor only (primary or secondary) */
const val AnnotationTarget.CONSTRUCTOR: AnnotationTarget

/** Returns an immutable kotlin.enums.EnumEntries list containing the constants of this enum type, in the order they're declared. */
val AnnotationTarget.entries: EnumEntries<AnnotationTarget>

/** Any expression */
const val AnnotationTarget.EXPRESSION: AnnotationTarget

/** Field, including property's backing field */
const val AnnotationTarget.FIELD: AnnotationTarget

/** Use `AnnotationTarget.FILE` from `kotlin.annotation`. See the [Kotlin reference](https://kotlinlang.org/api/core/kotlin-stdlib/kotlin.annotation/-annotation-target/-f-i-l-e/index.html). */
const val AnnotationTarget.FILE: AnnotationTarget

/** Function (constructors are not included) */
const val AnnotationTarget.FUNCTION: AnnotationTarget

/** Local variable */
const val AnnotationTarget.LOCAL_VARIABLE: AnnotationTarget

/** Use `AnnotationTarget.PROPERTY` from `kotlin.annotation`. See the [Kotlin reference](https://kotlinlang.org/api/core/kotlin-stdlib/kotlin.annotation/-annotation-target/-p-r-o-p-e-r-t-y/index.html). */
const val AnnotationTarget.PROPERTY: AnnotationTarget

/** Property getter only */
const val AnnotationTarget.PROPERTY_GETTER: AnnotationTarget

/** Property setter only */
const val AnnotationTarget.PROPERTY_SETTER: AnnotationTarget

/** Type usage */
const val AnnotationTarget.TYPE: AnnotationTarget

/** Generic type parameter */
const val AnnotationTarget.TYPE_PARAMETER: AnnotationTarget

/** Type alias */
const val AnnotationTarget.TYPEALIAS: AnnotationTarget

/** Value parameter of a function or a constructor */
const val AnnotationTarget.VALUE_PARAMETER: AnnotationTarget

/** Returns the enum constant of this type with the specified name. The string must match exactly an identifier used to declare an enum constant in this type. (Extraneous whitespace characters are not permitted.) */
fun AnnotationTarget.valueOf(value: String): AnnotationTarget

/** Returns an array containing the constants of this enum type, in the order they're declared. */
fun AnnotationTarget.values(): Array<AnnotationTarget>

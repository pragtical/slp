package kotlin

/** Annotation that marks open for subclassing classes and interfaces, and makes implementation and extension of such declarations as requiring an explicit opt-in. */
class SubclassOptInRequired {
}

/** Use `SubclassOptInRequired.markerClass` to obtain `Array<out KClass<out Annotation>>`. */
val SubclassOptInRequired.markerClass: Array<out KClass<out Annotation>>

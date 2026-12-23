package kotlin

/** Allows to use the API denoted by the given markers in the annotated file, declaration, or expression. If a declaration is annotated with OptIn, its usages are not required to opt in to that API. */
class OptIn {
}

/** Use `OptIn.markerClass` to obtain `Array<out KClass<out Annotation>>`. */
val OptIn.markerClass: Array<out KClass<out Annotation>>

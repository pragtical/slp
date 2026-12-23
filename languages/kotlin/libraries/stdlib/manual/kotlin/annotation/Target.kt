package kotlin.annotation

/** This meta-annotation indicates the kinds of code elements which are possible targets of an annotation. */
class Target {
}

/** Use `Target.allowedTargets` to obtain `Array<out AnnotationTarget>`. */
val Target.allowedTargets: Array<out AnnotationTarget>

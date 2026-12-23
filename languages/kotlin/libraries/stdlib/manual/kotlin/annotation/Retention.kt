package kotlin.annotation

/** This meta-annotation determines whether an annotation is stored in binary output and visible for reflection. By default, both are true. */
class Retention {
}

/** Use `Retention.value` to obtain `AnnotationRetention`. */
val Retention.value: AnnotationRetention

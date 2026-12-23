package kotlin.reflect

/** Represents an annotated element and allows to obtain its annotations. See the Kotlin language documentation for more information. */
interface KAnnotatedElement {
}

/** Annotations which are present on this element. */
val KAnnotatedElement.annotations: List<Annotation>

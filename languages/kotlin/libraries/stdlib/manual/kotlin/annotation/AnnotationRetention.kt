package kotlin.annotation

/** Contains the list of possible annotation's retentions. */
class AnnotationRetention : Enum<AnnotationRetention> {
}

/** Annotation is stored in binary output, but invisible for reflection */
const val AnnotationRetention.BINARY: AnnotationRetention

/** Returns an immutable kotlin.enums.EnumEntries list containing the constants of this enum type, in the order they're declared. */
val AnnotationRetention.entries: EnumEntries<AnnotationRetention>

/** Annotation is stored in binary output and visible for reflection (default retention) */
const val AnnotationRetention.RUNTIME: AnnotationRetention

/** Annotation isn't stored in binary output */
const val AnnotationRetention.SOURCE: AnnotationRetention

/** Returns the enum constant of this type with the specified name. The string must match exactly an identifier used to declare an enum constant in this type. (Extraneous whitespace characters are not permitted.) */
fun AnnotationRetention.valueOf(value: String): AnnotationRetention

/** Returns an array containing the constants of this enum type, in the order they're declared. */
fun AnnotationRetention.values(): Array<AnnotationRetention>

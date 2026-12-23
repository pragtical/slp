package kotlin

/** In previous versions of Kotlin, the generated 'copy' method of a data class always had public visibility, even if the primary constructor was non-public. That exposed the non-public constructor of the data class. */
class ConsistentCopyVisibility {
}

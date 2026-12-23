package kotlin

/** Marks the annotated declaration as deprecated. */
class Deprecated {
}

/** Use `Deprecated.level` to obtain `DeprecationLevel`. */
val Deprecated.level: DeprecationLevel

/** Use `Deprecated.message` to obtain `String`. */
val Deprecated.message: String

/** Use `Deprecated.replaceWith` to obtain `ReplaceWith`. */
val Deprecated.replaceWith: ReplaceWith

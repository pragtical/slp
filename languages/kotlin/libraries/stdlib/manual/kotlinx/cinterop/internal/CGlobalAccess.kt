package kotlinx.cinterop.internal

/** Indicates that the annotated property getter or setter accesses a C global with the provided linkage name. */
class CGlobalAccess {
}

/** Use `CGlobalAccess.name` to obtain `String`. */
val CGlobalAccess.name: String

/** For a @CGlobalAccess property getter, indicates that it returns not a value of that global, but a pointer to the global. */
class CGlobalAccess.Pointer {
}

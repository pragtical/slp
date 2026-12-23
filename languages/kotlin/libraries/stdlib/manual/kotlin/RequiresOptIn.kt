package kotlin

/** Signals that the annotated annotation class is a marker of an API that requires an explicit opt-in. */
class RequiresOptIn {
}

/** Use `RequiresOptIn.level` to obtain `RequiresOptIn.Level`. */
val RequiresOptIn.level: RequiresOptIn.Level

/** Severity of the diagnostic that should be reported on usages which did not explicitly opted into the API either by using OptIn or by being annotated with the corresponding marker annotation. */
class RequiresOptIn.Level : Enum<RequiresOptIn.Level> {
}

/** Use `RequiresOptIn.message` to obtain `String`. */
val RequiresOptIn.message: String

package kotlin

/** Instructs the Kotlin compiler to generate overloads by specifying the versions in which optional parameters were introduced, after the initial publication of the library. Generated overloads are hidden and aimed to maintain binary compatibility, they let users of your library upgrade to the newer version without having to recompile their code. */
class IntroducedAt {
}

/** Use `IntroducedAt.version` to obtain `String`. */
val IntroducedAt.version: String

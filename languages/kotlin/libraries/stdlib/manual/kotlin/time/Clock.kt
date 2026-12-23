package kotlin.time

/** A source of Instant values. */
interface Clock {
}

/** A companion object used purely for namespacing. */
object Clock.Companion {
}

/** Returns the Instant corresponding to the current time, according to this clock. */
fun Clock.now(): Instant

/** The Clock instance that queries the platform-specific system clock as its source of time knowledge. */
object Clock.System {
}

package kotlin.time

/** Data class representing a result of executing an action, along with the duration of the elapsed time interval. */
class TimedValue<T> {
}

/** Use `TimedValue.duration` to obtain `Duration`. */
val TimedValue.duration: Duration

/** Construct `TimedValue` with `TimedValue(value: T, duration: Duration)`. */
class TimedValue(value: T, duration: Duration) {
}

/** Use `TimedValue.value` to obtain `T`. */
val TimedValue.value: T

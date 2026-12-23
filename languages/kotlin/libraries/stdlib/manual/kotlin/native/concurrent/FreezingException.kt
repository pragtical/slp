package kotlin.native.concurrent

/** Error since 2.1 */
class FreezingException {
}

/** an object intended to be frozen. */
class FreezingException(toFreeze: Any, blocker: Any) {
}

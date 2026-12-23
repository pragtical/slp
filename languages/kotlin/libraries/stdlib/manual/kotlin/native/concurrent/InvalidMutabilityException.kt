package kotlin.native.concurrent

/** Error since 2.1 */
class InvalidMutabilityException {
}

/** a frozen object that was attempted to mutate */
class InvalidMutabilityException(message: String) {
}

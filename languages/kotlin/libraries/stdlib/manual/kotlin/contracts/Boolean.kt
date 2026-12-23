package kotlin.contracts

/** Specifies the condition, passed as a receiver argument, that is guaranteed to be true in the body of a function parameter lambda.
 * @see kotlin.contracts.ContractBuilder.holdsIn */
fun <R> Boolean.holdsIn(lambda: Function<R>): HoldsIn

/** Specifies the effect that will be observed if the condition passed as a receiver argument holds.
 * @see kotlin.contracts.ContractBuilder.implies */
fun Boolean.implies(value: ReturnsNotNull): Unit

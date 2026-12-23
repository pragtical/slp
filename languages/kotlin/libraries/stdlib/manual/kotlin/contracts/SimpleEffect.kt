package kotlin.contracts

/** An effect that can be observed after a function invocation. */
interface SimpleEffect : Effect {
}

/** Specifies that this effect, when observed, guarantees booleanExpression to be true. */
fun SimpleEffect.implies(booleanExpression: Boolean): ConditionalEffect

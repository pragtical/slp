package kotlin.reflect

/** Context parameter. */
class KParameter.Kind.CONTEXT {
}

/** Extension receiver of an extension function or property. */
const val KParameter.Kind.EXTENSION_RECEIVER: KParameter.Kind

/** Instance required to make a call to the member, or an outer class instance for an inner class constructor. */
const val KParameter.Kind.INSTANCE: KParameter.Kind

/** Ordinary named value parameter. */
const val KParameter.Kind.VALUE: KParameter.Kind

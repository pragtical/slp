package kotlin.reflect

/** Represents variance applied to a type parameter on the declaration site (declaration-site variance), or to a type in a projection (use-site variance). */
class KVariance : Enum<KVariance> {
}

/** Returns an immutable kotlin.enums.EnumEntries list containing the constants of this enum type, in the order they're declared. */
val KVariance.entries: EnumEntries<KVariance>

/** The affected type parameter or type is contravariant. Denoted by the in modifier in the source code. */
const val KVariance.IN: KVariance

/** The affected type parameter or type is invariant, which means it has no variance applied to it. */
const val KVariance.INVARIANT: KVariance

/** The affected type parameter or type is covariant. Denoted by the out modifier in the source code. */
const val KVariance.OUT: KVariance

/** Returns the enum constant of this type with the specified name. The string must match exactly an identifier used to declare an enum constant in this type. (Extraneous whitespace characters are not permitted.) */
fun KVariance.valueOf(value: String): KVariance

/** Returns an array containing the constants of this enum type, in the order they're declared. */
fun KVariance.values(): Array<KVariance>

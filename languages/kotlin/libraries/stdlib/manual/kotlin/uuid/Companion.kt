package kotlin.uuid

/** Creates a uuid from a byte array containing 128 bits split into 16 bytes. */
fun Uuid.Companion.fromByteArray(byteArray: ByteArray): Uuid

/** Creates a uuid from specified 128 bits split into two 64-bit Longs. */
fun Uuid.Companion.fromLongs(mostSignificantBits: Long, leastSignificantBits: Long): Uuid

/** Creates a uuid from an array containing 128 bits split into 16 unsigned bytes. */
fun Uuid.Companion.fromUByteArray(ubyteArray: UByteArray): Uuid

/** Creates a uuid from specified 128 bits split into two 64-bit ULongs. */
fun Uuid.Companion.fromULongs(mostSignificantBits: ULong, leastSignificantBits: ULong): Uuid

/** Generates a new random Uuid instance. */
fun Uuid.Companion.generateV4(): Uuid

/** Generates a new random Uuid Version 7 instance. */
fun Uuid.Companion.generateV7(): Uuid

/** Generates a new random Uuid Version 7 instance for a specified moment in time. */
fun Uuid.Companion.generateV7NonMonotonicAt(timestamp: Instant): Uuid

/** Warning since 2.1 */
val Uuid.Companion.LEXICAL_ORDER: Comparator<Uuid>

/** The uuid with all bits set to zero. */
val Uuid.Companion.NIL: Uuid

/** Parses a uuid from one of the supported string representations. */
fun Uuid.Companion.parse(uuidString: String): Uuid

/** Parses a uuid from the hexadecimal string representation as described in Uuid.toHexString. */
fun Uuid.Companion.parseHex(hexString: String): Uuid

/** Parses a uuid from the standard hex-and-dash string representation as described in Uuid.toHexDashString. */
fun Uuid.Companion.parseHexDash(hexDashString: String): Uuid

/** Parses a uuid from the standard hex-and-dash string representation as described in Uuid.toHexDashString, returning null is a string has a different format. */
fun Uuid.Companion.parseHexDashOrNull(hexDashString: String): Uuid?

/** Parses a uuid from the hexadecimal string representation as described in Uuid.toHexString, returning null if a string has a different format. */
fun Uuid.Companion.parseHexOrNull(hexString: String): Uuid?

/** Parses a uuid from one of the supported string representations, returning null if it matches none of them. */
fun Uuid.Companion.parseOrNull(uuidString: String): Uuid?

/** Generates a new random Uuid instance. */
fun Uuid.Companion.random(): Uuid

/** The number of bits used to represent an instance of Uuid in a binary form. */
val Uuid.Companion.SIZE_BITS: Int

/** The number of bytes used to represent an instance of Uuid in a binary form. */
val Uuid.Companion.SIZE_BYTES: Int

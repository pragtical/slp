package kotlin.io.encoding

/** Provides Base64 encoding and decoding functionality. Base64 encoding, as defined by the RFC 4648 and a few other RFCs, transforms arbitrary binary data into a sequence of printable characters. */
class Base64 {
}

/** Decodes symbols from the specified source array or its subrange. Returns a ByteArray containing the resulting bytes. */
fun Base64.decode(source: ByteArray, startIndex: Int = 0, endIndex: Int = source.size): ByteArray

/** Decodes symbols from the specified source char sequence or its substring. Returns a ByteArray containing the resulting bytes. */
fun Base64.decode(source: CharSequence, startIndex: Int = 0, endIndex: Int = source.length): ByteArray

/** Decodes symbols from the specified source array or its subrange and writes resulting bytes into the destination array. Returns the number of bytes written. */
fun Base64.decodeIntoByteArray(source: ByteArray, destination: ByteArray, destinationOffset: Int = 0, startIndex: Int = 0, endIndex: Int = source.size): Int

/** Decodes symbols from the specified source char sequence or its substring and writes resulting bytes into the destination array. Returns the number of bytes written. */
fun Base64.decodeIntoByteArray(source: CharSequence, destination: ByteArray, destinationOffset: Int = 0, startIndex: Int = 0, endIndex: Int = source.length): Int

/** The "base64" encoding specified by RFC 4648 section 4, Base 64 Encoding. */
object Base64.Default {
}

/** Encodes bytes from the specified source array or its subrange. Returns a string with the resulting symbols. */
fun Base64.encode(source: ByteArray, startIndex: Int = 0, endIndex: Int = source.size): String

/** Encodes bytes from the specified source array or its subrange and writes resulting symbols into the destination array. Returns the number of symbols written. */
fun Base64.encodeIntoByteArray(source: ByteArray, destination: ByteArray, destinationOffset: Int = 0, startIndex: Int = 0, endIndex: Int = source.size): Int

/** Encodes bytes from the specified source array or its subrange and appends resulting symbols to the destination appendable. Returns the destination appendable. */
fun <A : Appendable> Base64.encodeToAppendable(source: ByteArray, destination: A, startIndex: Int = 0, endIndex: Int = source.size): A

/** Encodes bytes from the specified source array or its subrange. Returns a ByteArray containing the resulting symbols. */
fun Base64.encodeToByteArray(source: ByteArray, startIndex: Int = 0, endIndex: Int = source.size): ByteArray

/** An enumeration of the possible padding options for Base64 encoding and decoding. */
class Base64.PaddingOption : Enum<Base64.PaddingOption> {
}

/** Returns a new Base64 instance that is equivalent to this instance but configured with the specified padding option. */
fun Base64.withPadding(option: Base64.PaddingOption): Base64

package kotlin.text

/** Constant definitions for the standard charsets. These charsets are guaranteed to be available on every implementation of the Java platform. */
object Charsets {
}

/** ISO Latin Alphabet No. 1, a.k.a. ISO-LATIN-1. */
val Charsets.ISO_8859_1: Charset

/** Seven-bit ASCII, a.k.a. ISO646-US, a.k.a. the Basic Latin block of the Unicode character set. */
val Charsets.US_ASCII: Charset

/** Sixteen-bit UCS Transformation Format, byte order identified by an optional byte-order mark. */
val Charsets.UTF_16: Charset

/** Sixteen-bit UCS Transformation Format, big-endian byte order. */
val Charsets.UTF_16BE: Charset

/** Sixteen-bit UCS Transformation Format, little-endian byte order. */
val Charsets.UTF_16LE: Charset

/** 32-bit Unicode (or UCS) Transformation Format, byte order identified by an optional byte-order mark */
val Charsets.UTF_32: Charset

/** 32-bit Unicode (or UCS) Transformation Format, big-endian byte order. */
val Charsets.UTF_32BE: Charset

/** 32-bit Unicode (or UCS) Transformation Format, little-endian byte order. */
val Charsets.UTF_32LE: Charset

/** Eight-bit UCS Transformation Format. */
val Charsets.UTF_8: Charset

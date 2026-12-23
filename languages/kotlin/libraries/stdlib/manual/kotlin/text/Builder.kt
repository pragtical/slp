package kotlin.text

/** Provides a scope for configuring the bytes property. */
fun HexFormat.Builder.bytes(builderAction: HexFormat.BytesHexFormat.Builder.() -> Unit): Unit

/** Defines HexFormat.bytes of the format being built. */
val HexFormat.Builder.bytes: HexFormat.BytesHexFormat.Builder

/** Provides a scope for configuring the number property. */
fun HexFormat.Builder.number(builderAction: HexFormat.NumberHexFormat.Builder.() -> Unit): Unit

/** Defines HexFormat.number of the format being built. */
val HexFormat.Builder.number: HexFormat.NumberHexFormat.Builder

/** Defines HexFormat.upperCase of the format being built, false by default. */
var HexFormat.Builder.upperCase: Boolean

/** Defines BytesHexFormat.bytePrefix of the format being built, empty string by default. */
var HexFormat.BytesHexFormat.Builder.bytePrefix: String

/** Defines BytesHexFormat.byteSeparator of the format being built, empty string by default. */
var HexFormat.BytesHexFormat.Builder.byteSeparator: String

/** Defines BytesHexFormat.bytesPerGroup of the format being built, Int.MAX_VALUE by default. */
var HexFormat.BytesHexFormat.Builder.bytesPerGroup: Int

/** Defines BytesHexFormat.bytesPerLine of the format being built, Int.MAX_VALUE by default. */
var HexFormat.BytesHexFormat.Builder.bytesPerLine: Int

/** Defines BytesHexFormat.byteSuffix of the format being built, empty string by default. */
var HexFormat.BytesHexFormat.Builder.byteSuffix: String

/** Defines BytesHexFormat.groupSeparator of the format being built, two space characters (" ") by default. */
var HexFormat.BytesHexFormat.Builder.groupSeparator: String

/** Defines NumberHexFormat.minLength of the format being built, 1 by default. */
var HexFormat.NumberHexFormat.Builder.minLength: Int

/** Defines NumberHexFormat.prefix of the format being built, empty string by default. */
var HexFormat.NumberHexFormat.Builder.prefix: String

/** Defines NumberHexFormat.removeLeadingZeros of the format being built, false by default. */
var HexFormat.NumberHexFormat.Builder.removeLeadingZeros: Boolean

/** Defines NumberHexFormat.suffix of the format being built, empty string by default. */
var HexFormat.NumberHexFormat.Builder.suffix: String

package kotlin.io.encoding

/** Do not pad on encode, prohibit padding on decode. */
const val Base64.PaddingOption.ABSENT: Base64.PaddingOption

/** Do not pad on encode, allow optional padding on decode. */
const val Base64.PaddingOption.ABSENT_OPTIONAL: Base64.PaddingOption

/** Pad on encode, require padding on decode. */
const val Base64.PaddingOption.PRESENT: Base64.PaddingOption

/** Pad on encode, allow optional padding on decode. */
const val Base64.PaddingOption.PRESENT_OPTIONAL: Base64.PaddingOption

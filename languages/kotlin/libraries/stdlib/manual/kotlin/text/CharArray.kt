package kotlin.text

/** Concatenates characters in this CharArray into a String.
 * @see kotlin.text.concatToString */
fun CharArray.concatToString(): String

/** Concatenates characters in this CharArray or its subrange into a String.
 * @see kotlin.text.concatToString */
fun CharArray.concatToString(startIndex: Int = 0, endIndex: Int = this.size): String
